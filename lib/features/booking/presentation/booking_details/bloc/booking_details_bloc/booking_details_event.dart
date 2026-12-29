part of 'booking_details_bloc.dart';

@freezed
abstract class BookingDetailsEvent with _$BookingDetailsEvent {
  const factory BookingDetailsEvent.fetchBookingDetails(int bookingId) =
      _FetchBookingDetails;

  const factory BookingDetailsEvent.updateDeliveryStatus({
    required int bookingId,
    required DeliveryStatus deliveryStatus,
  }) = _UpdateDeliveryStatus;

  const factory BookingDetailsEvent.updateBookingStatus({
    required int bookingId,
    required BookingStatus bookingStatus,
  }) = _UpdateBookingStatus;

  const factory BookingDetailsEvent.updatePayment({
    required int bookingId,
    required int amount,
    required int accountId,
    String? paymentDate,
    @Default(false) bool useSecurityRefund,
    String? note,
  }) = _UpdatePayment;

  const factory BookingDetailsEvent.deletePayment({
    required int bookingId,
    required int paymentId,
  }) = _DeletePayment;

  const factory BookingDetailsEvent.cancelBooking({
    required int bookingId,
    int? refundAmount,
    int? accountId,
    String? paymentDate,
  }) = _CancelBooking;

  const factory BookingDetailsEvent.deleteBooking(int bookingId) =
      _DeleteBooking;

  const factory BookingDetailsEvent.addRefund({
    required int bookingId,
    required int amount,
    required int accountId,
    String? refundReason,
    String? paymentDate,
  }) = _AddRefund;

  const factory BookingDetailsEvent.deleteRefund({
    required int bookingId,
    required int refundId,
  }) = _DeleteRefund;

  /// [deliveryStatus]: also moves the booking to it, once the deposit is saved.
  const factory BookingDetailsEvent.updateSecurityPaidStatus({
    required int bookingId,
    required bool isPaid,
    int? accountId,
    DateTime? paidDate,
    DeliveryStatus? deliveryStatus,
  }) = _UpdateSecurityPaidStatus;

  const factory BookingDetailsEvent.updateSecurityRefund({
    required int bookingId,
    int? refundAmount,
    int? deductionAmount,
    required int accountId,
    String? note,
    String? paymentDate,
  }) = _UpdateSecurityRefund;

  const factory BookingDetailsEvent.deleteSecurityRefundedPayment({
    required int bookingId,
    required int paymentId,
    required SecurityPaymentHistoryType securityPaymentType,
  }) = _DeleteSecurityRefundedPayment;

  const factory BookingDetailsEvent.updatePartialReturn({
    required int bookingId,
    required List<int> returnedProductIds,
    required List<int> notReturnedProductIds,
    required String? newReturnDate,
  }) = _UpdatePartialReturn;
}
