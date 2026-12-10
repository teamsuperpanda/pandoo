import 'package:flutter/material.dart';
import 'package:pandoo/core/layout/app_layout.dart';

/// Centres content and caps its width, so a wide screen does not stretch one
/// column edge to edge.
class ContentWidth extends StatelessWidget {
  const ContentWidth({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: maxContentWidth),
        child: child,
      ),
    );
  }
}
