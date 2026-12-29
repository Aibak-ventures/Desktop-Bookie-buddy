import 'dart:async';
import 'dart:developer';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_details_entity/booking_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_payment_history_entity/booking_payment_history_entity.dart';
import 'package:bookie_buddy_shared/core/features/product/domain/entities/product_info_entity/product_info_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/booking_changes.dart';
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
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_details_bloc.freezed.dart';
part 'booking_details_event.dart';
part 'booking_details_state.dart';

/// Loads the booking shown in the details drawer and runs every action on it.
///
/// Knows nothing about the booking lists: a saved action is announced through
/// [BookingChanges], and each list updates itself. The drawer reacts to the
/// [BookingDetailsOutcome] every action ends with.
class BookingDetailsBloc
    extends Bloc<BookingDetailsEvent, BookingDetailsState> {
  final GetBookingUseCase _getBooking;
  final UpdateDeliveryStatusUseCase _updateDeliveryStatus;
  final UpdateBookingStatusUseCase _updateBookingStatus;
  final UpdatePaymentUseCase _updatePayment;
  final DeletePaymentUseCase _deletePayment;
  final CancelBookingUseCase _cancelBooking;
  final DeleteBookingUseCase _deleteBooking;
  final AddRefundUseCase _addRefund;
  final DeleteRefundUseCase _deleteRefund;
  final UpdateSecurityPaidStatusUseCase _updateSecurityPaidStatus;
  final UpdateSecurityRefundUseCase _updateSecurityRefund;
  final DeleteSecurityRefundedPaymentUseCase _deleteSecurityRefundedPayment;
  final UpdatePartialReturnUseCase _updatePartialReturn;
  final BookingChanges _bookingChanges;

  BookingDetailsBloc({
    required GetBookingUseCase getBooking,
    required UpdateDeliveryStatusUseCase updateDeliveryStatus,
    required UpdateBookingStatusUseCase updateBookingStatus,
    required UpdatePaymentUseCase updatePayment,
    required DeletePaymentUseCase deletePayment,
    required CancelBookingUseCase cancelBooking,
    required DeleteBookingUseCase deleteBooking,
    required AddRefundUseCase addRefund,
    required DeleteRefundUseCase deleteRefund,
    required UpdateSecurityPaidStatusUseCase updateSecurityPaidStatus,
    required UpdateSecurityRefundUseCase updateSecurityRefund,
    required DeleteSecurityRefundedPaymentUseCase deleteSecurityRefundedPayment,
    required UpdatePartialReturnUseCase updatePartialReturn,
    required BookingChanges bookingChanges,
  }) : _getBooking = getBooking,
       _updateDeliveryStatus = updateDeliveryStatus,
       _updateBookingStatus = updateBookingStatus,
       _updatePayment = updatePayment,
       _deletePayment = deletePayment,
       _cancelBooking = cancelBooking,
       _deleteBooking = deleteBooking,
       _addRefund = addRefund,
       _deleteRefund = deleteRefund,
       _updateSecurityPaidStatus = updateSecurityPaidStatus,
       _updateSecurityRefund = updateSecurityRefund,
       _deleteSecurityRefundedPayment = deleteSecurityRefundedPayment,
       _updatePartialReturn = updatePartialReturn,
       _bookingChanges = bookingChanges,
       super(const BookingDetailsState()) {
    // Opening another booking drops the load of the previous one.
    on<_FetchBookingDetails>(
      _onFetchBookingDetails,
      transformer: restartable(),
    );
    on<_UpdateDeliveryStatus>(
      (event, emit) => _runAction(
        emit,
        event.bookingId,
        () => _updateDeliveryStatus(event.bookingId, event.deliveryStatus),
      ),
    );
    on<_UpdateBookingStatus>(
      (event, emit) => _runAction(
        emit,
        event.bookingId,
        () => _updateBookingStatus(event.bookingId, event.bookingStatus),
        message: event.bookingStatus == BookingStatus.completed
            ? 'Booking marked as completed'
            : 'Booking moved to upcoming',
        closesWith: BookingChange.statusChanged(event.bookingId),
      ),
    );
    on<_UpdatePayment>(
      (event, emit) => _runAction(emit, event.bookingId, () async {
        if (event.useSecurityRefund) {
          await _updateSecurityRefund(
            bookingId: event.bookingId,
            refundAmount: event.amount,
            accountId: event.accountId,
            note: event.note,
            paymentDate: event.paymentDate,
          );
        }
        await _updatePayment(
          bookingId: event.bookingId,
          amount: event.amount,
          accountId: event.accountId,
          paymentDate: event.paymentDate,
        );
      }, isMultiStep: event.useSecurityRefund),
    );
    on<_DeletePayment>(
      (event, emit) => _runAction(
        emit,
        event.bookingId,
        () => _deletePayment(event.paymentId),
        message: 'Payment deleted successfully',
      ),
    );
    on<_CancelBooking>(
      (event, emit) => _runAction(
        emit,
        event.bookingId,
        () => _cancelBooking(
          bookingId: event.bookingId,
          refundAmount: event.refundAmount,
          accountId: event.accountId,
          paymentDate: event.paymentDate,
        ),
        message: 'Booking cancelled successfully',
        // Cancels first, then adds the refund.
        isMultiStep: true,
      ),
    );
    on<_DeleteBooking>(
      (event, emit) => _runAction(
        emit,
        event.bookingId,
        () => _deleteBooking(event.bookingId),
        message: 'Booking deleted successfully',
        closesWith: BookingChange.deleted(event.bookingId),
      ),
    );
    on<_AddRefund>(
      (event, emit) => _runAction(
        emit,
        event.bookingId,
        () => _addRefund(
          bookingId: event.bookingId,
          amount: event.amount,
          accountId: event.accountId,
          refundReason: event.refundReason,
          paymentDate: event.paymentDate,
        ),
      ),
    );
    on<_DeleteRefund>(
      (event, emit) => _runAction(
        emit,
        event.bookingId,
        () =>
            _deleteRefund(bookingId: event.bookingId, refundId: event.refundId),
        message: 'Refund deleted successfully',
      ),
    );
    on<_UpdateSecurityPaidStatus>(_onUpdateSecurityPaidStatus);
    on<_UpdateSecurityRefund>(
      (event, emit) => _runAction(
        emit,
        event.bookingId,
        () => _updateSecurityRefund(
          bookingId: event.bookingId,
          refundAmount: event.refundAmount,
          deductionAmount: event.deductionAmount,
          accountId: event.accountId,
          note: event.note,
          paymentDate: event.paymentDate,
        ),
      ),
    );
    on<_DeleteSecurityRefundedPayment>(
      (event, emit) => _runAction(
        emit,
        event.bookingId,
        () => _deleteSecurityRefundedPayment(refundId: event.paymentId),
        message:
            'Security ${event.securityPaymentType.isRefund ? 'refund' : 'deduction'} deleted successfully',
      ),
    );
    on<_UpdatePartialReturn>(_onUpdatePartialReturn);
  }

  /// Bookings with an action running. Kept outside the state because it must
  /// survive switching to another booking and back.
  final _updatingIds = <int>{};

  Future<void> _onFetchBookingDetails(
    _FetchBookingDetails event,
    Emitter<BookingDetailsState> emit,
  ) async {
    final id = event.bookingId;
    emit(
      BookingDetailsState(
        bookingId: id,
        isLoading: true,
        isUpdating: _updatingIds.contains(id),
      ),
    );
    try {
      final booking = await _getBooking(id);
      // An action that finished meanwhile already brought newer details.
      if (!state.isLoading) return;
      emit(state.copyWith(booking: booking, isLoading: false, outcome: null));
    } catch (e, stack) {
      log(e.toString(), stackTrace: stack);
      if (!state.isLoading) return;
      emit(
        state.copyWith(
          loadError: e.toString(),
          isLoading: false,
          outcome: null,
        ),
      );
    }
  }

  Future<void> _onUpdateSecurityPaidStatus(
    _UpdateSecurityPaidStatus event,
    Emitter<BookingDetailsState> emit,
  ) {
    final deliveryStatus = event.deliveryStatus;
    final paidLabel = event.isPaid ? 'paid' : 'unpaid';
    return _runAction(
      emit,
      event.bookingId,
      () async {
        await _updateSecurityPaidStatus(
          bookingId: event.bookingId,
          isPaid: event.isPaid,
          accountId: event.accountId,
          paidDate: event.paidDate,
        );
        if (deliveryStatus == null) return;
        try {
          await _updateDeliveryStatus(event.bookingId, deliveryStatus);
        } catch (e, stack) {
          log(e.toString(), stackTrace: stack);
          throw BookingDetailsFailure(
            event.bookingId,
            'Security deposit was updated, but the delivery status was not: $e',
            mayHaveChanged: true,
          );
        }
      },
      message: deliveryStatus == null
          ? 'Security deposit marked as $paidLabel'
          : 'Delivery status updated and security deposit marked as $paidLabel',
    );
  }

  Future<void> _onUpdatePartialReturn(
    _UpdatePartialReturn event,
    Emitter<BookingDetailsState> emit,
  ) {
    final products = state.bookingId == event.bookingId
        ? state.booking?.bookedItems
        : null;
    return _runAction(emit, event.bookingId, () async {
      final response = await _updatePartialReturn(
        bookingId: event.bookingId,
        returnedProductIds: event.returnedProductIds,
        notReturnedProductIds: event.notReturnedProductIds,
        newReturnDate: event.newReturnDate,
      );
      if (response.status.isInsufficientStock) {
        // Hand the raw payload and the booked items to the UI so it can name
        // the products behind the conflict instead of just failing.
        throw BookingDetailsFailure(
          event.bookingId,
          'Partial return update failed due to insufficient stock',
          error: response.data,
          products: products,
        );
      }
    }, message: 'Partial return updated successfully');
  }

  /// Runs [action] on a booking, then reloads its details and emits how it
  /// ended. If the user moved to another booking meanwhile, only the outcome
  /// is emitted: the details on screen are left alone.
  ///
  /// [closesWith]: the change to announce for an action that closes the
  /// details; they are not reloaded then.
  ///
  /// [isMultiStep]: [action] makes several calls, so a failure can leave some
  /// of them saved; the details are reloaded then too.
  Future<void> _runAction(
    Emitter<BookingDetailsState> emit,
    int bookingId,
    Future<void> Function() action, {
    String? message,
    BookingChange? closesWith,
    bool isMultiStep = false,
  }) async {
    if (!_updatingIds.add(bookingId)) {
      log('Ignored: an action is already running on booking $bookingId');
      return;
    }
    emit(
      state.copyWith(
        isUpdating: state.isUpdating || state.bookingId == bookingId,
        outcome: null,
      ),
    );

    BookingDetailsOutcome outcome;
    try {
      await action();
      outcome = BookingDetailsOutcome.success(
        bookingId,
        message: message,
        closesDetails: closesWith != null,
      );
    } on BookingDetailsFailure catch (failure) {
      outcome = failure;
    } catch (e, stack) {
      log(e.toString(), stackTrace: stack);
      outcome = BookingDetailsOutcome.failure(
        bookingId,
        e.toString(),
        mayHaveChanged: isMultiStep,
      );
    }

    final hasChanged = switch (outcome) {
      BookingDetailsSuccess() => true,
      BookingDetailsFailure(:final mayHaveChanged) => mayHaveChanged,
    };

    // Reloaded separately: the action is saved by now, so failing to reload
    // must not be reported as the action failing.
    BookingDetailsEntity? booking;
    String? loadError;
    if (outcome is BookingDetailsSuccess && closesWith != null) {
      _bookingChanges.notify(closesWith);
    } else if (hasChanged) {
      // Also when the user moved on: the lists still need the new details.
      try {
        booking = await _getBooking(bookingId);
        _bookingChanges.notify(BookingChange.updated(booking));
      } catch (e, stack) {
        log(e.toString(), stackTrace: stack);
        loadError = e.toString();
        _bookingChanges.notify(const BookingChange.listsOutdated());
      }
    }

    _updatingIds.remove(bookingId);
    if (state.bookingId != bookingId) {
      emit(state.copyWith(outcome: outcome));
    } else if (booking == null && loadError == null) {
      emit(state.copyWith(isUpdating: false, outcome: outcome));
    } else {
      emit(
        BookingDetailsState(
          bookingId: bookingId,
          booking: booking,
          loadError: loadError,
          outcome: outcome,
        ),
      );
    }
  }

  /// Adds [event] and waits for its action on [bookingId] to end. Returns the
  /// failure message, or `null` on success.
  Future<String?> addAndWait(BookingDetailsEvent event, int bookingId) async {
    if (_updatingIds.contains(bookingId)) {
      return 'Please wait, the previous change is still being saved.';
    }
    final ended = stream
        .map((state) => state.outcome)
        .firstWhere((outcome) => outcome?.bookingId == bookingId)
        .timeout(
          const Duration(seconds: 30),
          onTimeout: () => throw TimeoutException('Request timed out'),
        );
    add(event);
    return switch (await ended) {
      BookingDetailsFailure(:final message) => message,
      _ => null,
    };
  }
}
