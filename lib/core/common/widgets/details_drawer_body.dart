import 'package:bookie_buddy_web/core/common/widgets/custom_error_text_widget.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:material_ui/material_ui.dart';

/// What every details drawer shows inside its shell: a load error, a loader,
/// or the [details], which can't be used while [isBusy].
class DetailsDrawerBody extends StatelessWidget {
  final String? loadError;
  final VoidCallback onRetry;
  final bool isBusy;

  /// `null` until loaded.
  final Widget? details;

  const DetailsDrawerBody({
    super.key,
    required this.loadError,
    required this.onRetry,
    required this.isBusy,
    required this.details,
  });

  @override
  Widget build(BuildContext context) {
    final loadError = this.loadError;
    if (loadError != null) {
      return Padding(
        padding: const EdgeInsets.all(20),
        child: CustomErrorWidget(errorText: loadError, onRetry: onRetry),
      );
    }
    final details = this.details;
    if (details == null) {
      return const Center(child: SpinKitFadingCircle(color: AppColors.purple));
    }
    return Stack(
      fit: StackFit.expand,
      children: [
        // One action at a time.
        AbsorbPointer(absorbing: isBusy, child: details),
        if (isBusy)
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: LinearProgressIndicator(color: AppColors.purple),
          ),
      ],
    );
  }
}
