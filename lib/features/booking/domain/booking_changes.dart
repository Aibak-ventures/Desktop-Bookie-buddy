import 'package:bookie_buddy_shared/core/core/constants/enums/payment_method_enums.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_details_entity/booking_details_entity.dart';
import 'package:bookie_buddy_web/core/common/changes/changes.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_entity/booking_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/desktop_booking_item_entity/desktop_booking_item_entity.dart';
import 'package:bookie_buddy_web/utils/extensions/list_extensions.dart';

/// Tells every booking list what happened to a booking.
class BookingChanges extends Changes<BookingChange> {}

sealed class BookingChange {
  const BookingChange();

  const factory BookingChange.updated(BookingDetailsEntity details) =
      BookingUpdated;
  const factory BookingChange.statusChanged(int bookingId) =
      BookingStatusChanged;
  const factory BookingChange.deleted(int bookingId) = BookingDeleted;
  const factory BookingChange.listsOutdated() = BookingListsOutdated;
}

/// Payment, delivery status… changed: lists update the row where it is, so
/// the user keeps their place.
class BookingUpdated extends BookingChange {
  const BookingUpdated(this.details);
  final BookingDetailsEntity details;
}

/// Completed, or moved back to upcoming: lists of one status drop the row.
class BookingStatusChanged extends BookingChange {
  const BookingStatusChanged(this.bookingId);
  final int bookingId;
}

class BookingDeleted extends BookingChange {
  const BookingDeleted(this.bookingId);
  final int bookingId;
}

/// Created or edited, or the new details are unknown: lists reload.
class BookingListsOutdated extends BookingChange implements ListsOutdated {
  const BookingListsOutdated();
}

extension DesktopBookingItemUpdateX on DesktopBookingItemEntity {
  /// This row with what the details drawer can change.
  DesktopBookingItemEntity updatedFrom(BookingDetailsEntity details) =>
      copyWith(
        deliveryStatus: details.deliveryStatus,
        paymentStatus: details.paymentStatus == PaymentStatus.completed,
        advanceAmount: details.paidAmount,
        remainingAmount: details.balanceAmount,
      );
}

extension BookingEntityUpdateX on BookingEntity {
  /// This row with what the details drawer can change.
  BookingEntity updatedFrom(BookingDetailsEntity details) => copyWith(
    bookingStatus: details.bookingStatus,
    deliveryStatus: details.deliveryStatus,
    paymentStatus: details.paymentStatus,
    returnDate: details.returnDate,
  );
}

extension BookingRowsX<T> on List<T> {
  /// These rows, of any type, after [change].
  ///
  /// [showsEveryStatus]: the list is not limited to one booking status, so a
  /// booking whose status changed stays in it.
  List<T> afterChange(
    BookingChange change, {
    required int? Function(T row) idOf,
    required T Function(T row, BookingDetailsEntity details) update,
    bool showsEveryStatus = false,
  }) => switch (change) {
    BookingUpdated(:final details) => replaceWhere(
      (row) => idOf(row) == details.id,
      (row) => update(row, details),
    ),
    BookingStatusChanged() when showsEveryStatus => this,
    BookingStatusChanged(:final bookingId) ||
    BookingDeleted(
      :final bookingId,
    ) => withoutWhere((row) => idOf(row) == bookingId),
    BookingListsOutdated() => this,
  };
}

extension BookingEntityRowsX on List<BookingEntity> {
  /// These rows of one status after [change].
  List<BookingEntity> afterBookingChange(BookingChange change) => afterChange(
    change,
    idOf: (row) => row.id,
    update: (row, details) => row.updatedFrom(details),
  );
}
