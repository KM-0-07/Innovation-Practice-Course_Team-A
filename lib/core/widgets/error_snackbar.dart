import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// ProviderListenable moved out of the main export in Riverpod 3.3.
import 'package:flutter_riverpod/misc.dart';

import '../error/app_exception.dart';

/// Shows [error] as a floating SnackBar with a user-facing message.
void showErrorSnackBar(BuildContext context, Object error) {
  final message = switch (error) {
    AppException(:final message) => message,
    _ => 'エラーが発生しました。再度お試しください。',
  };
  final colorScheme = Theme.of(context).colorScheme;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message, style: TextStyle(color: colorScheme.onErrorContainer)),
        backgroundColor: colorScheme.errorContainer,
        behavior: SnackBarBehavior.floating,
        showCloseIcon: true,
        closeIconColor: colorScheme.onErrorContainer,
      ),
    );
}

extension AsyncErrorListener on WidgetRef {
  /// Surfaces every new error state of an [AsyncValue] provider as a SnackBar.
  /// Call from a widget's `build`.
  void listenAsyncErrors<T>(
    BuildContext context,
    ProviderListenable<AsyncValue<T>> provider,
  ) {
    listen(provider, (previous, next) {
      if (next.hasError && !next.isLoading) {
        showErrorSnackBar(context, next.error!);
      }
    });
  }
}
