import 'package:bookie_buddy_web/core/di/app_dependencies.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/old_booking_create_entity/old_booking_create_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/record_old_booking_usecase.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/cubit/order_save_cubit.dart';

/// Saves an old booking built by `SaveOldBookingFormController`.
class SaveOldBookingFormCubit extends OrderSaveCubit {
  SaveOldBookingFormCubit({RecordOldBookingUseCase? recordOldBooking})
    : _recordOldBooking = recordOldBooking ?? getIt();

  final RecordOldBookingUseCase _recordOldBooking;

  Future<void> create(OldBookingCreateEntity booking) =>
      send(() => _recordOldBooking(booking));
}
