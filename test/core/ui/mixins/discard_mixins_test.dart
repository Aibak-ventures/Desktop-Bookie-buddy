import 'package:bookie_buddy_web/core/ui/mixins/dirty_snapshot_mixin.dart';
import 'package:bookie_buddy_web/core/ui/mixins/discard_on_pop_mixin.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Minimal form controller: a single text value, compared by `==`.
class _FakeForm with DirtySnapshotMixin<String> {
  _FakeForm(this.text) {
    captureInitialValues();
  }

  String text;

  @override
  String get values => text;

  String? changedLength() => changedOrNull((v) => v.length.toString());

  void reset(String newText) {
    text = newText;
    captureInitialValues();
  }
}

class _GuardedScreen extends StatefulWidget {
  const _GuardedScreen({required this.form, this.busy = false});

  final _FakeForm form;
  final bool busy;

  @override
  State<_GuardedScreen> createState() => _GuardedScreenState();
}

class _GuardedScreenState extends State<_GuardedScreen> with DiscardOnPopMixin {
  int discardCalls = 0;
  int blockedCalls = 0;

  @override
  void onPopBlockedWhileBusy() => blockedCalls++;

  @override
  bool get isDirty => widget.form.isDirty;

  @override
  bool get isBusy => widget.busy;

  @override
  Future<void> onDiscard() async => discardCalls++;

  @override
  Widget build(BuildContext context) =>
      guardDiscard(child: const Scaffold(body: Text('form')));
}

Future<_GuardedScreenState> _pumpPushed(
  WidgetTester tester,
  _FakeForm form, {
  bool busy = false,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (_) => _GuardedScreen(form: form, busy: busy),
            ),
          ),
          child: const Text('open'),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
  return tester.state<_GuardedScreenState>(find.byType(_GuardedScreen));
}

void main() {
  group('DirtySnapshotMixin', () {
    test('starts clean, dirty after change, clean when changed back', () {
      final form = _FakeForm('a');
      expect(form.isDirty, isFalse);
      form.text = 'b';
      expect(form.isDirty, isTrue);
      form.text = 'a';
      expect(form.isDirty, isFalse);
    });

    test('changedOrNull returns a field only when it changed', () {
      final form = _FakeForm('ab');
      expect(form.changedLength(), isNull);
      form.text = 'xy'; // dirty, but the selected field is the same
      expect(form.isDirty, isTrue);
      expect(form.changedLength(), isNull);
      form.text = 'xyz';
      expect(form.changedLength(), '3');
    });

    test('re-capturing after reset moves the baseline', () {
      final form = _FakeForm('a')..text = 'b';
      form.reset('');
      expect(form.isDirty, isFalse);
      expect(form.initialValues, '');
    });
  });

  group('DiscardOnPopMixin', () {
    testWidgets('clean form pops without a dialog', (tester) async {
      final state = await _pumpPushed(tester, _FakeForm('a'));
      await state.requestPop();
      await tester.pumpAndSettle();
      expect(find.text('form'), findsNothing);
    });

    testWidgets('dirty form keeps screen until discard confirmed', (
      tester,
    ) async {
      final form = _FakeForm('a')..text = 'b';
      final state = await _pumpPushed(tester, form);

      final leaving = state.confirmLeave();
      await tester.pumpAndSettle();
      expect(find.byType(Dialog), findsOneWidget);
      expect(find.text('form'), findsOneWidget);

      // Dismiss the dialog by returning `true` (= discard) through its route.
      Navigator.of(tester.element(find.byType(Dialog))).pop(true);
      await tester.pumpAndSettle();

      expect(await leaving, isTrue);
      expect(state.discardCalls, 1);
    });

    testWidgets('busy blocks leaving even when clean', (tester) async {
      final state = await _pumpPushed(tester, _FakeForm('a'), busy: true);
      expect(await state.confirmLeave(), isFalse);
      await tester.pump();
      expect(state.blockedCalls, 1);
      expect(find.text('form'), findsOneWidget);
    });
  });
}
