import 'package:material_ui/material_ui.dart';


/// this widget is displayed in case of
/// any error
/// in detail page
class PaginationTailPage extends StatelessWidget {

  /// constructor for the detail page - tail widget
  const PaginationTailPage({super.key,
    required this.isLoadingMore,
    required this.hasError,
    required this.errorMessage,
    required this.onRetry,
  });


  /// if loading more is available - bool tag
  final bool isLoadingMore;

  /// if it has any error
  final bool hasError;

  /// in case of error - specify the error
  /// message
  final String? errorMessage;

  /// action to be performed on press of retry
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: hasError
              ? Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const Icon(Icons.wifi_off, size: 42),
              const SizedBox(height: 12),
              Text(
                errorMessage ?? 'Failed to load more articles.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            ],
          )
              : const Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              CircularProgressIndicator(),
              SizedBox(height: 14),
              Text('Loading more articles...'),
            ],
          ),
        ),
      ),
    );
  }
}