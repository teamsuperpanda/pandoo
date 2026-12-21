import 'package:flutter/material.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/models/changelog_entry.dart';
import 'package:pandoo/services/changelog_data.dart';

/// Shows the bundled release highlights, newest version first.
class WhatsNewDialog extends StatelessWidget {
  const WhatsNewDialog({super.key, this.entries = changelogEntries});

  /// Test hook: overrides the bundled [changelogEntries].
  final List<ChangelogEntry> entries;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Semantics(header: true, child: Text(l10n.whatsNew)),
      content: SingleChildScrollView(child: _ChangelogList(entries: entries)),
      actions: [
        Semantics(
          button: true,
          label: l10n.close,
          child: TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.close),
          ),
        ),
      ],
      actionsPadding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
    );
  }
}

class _ChangelogList extends StatelessWidget {
  const _ChangelogList({required this.entries});

  final List<ChangelogEntry> entries;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (index, entry) in entries.indexed) ...[
          if (index > 0) const SizedBox(height: 16),
          _ChangelogEntryView(entry: entry),
        ],
      ],
    );
  }
}

class _ChangelogEntryView extends StatelessWidget {
  const _ChangelogEntryView({required this.entry});

  final ChangelogEntry entry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            context.l10n.versionLabel(entry.version),
            style: theme.textTheme.titleMedium,
          ),
        ),
        for (final group in entry.groups) _ChangelogGroupView(group: group),
      ],
    );
  }
}

class _ChangelogGroupView extends StatelessWidget {
  const _ChangelogGroupView({required this.group});

  final ChangelogGroup group;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        Semantics(
          header: true,
          child: Text(group.title, style: theme.textTheme.titleSmall),
        ),
        const SizedBox(height: 4),
        for (final item in group.items)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('•  ', style: theme.textTheme.bodyMedium),
                Expanded(child: Text(item, style: theme.textTheme.bodyMedium)),
              ],
            ),
          ),
      ],
    );
  }
}
