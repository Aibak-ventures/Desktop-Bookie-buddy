import 'package:bookie_buddy_web/core/ui/focus_chain.dart';
import 'package:flutter_test/flutter_test.dart';

enum _Field { staff, phone, confirm }

void main() {
  test('one node per field, labelled by name; next follows the order', () {
    final focus = FocusChain(_Field.values);
    addTearDown(focus.dispose);

    expect(focus[.staff].debugLabel, 'staff');
    expect(identical(focus[.phone], focus[.phone]), isTrue);
    expect(focus.next(.staff), same(focus[.phone]));
    expect(focus.next(.phone), same(focus[.confirm]));
    expect(focus.next(.confirm), isNull, reason: 'after the last');
  });

  test('dispose disposes every node', () {
    final focus = FocusChain(_Field.values)..dispose();
    expect(() => focus[.staff].addListener(() {}), throwsFlutterError);
  });
}
