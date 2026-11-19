import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

enum CustomFilterChipSize {
  small(EdgeInsets.symmetric(horizontal: 10, vertical: 6)),
  medium(EdgeInsets.symmetric(horizontal: 12, vertical: 8)),
  large(EdgeInsets.symmetric(horizontal: 14, vertical: 7));

  const CustomFilterChipSize(this.padding);

  final EdgeInsets padding;

  double get fontSize => switch (this) {
    small => 11,
    medium => 12,
    large => 13,
  };
}

class CustomFilterChip extends StatelessWidget {
  const CustomFilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.size = CustomFilterChipSize.medium,
    super.key,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final CustomFilterChipSize size;

  @override
  Widget build(BuildContext context) => MouseRegion(
    cursor: SystemMouseCursors.click,
    child: GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: size.padding,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.purple : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.purple : AppColors.grey300,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: size.fontSize,
            fontWeight: FontWeight.w500,
            color: isSelected ? Colors.white : AppColors.grey600,
          ),
        ),
      ),
    ),
  );
}
