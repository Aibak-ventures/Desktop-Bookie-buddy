import 'package:bookie_buddy_web/features/client/data/models/client_model/client_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('uses the E.164 numbers when the response has them', () {
    final client = ClientModel.fromJson({
      'id': 1,
      'name': 'Ravi',
      'phone_1': 9876543210,
      'phone_1_e164': '+919876543210',
      'phone_2_e164': '+14155550100',
    }).toEntity();

    expect(client.phone1, '+919876543210');
    expect(client.phone2, '+14155550100');
  });

  test('falls back to the raw numbers when E.164 is missing or empty', () {
    final client = ClientModel.fromJson({
      'client_name': 'Ravi',
      'client_phone_1': 9876543210,
      'phone_1_e164': '',
    }).toEntity();

    expect(client.name, 'Ravi');
    expect(client.phone1, '9876543210');
    expect(client.phone2, isNull);
  });

  test('reads gst_number', () {
    final client = ClientModel.fromJson({
      'id': 1,
      'name': 'Ravi',
      'phone_1_e164': '+919876543210',
      'gst_number': '27ABCDE1234F1Z5',
    }).toEntity();

    expect(client.gstNumber, '27ABCDE1234F1Z5');
  });
}
