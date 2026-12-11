import 'package:flutter/material.dart';

import '../api/api_exception.dart';
import '../api/api_error_message.dart';

class AsyncState extends StatelessWidget {
  const AsyncState({
    super.key,
    required this.loading,
    required this.error,
    required this.isEmpty,
    required this.onRetry,
    required this.child,
    this.emptyMessage = 'Nothing to discover yet.',
  });

  final bool loading;
  final ApiException? error;
  final bool isEmpty;
  final VoidCallback onRetry;
  final Widget child;
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Center(child: CircularProgressIndicator());
    }

    final failure = error;

    if (failure != null) {
      return _message(
        Icons.cloud_off_outlined,
        apiErrorMessage(failure),
        retry: true,
      );
    }

    if (isEmpty) {
      return _message(Icons.explore_outlined, emptyMessage);
    }

    return child;
  }

  Widget _message(IconData icon, String message, {bool retry = false}) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48),
            const SizedBox(height: 16),
            Text(message, textAlign: TextAlign.center),
            if (retry) ...[
              const SizedBox(height: 20),
              FilledButton(onPressed: onRetry, child: const Text('Try again')),
            ],
          ],
        ),
      ),
    );
  }
}
