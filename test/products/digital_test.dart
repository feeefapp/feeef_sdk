import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:feeef/feeef.dart';
import 'package:feeef/interfaces/helpers.dart';
import 'package:feeef/products/models/product.dart';
import 'package:test/test.dart';

class _Api implements HttpClientAdapter {
  _Api(this.answer);
  final Object? Function(RequestOptions request) answer;
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return ResponseBody.fromString(
      jsonEncode(answer(options)),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Dio _dio(_Api api) => Dio()..httpClientAdapter = api;

void main() {
  const digital = {
    'files': [
      {'id': 'f1', 'name': 'a.pdf', 'size': 12, 'mime': 'application/pdf'},
    ],
    'links': [
      {'id': 'l1', 'label': 'Group', 'url': 'https://t.me/x'},
    ],
    'keys': true,
    'instructions': 'Hi {{customer_name}}',
  };

  test('files are read but never sent back with the product', () {
    final value = DigitalDelivery.fromJson(digital);
    expect(value.files.single.name, 'a.pdf');
    final sent = jsonDecode(
      jsonEncode(ProductUpdate(digital: value).toUpdateJson()),
    ) as Map;
    expect(sent['digital'], {
      'links': digital['links'],
      'keys': true,
      'instructions': 'Hi {{customer_name}}',
    });
    expect(
      const ProductUpdate(name: 'x').toUpdateJson().containsKey('digital'),
      isFalse,
    );
  });

  test('keys page', () async {
    final api = _Api(
      (_) => {
        'meta': {'currentPage': 1, 'lastPage': 2},
        'data': [
          {
            'id': 'k1',
            'state': 'delivered',
            'last4': '7QX2',
            'createdAt': '2026-12-20T10:00:00.000Z',
            'deliveredAt': '2026-12-21T10:00:00.000Z',
          },
        ],
        'counts': {'available': 4, 'delivered': 1},
      },
    );
    final page = await ProductRepository(
      client: _dio(api),
    ).listKeys(storeId: 's', productId: 'p', state: ProductKeyState.delivered);
    expect(api.requests.single.path, '/stores/s/products/p/keys');
    expect(api.requests.single.queryParameters['state'], 'delivered');
    expect(page.hasMore, isTrue);
    expect(page.counts[ProductKeyState.available], 4);
    expect(page.counts[ProductKeyState.reserved], 0);
  });

  test('order delivery before and after payment', () {
    expect(
      OrderDigitalDelivery.fromJson({
        'accessUrl': null,
        'revoked': false,
        'deliveredAt': null,
        'items': [],
      }).accessUrl,
      isNull,
    );
    final done = OrderDigitalDelivery.fromJson({
      'accessUrl': 'https://x/access/t',
      'revoked': false,
      'deliveredAt': '2026-12-22T09:30:00.000Z',
      'items': [
        {
          'productId': 'p',
          'name': 'Guide',
          'keys': 1,
          'files': [
            {'id': 'f1'},
          ],
        },
      ],
    });
    expect((done.items.single.keys, done.items.single.files), (1, 1));
  });

  test('deposits: amounts in units, decisions on the right path', () async {
    final api = _Api(
      (request) => request.method == 'GET'
          ? {
              'canReview': true,
              'nextCursor': 'c2',
              'data': [
                {
                  'id': 'dep_1',
                  'state': 'awaiting_review',
                  'amount': '2500500000',
                  'currency': 'DZD',
                  'order': {'id': 'o1', 'customerName': 'Sara'},
                },
              ],
            }
          : <String, dynamic>{},
    );
    final deposits = StoreDepositsRepository(client: _dio(api));
    final page = await deposits.list('s');
    expect(page.data.single.amount, 2500.5);
    expect(page.data.single.state, StoreDepositState.awaitingReview);
    expect(page.nextCursor, 'c2');
    await deposits.approve('s', 'dep_1', basis: StoreDepositBasis.ccpStatement);
    expect(api.requests.last.path, '/stores/s/payments/deposits/dep_1/approve');
    expect(api.requests.last.data, {'basis': 'ccp_statement'});
  });
}
