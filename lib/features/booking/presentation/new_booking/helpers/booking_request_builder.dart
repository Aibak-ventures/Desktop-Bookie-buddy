import 'package:bookie_buddy_shared/core/core/common/entities/additional_charges_entity/additional_charges_entity.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/payment_method_enums.dart';
import 'package:bookie_buddy_shared/core/features/accounts/domain/entities/account_entity/account_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_other_details_entity/booking_other_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/client/domain/entities/client_request_entity/client_request_entity.dart';
import 'package:bookie_buddy_shared/core/utils/extensions/string_extensions.dart';
import 'package:bookie_buddy_web/core/constants/enums/shop_based_enums.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_request_entity/booking_request_entity.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/booking_form/booking_type_enum.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/helpers/advance_split_payment.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/helpers/payment_calculator.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_selected_entity/product_selected_entity.dart';
import 'package:bookie_buddy_web/features/sales/domain/entities/sales_request_entity/sales_request_entity.dart';
import 'package:bookie_buddy_web/features/sales/presentation/common/helpers/sales_split_payment.dart';
import 'package:bookie_buddy_web/utils/extensions/date_time_extensions.dart';
import 'package:bookie_buddy_web/utils/phone_number_utils.dart';
import 'package:material_ui/material_ui.dart';

/// Builds API request payloads for the new-booking / sales / old-booking flows.
///
/// All methods are pure static functions — no [BuildContext], no BLoC, no side
/// effects. The screen collects the required values from its state and passes
/// them in; this class only assembles the payload.
class BookingRequestBuilder {
  // ---------------------------------------------------------------------------
  // Booking request
  // ---------------------------------------------------------------------------

  /// Assembles [BookingRequestEntity] for [BookingType.booking].
  ///
  /// The screen is responsible for pre-computing:
  /// - [effectiveRentalDays] via [PaymentCalculator.getEffectiveRentalDays]
  /// - [discountInput] from the discount field
  /// - All raw text values (trimmed strings read from controllers)
  /// - [staffId] from StaffSearchCubit before calling
  static BookingRequestEntity buildBookingRequest({
    required List<ProductSelectedEntity> products,
    required List<AdditionalChargesEntity> additionalCharges,
    required BookingType bookingType,
    required int effectiveRentalDays,
    required String runningKm,
    required int discountInput,
    required bool isDiscountPercentage,
    required int? staffId,
    required int? selectedClientId,
    required String clientName,
    required String phone1Raw,
    required String phone2Raw,
    required String address,
    required String locationStart,
    required String locationFrom,
    required String locationTo,
    required String totalProductCount,
    required int coolingPeriodDays,
    required CoolingPeriodMode coolingPeriodMode,
    required DateTime pickupDate,
    required DateTime returnDate,
    required DateTime? bookedDate,
    required int? securityAmount,
    required bool isSecurityPaid,
    required DateTime? securityPaidDate,
    required int? securityAccountId,
    required AccountEntity? advanceAccount,
    required AdvanceSplitPayment advanceSplit,
    required DeliveryStatus deliveryStatus,
    required String? description,
    required TimeOfDay? pickupTime,
    required TimeOfDay? returnTime,
    required bool sendPdfToWhatsApp,
    bool? isTaxApplied,
    PurchaseMode purchaseMode = PurchaseMode.normal,
  }) {
    // --- Products: apply day multiplier + optional running km ---
    final requestProducts = products.map((product) {
      final multiplier = PaymentCalculator.getDaysMultiplierForProduct(
        product: product,
        bookingType: bookingType,
        effectiveRentalDays: effectiveRentalDays,
      );
      final adjusted = product.copyWith(amount: product.amount * multiplier);
      return runningKm.isNotEmpty
          ? adjusted.copyWith(runningKilometers: runningKm)
          : adjusted;
    }).toList();

    // --- Discount (applied to base price WITHOUT day multiplier) ---
    // Business rule: discount base uses unit amounts only, matching the
    // original screen behavior where productTotal skips day multiplication.
    final productTotal = products.fold<int>(
      0,
      (sum, p) => sum + (p.amount * p.quantity),
    );
    final additionalTotal = PaymentCalculator.calculateAdditionalChargesTotal(
      additionalCharges,
    );
    final actualDiscount = PaymentCalculator.resolveDiscountAmount(
      isDiscountPercentage: isDiscountPercentage,
      discountInput: discountInput,
      productTotal: productTotal,
      additionalTotal: additionalTotal,
    );

    // --- Client data: only when no existing client is linked ---
    ClientRequestEntity? clientData;
    if (selectedClientId == null) {
      clientData = ClientRequestEntity(
        id: null,
        name: clientName.isEmpty ? null : clientName,
        phone1: phone1Raw.isEmpty ? null : toPhone1E164(phone1Raw),
        phone2: phone2Raw.isEmpty ? null : toPhone1E164(phone2Raw),
      );
    }

    // --- Other details: location + total product count (jewellery) ---
    final productCount = totalProductCount.toIntOrNull();
    final hasProductCount = productCount != null && productCount > 0;
    final hasLocation =
        locationStart.isNotEmpty ||
        locationFrom.isNotEmpty ||
        locationTo.isNotEmpty;
    final otherDetails = hasLocation || hasProductCount
        ? BookingOtherDetailsEntity(
            locationStart: locationStart.isEmpty ? null : locationStart,
            locationFrom: locationFrom.isEmpty ? null : locationFrom,
            locationTo: locationTo.isEmpty ? null : locationTo,
            totalProductCount: hasProductCount ? productCount : null,
          )
        : null;

    // --- Cooling period ---

    final DateTime effectiveReturnDate = returnDate;
    final DateTime? effectiveCoolingPeriodDate;

    if (coolingPeriodDays > 0) {
      if (coolingPeriodMode.isAfter) {
        effectiveCoolingPeriodDate = returnDate
            .add(Duration(days: coolingPeriodDays))
            .dateOnly;
      } else {
        effectiveCoolingPeriodDate = pickupDate
            .subtract(Duration(days: coolingPeriodDays))
            .dateOnly;
      }
    } else {
      effectiveCoolingPeriodDate = null;
    }

    return BookingRequestEntity(
      clientId: selectedClientId,
      staffId: staffId,
      client: clientData,
      address: address,
      pickupDate: pickupDate.format(),
      returnDate: effectiveReturnDate.format(),
      bookedDate: bookedDate?.format(),
      coolingPeriodDate: effectiveCoolingPeriodDate?.format(),
      coolingPeriodType: coolingPeriodDays > 0 ? coolingPeriodMode : null,
      securityAmount: securityAmount,
      isSecurityPaid: securityAmount != null && securityAmount > 0
          ? isSecurityPaid
          : null,
      securityPaymentAccountId:
          securityAmount != null && securityAmount > 0 && isSecurityPaid
          ? securityAccountId
          : null,
      // Only sent for a past booked date; for a booking made today there is
      // nothing to choose (the paid date can't be before the booked date).
      securityPaidDate:
          bookedDate != null &&
              securityAmount != null &&
              securityAmount > 0 &&
              isSecurityPaid
          ? securityPaidDate?.format()
          : null,
      discountAmount: actualDiscount,
      purchaseMode: purchaseMode.value,
      advanceAmount: advanceSplit.hasAmount ? advanceSplit.total : null,
      payments: advanceSplit.buildPayments(singleAccount: advanceAccount),
      deliveryStatus: deliveryStatus,
      products: requestProducts,
      otherDetails: otherDetails,
      additionalCharges: additionalCharges.isNotEmpty
          ? additionalCharges
          : null,
      description: description,
      pickupTime: pickupTime,
      returnTime: returnTime,
      sendPdfToWhatsApp: sendPdfToWhatsApp,
      isTaxApplied: isTaxApplied,
    );
  }

  // ---------------------------------------------------------------------------
  // Sales request
  // ---------------------------------------------------------------------------

  /// Assembles the sales request payload for [BookingType.sales].
  ///
  /// [isPastDate] must be pre-computed by the caller (`pickupDate < today`).
  static SalesRequestEntity buildSalesRequest({
    required List<ProductSelectedEntity> products,
    required int discountInput,
    required bool isDiscountPercentage,
    required int? staffId,
    required String clientPhone,
    required String clientAddress,
    required DateTime saleDate,
    required String? description,
    required bool sendInvoice,
    required AccountEntity? account,
    required SalesSplitPayment salesSplit,
    required bool decreaseStockForPastDate,
    required bool isPastDate,
    bool? isTaxApplied,
  }) {
    final variants = products
        .map(
          (p) => <String, dynamic>{
            'id': p.variant.variantId,
            'quantity': p.quantity,
            'amount': p.amount * p.quantity,
          },
        )
        .toList();

    final grossTotal = variants.fold<int>(
      0,
      (sum, item) => sum + ((item['amount'] as int?) ?? 0),
    );
    final discount = isDiscountPercentage
        ? (grossTotal * discountInput / 100).round()
        : discountInput;

    // In single (non-split) mode there's no amount field at all — the sale
    // is always paid in full — so [salesSplit]'s own `cashAmount` (bound to
    // an amount field that's only shown when split) would read as 0.
    // Substitute the actual payable total so `buildPayments` doesn't drop
    // the payment entirely.
    final payableTotal = grossTotal - discount;
    final effectiveSplit = salesSplit.isSplit
        ? salesSplit
        : SalesSplitPayment(
            isSplit: false,
            cashAmount: payableTotal > 0 ? payableTotal : 0,
          );

    return SalesRequestEntity(
      staffId: staffId,
      clientPhone: clientPhone.isEmpty ? null : clientPhone,
      address: clientAddress.isEmpty ? null : clientAddress,
      saleDate: saleDate.format(),
      description: description,
      sendPdfToWhatsApp: sendInvoice,
      isTaxApplied: isTaxApplied,
      products: products,
      // Not sent — sales have no partial-payment/credit workflow, so the
      // backend always settles a created sale as fully paid on its own
      // (same reasoning as the dedicated sales create flow in
      // AddOrEditSalesFormStateController — see there for details).
      discountAmount: discount,
      stockCountDecrease: decreaseStockForPastDate || !isPastDate,
      payments: effectiveSplit.buildPayments(singleAccount: account),
    );
  }

  // ---------------------------------------------------------------------------
  // Old booking request
  // ---------------------------------------------------------------------------

  /// Assembles [BookingRequestEntity] for [BookingType.oldBooking].
  ///
  /// Old bookings are always marked as [DeliveryStatus.returned] /
  /// [BookingStatus.completed] — that is a fixed business rule.
  static BookingRequestEntity buildOldBookingRequest({
    required List<ProductSelectedEntity> products,
    required BookingType bookingType,
    required int effectiveRentalDays,
    required int? selectedClientId,
    required String clientName,
    required String phone1Raw,
    required String phone2Raw,
    required String address,
    required DateTime? bookedDate,
    required DateTime pickupDate,
    required DateTime returnDate,
    required String? description,
    required int? advanceAccountId,
    int? staffId,
    int? discountAmount,
    int? taxAmount,
  }) {
    final requestProducts = products.map((product) {
      final multiplier = PaymentCalculator.getDaysMultiplierForProduct(
        product: product,
        bookingType: bookingType,
        effectiveRentalDays: effectiveRentalDays,
      );
      return product.copyWith(amount: product.amount * multiplier);
    }).toList();

    final productTotal = requestProducts.fold<int>(
      0,
      (sum, p) => sum + (p.amount * p.quantity),
    );
    // Tax here is a flat, already-calculated amount typed by the user for
    // this historical backfill entry — not computed from the shop's live
    // tax config, so it's simply added after discount is subtracted.
    final totalAmount = productTotal - (discountAmount ?? 0) + (taxAmount ?? 0);

    return BookingRequestEntity(
      clientId: selectedClientId,
      staffId: staffId,
      client: selectedClientId == null
          ? ClientRequestEntity(
              id: null,
              name: clientName.isEmpty ? null : clientName,
              phone1: phone1Raw.isEmpty ? null : toPhone1E164(phone1Raw),
              phone2: phone2Raw.isEmpty ? null : toPhone1E164(phone2Raw),
            )
          : null,
      address: address.isEmpty ? null : address,
      bookedDate: bookedDate?.format(),
      pickupDate: pickupDate.format(),
      returnDate: returnDate.format(),
      advanceAmount: totalAmount,
      discountAmount: discountAmount,
      taxAmount: taxAmount,
      deliveryStatus: DeliveryStatus.returned,
      bookingStatus: BookingStatus.completed,
      description: description,
      products: requestProducts,
      oldBookingAccountId: advanceAccountId,
    );
  }

  // ---------------------------------------------------------------------------
  // Shared helpers
  // ---------------------------------------------------------------------------

  /// Converts raw description text into the nullable API field.
  /// Returns null for empty/blank strings so the field is omitted from the payload.
  static String? buildDescription(String text) =>
      text.trim().isEmpty ? null : text.trim();
}
