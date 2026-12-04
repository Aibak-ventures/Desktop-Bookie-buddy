import 'package:bookie_buddy_shared/core/core/constants/enums/account_type_enum.dart';
import 'package:bookie_buddy_shared/core/features/accounts/domain/entities/account_entity/account_entity.dart';
import 'package:bookie_buddy_web/core/common/widgets/custom_drop_down_field.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/accounts/presentation/common/bloc/accounts_cubit/accounts_cubit.dart';
import 'package:bookie_buddy_web/utils/extensions/context_extensions.dart';
import 'package:bookie_buddy_web/utils/extensions/list_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

// ---------------------------------------------------------------------------
// Theme class
// ---------------------------------------------------------------------------

/// Controls the visual appearance of [AccountSelectionField].
///
/// Use the predefined themes or construct a custom one:
/// ```dart
/// // Predefined
/// AccountSelectionField(fieldTheme: AccountSelectionFieldTheme.standard)
/// AccountSelectionField(fieldTheme: AccountSelectionFieldTheme.compact)
///
/// // Custom
/// AccountSelectionField(
///   fieldTheme: AccountSelectionFieldTheme(
///     layout: AccountSelectionLayout.compact,
///     height: 48,
///     borderColor: Colors.blue,
///   ),
/// )
/// ```
class AccountSelectionFieldTheme {
  const AccountSelectionFieldTheme({
    this.layout = AccountSelectionLayout.standard,
    this.height,
    this.borderColor,
    this.borderRadius,
    this.backgroundColor = Colors.white,
    this.iconSize,
    this.textStyle,
    this.hintStyle,
    this.iconColor,
  });

  /// Compact inline field (h:42, grey border) matching ClientSearchNameField.
  static const compact = AccountSelectionFieldTheme(
    layout: AccountSelectionLayout.compact,
    height: 42,
    borderRadius: 8,
  );

  /// [compact] at the height of the order forms' text fields (48 overall,
  /// with the field's 4px top and bottom padding).
  static const order = AccountSelectionFieldTheme(
    layout: AccountSelectionLayout.compact,
    height: 42,
    borderRadius: 8,
  );

  /// Default labelled dropdown matching other form fields.
  static const standard = AccountSelectionFieldTheme(
    layout: AccountSelectionLayout.standard,
  );

  final AccountSelectionLayout layout;

  /// Field height. Defaults: compact→42, standard→uses CustomDropDownField default.
  final double? height;

  /// Border colour. Defaults: compact→grey.300, standard→theme border.
  final Color? borderColor;

  /// Border radius. Defaults: compact→8, standard→theme radius.
  final double? borderRadius;

  final Color backgroundColor;

  /// Icon size. Defaults: compact→16, standard→24.
  final double? iconSize;

  /// Text style for the selected value / hint (compact layout only).
  final TextStyle? textStyle;
  final TextStyle? hintStyle;

  /// Icon colour. Defaults: compact→grey.600 / grey.400, standard→AppColors.purple.
  final Color? iconColor;
}

enum AccountSelectionLayout { standard, compact }

// ---------------------------------------------------------------------------
// Widget
// ---------------------------------------------------------------------------

/// A reusable account selector backed by [AccountsCubit].
///
/// Calls [AccountsCubit.loadAccounts] on first build (cached after first load).
/// Shows a retry button on error. Renders a [CustomDropDownField] when loaded.
///
/// Usage:
/// ```dart
/// AccountSelectionField(
///   selectedAccount: _selectedAccount,
///   onChanged: (account) => setState(() => _selectedAccount = account),
///   fieldTheme: AccountSelectionFieldTheme.compact,
/// )
/// ```
class AccountSelectionField extends StatefulWidget {
  const AccountSelectionField({
    super.key,
    required this.selectedAccount,
    required this.onChanged,
    this.initialAccountId,
    this.initialAutoSelect = true,
    this.fallbackToDefaultAccount = true,
    this.onDefaultSelected,
    this.width,
    this.label,
    this.filterType = AccountFilterType.all,
    this.fieldTheme = AccountSelectionFieldTheme.compact,
    this.focusNode,
    this.nextFocusNode,
  });

  /// The compact field's focus: Tab reaches it, Enter or Space opens the
  /// list, ↑ ↓ and Enter choose. Without one the field has its own.
  final FocusNode? focusNode;

  /// Focused after an account is picked; without one, the next field in
  /// Tab order.
  final FocusNode? nextFocusNode;

  /// Currently selected account (controlled externally).
  final AccountEntity? selectedAccount;

  /// Called when the user picks a different account.
  final ValueChanged<AccountEntity?> onChanged;

  /// If set and [selectedAccount] is null, auto-selects the account
  /// matching this ID once the list loads (useful for edit screens).
  final int? initialAccountId;

  final bool initialAutoSelect;

  /// When false and [initialAccountId] is not among the listed accounts,
  /// nothing is auto-selected so the user has to pick one.
  final bool fallbackToDefaultAccount;

  /// Receives the account auto-selected as the list loads (the default, or
  /// [initialAccountId]'s), so a form can treat it as its starting value
  /// rather than an edit. Without one, [onChanged] receives it.
  final ValueChanged<AccountEntity>? onDefaultSelected;

  final double? width;

  final String? label;

  final AccountFilterType filterType;

  final AccountSelectionFieldTheme fieldTheme;

  @override
  State<AccountSelectionField> createState() => _AccountSelectionFieldState();
}

class _AccountSelectionFieldState extends State<AccountSelectionField> {
  bool _didAutoSelect = false;

  @override
  void initState() {
    super.initState();
    context.read<AccountsCubit>().loadAccounts();
  }

  AccountEntity? getDefaultAccount(List<AccountEntity> accounts) =>
      accounts.firstWhereOrNull((a) => a.isDefault);

  void _tryAutoSelect(List<AccountEntity> accounts) {
    if (_didAutoSelect ||
        widget.selectedAccount != null ||
        widget.initialAutoSelect == false) {
      return;
    }
    _didAutoSelect = true;
    final match = widget.initialAccountId != null
        ? accounts.firstWhereOrNull((a) => a.id == widget.initialAccountId) ??
              (widget.fallbackToDefaultAccount
                  ? getDefaultAccount(accounts)
                  : null)
        : getDefaultAccount(accounts);
    if (match == null) return;
    debugPrint(
      'AccountSelectionField: Auto-selecting account \'${match.accountName}\' (ID: ${match.id})',
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final onDefault = widget.onDefaultSelected;
      onDefault != null ? onDefault(match) : widget.onChanged(match);
    });
  }

  void _onRetry(BuildContext context) {
    if (!context.mounted) return;
    context.read<AccountsCubit>().loadAccounts(forceRefresh: true);
  }

  bool get _isCompact =>
      widget.fieldTheme.layout == AccountSelectionLayout.compact;

  @override
  Widget build(BuildContext context) {
    final width = widget.width ?? context.screenWidth - 32;
    final label = widget.label ?? 'Payment Option';

    return BlocBuilder<AccountsCubit, AccountsState>(
      builder: (context, state) => state.when(
        initial: () => _RetryField(
          width: width,
          isError: false,
          hintText: 'Retry to load accounts',
          onRetry: () => _onRetry(context),
          theme: widget.fieldTheme,
          label: label,
        ),

        loading: () => _isCompact
            ? _CompactAccountField(
                selectedAccount: null,
                accounts: const [],
                onChanged: (_) {},
                label: label,
                isLoading: true,
                theme: widget.fieldTheme,
                focusNode: widget.focusNode,
              )
            : CustomDropDownField<String>(
                hintText: 'Loading accounts...',
                width: width,
                prefixIcon: const Icon(Icons.account_balance_wallet_outlined),
                onChanged: (_) {},
                items: const [],
                itemLabelBuilder: null,
              ),

        error: (message) => _RetryField(
          width: width,
          isError: true,
          hintText: 'Failed to load accounts',
          onRetry: () => _onRetry(context),
          theme: widget.fieldTheme,
          label: label,
        ),

        loaded: (accounts) {
          final filteredAccounts = widget.filterType == AccountFilterType.all
              ? accounts
              : accounts
                    .where(
                      (a) => a.accountType == widget.filterType.accountType,
                    )
                    .toList();
          _tryAutoSelect(filteredAccounts);

          if (_isCompact) {
            return _CompactAccountField(
              selectedAccount: widget.selectedAccount,
              accounts: filteredAccounts,
              onChanged: widget.onChanged,
              label: label,
              theme: widget.fieldTheme,
              focusNode: widget.focusNode,
              nextFocusNode: widget.nextFocusNode,
            );
          }

          return CustomDropDownField<AccountEntity>(
            hintText: 'Select Payment Option',
            label: label,
            menuHeight: MediaQuery.sizeOf(context).height * 0.3,
            width: width,
            enableFilter: true,
            prefixIcon: const Icon(Icons.account_balance_wallet_outlined),
            selectedValue: widget.selectedAccount,
            onChanged: widget.onChanged,
            items: filteredAccounts,
            itemLabelBuilder: (account) => account.accountName,
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Compact layout
// ---------------------------------------------------------------------------

class _CompactAccountField extends StatefulWidget {
  const _CompactAccountField({
    required this.selectedAccount,
    required this.accounts,
    required this.onChanged,
    required this.label,
    required this.theme,
    this.isLoading = false,
    this.focusNode,
    this.nextFocusNode,
  });

  final AccountEntity? selectedAccount;
  final List<AccountEntity> accounts;
  final ValueChanged<AccountEntity?> onChanged;
  final String label;
  final AccountSelectionFieldTheme theme;
  final bool isLoading;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;

  @override
  State<_CompactAccountField> createState() => _CompactAccountFieldState();
}

class _CompactAccountFieldState extends State<_CompactAccountField> {
  final _ownFocus = FocusNode(debugLabel: 'account');

  FocusNode get _focus => widget.focusNode ?? _ownFocus;

  @override
  void dispose() {
    _ownFocus.dispose();
    super.dispose();
  }

  /// After the list has closed (it would otherwise hand focus back here).
  void _picked(AccountEntity? account) {
    widget.onChanged(account);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      widget.nextFocusNode != null
          ? widget.nextFocusNode!.requestFocus()
          : _focus.nextFocus();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = widget.theme;
    final selected = widget.accounts.contains(widget.selectedAccount)
        ? widget.selectedAccount
        : null;
    final isLoading = widget.isLoading;
    final height = theme.height ?? 42;
    final radius = theme.borderRadius ?? 8;
    final borderColor = theme.borderColor ?? Colors.grey.shade300;
    final iconSize = theme.iconSize ?? 16;
    final iconColor = theme.iconColor;
    final resolvedIconColor = selected != null
        ? (iconColor ?? Colors.grey.shade600)
        : (iconColor ?? Colors.grey.shade400);
    final effectiveTextStyle =
        theme.textStyle ?? const TextStyle(fontSize: 13, color: Colors.black87);
    final effectiveHintStyle =
        theme.hintStyle ?? TextStyle(fontSize: 13, color: Colors.grey.shade400);

    return ListenableBuilder(
      listenable: _focus,
      builder: (context, _) => InputDecorator(
        isFocused: _focus.hasFocus,
        isEmpty: selected == null && !isLoading,
        decoration: InputDecoration(
          labelText: widget.label,
          labelStyle: effectiveTextStyle,
          floatingLabelStyle: effectiveTextStyle.copyWith(fontSize: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius),
            borderSide: BorderSide(color: borderColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius),
            borderSide: const BorderSide(color: AppColors.purple, width: 1.5),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 4,
          ),
          prefixIcon: Icon(
            Icons.account_balance_wallet_outlined,
            size: iconSize,
            color: resolvedIconColor,
          ),
          // Dense, and the icon only sets a width: otherwise each makes the
          // field at least 48 tall, overriding [AccountSelectionFieldTheme.height].
          isDense: true,
          prefixIconConstraints: const BoxConstraints(minWidth: 48),
        ),
        // The dropdown is the focus stop: Tab reaches it, Enter or Space
        // opens the list, ↑ ↓ move in it, Enter chooses.
        child: SizedBox(
          height: height,
          child: DropdownButtonHideUnderline(
            child: DropdownButton<AccountEntity>(
              focusNode: _focus,
              value: selected,
              isExpanded: true,
              isDense: true,
              focusColor: Colors.transparent,
              style: effectiveTextStyle,
              borderRadius: BorderRadius.circular(radius),
              dropdownColor: Colors.white,
              menuMaxHeight: 240,
              icon: Icon(
                Icons.arrow_drop_down,
                size: 20,
                color: Colors.grey.shade500,
              ),
              hint: Text(
                isLoading ? 'Loading...' : '',
                style: effectiveHintStyle,
              ),
              items: [
                for (final a in widget.accounts)
                  DropdownMenuItem(
                    value: a,
                    child: Text(
                      a.accountName,
                      style: effectiveTextStyle,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
              onChanged: isLoading ? null : _picked,
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Retry field
// ---------------------------------------------------------------------------

class _RetryField extends StatelessWidget {
  const _RetryField({
    required this.width,
    required this.onRetry,
    required this.isError,
    required this.hintText,
    required this.theme,
    required this.label,
  });

  final double width;
  final VoidCallback onRetry;
  final bool isError;
  final String hintText;
  final AccountSelectionFieldTheme theme;
  final String label;

  @override
  Widget build(BuildContext context) {
    if (theme.layout == AccountSelectionLayout.compact) {
      final height = theme.height ?? 42;
      final radius = theme.borderRadius ?? 8;
      final iconSize = theme.iconSize ?? 16;
      final borderColor = isError ? Colors.red.shade300 : Colors.grey.shade300;
      final contentColor = isError ? Colors.red.shade400 : Colors.grey.shade400;

      return GestureDetector(
        onTap: onRetry,
        child: InputDecorator(
          isEmpty: true,
          decoration: InputDecoration(
            labelText: label,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(radius),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(radius),
              borderSide: BorderSide(color: borderColor),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 4,
            ),
            prefixIcon: Icon(
              Icons.account_balance_wallet_outlined,
              size: iconSize,
              color: contentColor,
            ),
          ),
          child: SizedBox(
            height: height,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    hintText,
                    style: TextStyle(fontSize: 13, color: contentColor),
                  ),
                ),
                Icon(Icons.refresh, size: iconSize, color: contentColor),
              ],
            ),
          ),
        ),
      );
    }

    // Standard retry
    final flutterTheme = Theme.of(context);
    final decoration = flutterTheme.dropdownMenuTheme.inputDecorationTheme;
    final dropdownTheme = flutterTheme.inputDecorationTheme;
    final dropdownColor = dropdownTheme.border?.borderSide.color ?? Colors.grey;

    return GestureDetector(
      onTap: onRetry,
      child: Container(
        width: width,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(
            decoration?.enabledBorder is OutlineInputBorder
                ? (decoration!.enabledBorder as OutlineInputBorder)
                      .borderRadius
                      .topLeft
                      .x
                : 8,
          ),
          border: Border.all(
            color: (isError ? flutterTheme.colorScheme.error : dropdownColor)
                .withValues(alpha: 0.5),
          ),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.account_balance_wallet_outlined,
              color: AppColors.purple,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                hintText,
                style: TextStyle(
                  color: isError
                      ? flutterTheme.colorScheme.error
                      : dropdownColor,
                  fontSize: 16,
                ),
              ),
            ),
            Icon(
              Icons.refresh,
              color: isError ? flutterTheme.colorScheme.error : dropdownColor,
            ),
          ],
        ),
      ),
    );
  }
}
