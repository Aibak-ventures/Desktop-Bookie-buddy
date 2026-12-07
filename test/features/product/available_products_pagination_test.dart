import 'dart:typed_data';

import 'package:bookie_buddy_web/features/product/data/datasources/product_query_remote_datasource.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

/// Records each requested URL.
class _RecordingAdapter implements HttpClientAdapter {
  final uris = <Uri>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    uris.add(options.uri);
    return ResponseBody.fromString(
      '{"status": "success", "data": {}}',
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  Future<Uri> fetch({String? nextPageUrl}) async {
    final adapter = _RecordingAdapter();
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test'))
      ..httpClientAdapter = adapter;
    await ProductQueryRemoteDatasource(dio: dio)
        .fetchAvailableProductsPaginated(
          pickupDate: '05-03-2026',
          returnDate: '07-03-2026',
          nextPageUrl: nextPageUrl,
          serviceId: 7,
        );
    return adapter.uris.single;
  }

  test('the first request has no page or cursor', () async {
    final params = (await fetch()).queryParameters;
    expect(params['event_date'], '2026-03-05');
    expect(params.keys, isNot(contains('page')));
    expect(params.keys, isNot(contains('cursor')));
  });

  test('the next link is requested exactly as it is', () async {
    const next =
        'https://api.test/x/?cursor=cD0yMQ%3D%3D&event_date=2026-03-05';
    expect((await fetch(nextPageUrl: next)).toString(), next);
  });
}
