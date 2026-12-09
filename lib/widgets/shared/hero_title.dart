import 'package:flutter/material.dart';

/// Flies [child] to a matching hero on the next route, unless [tag] is null or
/// the platform asks for reduced motion. iOS exposes reduce motion separately
/// from disabled animations, so both flags are checked.
class HeroTitle extends StatelessWidget {
  const HeroTitle({required this.tag, required this.child, super.key});

  final Object? tag;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final heroTag = tag;
    final reduceMotion =
        MediaQuery.disableAnimationsOf(context) ||
        MediaQuery.reduceMotionOf(context);
    if (heroTag == null || reduceMotion) {
      return child;
    }
    return Hero(tag: heroTag, transitionOnUserGestures: true, child: child);
  }
}
