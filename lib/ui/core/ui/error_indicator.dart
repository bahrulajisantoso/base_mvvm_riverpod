import 'package:base_mvvm_riverpod/ui/core/themes/dimens.dart';
import 'package:flutter/material.dart';

/// Reusable error view with a retry action.
class ErrorIndicator extends StatelessWidget {
  const ErrorIndicator({
    required this.title,
    required this.label,
    required this.onPressed,
    super.key,
  });

  final String title;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsetsDirectional.all(Dimens.paddingLarge),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline,
              size: 48,
              color: theme.colorScheme.error,
            ),
            const SizedBox(height: Dimens.paddingMedium),
            Text(
              title,
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: Dimens.paddingMedium),
            FilledButton.tonal(
              onPressed: onPressed,
              child: Text(label),
            ),
          ],
        ),
      ),
    );
  }
}
