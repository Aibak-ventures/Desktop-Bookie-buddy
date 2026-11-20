import 'dart:developer';

import 'package:bookie_buddy_web/core/common/models/custom_response_model/custom_response_model.dart';
import 'package:bookie_buddy_web/core/constants/endpoints/api_endpoints.dart';
import 'package:bookie_buddy_web/core/constants/endpoints/product_endpoints.dart';
import 'package:bookie_buddy_web/features/product/data/models/product_request_model/product_request_model.dart';
import 'package:bookie_buddy_web/utils/error/exceptions/product_exceptions.dart';
import 'package:bookie_buddy_web/utils/network/dio_client/dio_config.dart';
import 'package:dio/dio.dart';

class ProductActionRemoteDatasource {
  final Dio _dio;

  ProductActionRemoteDatasource({required Dio dio}) : _dio = dio;

  ProductEndpoints get _endpoint => ApiEndpoints.products;

  Future<CustomResponseModel> addOrUpdateProduct({
    required ProductRequestModel product,
  }) async {
    try {
      final int? productId = product.productId;
      final bool isAdding = productId == null;

      print('\n🌐 === API CALL START ===');
      print('📍 Product ID: $productId');
      print('📍 Is Adding: $isAdding');
      print('📍 Product Name: ${product.name}');
      print('📍 Has Image: ${product.image != null}');

      final String url = isAdding
          ? _endpoint.productsRoot
          : _endpoint.productById(productId);
      print('📍 URL: $url');
      print('📍 Method: ${isAdding ? 'POST' : 'PATCH'}');

      if (isAdding && product.variants == null) {
        throw 'Please add at least one variant';
      }

      // Upload the image straight to S3 via a presigned URL
      final imageUrl = await _uploadImageToS3(product);

      // Prepare FormData
      print('📦 Preparing FormData...');
      final formData = FormData.fromMap(await product.toFormJson(isAdding));
      if (imageUrl != null && imageUrl.trim().isNotEmpty) {
        formData.fields.add(MapEntry('image_url', imageUrl));
      }

      /// Log form data
      print('\n📋 Form Fields:');
      formData.fields.forEach((field) {
        log('   ${field.key} = ${field.value}');
      });

      print('\n📋 Form Files:');
      formData.files.forEach((file) {
        log(
          '   ${file.key}: ${file.value.filename} (${file.value.length} bytes)',
        );
      });

      // Variants are saved first, one call each; the product is saved only
      // when every variant call succeeded, so a failed one isn't hidden by
      // the product save succeeding.
      if (!isAdding &&
          product.variants != null &&
          product.variants!.isNotEmpty) {
        for (final variant in product.variants!) {
          // New variants created in UI use timestamp IDs; treat them as add calls.
          final isTempVariantId = variant.id >= 1000000000000;
          if (isTempVariantId) {
            print('🆕 Adding new variant during edit: ${variant.attribute}');
            _ensureSuccess(
              await addProductVariants(
                productId: productId,
                attribute: variant.attribute,
                stock: variant.stock,
              ),
              fallback: 'Failed to add variant "${variant.attribute}"',
            );
            continue;
          }

          print('🔄 Updating variant: ${variant.id}');
          _ensureSuccess(
            await updateVariant(
              productId: productId,
              variantId: variant.id,
              updatedAttribute: variant.attribute,
              updatedStock: variant.stock,
              externalQrCode: variant.externalQrCode,
            ),
            fallback: 'Failed to update variant "${variant.attribute}"',
          );
        }
      }

      print('🚀 Sending ${isAdding ? 'POST' : 'PATCH'} request...');
      final res = isAdding
          ? await _dio.post(url, data: formData)
          : await _dio.patch(url, data: formData);

      print('✅ Response Status: ${res.statusCode}');
      print('✅ Response Data: ${res.data}');
      print('🌐 === API CALL END ===\n');

      if (res.statusCode == 413) throw UnknownAppException('Image too large');
      return CustomResponseModel.fromJson(res.data);

      // final res = response[(!isAdding && product.variants != null) ? 1 : 0];

      //   if (res.statusCode == 200 || res.statusCode == 201) {
      //     return;
      //   } else if (res.statusCode == 413) {
      //     throw "Image too large";
      //   } else {
      //     throw res.data['message'] ??
      //         res.data['error'] ??
      //         "Failed to create product";
      //   }
      // } on DioException catch (e, stack) {
      //   log("Dio error: $e", stackTrace: stack);
      //   if (e.response?.statusCode == 413) throw "Image too large";
      //   throw e.response?.data['error'] ??
      //       e.response?.data['message'] ??
      //       "Failed to create product";
    } catch (e, stack) {
      log('Unexpected error: $e', stackTrace: stack);
      rethrow;
    }
  }

  /// Throws the backend's message (or [fallback]) when [response] isn't a
  /// success. An [AppException], so the repository's `safeApiCall` keeps
  /// the message instead of replacing it with a generic one.
  void _ensureSuccess(
    CustomResponseModel response, {
    required String fallback,
  }) {
    if (response.status.isSuccess) return;
    log('Variant save failed: ${response.devMessage}');
    final message = response.message;
    throw UnknownAppException(
      message == null || message.isEmpty ? fallback : message,
    );
  }

  /// Uploads [product]'s image to S3 using a presigned URL and returns the
  /// resulting file URL, or null when there is no image to upload.
  Future<String?> _uploadImageToS3(ProductRequestModel product) async {
    final image = product.image;
    if (image == null) return null;

    if (product.serviceId == null) {
      throw UnknownAppException('Service id is required');
    }

    final imageBytes = await image.readAsBytes();
    final fileName = image.name.trim().isEmpty
        ? 'product_${DateTime.now().millisecondsSinceEpoch}.jpg'
        : image.name;
    final contentType = image.mimeType ?? _imageContentType(fileName);

    final res = await _dio.post(
      _endpoint.generateImageUploadUrl,
      data: {
        'entity_type': 'product',
        'content_type': contentType,
        'file_name': fileName,
        'shop_service_id': product.serviceId,
      },
    );
    final response = CustomResponseModel.fromJson(res.data);
    if (!response.status.isSuccess) {
      log('generate image upload url failed: ${response.devMessage}');
      throw UnknownAppException(response.message ?? 'Failed to upload image');
    }

    final data = response.data as Map<String, dynamic>;
    final uploadUrl = data['upload_url'] as String;
    final fileUrl = data['file_url'] as String;
    // Send every header the backend signed (x-amz-tagging, Cache-Control, ...)
    final requiredHeaders = Map<String, dynamic>.from(
      (data['required_headers'] ?? <String, dynamic>{}) as Map,
    );

    final uploadRes = await DioClient.newDio().put(
      uploadUrl,
      data: imageBytes,
      options: Options(contentType: contentType, headers: requiredHeaders),
    );
    if (uploadRes.statusCode != 200) {
      log('error uploading image to s3 bucket: ${uploadRes.data}');
      throw UnknownAppException('Failed to upload image');
    }
    return fileUrl;
  }

  String _imageContentType(String fileName) {
    final ext = fileName.split('.').last.toLowerCase();
    return switch (ext) {
      'jpg' || 'jpeg' => 'image/jpeg',
      'png' => 'image/png',
      'webp' => 'image/webp',
      'gif' => 'image/gif',
      _ => 'image/$ext',
    };
  }

  Future<CustomResponseModel> addProductVariants({
    required int productId,
    required String attribute,
    required int stock,
  }) async {
    try {
      final res = await _dio.post(
        _endpoint.productVariants(productId),
        data: {
          'attribute': attribute,
          'stock': stock,
          // "price": 250001,
        },
      );
      log(
        'add variant status: ${res.realUri.toString()}, ${res.statusCode}, data: ${res.data}',
      );
      return CustomResponseModel.fromJson(res.data);
    } catch (e, stack) {
      log('add variant error: $e', stackTrace: stack);
      rethrow;
    }
  }

  Future<CustomResponseModel> updateVariant({
    required int productId,
    required int variantId,
    required String? updatedAttribute,
    required int? updatedStock,
    String? externalQrCode,
  }) async {
    try {
      final res = await _dio.patch(
        _endpoint.productVariantById(productId, variantId),
        data: {
          if (updatedAttribute != null) 'attribute': updatedAttribute,
          // "price": 250001,
          if (updatedStock != null) 'stock': updatedStock,
          if (externalQrCode != null) 'external_qr_code': externalQrCode,
        },
      );
      log(
        'update variant status: ${res.realUri.toString()}, ${res.statusCode}, data: ${res.data}',
      );
      return CustomResponseModel.fromJson(res.data);
    } catch (e, stack) {
      log('update variant error: $e', stackTrace: stack);
      rethrow;
    }
  }

  Future<CustomResponseModel> deleteProduct({
    required int productId,
    int? variantId,
  }) async {
    try {
      final res = await _dio.delete(
        _endpoint.productOrVariant(productId, variantId: variantId),
      );
      return CustomResponseModel.fromJson(res.data);
    } catch (e, stack) {
      log('Delete product error: $e', stackTrace: stack);
      rethrow;
    }
  }

  Future<CustomResponseModel> transferProductToAnotherShop({
    required int fromVariantId,
    required int toShopId,
    required int transferQuantity,
    int? toProductId,
  }) async {
    try {
      final res = await _dio.post(
        _endpoint.transferStock,
        data: {
          'from_variant_id': fromVariantId,
          'to_shop_id': toShopId,
          if (toProductId != null) 'to_product_id': toProductId, //destination product id, if null, a new product will create in the destination
          'transfer_quantity': transferQuantity,
        },
      );

      log(
        'transfer product status: ${res.realUri.toString()}, ${res.statusCode}, data: ${res.data}',
      );

      return CustomResponseModel.fromJson(res.data);
    } catch (e, stack) {
      log('transfer product error: $e', stackTrace: stack);
      rethrow;
    }
  }
}
