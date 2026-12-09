import 'package:flutter/material.dart';

/// Flies [child] to a matching hero on the next route, unless [tag] is null or
/// the platform asks for reduced motion.
class HeroTitle extends StatelessWidget {
  const HeroTitle({required this.tag, required this.child, super.key});

  final Object? tag;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final heroTag = tag;
    if (heroTag == null || MediaQuery.disableAnimationsOf(context)) {
      return child;
    }
    return Hero(tag: heroTag, child: child);
  }
}
