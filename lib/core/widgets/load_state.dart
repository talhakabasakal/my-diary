import 'package:material_ui/material_ui.dart';

import '../localization.dart';

class LoadState extends StatelessWidget {
  const LoadState({
    super.key,
    required this.isLoading,
    required this.hasError,
    required this.onRetry,
    required this.builder,
  });

  final bool isLoading;
  final bool hasError;
  final VoidCallback onRetry;
  final WidgetBuilder builder;

  @override
  Widget build(BuildContext context) {
    if (isLoading) return const Center(child: CircularProgressIndicator());
    if (!hasError) return builder(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          children: [
            Text(context.l10n.genericError, textAlign: TextAlign.center),
            FilledButton(
              onPressed: onRetry,
              child: Text(context.l10n.retryBtn),
            ),
          ],
        ),
      ),
    );
  }
}
