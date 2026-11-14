import 'dart:typed_data';

import 'package:bookie_buddy_shared/core/core/common/models/pagination_model/pagination_model.dart';
import 'package:bookie_buddy_shared/core/core/common/utils/cancellation_token.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_details_entity/booking_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_other_details_entity/booking_other_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_payment_history_entity/booking_payment_history_entity.dart';
import 'package:bookie_buddy_web/core/common/models/custom_response_model/custom_response_model.dart';
import 'package:bookie_buddy_web/core/constants/enums/booking_list_filter_enum.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_create_entity/booking_create_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_entity/booking_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_report_request_entity/booking_report_request_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_request_entity/booking_request_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_update_entity/booking_update_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/desktop_booking_item_entity/desktop_booking_item_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/document_file_entity/document_file_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/old_booking_create_entity/old_booking_create_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/status_counts_entity/status_counts_entity.dart';
import 'package:bookie_buddy_web/features/sales/domain/entities/sales_request_entity/sales_request_entity.dart';

abstract interface class IBookingRepository {
  Future<BookingDetailsEntity> getBooking(int bookingId);

  Future<int?> addBooking(
    BookingRequestEntity bookingData, {
    List<DocumentFileEntity>? documents,
  });

  Future<int?> createBooking(BookingCreateEntity booking);

  Future<int> createSale(SalesRequestEntity saleData);

  Future<void> createOldBooking(BookingRequestEntity bookingData);

  /// Saves an old booking (typed replacement for [createOldBooking]; used
  /// by the new order screens). Returns its id when the backend sends one.
  Future<int?> recordOldBooking(OldBookingCreateEntity booking);

  Future<void> updatePayment({
    required int bookingId,
    required int amount,
    required int accountId,
    String? paymentDate,
  });

  Future<void> deletePayment(int paymentId);

  Future<CustomResponseModel> updateBooking(
    int bookingId,
    BookingRequestEntity updatedBooking,
  );

  Future<CustomResponseModel> updateBookingPartial(
    int bookingId,
    Map<String, dynamic> partialData, {
    BookingOtherDetailsEntity? otherDetails,
    List<DocumentFileEntity>? newDocuments,
    List<String>? removedDocumentUrls,
  });

  /// Sends only what [update] sets (typed replacement for
  /// [updateBookingPartial]; used by the new order screens).
  Future<CustomResponseModel> updateBookingFields(
    int bookingId,
    BookingUpdateEntity update,
  );

  Future<void> deleteBooking(int bookingId);

  Future<void> cancelBooking({
    required int bookingId,
    int? refundAmount,
    int? accountId,
    String? paymentDate,
  });

  Future<void> updateBookingStatus(int bookingId, BookingStatus bookingStatus);

  Future<void> updateDeliveryStatus(
    int bookingId,
    DeliveryStatus deliveryStatus,
  );

  Future<PaginationModel<BookingEntity>> loadBookingsPagination({
    required LoadBookingType status,
    String? startDate,
    String? endDate,
    String? searchQuery,
    int page = 1,
  });

  Future<
    ({
      PaginationModel<DesktopBookingItemEntity> pagination,
      StatusCountsEntity? statusCounts,
    })
  >
  loadDesktopBookingsPagination({
    required BookingListFilter status,
    String? startDate,
    String? endDate,
    String? searchQuery,
    String? purchaseMode,
    int page = 1,
    String? nextPageUrl,
  });

  Future<String> downloadBookingInvoice({
    required int bookingId,
    required String fileName,
  });

  Future<List<BookingPaymentHistoryEntity>> getPaymentHistory(int bookingId);

  Future<void> sendInvoice(int bookingId, bool sendWhatsApp);

  Future<Uint8List> getInvoicePdfBytes(int bookingId);

  /// Generates the booking PDF report for [request] and returns its bytes.
  Future<Uint8List> downloadBookingReport({
    required BookingReportRequestEntity request,
    CancellationToken? cancelToken,
  });

  //
  Future<void> addRefund({
    required int bookingId,
    required int amount,
    required int accountId,
    String? refundReason,
    String? paymentDate,
  });

  //
  Future<void> deleteRefund({required int bookingId, required int refundId});

  Future<void> updateSecurityRefund({
    required int bookingId,
    int? refundAmount,
    int? deductionAmount,
    required int accountId,
    String? note,
    String? paymentDate,
  });

  Future<void> deleteSecurityRefundedPayment({required int refundId});

  /// Marks a subset of the booking's items as returned, optionally moving the
  /// expected return date of the items that are still out.
  Future<CustomResponseModel> updatePartialReturn({
    required int bookingId,
    required List<int> returnedProductIds,
    required List<int> notReturnedProductIds,
    required String? newReturnDate,
  });
}
