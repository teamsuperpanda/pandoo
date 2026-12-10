import 'package:flutter/material.dart';
import 'package:pandoo/core/theme/app_accent.dart';

/// Material icons a list can carry, keyed by the stable string a list stores in
/// its icon field. The keys never change, so a renamed glyph or a reordered
/// picker keeps every saved list on its own icon.
const Map<String, IconData> listIconChoices = {
  'list': Icons.format_list_bulleted,
  'check': Icons.check_circle_outline,
  'star': Icons.star_outline,
  'home': Icons.home_outlined,
  'work': Icons.work_outline,
  'shopping': Icons.shopping_cart_outlined,
  'book': Icons.menu_book_outlined,
  'fitness': Icons.fitness_center,
  'travel': Icons.flight_takeoff,
  'music': Icons.music_note,
  'code': Icons.code,
  'heart': Icons.favorite_outline,
};

/// Emoji a list can carry. Stored as the character itself, so any emoji a user
/// pastes later still renders without a new key.
const List<String> listEmojiChoices = [
  '🍎',
  '🛒',
  '🏠',
  '💼',
  '📚',
  '🎵',
  '✈️',
  '💪',
];

/// The icon for a stored [icon] string, or null when it is an emoji or unset.
IconData? listIconData(String? icon) =>
    icon == null ? null : listIconChoices[icon];

/// The colours offered for a list, reusing the app accent seeds.
List<AppAccent> get listColorChoices => AppAccent.values;

/// The stored colour as one of the app accents, or null when it is unset or
/// custom.
AppAccent? listAccentFor(int? color) {
  if (color == null) return null;
  for (final accent in AppAccent.values) {
    if (accent.seed.toARGB32() == color) return accent;
  }
  return null;
}

/// The badge background for a list: its own colour, else the theme primary.
Color listBadgeColor(BuildContext context, int? color) =>
    color == null ? Theme.of(context).colorScheme.primary : Color(color);

/// The foreground that stays readable on any list colour in both themes. Without
/// a chosen colour the theme's own `onPrimary` pairing is kept.
Color listBadgeForeground(BuildContext context, int? color) {
  if (color == null) return Theme.of(context).colorScheme.onPrimary;
  final luminance = Color(color).computeLuminance();
  final onBlack = (luminance + 0.05) / 0.05;
  final onWhite = 1.05 / (luminance + 0.05);
  return onBlack >= onWhite ? Colors.black : Colors.white;
}
