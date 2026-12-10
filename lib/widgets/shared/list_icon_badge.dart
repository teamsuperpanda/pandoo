import 'package:flutter/material.dart';
import 'package:pandoo/core/list_style.dart';

/// The round icon or emoji a list shows on its card and in its app bar.
///
/// Renders nothing when the list has no icon and no colour, so an unstyled list
/// looks exactly as it did before lists could be customised.
class ListIconBadge extends StatelessWidget {
  const ListIconBadge({
    this.icon,
    this.color,
    this.heroTag,
    this.size = 36,
    super.key,
  });

  final String? icon;
  final int? color;

  /// A stable tag derived from the list id. Null on screens with no matching
  /// hero, so a list opened from a link flies nothing.
  final Object? heroTag;

  final double size;

  @override
  Widget build(BuildContext context) {
    if (icon == null && color == null) return const SizedBox.shrink();

    final background = listBadgeColor(context, color);
    final foreground = listBadgeForeground(context, color);
    final glyph = icon;
    final data = listIconData(glyph);
    final Widget? child;
    if (glyph == null) {
      child = null;
    } else if (data != null) {
      child = Icon(data, color: foreground, size: size * 0.6);
    } else if (listEmojiChoices.contains(glyph)) {
      child = Text(
        glyph,
        style: TextStyle(color: foreground, fontSize: size * 0.5),
      );
    } else {
      child = Icon(Icons.label_outline, color: foreground, size: size * 0.6);
    }
    final badge = Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: background, shape: BoxShape.circle),
      child: child,
    );

    final tag = heroTag;
    final reduceMotion =
        MediaQuery.disableAnimationsOf(context) ||
        MediaQuery.reduceMotionOf(context);
    if (tag == null || reduceMotion) return badge;
    return Hero(
      tag: tag,
      transitionOnUserGestures: true,
      child: Material(type: MaterialType.transparency, child: badge),
    );
  }
}
