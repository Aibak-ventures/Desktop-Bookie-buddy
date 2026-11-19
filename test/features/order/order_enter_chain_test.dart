import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_advance_payment_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_discount_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_discount_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_split_payment_fields.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_summary_footer.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_text_field.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// The Enter-key chain of the booking steps, through the shared fields
/// (the steps only pass their focus nodes along).
void main() {
  FocusNode node() {
    final n = FocusNode();
    addTearDown(n.dispose);
    return n;
  }

  Future<void> pump(WidgetTester tester, List<Widget> children) =>
      tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(child: Column(children: children)),
          ),
        ),
      );

  /// Enter as the browser sends it: the key first (no handler may claim
  /// it), then the text input's action.
  Future<void> pressEnter(WidgetTester tester, TextInputAction action) async {
    expect(await tester.sendKeyEvent(LogicalKeyboardKey.enter), isFalse);
    await tester.testTextInput.receiveAction(action);
    await tester.pump();
  }

  testWidgets('notes with a next field: Enter moves on, adds no line', (
    tester,
  ) async {
    final notes = TextEditingController();
    addTearDown(notes.dispose);
    final notesNode = node();
    final next = node();
    await pump(tester, [
      OrderTextField(
        controller: notes,
        hintText: 'Notes',
        maxLines: 3,
        focusNode: notesNode,
        nextFocusNode: next,
      ),
      Focus(focusNode: next, child: const SizedBox(height: 10)),
    ]);
    await tester.enterText(find.byType(TextField), 'Call first');
    await pressEnter(tester, TextInputAction.done);
    expect(next.hasFocus, isTrue);
    expect(notes.text, 'Call first');
  });

  testWidgets('advance → next, skipping a hidden bank part', (tester) async {
    final advance = SaveBookingAdvancePaymentController(maxAmount: () => 1000);
    addTearDown(advance.dispose);
    final cash = node();
    final bank = node();
    final next = node();
    Widget fields() => OrderSplitPaymentFields(
      payment: advance,
      amountLabel: 'Advance amount',
      showAccounts: false,
      amountFocusNode: cash,
      bankAmountFocusNode: bank,
      nextFocusNode: next,
    );
    await pump(tester, [
      ListenableBuilder(listenable: advance, builder: (_, _) => fields()),
      Focus(focusNode: next, child: const SizedBox(height: 10)),
    ]);

    cash.requestFocus();
    await tester.pump();
    await pressEnter(tester, TextInputAction.next);
    expect(next.hasFocus, isTrue, reason: 'not split: straight on');

    // Split, but the bank/UPI amount is hidden with the accounts (booking:
    // no amount yet): still straight on, not to the hidden field.
    advance.setSplit(true);
    await tester.pump();
    cash.requestFocus();
    await tester.pump();
    await pressEnter(tester, TextInputAction.next);
    expect(next.hasFocus, isTrue, reason: 'bank amount hidden');
    expect(bank.hasFocus, isFalse);
  });

  testWidgets('discount → confirm, and Enter on confirm presses it', (
    tester,
  ) async {
    final discount = OrderDiscountController(base: () => 0);
    addTearDown(discount.dispose);
    final discountNode = node();
    final confirm = node();
    var confirmed = 0;
    await pump(tester, [
      OrderDiscountField(
        controller: discount,
        focusNode: discountNode,
        nextFocusNode: confirm,
      ),
      OrderSummaryFooter(
        total: 0,
        fields: const [],
        confirmLabel: 'Confirm Booking',
        onConfirm: () => confirmed++,
        confirmFocusNode: confirm,
      ),
    ]);

    await tester.enterText(find.byType(TextField), '50');
    await pressEnter(tester, TextInputAction.next);
    expect(confirm.hasFocus, isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    expect(confirmed, 1);
  });
}
