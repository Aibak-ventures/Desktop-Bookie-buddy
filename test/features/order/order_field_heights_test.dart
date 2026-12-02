import 'package:bookie_buddy_web/features/accounts/presentation/common/bloc/accounts_cubit/accounts_cubit.dart';
import 'package:bookie_buddy_web/features/accounts/presentation/common/widgets/account_selection_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_dropdown_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_text_field.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Accounts already loaded (none needed to measure the field).
class _LoadedAccounts extends Cubit<AccountsState> implements AccountsCubit {
  _LoadedAccounts() : super(const AccountsState.loaded([]));

  @override
  Future<void> loadAccounts({bool forceRefresh = false}) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

/// The order forms' fields line up: every kind is as tall as a text field.
void main() {
  Future<double> heightOf(WidgetTester tester, Widget field) async {
    final key = GlobalKey();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BlocProvider<AccountsCubit>(
            create: (_) => _LoadedAccounts(),
            child: Column(
              children: [SizedBox(key: key, child: field)],
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    return tester.getSize(find.byKey(key)).height;
  }

  testWidgets('dropdowns and account pickers match the text fields', (
    tester,
  ) async {
    final text = await heightOf(
      tester,
      OrderTextField(controller: TextEditingController(), hintText: 'Notes'),
    );
    final dropdown = await heightOf(
      tester,
      OrderDropdownField<int>(
        items: const [1],
        itemLabelBuilder: (i) => '$i',
        onChanged: (_) {},
        hintText: 'Select purchase type',
        prefixIcon: const Icon(Icons.shopping_bag_outlined, size: 16),
      ),
    );
    final account = await heightOf(
      tester,
      AccountSelectionField(
        fieldTheme: AccountSelectionFieldTheme.order,
        selectedAccount: null,
        onChanged: (_) {},
        label: 'Payment Option',
      ),
    );
    expect(dropdown, text);
    expect(account, text);
  });

  testWidgets('the account picker follows its theme height', (tester) async {
    Future<double> withHeight(double height) => heightOf(
      tester,
      AccountSelectionField(
        fieldTheme: AccountSelectionFieldTheme(
          layout: AccountSelectionLayout.compact,
          height: height,
        ),
        selectedAccount: null,
        onChanged: (_) {},
      ),
    );
    expect(await withHeight(20), lessThan(await withHeight(40)));
  });
}
