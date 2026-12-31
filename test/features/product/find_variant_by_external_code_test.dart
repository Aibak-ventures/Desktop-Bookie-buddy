import 'dart:typed_data';

import 'package:bookie_buddy_web/features/product/data/datasources/product_action_remote_datasource.dart';
import 'package:bookie_buddy_web/features/product/data/datasources/product_query_remote_datasource.dart';
import 'package:bookie_buddy_web/features/product/data/repositories/product_repository_impl.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_scan_code_entity/product_scan_code_entity.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

/// Answers every request with [body] and records its URL.
class _Adapter implements HttpClientAdapter {
  _Adapter(this.body, this.status);
  final String body;
  final int status;
  Uri? uri;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    uri = options.uri;
    return ResponseBody.fromString(
      body,
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  (ProductRepositoryImpl, _Adapter) repository(
    String body, {
    int status = 200,
  }) {
    final adapter = _Adapter(body, status);
    // Like the app's client on web (DioClient.init), which refuses 404s.
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://api.test',
        validateStatus: (s) => s != null && s >= 200 && s < 400,
      ),
    )..httpClientAdapter = adapter;
    return (
      ProductRepositoryImpl(
        queryDatasource: ProductQueryRemoteDatasource(dio: dio),
        actionDatasource: ProductActionRemoteDatasource(dio: dio),
      ),
      adapter,
    );
  }

  test('finds the variant with the external code', () async {
    // The fields the backend's variant-availability view answers with.
    final (repo, adapter) = repository('''
{"status": "success", "data": {"product": {"id": 1, "name": "Saree",
 "price": 300, "color": null, "category": null, "model": null, "image": null,
 "variants": [{"id": 480, "attribute": "M", "price": null, "stock": 0,
 "remaining_stock": 0, "fabric_length": null, "unique_code": null,
 "external_qr_code": "AB 1#2"}]}}}''');
    expect(await repo.findVariantIdByExternalCode('AB 1#2'), 480);
    expect(
      adapter.uri!.path,
      '/api/v5/bookings/bookings/variant-availability/AB%201%232/',
    );
    expect(adapter.uri!.queryParameters, {
      'identifier_type': 'external_qr',
      'mode': 'sale',
    });
  });

  test('an unknown code is null, another failure throws', () async {
    final (unknown, _) = repository(
      '{"status": "not_found", "message": "Product variant not found."}',
      status: 404,
    );
    expect(await unknown.findVariantIdByExternalCode('1'), isNull);
    final (failing, _) = repository(
      '{"status": "error", "message": "Down"}',
      status: 400,
    );
    expect(failing.findVariantIdByExternalCode('1'), throwsA('Down'));
  });

  group('ProductScanCodeEntity', () {
    test('reads the variant of our labels, in any case', () {
      expect(ProductScanCodeEntity.parse(' S3-P125-V480\n').variantId, 480);
      expect(ProductScanCodeEntity.parse('s3-p125-v480').variantId, 480);
    });

    test('codes with a "." or "/" are not supported', () {
      expect(ProductScanCodeEntity.parse('ABC.01').isSupported, isFalse);
      expect(ProductScanCodeEntity.parse('http://x').isSupported, isFalse);
      expect(ProductScanCodeEntity.parse('AB-01').isSupported, isTrue);
    });

    test('anything else is an external code', () {
      for (final value in ['8901234567890', 'S3-P125', 'S3-PX-V1']) {
        final code = ProductScanCodeEntity.parse(value);
        expect(code.variantId, isNull);
        expect(code.raw, value);
      }
    });
  });
}
