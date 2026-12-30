import 'package:bookie_buddy_shared/core/features/client/domain/entities/client_entity/client_entity.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_client_section_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_client_gst_number_field.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('offers the checkbox only when no GSTIN is saved', (
    tester,
  ) async {
    final client = OrderClientSectionController(hasGstNumber: true);
    addTearDown(client.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: OrderClientGstNumberField(controller: client.gstNumber!),
        ),
      ),
    );
    expect(find.text('+ Add GST'), findsOneWidget);
    expect(find.byType(TextField), findsNothing);

    await tester.tap(find.text('+ Add GST'));
    await tester.pump();
    expect(find.byType(TextField), findsOneWidget);

    client.selectClient(
      const ClientEntity(
        id: 9,
        name: 'Asha',
        phone1: '+919876543210',
        gstNumber: '27ABCDE1234F1Z5',
      ),
    );
    await tester.pump();
    expect(find.byType(Checkbox), findsNothing);
    expect(find.text('27ABCDE1234F1Z5'), findsOneWidget);

    client.clear();
    await tester.pump();
    expect(find.text('+ Add GST'), findsOneWidget);
    expect(find.byType(TextField), findsNothing);
  });
}
