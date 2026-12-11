import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimensions.dart';

enum AppButtonVariant { filled, outlined, text }

/// One button for the whole app, with three visual variants.
/// - `onPressed: null` shows the disabled state.
/// - `isLoading: true` shows a spinner and ignores taps.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.filled,
    this.icon,
    this.isLoading = false,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final IconData? icon;
  final bool isLoading;

  /// When true the button fills the available width.
  final bool expand;

  @override
  Widget build(BuildContext context) {
    // While loading, a no-op callback keeps the button looking active (brand
    // colour) instead of turning grey, while still ignoring taps.
    final VoidCallback? effectiveOnPressed = isLoading ? () {} : onPressed;
    final Widget content = _buildContent();

    final Widget button = switch (variant) {
      AppButtonVariant.filled =>
          FilledButton(onPressed: effectiveOnPressed, child: content),
      AppButtonVariant.outlined =>
          OutlinedButton(onPressed: effectiveOnPressed, child: content),
      AppButtonVariant.text =>
          TextButton(onPressed: effectiveOnPressed, child: content),
    };

    return expand ? SizedBox(width: double.infinity, child: button) : button;
  }

  Widget _buildContent() {
    if (isLoading) {
      return SizedBox(
        height: 20,
        width: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: variant == AppButtonVariant.filled
              ? Colors.white
              : AppColors.primary,
        ),
      );
    }

    final text = Text(label, maxLines: 1, overflow: TextOverflow.ellipsis);
    if (icon == null) return text;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18),
        const SizedBox(width: AppSpacing.sm),
        Flexible(child: text),
      ],
    );
  }
}