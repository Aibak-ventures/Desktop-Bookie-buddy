import 'dart:async';

import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/cooling_period_mode_enum.dart';
import 'package:bookie_buddy_web/core/common/models/custom_response_model/custom_response_model.dart';
import 'package:bookie_buddy_web/features/booking/domain/booking_changes.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_create_entity/booking_create_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_schedule_entity/booking_schedule_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_update_entity/booking_update_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/create_booking_usecase.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/update_booking_usecase.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/cubit/save_booking_form_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/cubit/order_save_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeCreate implements CreateBookingUseCase {
  _FakeCreate(this.result);
  final Future<int?> Function() result;
  int calls = 0;

  @override
  Future<int?> call(BookingCreateEntity booking) {
    calls++;
    return result();
  }
}

class _FakeUpdate implements UpdateBookingUseCase {
  _FakeUpdate([this.error]);
  final Object? error;
  int calls = 0;

  @override
  Future<CustomResponseModel> call(int id, BookingUpdateEntity update) async {
    calls++;
    if (error != null) throw error!;
    return const CustomResponseModel(
      status: CustomResponseStatus.success,
      devMessage: '',
      meta: null,
      data: null,
    );
  }
}

final _booking = BookingCreateEntity(
  schedule: BookingScheduleEntity(
    pickupDate: DateTime(2026, 3, 5),
    returnDate: DateTime(2026, 3, 7),
    coolingPeriodDays: 0,
    coolingPeriodMode: CoolingPeriodMode.after,
  ),
  staffId: 3,
  variants: const [],
  deliveryStatus: DeliveryStatus.booked,
);

void main() {
  test('create emits saving then saved with the new id', () async {
    final cubit = SaveBookingFormCubit(
      bookingChanges: BookingChanges(),
      createBooking: _FakeCreate(() async => 55),
      updateBooking: _FakeUpdate(),
    );
    final states = expectLater(
      cubit.stream,
      emitsInOrder(const [
        OrderSaveState.saving(),
        OrderSaveState.saved(id: 55),
      ]),
    );
    await cubit.create(_booking);
    await states;
  });

  test('update emits saved without an id', () async {
    final update = _FakeUpdate();
    final cubit = SaveBookingFormCubit(
      bookingChanges: BookingChanges(),
      createBooking: _FakeCreate(() async => 1),
      updateBooking: update,
    );
    await cubit.update(40, const BookingUpdateEntity());
    expect(update.calls, 1);
    expect(cubit.state, const OrderSaveState.saved());
  });

  test('ignores saving again while saving and after saving', () async {
    final pending = Completer<int?>();
    final create = _FakeCreate(() => pending.future);
    final cubit = SaveBookingFormCubit(
      bookingChanges: BookingChanges(),
      createBooking: create,
      updateBooking: _FakeUpdate(),
    );
    final first = cubit.create(_booking);
    await cubit.create(_booking);
    pending.complete(7);
    await first;
    await cubit.create(_booking);
    expect(create.calls, 1);
  });

  test('stock errors are reworded', () async {
    final cubit = SaveBookingFormCubit(
      bookingChanges: BookingChanges(),
      createBooking: _FakeCreate(() async => 1),
      updateBooking: _FakeUpdate(
        'Insufficient stock for "Bike (Red)". '
        'Not available from 05-03-2026 to 07-03-2026.',
      ),
    );
    await cubit.update(40, const BookingUpdateEntity());
    expect(
      cubit.state,
      const OrderSaveState.failure(
        'Not enough stock for "Bike (Red)". '
        'Not available from 05-03-2026 to 07-03-2026.',
      ),
    );
  });
}
