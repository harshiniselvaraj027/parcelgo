import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

enum AppButtonStyle { primary, dark, outlined }

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.style = AppButtonStyle.primary,
    this.isLoading = false,
    this.leading,
    this.trailing,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonStyle style;
  final bool isLoading;
  final Widget? leading;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final disabled = onPressed == null && !isLoading;

    final bg = switch (style) {
      AppButtonStyle.primary => AppColors.primary,
      AppButtonStyle.dark => AppColors.dark,
      AppButtonStyle.outlined => AppColors.surface,
    };
    final fg = style == AppButtonStyle.outlined
        ? AppColors.textPrimary
        : Colors.white;

    return SizedBox(
      height: 54,
      width: double.infinity,
      child: Material(
        color: disabled ? AppColors.field : bg,
        shape: StadiumBorder(
          side: style == AppButtonStyle.outlined
              ? const BorderSide(color: AppColors.border)
              : BorderSide.none,
        ),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: (isLoading || onPressed == null) ? null : onPressed,
          child: Center(
            child: isLoading
                ? SizedBox(
                    height: 22,
                    width: 22,
                    child: CircularProgressIndicator(strokeWidth: 2.5, color: fg),
                  )
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (leading != null) ...[leading!, const SizedBox(width: 8)],
                      Text(
                        label,
                        style: TextStyle(
                          color: disabled ? AppColors.textSecondary : fg,
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                      if (trailing != null) ...[const SizedBox(width: 8), trailing!],
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}