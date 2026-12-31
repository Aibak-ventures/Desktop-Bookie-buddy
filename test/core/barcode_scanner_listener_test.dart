import 'package:bookie_buddy_web/core/common/widgets/barcode_scanner_listener.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  late List<String> scans;
  late int typed;

  setUp(() {
    scans = [];
    typed = 0;
  });

  Widget listener({bool enabled = true, Widget? child}) =>
      BarcodeScannerListener(
        enabled: enabled,
        onScan: scans.add,
        onUnreadable: () => typed++,
        child: child ?? const SizedBox(width: 10, height: 10),
      );

  Future<void> pump(WidgetTester tester, Widget child) =>
      tester.pumpWidget(MaterialApp(home: Scaffold(body: child)));

  /// Presses [text]'s keys with [gap] between them, by the events' clock,
  /// [after] the last key.
  var clock = Duration.zero;
  Future<void> type(
    String text, {
    Duration gap = const Duration(milliseconds: 10),
    bool enter = true,
    Duration after = const Duration(seconds: 5),
  }) async {
    clock += after;
    Future<void> press(LogicalKeyboardKey key, String? character) async {
      clock += gap;
      // sendKeyEvent can't set the time, so dispatch the event itself.
      // ignore: deprecated_member_use
      ServicesBinding.instance.keyEventManager.keyMessageHandler!(
        // ignore: deprecated_member_use
        KeyMessage([
          KeyDownEvent(
            physicalKey: PhysicalKeyboardKey.keyA,
            logicalKey: key,
            character: character,
            timeStamp: clock,
          ),
        ], null),
      );
    }

    for (final c in text.split('')) {
      await press(LogicalKeyboardKey(c.toLowerCase().codeUnitAt(0)), c);
    }
    if (enter) await press(LogicalKeyboardKey.enter, '\n');
  }

  testWidgets('a fast burst with Enter is one scan', (tester) async {
    await pump(tester, listener());
    await type('S3-P125-V480');
    expect(scans, ['S3-P125-V480']);
    await type('890123');
    expect(scans, ['S3-P125-V480', '890123']);
    expect(typed, 0);
  });

  testWidgets('without Enter the scan ends after a pause', (tester) async {
    await pump(tester, listener());
    await type('890123', enter: false);
    expect(scans, isEmpty);
    await tester.pump(const Duration(milliseconds: 350));
    expect(scans, ['890123']);
  });

  testWidgets('a scan with a long gap is dropped whole', (tester) async {
    await pump(tester, listener());
    await type('S3-P125-V', enter: false);
    await type('480', after: const Duration(milliseconds: 130));
    expect(scans, isEmpty, reason: 'not read as "480"');
    expect(typed, 1);
    await type('S3-P125-V480');
    expect(scans, ['S3-P125-V480']);
  });

  testWidgets('too short a code is dropped', (tester) async {
    await pump(tester, listener());
    await type('12');
    expect(scans, isEmpty);
    expect(typed, 1);
  });

  testWidgets('slow typing is reported once in a while, not per key', (
    tester,
  ) async {
    await pump(tester, listener());
    for (var i = 0; i < 5; i++) {
      await type('a', enter: false, after: const Duration(milliseconds: 350));
      await tester.pump(const Duration(milliseconds: 350));
    }
    expect(scans, isEmpty);
    expect(typed, 1);
  });

  testWidgets('only off does a focused widget get the keys', (tester) async {
    final seen = <String?>[];
    final focus = FocusNode();
    addTearDown(focus.dispose);
    final child = Focus(
      focusNode: focus,
      onKeyEvent: (_, event) {
        seen.add(event.character);
        return KeyEventResult.handled;
      },
      child: const SizedBox(),
    );
    await pump(tester, listener(enabled: false, child: child));
    focus.requestFocus();
    await tester.pump();
    await type('89', enter: false);
    expect(seen, ['8', '9']);
    expect(scans, isEmpty);

    await pump(tester, listener(child: child));
    focus.requestFocus();
    await tester.pump();
    await type('8901');
    expect(seen, ['8', '9']);
    expect(scans, ['8901']);
  });

  testWidgets('turning it on takes the focus off a field', (tester) async {
    final focus = FocusNode();
    addTearDown(focus.dispose);
    final field = TextField(focusNode: focus);
    await pump(tester, listener(enabled: false, child: field));
    focus.requestFocus();
    await tester.pump();
    await pump(tester, listener(child: field));
    await tester.pump();
    expect(focus.hasFocus, isFalse);
  });

  testWidgets('Enter does not press a focused button', (tester) async {
    var pressed = 0;
    final focus = FocusNode();
    addTearDown(focus.dispose);
    await pump(
      tester,
      listener(
        child: TextButton(
          focusNode: focus,
          onPressed: () => pressed++,
          child: const Text('Confirm'),
        ),
      ),
    );
    focus.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(pressed, 0);
  });

  testWidgets('ignored under a dialog', (tester) async {
    await pump(tester, listener());
    showDialog<void>(
      context: tester.element(find.byType(BarcodeScannerListener)),
      builder: (_) => const AlertDialog(),
    );
    await tester.pumpAndSettle();
    await type('890123');
    expect(scans, isEmpty);
  });

  testWidgets('ignored on a tab that is only kept alive', (tester) async {
    final pages = PageController();
    addTearDown(pages.dispose);
    await pump(
      tester,
      PageView(
        controller: pages,
        children: [
          _KeptAlive(child: listener()),
          const SizedBox(),
        ],
      ),
    );
    await type('890123');
    expect(scans, hasLength(1));
    pages.jumpToPage(1);
    await tester.pumpAndSettle();
    expect(
      find.byType(BarcodeScannerListener, skipOffstage: false),
      findsOneWidget,
    );
    await type('890123');
    expect(scans, hasLength(1));
  });
}

class _KeptAlive extends StatefulWidget {
  const _KeptAlive({required this.child});
  final Widget child;

  @override
  State<_KeptAlive> createState() => _KeptAliveState();
}

class _KeptAliveState extends State<_KeptAlive>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}
