import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/utils/extensions/number_extensions.dart';
import 'package:bookie_buddy_web/utils/extensions/widget_extensions.dart';
import 'package:material_ui/material_ui.dart';

class DateFilterButton extends StatelessWidget {
  final VoidCallback onTap;
  final bool hasActiveFilter;
  final bool showLabel;

  const DateFilterButton({
    required this.onTap,
    super.key,
    this.hasActiveFilter = false,
    this.showLabel = true,
  });

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: AppColors.purpleLightShade,
      borderRadius: BorderRadius.circular(5),
    ),
    padding: (12, 12).paddingHW,
    child: Row(
      children: [
        Icon(
          Icons.tune,
          size: 18,
          color: hasActiveFilter ? AppColors.purple : AppColors.black,
        ),
        if (showLabel) ...[
          6.width,
          Text(
            'Filter',
            style: TextStyle(
              fontSize: 16,
              color: hasActiveFilter ? AppColors.purple : AppColors.black,
            ),
          ),
        ],
      ],
    ),
  ).onTap(onTap);
}
