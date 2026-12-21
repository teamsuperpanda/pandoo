import 'dart:convert';
import 'dart:io';

import 'tool_utils.dart';

/// Ratchets dart_code_linter findings against a checked-in baseline.
///
/// `dart_code_linter` cannot be used as an analyzer plugin on this Dart
/// toolchain (the legacy plugin mechanism loads but emits nothing, and newer
/// analyzer plugin support is not available), so CI runs the metrics CLI and
/// compares the result with `tool/dcl_baseline.json`. A finding count that
/// grows for any file/rule pair fails the build.
///
/// Usage:
///   dart run tool/dcl_ratchet.dart             # check against the baseline
///   dart run tool/dcl_ratchet.dart --update    # rewrite the baseline
Future<void> main(List<String> args) async {
  try {
    await _run(args);
  } on FormatException catch (error) {
    stderr.writeln('dcl_ratchet: ${error.message}');
    exitCode = 1;
  } on IOException catch (error) {
    stderr.writeln('dcl_ratchet: $error');
    exitCode = 1;
  }
}

Future<void> _run(List<String> args) async {
  final update = args.contains('--update');
  final baselinePath = argValue(args, '--baseline') ?? 'tool/dcl_baseline.json';
  final reportPath =
      argValue(args, '--report') ??
      '${Directory.systemTemp.path}/dcl_report.json';
  final reportFile = File(reportPath);
  if (reportFile.existsSync()) reportFile.deleteSync();

  final result = await Process.run('dart', [
    'run',
    'dart_code_linter:metrics',
    'analyze',
    'lib',
    '--reporter',
    'json',
    '--json-path',
    reportPath,
  ]);
  // The metrics command exits non-zero when it reports findings. The report
  // file is the source of truth, so only a missing report is a hard failure.
  if (!reportFile.existsSync()) {
    stderr.writeln('dart_code_linter produced no report:');
    stderr.writeln(result.stdout);
    stderr.writeln(result.stderr);
    exit(result.exitCode == 0 ? 1 : result.exitCode);
  }

  final report = _asMap(jsonDecode(reportFile.readAsStringSync()), 'report');
  final current = summarize(report);

  if (update) {
    writeFileAtomic(
      baselinePath,
      '${const JsonEncoder.withIndent('  ').convert({'total': current.values.fold<int>(0, (sum, count) => sum + count), 'findings': current})}\n',
    );
    stdout.writeln(
      'Baseline written to $baselinePath (${current.length} entries).',
    );
    return;
  }

  final baselineFile = File(baselinePath);
  if (!baselineFile.existsSync()) {
    stderr.writeln('Missing $baselinePath. Run with --update to create it.');
    exit(1);
  }
  final baseline = _asMap(
    jsonDecode(baselineFile.readAsStringSync()),
    baselinePath,
  );
  final baselineFindings = <String, int>{};
  for (final entry in _asMap(
    baseline['findings'],
    'baseline findings',
  ).entries) {
    final count = entry.value;
    if (count is! int) {
      throw FormatException('baseline finding ${entry.key} is not an integer');
    }
    baselineFindings[entry.key] = count;
  }
  final regressions = regressionsBetween(baselineFindings, current);
  final fixed = fixedBetween(baselineFindings, current);

  stdout.writeln(
    'dart_code_linter: ${current.values.fold<int>(0, (s, c) => s + c)} '
    'findings (baseline ${baselineFindings.values.fold<int>(0, (s, c) => s + c)})',
  );
  for (final entry in fixed) {
    stdout.writeln('  fixed: $entry');
  }
  if (regressions.isEmpty) {
    stdout.writeln('No new findings. Ratchet holds.');
    return;
  }
  stderr.writeln('New dart_code_linter findings:');
  for (final entry in regressions) {
    stderr.writeln('  $entry');
  }
  stderr.writeln(
    'Fix them, or run `dart run tool/dcl_ratchet.dart --update` if the '
    'baseline is intended to grow.',
  );
  exit(1);
}

/// Aggregates findings as `path|issue:<rule>` and `path|metric:<id>` counts.
Map<String, int> summarize(Map<String, dynamic> report) {
  final counts = <String, int>{};
  void bump(String key) => counts[key] = (counts[key] ?? 0) + 1;

  void addMetrics(String path, Object? rawMetrics) {
    for (final rawMetric in _optionalList(rawMetrics, 'metrics')) {
      final metric = _asMap(rawMetric, 'metric');
      final level = metric['level'];
      if (level == 'warning' || level == 'error') {
        bump('$path|metric:${metric['metricsId']}');
      }
    }
  }

  void addClasses(String path, Object? rawClasses) {
    for (final entry in _optionalMap(rawClasses, 'classes').values) {
      addMetrics(path, _asMap(entry, 'class')['metrics']);
    }
  }

  for (final rawRecord in _asList(report['records'], 'records')) {
    final record = _asMap(rawRecord, 'record');
    final path = record['path'];
    if (path is! String) {
      throw const FormatException('report record has no path');
    }
    for (final rawIssue in _optionalList(record['issues'], 'issues')) {
      bump('$path|issue:${_asMap(rawIssue, 'issue')['ruleId']}');
    }
    for (final rawPattern in _optionalList(
      record['antiPatternCases'],
      'antiPatternCases',
    )) {
      final pattern = _asMap(rawPattern, 'antiPatternCase');
      bump('$path|anti-pattern:${pattern['patternId']}');
    }
    addMetrics(path, record['fileMetrics']);
    addClasses(path, record['classes']);
    for (final function in _optionalMap(
      record['functions'],
      'functions',
    ).values) {
      addMetrics(path, _asMap(function, 'function')['metrics']);
    }
  }
  return counts;
}

Map<String, dynamic> _asMap(Object? value, String what) {
  if (value is! Map<String, dynamic>) {
    throw FormatException('$what is not a JSON object');
  }
  return value;
}

List<dynamic> _asList(Object? value, String what) {
  if (value is! List) {
    throw FormatException('$what is not a JSON array');
  }
  return value;
}

List<dynamic> _optionalList(Object? value, String what) =>
    value == null ? const [] : _asList(value, what);

Map<String, dynamic> _optionalMap(Object? value, String what) =>
    value == null ? const {} : _asMap(value, what);

/// Keys whose count is higher than the baseline.
List<String> regressionsBetween(
  Map<String, int> baseline,
  Map<String, int> current,
) {
  final result = <String>[];
  for (final entry in current.entries) {
    final allowed = baseline[entry.key] ?? 0;
    if (entry.value > allowed) {
      result.add('${entry.key}: ${entry.value} (baseline $allowed)');
    }
  }
  return result..sort();
}

/// Keys that improved since the baseline, so burn-down is visible.
List<String> fixedBetween(Map<String, int> baseline, Map<String, int> current) {
  final result = <String>[];
  for (final entry in baseline.entries) {
    final count = current[entry.key] ?? 0;
    if (count < entry.value) {
      result.add('${entry.key}: $count (was ${entry.value})');
    }
  }
  return result..sort();
}
