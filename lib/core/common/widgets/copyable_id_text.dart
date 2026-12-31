import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/utils/extensions/context_extensions.dart';
import 'package:material_ui/material_ui.dart';

/// The `#id` headline of a details drawer. Click it to copy the id, without
/// the `#`. An empty id shows `N/A` with nothing to copy.
class CopyableIdText extends StatelessWidget {
  const CopyableIdText({
    required this.id,
    this.copiedMessage = 'ID copied',
    super.key,
  });

  final String id;

  /// Snackbar shown once the id is on the clipboard.
  final String copiedMessage;

  static const _style = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: Colors.black87,
  );

  @override
  Widget build(BuildContext context) {
    if (id.isEmpty) return const Text('N/A', style: _style);
    // The drawer's white background would hide the ink without this Material.
    return Material(
      type: MaterialType.transparency,
      child: Tooltip(
        message: 'Copy',
        child: InkWell(
          onTap: () =>
              context.copyToClipboard(id, successMessage: copiedMessage),
          borderRadius: BorderRadius.circular(4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 8,
            children: [
              Flexible(child: Text('#$id', style: _style)),
              const Icon(Icons.copy_rounded, size: 16, color: AppColors.purple),
            ],
          ),
        ),
      ),
    );
  }
}
