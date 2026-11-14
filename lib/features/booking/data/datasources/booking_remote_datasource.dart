import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';

import 'package:bookie_buddy_shared/core/core/common/utils/cancellation_token.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_web/core/common/models/custom_response_model/custom_response_model.dart';
import 'package:bookie_buddy_web/core/constants/endpoints/api_endpoints.dart';
import 'package:bookie_buddy_web/core/constants/endpoints/bookings_endpoints.dart';
import 'package:bookie_buddy_web/core/constants/endpoints/sales_endpoints.dart';
import 'package:bookie_buddy_web/core/constants/enums/booking_list_filter_enum.dart';
import 'package:bookie_buddy_web/features/booking/data/models/booking_create_request_model/booking_create_request_model.dart';
import 'package:bookie_buddy_web/features/booking/data/models/booking_report_request_model/booking_report_request_model.dart';
import 'package:bookie_buddy_web/features/booking/data/models/booking_request_model/booking_request_model.dart';
import 'package:bookie_buddy_web/features/booking/data/models/document_file_model.dart';
import 'package:bookie_buddy_web/features/booking/data/models/old_booking_create_request_model/old_booking_create_request_model.dart';
import 'package:bookie_buddy_web/utils/download_file.dart';
import 'package:bookie_buddy_web/utils/extensions/string_extensions.dart';
import 'package:bookie_buddy_web/utils/network/report/pdf_report_downloader.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http_parser/http_parser.dart';

class BookingRemoteDatasource {
  final Dio _dio;
  BookingRemoteDatasource({required Dio dio}) : _dio = dio;

  BookingsEndpoints get _endpoint => ApiEndpoints.bookings;
  SalesEndpoints get _salesEndpoint => ApiEndpoints.sales;

  Future<CustomResponseModel> getBooking(int bookingId) async {
    try {
      final response = await _dio.get(_endpoint.bookingDetailV5(bookingId));
      // log('booking details response: ${response.realUri.toString()} , ${response.data}');
      return CustomResponseModel.fromJson(response.data);
    } catch (e, stack) {
      log('Error fetching booking: $e', stackTrace: stack);
      rethrow;
    }
  }

  Future<CustomResponseModel> addBooking(
    BookingRequestModel bookingData, {
    List<DocumentFileModel>? documents,
  }) => _postBooking(bookingData.toBookingJson(), documents: documents);

  /// Creates a booking from the order form's request.
  Future<CustomResponseModel> createBooking(
    BookingCreateRequestModel booking, {
    required List<DocumentFileModel> documents,
  }) => _postBooking(booking.toJson(), documents: documents);

  /// Posts a new booking: plain JSON, or multipart when [documents] are
  /// attached.
  Future<CustomResponseModel> _postBooking(
    Map<String, dynamic> data, {
    List<DocumentFileModel>? documents,
  }) async {
    try {
      final hasDocuments = documents != null && documents.isNotEmpty;

      log(data.toString());

      final Response response;
      if (hasDocuments) {
        // When documents are attached the payload must be sent as multipart so
        // the files ride along with the booking fields.
        final formData = _buildBookingFormData(data, documents: documents);
        response = await _dio.post(
          _endpoint.bookingsV5,
          data: formData,
          options: Options(contentType: 'multipart/form-data'),
        );
      } else {
        response = await _dio.post(_endpoint.bookingsV5, data: data);
      }

      log(
        'add booking response: ${response.realUri.toString()}, data: ${response.data}',
      );
      return CustomResponseModel.fromJson(response.data);
    } catch (e, stack) {
      log('Error adding booking: $e', stackTrace: stack);
      rethrow;
    }
  }

  /// Builds a [FormData] from a booking JSON map, encoding nested lists/objects
  /// the way the booking API expects (arrays as JSON strings, objects with
  /// bracket notation) and attaching [documents] as `documents[n]` files.
  FormData _buildBookingFormData(
    Map<String, dynamic> data, {
    required List<DocumentFileModel> documents,
  }) {
    final formData = FormData();

    data.forEach((key, value) {
      if (value == null) return;
      if (value is List) {
        formData.fields.add(MapEntry(key, jsonEncode(value)));
      } else if (value is Map) {
        (value as Map<String, dynamic>).forEach((subKey, subValue) {
          if (subValue != null) {
            formData.fields.add(MapEntry('$key[$subKey]', subValue.toString()));
          }
        });
      } else {
        formData.fields.add(MapEntry(key, value.toString()));
      }
    });

    for (int i = 0; i < documents.length; i++) {
      final doc = documents[i];
      if (doc.bytes != null) {
        formData.files.add(
          MapEntry(
            'documents[${i + 1}]',
            MultipartFile.fromBytes(
              doc.bytes!,
              filename: doc.name,
              contentType: _documentMediaType(doc.name),
            ),
          ),
        );
      }
    }

    return formData;
  }

  /// Resolves a [MediaType] from a document's file extension so PDFs/docs are
  /// uploaded with the correct content type (not forced to image/jpeg).
  MediaType _documentMediaType(String fileName) {
    final ext = fileName.toLowerCase().split('.').last;
    switch (ext) {
      case 'png':
        return MediaType('image', 'png');
      case 'gif':
        return MediaType('image', 'gif');
      case 'webp':
        return MediaType('image', 'webp');
      case 'jpg':
      case 'jpeg':
        return MediaType('image', 'jpeg');
      case 'pdf':
        return MediaType('application', 'pdf');
      case 'doc':
        return MediaType('application', 'msword');
      case 'docx':
        return MediaType(
          'application',
          'vnd.openxmlformats-officedocument.wordprocessingml.document',
        );
      default:
        return MediaType('application', 'octet-stream');
    }
  }

  Future<CustomResponseModel> createSale(Map<String, dynamic> saleData) async {
    try {
      log('Creating sale with data: $saleData');
      final response = await _dio.post(_salesEndpoint.sales, data: saleData);

      log(
        'create sale response: ${response.realUri.toString()}, data: ${response.data}',
      );
      return CustomResponseModel.fromJson(response.data);
    } catch (e, stack) {
      log('Error creating sale: $e', stackTrace: stack);
      rethrow;
    }
  }

  Future<CustomResponseModel> updatePayment({
    required int bookingId,
    required int amount,
    required int accountId,
    String? paymentDate,
  }) async {
    try {
      final response = await _dio.post(
        _endpoint.addPayment(bookingId),
        data: {
          'amount': amount,
          'account_id': accountId,
          if (paymentDate != null && paymentDate.isNotEmpty)
            'payment_date': paymentDate,
        },
      );

      log(
        'update payment response: ${response.realUri.toString()}, data: ${response.data}',
      );
      return CustomResponseModel.fromJson(response.data);
    } catch (e, stack) {
      log('Error updating payment: $e', stackTrace: stack);
      throw e;
    }
  }

  Future<CustomResponseModel> deletePayment(int paymentId) async {
    try {
      final response = await _dio.delete(_endpoint.deletePayment(paymentId));

      log(
        'delete payment response: ${response.realUri.toString()}, data: ${response.data}',
      );
      return CustomResponseModel.fromJson(response.data);
    } catch (e, stack) {
      log('Error deleting payment: $e', stackTrace: stack);
      rethrow;
    }
  }

  Future<CustomResponseModel> updateBookingStatus({
    required int bookingId,
    required String bookingStatus,
  }) async {
    try {
      final response = await _dio.patch(
        _endpoint.updateBookingStatus(bookingId),
        data: {'booking_status': bookingStatus},
      );
      log(
        'update booking status response: ${response.realUri.toString()}, data: ${response.data}',
      );
      return CustomResponseModel.fromJson(response.data);
    } catch (e, stack) {
      log('Error updating booking status: $e', stackTrace: stack);
      throw 'Failed to update booking status: $e';
    }
  }

  Future<CustomResponseModel> updateDeliveryStatus({
    required int bookingId,
    required String deliveryStatus,
  }) async {
    try {
      final response = await _dio.patch(
        _endpoint.updateDeliveryStatus(bookingId),
        data: {'delivery_status': deliveryStatus},
      );

      log(
        'update delivery status response: ${response.realUri.toString()}, data: ${response.data}',
      );
      return CustomResponseModel.fromJson(response.data);
    } catch (e, stack) {
      log('Error updating delivery status: $e', stackTrace: stack);
      rethrow;
    }
  }

  Future<CustomResponseModel> updateBooking(
    int bookingId,
    BookingRequestModel updatedBooking,
  ) async {
    try {
      final response = await _dio.patch(
        _endpoint.updateDetails(bookingId),
        data: updatedBooking.toBookingJson(),
      );

      log(
        'update booking response: ${response.realUri.toString()}, data: ${response.data}',
      );
      return CustomResponseModel.fromJson(response.data);
    } catch (e, stack) {
      log('Error updating booking: $e', stackTrace: stack);
      rethrow;
    }
  }

  /// Update booking with partial data (only changed fields)
  /// Used for incremental updates in edit mode
  /// Supports FormData for file uploads
  Future<CustomResponseModel> updateBookingPartial(
    int bookingId,
    Map<String, dynamic> partialData, {
    List<DocumentFileModel>? newDocuments,
    List<String>? removedDocumentUrls,
  }) async {
    try {
      // Use FormData for file uploads and complex nested data
      final formData = FormData();

      // Add regular fields as JSON strings (as per API requirement)
      partialData.forEach((key, value) {
        if (value != null) {
          if (value is List) {
            // Arrays stay JSON-encoded (e.g. 'variants', 'additional_charges')
            formData.fields.add(MapEntry(key, jsonEncode(value)));
          } else if (value is Map) {
            // Nested objects must be expanded using bracket notation so Django/DRF
            // can parse them as dicts.  e.g. other_details={'end':'50'} becomes
            // formData field  other_details[end] = '50'
            (value as Map<String, dynamic>).forEach((subKey, subValue) {
              if (subValue != null) {
                formData.fields.add(
                  MapEntry('$key[$subKey]', subValue.toString()),
                );
              }
            });
          } else {
            // Simple values
            formData.fields.add(MapEntry(key, value.toString()));
          }
        }
      });

      // Add new documents if any
      if (newDocuments != null && newDocuments.isNotEmpty) {
        for (int i = 0; i < newDocuments.length; i++) {
          final doc = newDocuments[i];
          // Check if it's a new file: has bytes (web upload) or path is not a URL (local file)
          final isNewFile =
              doc.bytes != null ||
              (doc.path.isNotEmpty && !doc.path.startsWith('http'));

          if (isNewFile && (doc.bytes != null || doc.path.isNotEmpty)) {
            // New file upload from web or mobile
            if (doc.bytes != null) {
              // Web: upload from bytes
              formData.files.add(
                MapEntry(
                  'documents[${i + 1}]',
                  MultipartFile.fromBytes(
                    doc.bytes!,
                    filename: doc.name,
                    contentType: MediaType('image', 'jpeg'),
                  ),
                ),
              );
            }
            // Note: Mobile file upload from path would need different handling
            // For now, web uploads via bytes are supported
          }
        }
      }

      // Add removed document URLs
      if (removedDocumentUrls != null && removedDocumentUrls.isNotEmpty) {
        formData.fields.add(
          MapEntry('remove_documents', jsonEncode(removedDocumentUrls)),
        );
      }

      // 📝 LOG FORM DATA CONTENTS FOR DEBUGGING
      log('┌─────────────────────────────────────────────────────────────');
      log('│ 📤 PATCH REQUEST TO: /bookings/$bookingId/');
      log('├─────────────────────────────────────────────────────────────');
      log('│ 📋 FORM FIELDS (${formData.fields.length} fields):');
      for (final field in formData.fields) {
        // Truncate very long values for readability
        final value = field.value.length > 500
            ? '${field.value.substring(0, 500)}... (truncated, ${field.value.length} chars total)'
            : field.value;
        log('│   ${field.key}: $value');
      }
      if (formData.files.isNotEmpty) {
        log('├─────────────────────────────────────────────────────────────');
        log('│ 📎 FILES (${formData.files.length} files):');
        for (final file in formData.files) {
          log(
            '│   ${file.key}: ${file.value.filename} (${file.value.length} bytes)',
          );
        }
      }
      log('└─────────────────────────────────────────────────────────────');

      final response = await _dio.patch(
        _endpoint.updateDetails(bookingId),
        data: formData,
        options: Options(contentType: 'multipart/form-data'),
      );

      log(
        'update booking partial response: ${response.realUri.toString()}, data: ${response.data}',
      );
      return CustomResponseModel.fromJson(response.data);
    } catch (e, stack) {
      log('Error updating booking partial: $e', stackTrace: stack);
      rethrow;
    }
  }

  Future<CustomResponseModel> deleteBooking(int bookingId) async {
    try {
      final response = await _dio.delete(_endpoint.bookingDetailV3(bookingId));
      log(
        'delete booking response: ${response.realUri.toString()}, data: ${response.data}',
      );
      return CustomResponseModel.fromJson(response.data);
    } catch (e, stack) {
      log('Error deleting booking: $e', stackTrace: stack);
      rethrow;
    }
  }

  Future<CustomResponseModel> cancelBooking({required int bookingId}) async {
    try {
      // Update delivery status to cancelled
      final response = await _dio.patch(
        _endpoint.updateDeliveryStatus(bookingId),
        data: {'delivery_status': 'cancelled'},
      );
      log(
        'cancel booking response: ${response.realUri.toString()}, data: ${response.data}',
      );

      return CustomResponseModel.fromJson(response.data);
    } catch (e, stack) {
      log('Error cancelling booking: $e', stackTrace: stack);
      rethrow;
    }
  }

  Future<CustomResponseModel> fetchBookingsPagination({
    required LoadBookingType status,
    required int page,
    String? startDate,
    String? endDate,
    String? searchQuery,
  }) async {
    try {
      final response = await _dio.get(
        _endpoint.bookingsV3,
        queryParameters: {
          'page': page,
          'status': status.value, // upcoming, completed, past, future, all
          'search': searchQuery,
          'start_date': startDate?.formatToUiDate(),
          'end_date': endDate?.formatToUiDate(), //End date is optional
        },
      );
      log(response.realUri.toString());
      // log('fetch bookings response: ${response.realUri.toString()}, data: ${response.data}');
      return CustomResponseModel.fromJson(response.data);
    } catch (e, stack) {
      log('Error fetching bookings: $e', stackTrace: stack);
      rethrow;
    }
  }

  Future<CustomResponseModel> fetchDesktopBookingsPagination({
    required BookingListFilter status,
    String? searchQuery,
    String? startDate,
    String? endDate,
    String? purchaseMode,
    int page = 1,
    String? nextPageUrl,
  }) async {
    try {
      final response = await _dio.get(
        nextPageUrl ?? _endpoint.desktopList,
        queryParameters: nextPageUrl != null
            ? null
            : {
                'status': status.value,
                if (searchQuery != null && searchQuery.isNotEmpty)
                  'search': searchQuery,
                if (startDate != null && startDate.isNotEmpty)
                  'start_date': startDate,
                if (endDate != null && endDate.isNotEmpty) 'end_date': endDate,
                if (purchaseMode != null && purchaseMode.isNotEmpty)
                  'purchase_mode': purchaseMode,
                'page': page,
              },
      );
      log('Desktop bookings API: ');
      return CustomResponseModel.fromJson(response.data);
    } catch (e, stack) {
      log('Error fetching desktop bookings: ', stackTrace: stack);
      rethrow;
    }
  }

  Future<CustomResponseModel> fetchPaymentHistory(int bookingId) async {
    try {
      final response = await _dio.get(_endpoint.paymentHistory(bookingId));
      log(
        'fetch payment history response: ${response.realUri.toString()}, data: ${response.data}',
      );
      return CustomResponseModel.fromJson(response.data);
    } catch (e, stack) {
      log('Error fetching payment history: $e', stackTrace: stack);
      rethrow;
    }
  }

  /// Saves an old booking from the order form's request.
  Future<CustomResponseModel> recordOldBooking(
    OldBookingCreateRequestModel booking,
  ) => _postOldBooking(booking.toJson());

  Future<CustomResponseModel> createOldBooking(
    BookingRequestModel bookingData,
  ) => _postOldBooking(bookingData.toBookingJson());

  Future<CustomResponseModel> _postOldBooking(Map<String, dynamic> data) async {
    try {
      log('request old booking data: $data');
      final response = await _dio.post(_endpoint.oldBookings, data: data);

      log(
        'add old bookings response: ${response.realUri.toString()}, data: ${response.data}',
      );
      return CustomResponseModel.fromJson(response.data);
    } catch (e, stack) {
      log('Error creating old booking: $e', stackTrace: stack);
      rethrow;
    }
  }

  Future<CustomResponseModel?> downloadBookingInvoice({
    required int bookingId,
    required String filePath,
  }) async {
    try {
      final url = _endpoint.downloadBookingInvoice(bookingId);
      log('Downloading booking invoice from: $url');

      final response = await _dio.get(
        url,
        options: Options(
          responseType: ResponseType.bytes,
          followRedirects: false,
          validateStatus: (status) => status! < 500,
        ),
      );

      if (response.statusCode == 200) {
        if (kIsWeb) {
          // For web, trigger browser download
          final fileName = filePath.split('/').last;
          downloadFileWeb(response.data, fileName);
          log('Invoice download triggered for web: $fileName');
        } else {
          // For mobile/desktop, save to file
          final file = File(filePath);
          await file.writeAsBytes(response.data);
          log('Invoice downloaded successfully to: $filePath');
        }
        return null; // Success, no error
      } else {
        log('Error downloading invoice: ${response.statusCode}');
        return CustomResponseModel(
          status: CustomResponseStatus.error,
          message: 'Failed to download invoice',
          devMessage: 'HTTP ${response.statusCode}',
          meta: null,
          data: null,
        );
      }
    } catch (e, stack) {
      log('Error downloading booking invoice: $e', stackTrace: stack);
      return CustomResponseModel(
        status: CustomResponseStatus.error,
        message: 'Failed to download invoice',
        devMessage: e.toString(),
        meta: null,
        data: null,
      );
    }
  }

  /// Send invoice to WhatsApp - returns the invoice data for display
  Future<CustomResponseModel> sendInvoice({
    required int bookingId,
    bool sendWhatsApp = true,
  }) async {
    try {
      // Use the correct endpoint format: /api/v5/bookings/bookings/send-invoice/{id}/
      final url = _endpoint.sendBookingInvoice(bookingId);
      log('Sending booking invoice from: $url');

      final response = await _dio.get(
        url,
        queryParameters: {'send_whatsapp': sendWhatsApp},
        options: Options(responseType: ResponseType.bytes),
      );
      log('Send invoice response: ${response.realUri.toString()}');

      final contentType =
          response.headers.value(Headers.contentTypeHeader) ?? '';

      // When send_whatsapp=false the API streams back a PDF — treat as success.
      if (contentType.contains('application/pdf')) {
        log(
          'Received PDF response (${response.data.length} bytes) — invoice ready',
        );
        return CustomResponseModel(
          status: CustomResponseStatus.success,
          message: 'Invoice sent successfully',
          devMessage: 'PDF response received',
          meta: null,
          data: null,
        );
      }

      // JSON response — decode bytes then parse.
      final jsonStr = utf8.decode(response.data as List<int>);
      final decoded = jsonDecode(jsonStr) as Map<String, dynamic>;
      return CustomResponseModel.fromJson(decoded);
    } catch (e, stack) {
      log('Error sending booking invoice: $e', stackTrace: stack);
      // Don't rethrow - just log and return success to prevent blocking
      return CustomResponseModel(
        status: CustomResponseStatus.success,
        message: 'Invoice processing',
        devMessage: 'Error logged: $e',
        meta: null,
        data: null,
      );
    }
  }

  /// Get invoice PDF bytes for viewing/downloading
  /// Requests the booking PDF report, waits for the server-side task to
  /// finish and returns the generated file's bytes.
  Future<Uint8List> downloadBookingReportPdf(
    BookingReportRequestModel request, {
    CancellationToken? cancelToken,
  }) async {
    try {
      final res = await _dio.post(
        ApiEndpoints.pdf.generateBookingsPdfLink,
        data: request.toJson(),
        cancelToken: cancelToken?.dioToken,
      );
      log('Generate booking report: ${res.realUri}, ${res.statusCode}');
      return await PdfReportDownloader.resolveAndDownload(
        dio: _dio,
        response: CustomResponseModel.fromJson(res.data),
        statusPath: ApiEndpoints.pdf.downloadPdfUsingTaskId,
        reportLabel: 'booking report',
        cancelToken: cancelToken,
      );
    } catch (e, stack) {
      log('Error downloading booking report: $e', stackTrace: stack);
      rethrow;
    }
  }

  Future<Uint8List> getInvoicePdfBytes(int bookingId) async {
    try {
      final url = _endpoint.sendBookingInvoice(bookingId);
      log('Fetching booking invoice PDF from: $url');

      final response = await _dio.get(
        url,
        queryParameters: {'send_whatsapp': false},
        options: Options(
          responseType: ResponseType.bytes,
          followRedirects: false,
          validateStatus: (status) => status! < 500,
        ),
      );

      if (response.statusCode == 200) {
        log(
          'Invoice PDF fetched successfully, size: ${response.data.length} bytes',
        );
        return Uint8List.fromList(response.data as List<int>);
      } else {
        // Decode the JSON error body from bytes to show the actual backend message
        String errorMessage =
            'Failed to fetch invoice (HTTP ${response.statusCode})';
        try {
          final jsonStr = utf8.decode(response.data as List<int>);
          final jsonBody = jsonDecode(jsonStr) as Map<String, dynamic>;
          final msg = jsonBody['message'] as String?;
          final devMsg = jsonBody['dev_message'] as String?;
          if (msg != null && msg.isNotEmpty) {
            errorMessage = msg;
            log('Backend error: $msg | dev: $devMsg');
          }
        } catch (_) {}
        log(
          'Error fetching invoice PDF: ${response.statusCode} - $errorMessage',
        );
        throw errorMessage;
      }
    } catch (e, stack) {
      log('Error fetching booking invoice PDF: $e', stackTrace: stack);
      rethrow;
    }
  }

  /// Add refund to a booking
  Future<CustomResponseModel> addRefund({
    required int bookingId,
    required int amount,
    required int accountId,
    String? refundReason,
    String? paymentDate,
  }) async {
    try {
      final response = await _dio.post(
        _endpoint.addRefund(bookingId),
        data: {
          'amount': amount,
          'account_id': accountId,
          'refund_reason': ?refundReason,
          'date': ?paymentDate,
        },
      );

      log(
        'add refund response: ${response.realUri.toString()}, data: ${response.data}',
      );
      return CustomResponseModel.fromJson(response.data);
    } catch (e, stack) {
      log('Error adding refund: $e', stackTrace: stack);
      throw e;
    }
  }

  Future<CustomResponseModel> deleteRefund({
    required int bookingId,
    required int refundId,
  }) async {
    try {
      final response = await _dio.delete(
        _endpoint.deleteRefund(bookingId: bookingId, refundId: refundId),
      );
      log(
        'delete refund response: ${response.realUri.toString()}, data: ${response.data}',
      );
      return CustomResponseModel.fromJson(response.data);
    } catch (e, stack) {
      log('Error deleting refund: $e', stackTrace: stack);
      throw e;
    }
  }

  Future<CustomResponseModel> updateSecurityRefund({
    required int bookingId,
    int? refundAmount,
    int? deductionAmount,
    required int accountId,
    String? note,
    String? paymentDate,
  }) async {
    try {
      final response = await _dio.post(
        _endpoint.updateSecurityRefund(bookingId),
        data: {
          if (refundAmount != null) 'refund_amount': refundAmount,
          if (deductionAmount != null) 'deduction_amount': deductionAmount,
          'account_id': accountId,
          if (refundAmount != null && note != null) 'refund_reason': note,
          if (deductionAmount != null && note != null) 'deduction_reason': note,
          if (refundAmount != null) 'date': ?paymentDate,
        },
      );

      log(
        'update security refund response: ${response.realUri.toString()}, data: ${response.data}',
      );
      return CustomResponseModel.fromJson(response.data);
    } catch (e, stack) {
      log('Error updating security refund: $e', stackTrace: stack);
      throw e;
    }
  }

  Future<CustomResponseModel> deleteSecurityRefundedPayment({
    required int refundId,
  }) async {
    try {
      final response = await _dio.delete(
        _endpoint.deleteSecurityRefundedPayment(refundId: refundId),
      );
      log(
        'delete security refunded payment response: ${response.realUri.toString()}, data: ${response.data}',
      );
      return CustomResponseModel.fromJson(response.data);
    } catch (e, stack) {
      log('Error deleting security refunded payment: $e', stackTrace: stack);
      throw e;
    }
  }

  Future<CustomResponseModel> updatePartialReturn({
    required int bookingId,
    required List<int> returnedProductIds,
    required List<int> notReturnedProductIds,
    required String? newReturnDate,
  }) async {
    try {
      final response = await _dio.post(
        _endpoint.updatePartialReturn(bookingId),
        data: {
          'returned_items': returnedProductIds,
          'not_returned_items': notReturnedProductIds,
          'expected_return_date': ?newReturnDate,
        },
      );

      log(
        'update partial return response: ${response.realUri.toString()}, \nrequest body: ${response.requestOptions.data}, \nresponse data: ${response.data}',
      );
      return CustomResponseModel.fromJson(response.data);
    } catch (e, stack) {
      log('Error updating partial return: $e', stackTrace: stack);
      rethrow;
    }
  }
}
