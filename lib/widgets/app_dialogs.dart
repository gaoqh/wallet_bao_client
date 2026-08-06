import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../theme/app_theme.dart';

Future<T?> showAppDialog<T>({
  required BuildContext context,
  required String title,
  Widget? content,
  String? confirmText,
  String? cancelText,
  T? confirmValue,
  T? cancelValue,
}) {
  final l10n = AppLocalizations.of(context);
  return showDialog<T>(
    context: context,
    builder: (context) => AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      backgroundColor: Colors.white,
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: AppTheme.textPrimary,
        ),
      ),
      content: content,
      actions: [
        if (cancelText != null)
          TextButton(
            onPressed: () {
              Navigator.pop(context, cancelValue);
            },
            child: Text(
              cancelText,
              style: const TextStyle(color: AppTheme.hintColor),
            ),
          ),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context, confirmValue);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.primaryColor,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(confirmText ?? l10n.confirm),
        ),
      ],
    ),
  );
}

void showAppSnackBar(
  BuildContext context,
  String message, {
  bool isError = false,
}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Row(
        children: [
          Icon(
            isError ? Icons.error_outline : Icons.check_circle_outline,
            color: Colors.white,
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(message)),
        ],
      ),
      backgroundColor: isError ? Colors.red.shade700 : AppTheme.primaryColor,
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 2),
    ),
  );
}

Future<bool?> showConfirmDialog({
  required BuildContext context,
  required String title,
  required String message,
  String? confirmLabel,
}) {
  final l10n = AppLocalizations.of(context);
  return showAppDialog<bool>(
    context: context,
    title: title,
    content: Text(
      message,
      style: const TextStyle(
        fontSize: 14,
        color: AppTheme.textSecondary,
      ),
    ),
    confirmText: confirmLabel ?? l10n.confirm,
    cancelText: l10n.cancel,
    confirmValue: true,
    cancelValue: false,
  );
}

Future<void> showResultDialog({
  required BuildContext context,
  required String title,
  String? message,
  bool isSuccess = true,
  String? buttonText,
  VoidCallback? onButtonPressed,
}) {
  final l10n = AppLocalizations.of(context);
  return showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      backgroundColor: Colors.white,
      icon: Icon(
        isSuccess ? Icons.check_circle : Icons.error_outline,
        color: isSuccess ? Colors.green : Colors.red,
        size: 48,
      ),
      title: Text(title, textAlign: TextAlign.center),
      content: message != null
          ? Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            )
          : null,
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              onButtonPressed?.call();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(buttonText ?? l10n.done),
          ),
        ),
      ],
    ),
  );
}

void showLoadingDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) => const Center(
      child: CircularProgressIndicator(color: AppTheme.primaryColor),
    ),
  );
}