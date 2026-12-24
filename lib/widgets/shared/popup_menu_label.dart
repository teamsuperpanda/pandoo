import 'package:flutter/material.dart';
import 'package:pandoo/core/theme/app_spacing.dart';

/// Leading icon and label shared by every popup menu entry.
class PopupMenuLabel extends StatelessWidget {
  const PopupMenuLabel({
    required this.icon,
    required this.label,
    this.color,
    super.key,
  });

  final IconData icon;
  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: color),
        const SizedBox(width: AppSpacing.gapMd),
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: color == null ? null : TextStyle(color: color),
          ),
        ),
      ],
    );
  }
}
