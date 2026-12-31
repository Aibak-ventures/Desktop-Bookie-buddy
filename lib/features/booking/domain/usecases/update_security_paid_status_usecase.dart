import 'package:bookie_buddy_web/features/booking/domain/repositories/i_booking_repository.dart';

class UpdateSecurityPaidStatusUseCase {
  final IBookingRepository _repository;
  const UpdateSecurityPaidStatusUseCase(this._repository);

  Future<void> call({
    required int bookingId,
    required bool isPaid,
    int? accountId,
    DateTime? paidDate,
  }) => _repository.updateSecurityPaidStatus(
    bookingId: bookingId,
    isPaid: isPaid,
    accountId: accountId,
    paidDate: paidDate,
  );
}
