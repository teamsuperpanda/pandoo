import 'package:flutter/material.dart';

/// List appearance helpers: the colour palette, a readable foreground for a
/// colour and the card fill.

/// One colour offered for a list card: its stored key and seed colour.
enum ListColorChoice {
  green('green', Color(0xFF4CAF50)),
  blue('blue', Color(0xFF2196F3)),
  purple('purple', Color(0xFF9C27B0)),
  orange('orange', Color(0xFFE65100)),
  red('red', Color(0xFFE53935)),
  teal('teal', Color(0xFF00897B)),
  amber('amber', Color(0xFFFFB300)),
  pink('pink', Color(0xFFEC407A)),
  indigo('indigo', Color(0xFF3949AB));

  const ListColorChoice(this.key, this.seed);

  final String key;
  final Color seed;
}

/// The colours offered for a list, in display order.
List<ListColorChoice> get listColorChoices => ListColorChoice.values;

/// The stored colour as one of the list colour choices, or null when it is
/// unset or custom.
ListColorChoice? listColorChoiceFor(int? color) {
  if (color == null) return null;
  for (final choice in ListColorChoice.values) {
    if (choice.seed.toARGB32() == color) return choice;
  }
  return null;
}

/// The foreground that stays readable on any list colour in both themes. Without
/// a chosen colour the theme's own `onPrimary` pairing is kept.
Color listBadgeForeground(BuildContext context, int? color) {
  if (color == null) return Theme.of(context).colorScheme.onPrimary;
  final luminance = Color(color).computeLuminance();
  final onBlack = (luminance + 0.05) / 0.05;
  final onWhite = 1.05 / (luminance + 0.05);
  return onBlack >= onWhite ? Colors.black : Colors.white;
}

/// The card background for a list: its chosen colour as a solid fill, or the
/// unmodified theme card surface when it has no colour.
Color listCardColor(BuildContext context, int? color) {
  if (color != null) return Color(color);
  final theme = Theme.of(context);
  return theme.cardTheme.color ?? theme.colorScheme.surfaceContainerLow;
}
