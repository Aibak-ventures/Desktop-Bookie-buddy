import 'dart:developer';

import 'package:bookie_buddy_web/core/config/environment_manager.dart';
import 'package:bookie_buddy_web/core/constants/endpoints/baseurl.dart';
import 'package:bookie_buddy_web/core/di/app_dependencies.dart';
import 'package:bookie_buddy_web/features/auth/presentation/bloc/user_cubit/user_cubit.dart';
import 'package:bookie_buddy_web/utils/extensions/context_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Dev-only button that lets you switch the API base URL at runtime.
/// Renders nothing in production builds.
class DevBaseUrlSwitcher extends StatelessWidget {
  const DevBaseUrlSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    if (kIsProduction) return const SizedBox.shrink();

    return IconButton(
      tooltip: 'Change URL (${getIt<EnvironmentManager>().current})',
      onPressed: () => showSwitchDialog(context),
      icon: const Icon(Icons.developer_mode),
    );
  }

  /// Opens the URL picker; reused by the shell sidebar's dev button.
  static Future<void> showSwitchDialog(BuildContext context) async {
    final currentType = AppBaseUrlType.fromBaseUrl(
      getIt<EnvironmentManager>().current,
    );
    var newType = currentType ?? AppBaseUrlType.dev;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Change URL'),
        content: StatefulBuilder(
          builder: (context, setState) => RadioGroup<AppBaseUrlType>(
            groupValue: newType,
            onChanged: (value) {
              if (value != null) setState(() => newType = value);
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final type in AppBaseUrlType.values)
                  RadioListTile<AppBaseUrlType>(
                    value: type,
                    contentPadding: EdgeInsets.zero,
                    title: Text(type.name.toUpperCase()),
                    subtitle: Text(type.baseUrl),
                  ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Change'),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;
    if (currentType == newType) {
      context.showSnackBar('No changes to URL');
      return;
    }
    try {
      // Best effort: the logout call goes to the old server.
      await context.read<UserCubit>().logOut();
      await getIt<EnvironmentManager>().switchTo(newType);
    } catch (e, stack) {
      log('Error switching URL: $e', stackTrace: stack);
      if (context.mounted) {
        context.showSnackBar('Error switching URL', isError: true);
      }
    }
  }
}
