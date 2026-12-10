import 'package:flutter/material.dart';
import 'package:pandoo/core/list_style.dart';
import 'package:pandoo/core/theme/app_accent.dart';
import 'package:pandoo/l10n/l10n.dart';

/// What the user chose in [ListStyleDialog]: a Material icon key or emoji, and
/// an ARGB colour. A null half restores the default look for it.
class ListStyleSelection {
  const ListStyleSelection({this.icon, this.color});

  final String? icon;
  final int? color;
}

/// Picks a list's icon or emoji and its colour, or restores the default look.
class ListStyleDialog extends StatefulWidget {
  const ListStyleDialog({this.initialIcon, this.initialColor, super.key});

  final String? initialIcon;
  final int? initialColor;

  @override
  State<ListStyleDialog> createState() => _ListStyleDialogState();
}

class _ListStyleDialogState extends State<ListStyleDialog> {
  String? _icon;
  int? _color;

  @override
  void initState() {
    super.initState();
    _icon = widget.initialIcon;
    _color = widget.initialColor;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return AlertDialog(
      title: Semantics(header: true, child: Text(l10n.customizeList)),
      contentPadding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.listColor, style: theme.textTheme.labelLarge),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _ColorChoice(
                  key: const Key('listStyleColorDefault'),
                  label: l10n.listDefault,
                  color: theme.colorScheme.primary,
                  selected: _color == null,
                  onTap: () => setState(() => _color = null),
                ),
                for (final accent in listColorChoices)
                  _ColorChoice(
                    key: Key('listStyleColor-${accent.name}'),
                    label: _accentLabel(accent),
                    color: accent.seed,
                    selected: listAccentFor(_color) == accent,
                    onTap: () =>
                        setState(() => _color = accent.seed.toARGB32()),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Text(l10n.listIcon, style: theme.textTheme.labelLarge),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _IconChoice(
                  key: const Key('listStyleIconDefault'),
                  label: l10n.listDefault,
                  selected: _icon == null,
                  onTap: () => setState(() => _icon = null),
                  child: const Icon(Icons.block),
                ),
                for (final entry in listIconChoices.entries)
                  _IconChoice(
                    key: Key('listStyleIcon-${entry.key}'),
                    label:
                        '${entry.key[0].toUpperCase()}${entry.key.substring(1)}',
                    selected: _icon == entry.key,
                    onTap: () => setState(() => _icon = entry.key),
                    child: Icon(entry.value),
                  ),
                for (final emoji in listEmojiChoices)
                  _IconChoice(
                    key: Key('listStyleIcon-$emoji'),
                    label: emoji,
                    selected: _icon == emoji,
                    onTap: () => setState(() => _icon = emoji),
                    child: Text(emoji, style: const TextStyle(fontSize: 20)),
                  ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(
            context,
            ListStyleSelection(icon: _icon, color: _color),
          ),
          child: Text(l10n.save),
        ),
      ],
      actionsPadding: const EdgeInsets.all(16),
    );
  }

  String _accentLabel(AppAccent accent) => switch (accent) {
    AppAccent.green => context.l10n.accentGreen,
    AppAccent.blue => context.l10n.accentBlue,
    AppAccent.purple => context.l10n.accentPurple,
    AppAccent.orange => context.l10n.accentOrange,
  };
}

class _ColorChoice extends StatelessWidget {
  const _ColorChoice({
    required this.label,
    required this.color,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final String label;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: InkResponse(
        onTap: onTap,
        radius: 24,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(
              color: selected
                  ? theme.colorScheme.onSurface
                  : Colors.transparent,
              width: 3,
            ),
          ),
          child: selected
              ? Icon(
                  Icons.check,
                  color: listBadgeForeground(context, color.toARGB32()),
                )
              : null,
        ),
      ),
    );
  }
}

class _IconChoice extends StatelessWidget {
  const _IconChoice({
    required this.label,
    required this.selected,
    required this.onTap,
    required this.child,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: InkResponse(
        onTap: onTap,
        radius: 24,
        child: Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected
                ? theme.colorScheme.primary.withAlpha(38)
                : Colors.transparent,
            shape: BoxShape.circle,
            border: Border.all(
              color: selected
                  ? theme.colorScheme.primary
                  : theme.colorScheme.outlineVariant,
            ),
          ),
          child: IconTheme.merge(
            data: IconThemeData(color: theme.colorScheme.onSurface, size: 22),
            child: child,
          ),
        ),
      ),
    );
  }
}
