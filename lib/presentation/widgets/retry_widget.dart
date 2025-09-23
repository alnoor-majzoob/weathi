import 'package:flutter/material.dart';
import 'package:weathi/presentation/util/build_ext.dart';

class RetryWidget extends StatelessWidget {
  final String explain;
  final VoidCallback onRetry;

  const RetryWidget({
    super.key,
    required this.explain,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            Text(
              explain,
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.error,
              ),
            ),
            const SizedBox(
              height: 12,
            ),
            TextButton(
              onPressed: onRetry,
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
