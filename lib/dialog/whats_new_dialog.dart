import 'package:flutter/material.dart';
import 'package:pandoo/core/layout/app_layout.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/models/changelog_entry.dart';
import 'package:pandoo/services/changelog_data.dart';

/// Opens the changelog as a dialog on tablets and a full-screen page on phones.
Future<void> showWhatsNew(
  BuildContext context, {
  List<ChangelogEntry> entries = changelogEntries,
}) {
  final isTablet = MediaQuery.sizeOf(context).shortestSide >= twoPaneBreakpoint;
  if (isTablet) {
    return showDialog<void>(
      context: context,
      builder: (_) => WhatsNewDialog(entries: entries),
    );
  }
  return Navigator.of(context).push<void>(
    MaterialPageRoute<void>(
      builder: (_) => WhatsNewPage(entries: entries),
      settings: const RouteSettings(name: '/whats-new'),
    ),
  );
}

/// Tablet dialog wrapper around the changelog entries.
class WhatsNewDialog extends StatelessWidget {
  const WhatsNewDialog({super.key, this.entries = changelogEntries});

  /// Test hook: overrides the bundled [changelogEntries].
  final List<ChangelogEntry> entries;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Semantics(header: true, child: Text(l10n.whatsNew)),
      content: SizedBox(
        width: double.maxFinite,
        child: WhatsNewEntriesView(entries: entries, shrinkWrap: true),
      ),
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

/// Full-screen changelog page used on phones.
class WhatsNewPage extends StatelessWidget {
  const WhatsNewPage({super.key, this.entries = changelogEntries});

  /// Test hook: overrides the bundled [changelogEntries].
  final List<ChangelogEntry> entries;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Semantics(header: true, child: Text(l10n.whatsNew)),
      ),
      body: SafeArea(child: WhatsNewEntriesView(entries: entries)),
    );
  }
}

/// Scrollable version list. The newest entry starts expanded; older versions
/// stay collapsed under their version heading.
class WhatsNewEntriesView extends StatelessWidget {
  const WhatsNewEntriesView({
    super.key,
    required this.entries,
    this.shrinkWrap = false,
  });

  final List<ChangelogEntry> entries;
  final bool shrinkWrap;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: shrinkWrap,
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: entries.length,
      itemBuilder: (context, index) =>
          _EntryTile(entry: entries[index], initiallyExpanded: index == 0),
    );
  }
}

class _EntryTile extends StatelessWidget {
  const _EntryTile({required this.entry, required this.initiallyExpanded});

  final ChangelogEntry entry;
  final bool initiallyExpanded;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ExpansionTile(
      initiallyExpanded: initiallyExpanded,
      title: Semantics(
        header: true,
        child: Text(
          context.l10n.versionLabel(entry.version),
          style: theme.textTheme.titleMedium,
        ),
      ),
      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      children: [for (final group in entry.groups) _GroupBlock(group: group)],
    );
  }
}

class _GroupBlock extends StatelessWidget {
  const _GroupBlock({required this.group});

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
