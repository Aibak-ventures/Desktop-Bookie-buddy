import 'package:bookie_buddy_web/core/di/app_dependencies.dart';
import 'package:bookie_buddy_web/features/booking/domain/booking_changes.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_create_entity/booking_create_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_update_entity/booking_update_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/create_booking_usecase.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/update_booking_usecase.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/cubit/order_save_cubit.dart';

/// Saves a booking built by `SaveBookingFormController`.
class SaveBookingFormCubit extends OrderSaveCubit {
  SaveBookingFormCubit({
    CreateBookingUseCase? createBooking,
    UpdateBookingUseCase? updateBooking,
    BookingChanges? bookingChanges,
  }) : _createBooking = createBooking ?? getIt(),
       _updateBooking = updateBooking ?? getIt(),
       _bookingChanges = bookingChanges ?? getIt();

  final CreateBookingUseCase _createBooking;
  final UpdateBookingUseCase _updateBooking;
  final BookingChanges _bookingChanges;

  Future<void> create(BookingCreateEntity booking) => send(() async {
    final id = await _createBooking(booking);
    _bookingChanges.notify(const BookingChange.listsOutdated());
    return id;
  });

  /// The repository throws on a failed response.
  Future<void> update(int bookingId, BookingUpdateEntity changes) =>
      send(() async {
        await _updateBooking(bookingId, changes);
        _bookingChanges.notify(const BookingChange.listsOutdated());
        return null;
      });

  /// The repository's stock error (`Insufficient stock for "Name (M)".
  /// Not available from … to ….`), reworded for the user.
  @override
  String readableError(String raw) {
    final match = RegExp(
      r'Insufficient stock for "(.+?)"\.(?: Not available from (.+?) to (.+?)\.)?',
      caseSensitive: false,
    ).firstMatch(raw);
    if (match == null) return super.readableError(raw);
    final product = match.group(1)?.trim();
    final from = match.group(2)?.trim();
    final to = match.group(3)?.trim();
    return from == null || to == null
        ? 'Not enough stock for "$product". Please remove it from the '
              'booking or reduce the quantity.'
        : 'Not enough stock for "$product". Not available from $from to $to.';
  }
}
