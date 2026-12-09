import 'package:flutter/material.dart';

/// Flies [text] to a matching hero on the next route, unless [tag] is null or
/// the platform asks for reduced motion. iOS exposes reduce motion separately
/// from disabled animations, so both flags are checked.
class HeroTitle extends StatelessWidget {
  const HeroTitle({
    required this.tag,
    required this.text,
    this.style,
    super.key,
  });

  final Object? tag;
  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final title = Text(text, style: style);
    final heroTag = tag;
    final reduceMotion =
        MediaQuery.disableAnimationsOf(context) ||
        MediaQuery.reduceMotionOf(context);
    if (heroTag == null || reduceMotion) {
      return title;
    }
    return Hero(
      tag: heroTag,
      transitionOnUserGestures: true,
      flightShuttleBuilder: _buildShuttle,
      child: title,
    );
  }

  /// The default shuttle reuses the destination child, which carries the app
  /// bar foreground and lands in the overlay without the route's text style.
  /// Rebuild the title with the destination metrics but the page-relative
  /// onSurface colour, so it stays readable over both surfaces in either theme.
  Widget _buildShuttle(
    BuildContext flightContext,
    Animation<double> animation,
    HeroFlightDirection flightDirection,
    BuildContext fromHeroContext,
    BuildContext toHeroContext,
  ) {
    final base = DefaultTextStyle.of(toHeroContext).style;
    final shuttleStyle = (style == null ? base : base.merge(style)).copyWith(
      color: Theme.of(flightContext).colorScheme.onSurface,
    );
    return Material(
      type: MaterialType.transparency,
      child: Text(text, style: shuttleStyle),
    );
  }
}
