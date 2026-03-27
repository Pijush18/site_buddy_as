import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';

/// Industrial-styled button widget for SiteBuddy application.
///
/// Provides consistent button styling across the application
/// with support for multiple variants and states.
class SiteBuddyButton extends StatelessWidget {
  /// Button variant type
  final SiteBuddyButtonVariant variant;

  /// Button size
  final SiteBuddyButtonSize size;

  /// Button content
  final Widget child;

  /// Callback when button is pressed
  final VoidCallback? onPressed;

  /// Whether button is in loading state
  final bool isLoading;

  /// Whether button should fill available width
  final bool isFullWidth;

  /// Custom icon (optional)
  final IconData? icon;

  /// Custom icon position
  final IconPosition iconPosition;

  /// Custom background color
  final Color? backgroundColor;

  /// Custom text color
  final Color? textColor;

  /// Border radius
  final double? borderRadius;

  const SiteBuddyButton({
    super.key,
    required this.child,
    this.variant = SiteBuddyButtonVariant.primary,
    this.size = SiteBuddyButtonSize.medium,
    this.onPressed,
    this.isLoading = false,
    this.isFullWidth = false,
    this.icon,
    this.iconPosition = IconPosition.left,
    this.backgroundColor,
    this.textColor,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: isFullWidth ? double.infinity : null,
      height: _getHeight(),
      child: _buildButton(),
    );
  }

  double _getHeight() {
    switch (size) {
      case SiteBuddyButtonSize.small:
        return AppSpacing.buttonHeightSm;
      case SiteBuddyButtonSize.medium:
        return AppSpacing.buttonHeightMd;
      case SiteBuddyButtonSize.large:
        return AppSpacing.buttonHeightLg;
    }
  }

  EdgeInsets _getPadding() {
    switch (size) {
      case SiteBuddyButtonSize.small:
        return const EdgeInsets.symmetric(horizontal: 16, vertical: 8);
      case SiteBuddyButtonSize.medium:
        return const EdgeInsets.symmetric(horizontal: 24, vertical: 12);
      case SiteBuddyButtonSize.large:
        return const EdgeInsets.symmetric(horizontal: 32, vertical: 16);
    }
  }

  Widget _buildButton() {
    final effectiveBorderRadius = borderRadius ?? AppSpacing.radiusMd;
    final isDisabled = onPressed == null || isLoading;

    Widget content = Row(
      mainAxisSize: isFullWidth ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isLoading) ...[
          SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(_getTextColor(isDisabled)),
            ),
          ),
          const SizedBox(width: 8),
        ] else if (icon != null && iconPosition == IconPosition.left) ...[
          Icon(icon, size: _getIconSize(), color: _getTextColor(isDisabled)),
          const SizedBox(width: 8),
        ],
        child,
        if (icon != null && iconPosition == IconPosition.right) ...[
          const SizedBox(width: 8),
          Icon(icon, size: _getIconSize(), color: _getTextColor(isDisabled)),
        ],
      ],
    );

    switch (variant) {
      case SiteBuddyButtonVariant.primary:
        return ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor ?? AppColors.safetyOrange,
            foregroundColor: textColor ?? AppColors.textOnPrimary,
            padding: _getPadding(),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(effectiveBorderRadius),
            ),
            elevation: 2,
          ),
          child: content,
        );
      case SiteBuddyButtonVariant.secondary:
        return ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor ?? AppColors.cyberBlue,
            foregroundColor: textColor ?? AppColors.textOnPrimary,
            padding: _getPadding(),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(effectiveBorderRadius),
            ),
            elevation: 2,
          ),
          child: content,
        );
      case SiteBuddyButtonVariant.outline:
        return OutlinedButton(
          onPressed: isLoading ? null : onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: textColor ?? AppColors.safetyOrange,
            padding: _getPadding(),
            side: BorderSide(
              color: isDisabled
                  ? AppColors.border.withValues(alpha: 0.5)
                  : backgroundColor ?? AppColors.safetyOrange,
              width: 1.5,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(effectiveBorderRadius),
            ),
          ),
          child: content,
        );
      case SiteBuddyButtonVariant.ghost:
        return TextButton(
          onPressed: isLoading ? null : onPressed,
          style: TextButton.styleFrom(
            foregroundColor: textColor ?? AppColors.safetyOrange,
            padding: _getPadding(),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(effectiveBorderRadius),
            ),
          ),
          child: content,
        );
      case SiteBuddyButtonVariant.danger:
        return ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor ?? AppColors.error,
            foregroundColor: textColor ?? Colors.white,
            padding: _getPadding(),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(effectiveBorderRadius),
            ),
            elevation: 2,
          ),
          child: content,
        );
    }
  }

  double _getIconSize() {
    switch (size) {
      case SiteBuddyButtonSize.small:
        return 16;
      case SiteBuddyButtonSize.medium:
        return 20;
      case SiteBuddyButtonSize.large:
        return 24;
    }
  }

  Color _getTextColor(bool isDisabled) {
    if (isDisabled) {
      return AppColors.textDisabled;
    }
    return textColor ?? _getDefaultTextColor();
  }

  Color _getDefaultTextColor() {
    switch (variant) {
      case SiteBuddyButtonVariant.primary:
      case SiteBuddyButtonVariant.secondary:
      case SiteBuddyButtonVariant.danger:
        return Colors.white;
      case SiteBuddyButtonVariant.outline:
      case SiteBuddyButtonVariant.ghost:
        return AppColors.safetyOrange;
    }
  }
}

/// Button variant types
enum SiteBuddyButtonVariant {
  primary,
  secondary,
  outline,
  ghost,
  danger,
}

/// Button size options
enum SiteBuddyButtonSize {
  small,
  medium,
  large,
}

/// Icon position relative to text
enum IconPosition {
  left,
  right,
}
