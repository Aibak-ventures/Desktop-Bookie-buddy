import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_key_actions.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('runs the key’s callback; keys without one pass on', (
    tester,
  ) async {
    final pressed = <String>[];
    final node = FocusNode();
    addTearDown(node.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: OrderKeyActions(
          focusNode: node,
          onEnter: () => pressed.add('enter'),
          onUp: () => pressed.add('up'),
          child: const SizedBox(),
        ),
      ),
    );
    node.requestFocus();
    await tester.pump();

    expect(await tester.sendKeyEvent(LogicalKeyboardKey.enter), isTrue);
    expect(await tester.sendKeyEvent(LogicalKeyboardKey.numpadEnter), isTrue);
    expect(await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp), isTrue);
    expect(
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown),
      isFalse,
      reason: 'no onDown: passes on',
    );
    expect(await tester.sendKeyEvent(LogicalKeyboardKey.keyA), isFalse);
    expect(pressed, ['enter', 'enter', 'up']);
  });
}
