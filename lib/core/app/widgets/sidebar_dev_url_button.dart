import 'package:bookie_buddy_web/core/common/widgets/dev_base_url_switcher.dart';
import 'package:bookie_buddy_web/core/config/environment_manager.dart';
import 'package:bookie_buddy_web/core/constants/endpoints/baseurl.dart';
import 'package:bookie_buddy_web/core/di/app_dependencies.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Dev-only sidebar action that opens the base URL switcher. Icon-only when
/// collapsed; icon + label + current environment when [expanded]. Renders
/// nothing in production builds.
class SidebarDevUrlButton extends StatelessWidget {
  final bool expanded;

  const SidebarDevUrlButton({super.key, required this.expanded});

  @override
  Widget build(BuildContext context) {
    if (kIsProduction) return const SizedBox.shrink();

    final current = getIt<EnvironmentManager>().current;
    final envName =
        AppBaseUrlType.fromBaseUrl(current)?.name.toUpperCase() ?? current;

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      child: Tooltip(
        message: 'Change URL ($current)',
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () => DevBaseUrlSwitcher.showSwitchDialog(context),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: 10,
              vertical: expanded ? 10 : 12,
            ),
            decoration: BoxDecoration(
              color: AppColors.purpleLightShade,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.purpleLight),
            ),
            child: expanded
                ? Row(
                    children: [
                      Icon(
                        Icons.developer_mode,
                        size: 20,
                        color: AppColors.purpleSoft,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          'Change URL',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.purple600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        envName,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.purpleSoft,
                        ),
                      ),
                    ],
                  )
                : Center(
                    child: Icon(
                      Icons.developer_mode,
                      size: 22,
                      color: AppColors.purpleSoft,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
