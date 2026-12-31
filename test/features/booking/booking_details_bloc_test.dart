import 'dart:async';

import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_details_entity/booking_details_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/booking_changes.dart';
import 'package:bookie_buddy_web/features/booking/domain/repositories/i_booking_repository.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/add_refund_usecase.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/cancel_booking_usecase.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/delete_booking_usecase.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/delete_payment_usecase.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/delete_refund_usecase.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/delete_security_refunded_payment_usecase.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/get_booking_usecase.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/update_booking_status_usecase.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/update_delivery_status_usecase.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/update_partial_return_usecase.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/update_payment_usecase.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/update_security_paid_status_usecase.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/update_security_refund_usecase.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/bloc/booking_details_bloc/booking_details_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

class _Booking extends Fake implements BookingDetailsEntity {
  _Booking(this.id);
  @override
  final int id;
}

/// Every call waits until the test completes it.
class _Repository extends Fake implements IBookingRepository {
  final loads = <(int, Completer<BookingDetailsEntity>)>[];
  final actions = <Completer<void>>[];

  Future<void> _action() {
    actions.add(Completer());
    return actions.last.future;
  }

  @override
  Future<BookingDetailsEntity> getBooking(int bookingId) {
    loads.add((bookingId, Completer()));
    return loads.last.$2.future;
  }

  @override
  Future<void> deleteBooking(int bookingId) => _action();

  @override
  Future<void> updateDeliveryStatus(int bookingId, DeliveryStatus status) =>
      _action();

  @override
  Future<void> updatePayment({
    required int bookingId,
    required int amount,
    required int accountId,
    String? paymentDate,
  }) => _action();

  @override
  Future<void> cancelBooking({
    required int bookingId,
    int? refundAmount,
    int? accountId,
    String? paymentDate,
  }) => _action();
}

const _pay = BookingDetailsEvent.updatePayment(
  bookingId: 1,
  amount: 100,
  accountId: 1,
);

void main() {
  late _Repository repo;
  late BookingDetailsBloc bloc;
  late List<BookingChange> changes;

  setUp(() {
    repo = _Repository();
    changes = [];
    final bookingChanges = BookingChanges()..stream.listen(changes.add);
    bloc = BookingDetailsBloc(
      getBooking: GetBookingUseCase(repo),
      updateDeliveryStatus: UpdateDeliveryStatusUseCase(repo),
      updateBookingStatus: UpdateBookingStatusUseCase(repo),
      updatePayment: UpdatePaymentUseCase(repo),
      deletePayment: DeletePaymentUseCase(repo),
      cancelBooking: CancelBookingUseCase(repo),
      deleteBooking: DeleteBookingUseCase(repo),
      addRefund: AddRefundUseCase(repo),
      deleteRefund: DeleteRefundUseCase(repo),
      updateSecurityPaidStatus: UpdateSecurityPaidStatusUseCase(repo),
      updateSecurityRefund: UpdateSecurityRefundUseCase(repo),
      deleteSecurityRefundedPayment: DeleteSecurityRefundedPaymentUseCase(repo),
      updatePartialReturn: UpdatePartialReturnUseCase(repo),
      bookingChanges: bookingChanges,
    );
  });
  tearDown(() => bloc.close());

  Future<void> add(BookingDetailsEvent event) {
    bloc.add(event);
    return pumpEventQueue();
  }

  Future<_Booking> finishLoad([int? index]) {
    final (id, load) = repo.loads[index ?? repo.loads.length - 1];
    final booking = _Booking(id);
    load.complete(booking);
    return pumpEventQueue().then((_) => booking);
  }

  Future<void> finishAction({Object? error}) {
    error == null
        ? repo.actions.last.complete()
        : repo.actions.last.completeError(error);
    return pumpEventQueue();
  }

  Future<_Booking> open(int id) async {
    await add(BookingDetailsEvent.fetchBookingDetails(id));
    return finishLoad();
  }

  test('opening another booking while one loads shows the second', () async {
    await add(const BookingDetailsEvent.fetchBookingDetails(1));
    await add(const BookingDetailsEvent.fetchBookingDetails(2));
    final second = await finishLoad(1);
    await finishLoad(0);
    expect(bloc.state.bookingId, 2);
    expect(bloc.state.booking, second);
  });

  test(
    "an action ending after a switch leaves the new booking's details",
    () async {
      await open(1);
      await add(_pay);
      final second = await open(2);
      expect(bloc.state.isUpdating, isFalse);
      await finishAction();
      final first = await finishLoad();
      expect((changes.single as BookingUpdated).details, first);
      expect(bloc.state.booking, second);
      expect(bloc.state.outcome, const BookingDetailsOutcome.success(1));
    },
  );

  test('the booking stays shown during an action, then reloads', () async {
    final before = await open(1);
    await add(
      const BookingDetailsEvent.updateDeliveryStatus(
        bookingId: 1,
        deliveryStatus: DeliveryStatus.returned,
      ),
    );
    expect(bloc.state.booking, before);
    expect(bloc.state.isUpdating, isTrue);
    await finishAction();
    final after = await finishLoad();
    expect(bloc.state.booking, after);
    expect(bloc.state.isUpdating, isFalse);
  });

  test('a saved payment is a success even if the reload fails', () async {
    await open(1);
    final result = bloc.addAndWait(_pay, 1);
    await pumpEventQueue();
    await finishAction();
    repo.loads.last.$2.completeError('offline');
    expect(await result, isNull);
    expect(bloc.state.loadError, 'offline');
    expect(changes.single, isA<BookingListsOutdated>());
  });

  test('a failed action keeps the booking and reports the message', () async {
    final booking = await open(1);
    final result = bloc.addAndWait(_pay, 1);
    await pumpEventQueue();
    await finishAction(error: 'declined');
    expect(await result, 'declined');
    expect(changes, isEmpty);
    expect(bloc.state.booking, booking);
    expect(repo.loads, hasLength(1));
  });

  test('a half-failed cancel reloads the booking', () async {
    await open(1);
    await add(const BookingDetailsEvent.cancelBooking(bookingId: 1));
    await finishAction(error: 'refund failed');
    final after = await finishLoad();
    expect(bloc.state.booking, after);
    expect(
      bloc.state.outcome,
      const BookingDetailsOutcome.failure(
        1,
        'refund failed',
        mayHaveChanged: true,
      ),
    );
  });

  test('a second action on the same booking is not sent', () async {
    await open(1);
    await add(_pay);
    await add(_pay);
    expect(repo.actions, hasLength(1));
    expect(await bloc.addAndWait(_pay, 1), contains('Please wait'));
    await open(1);
    expect(bloc.state.isUpdating, isTrue);
  });

  test('a delete closes the details without reloading them', () async {
    await open(1);
    await add(const BookingDetailsEvent.deleteBooking(1));
    await finishAction();
    expect(repo.loads, hasLength(1));
    expect((changes.single as BookingDeleted).bookingId, 1);
    expect(
      bloc.state.outcome,
      isA<BookingDetailsSuccess>().having(
        (o) => o.closesDetails,
        'closes',
        true,
      ),
    );
  });

  test(
    'a load started before an action ended does not bring back old data',
    () async {
      await open(1);
      await add(_pay);
      await add(const BookingDetailsEvent.fetchBookingDetails(1));
      await finishAction();
      final fresh = await finishLoad(2);
      await finishLoad(1);
      expect(bloc.state.booking, fresh);
    },
  );
}
