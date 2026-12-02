import 'package:bookie_buddy_web/features/booking/domain/entities/old_booking_create_entity/old_booking_create_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/repositories/i_booking_repository.dart';

/// Saves an old booking from the order form; returns its id.
class CreateOldBookingUseCase {
  CreateOldBookingUseCase(this._repository);

  final IBookingRepository _repository;

  Future<int?> call(OldBookingCreateEntity booking) =>
      _repository.createOldBooking(booking);
}
