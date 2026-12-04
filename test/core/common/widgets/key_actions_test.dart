import 'package:bookie_buddy_web/core/common/widgets/key_actions.dart';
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
        home: KeyActions(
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

  testWidgets('without a node it listens to the focused child and is no '
      'focus stop', (tester) async {
    final pressed = <String>[];
    final field = FocusNode();
    addTearDown(field.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Material(
          child: KeyActions(
            onEscape: () => pressed.add('escape'),
            onDown: () => pressed.add('down'),
            child: TextField(focusNode: field),
          ),
        ),
      ),
    );
    field.requestFocus();
    await tester.pump();

    expect(await tester.sendKeyEvent(LogicalKeyboardKey.escape), isTrue);
    expect(await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown), isTrue);
    expect(pressed, ['escape', 'down']);

    // Tab never lands on the wrapper: the text field is the only stop.
    field.unfocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(field.hasFocus, isTrue);
  });
}
