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
  /// Rebuild the title with the destination metrics and blend the source and
  /// destination colours, so it contrasts with the page for most of the flight
  /// and with the app bar as it lands.
  Widget _buildShuttle(
    BuildContext flightContext,
    Animation<double> animation,
    HeroFlightDirection flightDirection,
    BuildContext fromHeroContext,
    BuildContext toHeroContext,
  ) {
    final base = DefaultTextStyle.of(toHeroContext).style;
    final metrics = style == null ? base : base.merge(style);
    final fromColour = _resolvedColour(fromHeroContext);
    final toColour = _resolvedColour(toHeroContext);
    return Material(
      type: MaterialType.transparency,
      child: AnimatedBuilder(
        animation: animation,
        builder: (context, _) {
          // A pop's route animation runs from 1 to 0, while its rect tween runs
          // from the app bar to the card, so invert it to match the flight.
          final progress = flightDirection == HeroFlightDirection.pop
              ? 1 - animation.value
              : animation.value;
          return Text(
            text,
            style: metrics.copyWith(
              color: Color.lerp(fromColour, toColour, progress),
            ),
          );
        },
      ),
    );
  }

  /// The colour the title renders with at one endpoint of the flight: its own
  /// style colour, else the inherited one, else the theme's onSurface.
  static Color _resolvedColour(BuildContext heroContext) {
    final hero = heroContext.widget;
    final child = hero is Hero ? hero.child : null;
    final base = DefaultTextStyle.of(heroContext).style;
    final colour = child is Text ? base.merge(child.style).color : base.color;
    return colour ?? Theme.of(heroContext).colorScheme.onSurface;
  }
}
