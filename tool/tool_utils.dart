// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'dart:io';

final RegExp _pubspecVersion = RegExp(
  r'^version:\s*([0-9]+\.[0-9]+\.[0-9]+)\+([0-9]+)\s*$',
  multiLine: true,
);

/// Version name and build number from a pubspec.yaml `version:` line.
({String name, int build})? parsePubspecVersionLine(String pubspec) {
  final match = _pubspecVersion.firstMatch(pubspec);
  if (match == null) return null;
  return (name: match.group(1)!, build: int.parse(match.group(2)!));
}

/// Reads the value after [name] in [args], throwing when the flag has no value.
String? argValue(List<String> args, String name) {
  final index = args.indexOf(name);
  if (index < 0) return null;
  if (index == args.length - 1) {
    throw FormatException('$name requires a value.');
  }
  return args[index + 1];
}

/// Writes [contents] to [path] via a temporary file and rename.
void writeFileAtomic(String path, String contents) {
  final temp = File('$path.tmp.$pid');
  temp.parent.createSync(recursive: true);
  try {
    temp.writeAsStringSync(contents, flush: true);
    temp.renameSync(path);
  } on IOException {
    if (temp.existsSync()) temp.deleteSync();
    rethrow;
  }
}
