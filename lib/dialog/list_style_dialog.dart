import 'package:flutter/material.dart';
import 'package:pandoo/core/list_style.dart';
import 'package:pandoo/l10n/l10n.dart';

/// What the user chose in [ListStyleDialog]: an ARGB colour, or null for the
/// default card.
class ListStyleSelection {
  const ListStyleSelection({this.color});

  final int? color;
}

/// Picks a list's colour, or restores the default card.
class ListStyleDialog extends StatefulWidget {
  const ListStyleDialog({this.initialColor, super.key});

  final int? initialColor;

  @override
  State<ListStyleDialog> createState() => _ListStyleDialogState();
}

class _ListStyleDialogState extends State<ListStyleDialog> {
  int? _color;

  @override
  void initState() {
    super.initState();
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
                  color: theme.colorScheme.surfaceContainerHighest,
                  glyph: Icons.block,
                  glyphColor: theme.colorScheme.onSurfaceVariant,
                  selected: _color == null,
                  onTap: () => setState(() => _color = null),
                ),
                for (final choice in listColorChoices)
                  _ColorChoice(
                    key: Key('listStyleColor-${choice.key}'),
                    label: _colorLabel(choice),
                    color: choice.seed,
                    selected: listColorChoiceFor(_color) == choice,
                    onTap: () =>
                        setState(() => _color = choice.seed.toARGB32()),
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
        TextButton(
          onPressed: () =>
              Navigator.pop(context, ListStyleSelection(color: _color)),
          child: Text(l10n.save),
        ),
      ],
      actionsPadding: const EdgeInsets.all(16),
    );
  }

  String _colorLabel(ListColorChoice choice) => switch (choice) {
    ListColorChoice.green => context.l10n.accentGreen,
    ListColorChoice.blue => context.l10n.accentBlue,
    ListColorChoice.purple => context.l10n.accentPurple,
    ListColorChoice.orange => context.l10n.accentOrange,
    ListColorChoice.red => context.l10n.listColorRed,
    ListColorChoice.teal => context.l10n.listColorTeal,
    ListColorChoice.amber => context.l10n.listColorAmber,
    ListColorChoice.pink => context.l10n.listColorPink,
    ListColorChoice.indigo => context.l10n.listColorIndigo,
  };
}

class _ColorChoice extends StatelessWidget {
  const _ColorChoice({
    required this.label,
    required this.color,
    required this.selected,
    required this.onTap,
    this.glyph,
    this.glyphColor,
    super.key,
  });

  final String label;
  final Color color;
  final bool selected;
  final VoidCallback onTap;
  final IconData? glyph;
  final Color? glyphColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final glyph = this.glyph;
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
              color: selected ? theme.colorScheme.primary : Colors.transparent,
              width: 3,
            ),
          ),
          child: glyph != null
              ? Icon(glyph, size: 20, color: glyphColor)
              : selected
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
