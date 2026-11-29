import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ronditrack_mobile/core/network/failure.dart';

/// One presentation for API failures. Raw server details and stack traces are
/// never rendered; only the safe Failure message and its reference are shown.
class FailureNotice extends StatefulWidget {
  const new({
    required this.error,
    this.onRetry,
    this.compact = false,
    super.key,
  });

  final Object error;
  final VoidCallback? onRetry;
  final bool compact;

  @override
  State<FailureNotice> createState() => _FailureNoticeState();
}

class _FailureNoticeState extends State<FailureNotice> {
  bool _dismissed = false;

  @override
  Widget build(BuildContext context) {
    if (_dismissed) return const SizedBox.shrink();

    final failure = widget.error is Failure
        ? widget.error as Failure
        : const ServerFailure();
    final correlationId = failure is ServerFailure
        ? failure.correlationId
        : null;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                tooltip: 'Dismiss message',
                onPressed: () => setState(() => _dismissed = true),
                icon: const Icon(Icons.close),
              ),
            ),
            Text(
              failure.message,
              textAlign: TextAlign.center,
              style: widget.compact
                  ? Theme.of(context).textTheme.bodyMedium
                  : null,
            ),
            if (correlationId != null && correlationId.isNotEmpty) ...[
              const SizedBox(height: 8),
              TextButton.icon(
                onPressed: () =>
                    Clipboard.setData(ClipboardData(text: correlationId)),
                icon: const Icon(Icons.copy, size: 16),
                label: const Text('Copy reference'),
              ),
            ],
            if (failure is NoAnswerFailure && widget.onRetry != null) ...[
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: widget.onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Try again'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
