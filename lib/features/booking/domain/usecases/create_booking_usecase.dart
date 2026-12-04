import 'package:bookie_buddy_web/features/booking/domain/entities/booking_create_entity/booking_create_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/repositories/i_booking_repository.dart';

/// Creates a booking from the order form; returns its id.
class CreateBookingUseCase {
  CreateBookingUseCase(this._repository);

  final IBookingRepository _repository;

  Future<int?> call(BookingCreateEntity booking) =>
      _repository.createBooking(booking);
}
