import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

enum BadgeType { transit, process, delivered, live }

class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.label, required this.type});

  final String label;
  final BadgeType type;

  @override
  Widget build(BuildContext context) {
    final (Color fg, Color bg) = switch (type) {
      BadgeType.transit => (AppColors.primary, AppColors.primarySoft),
      BadgeType.process => (AppColors.dark, AppColors.field),
      BadgeType.delivered => (AppColors.success, const Color(0xFFDCFCE7)),
      BadgeType.live => (AppColors.primary, AppColors.surface),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
        border: type == BadgeType.live
            ? Border.all(color: AppColors.primarySoft)
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 5,
            height: 5,
            decoration: BoxDecoration(color: fg, shape: BoxShape.circle),
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              color: fg,
              fontSize: 10,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}