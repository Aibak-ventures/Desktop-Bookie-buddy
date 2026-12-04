import 'package:bookie_buddy_web/core/common/models/custom_response_model/custom_response_model.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_update_entity/booking_update_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/repositories/i_booking_repository.dart';

/// Partially updates a booking with the fields set on a [BookingUpdateEntity].
class UpdateBookingUseCase {
  final IBookingRepository _repository;
  UpdateBookingUseCase(this._repository);

  Future<CustomResponseModel> call(int bookingId, BookingUpdateEntity update) =>
      _repository.updateBooking(bookingId, update);
}
