import 'dart:developer' as developer;

import 'package:dio/dio.dart';
import 'package:feeef/core/list_response.dart';
import 'package:feeef/core/resource_repository.dart';
import 'package:feeef/orders/models/lite_orders_report.dart';
import 'package:feeef/products/models/product.dart';
import 'package:feeef/products/models/product_report.dart';

/// Repository for Product CRUD, list with filters, sells chart, and report.
///
/// Use when you need to manage products (create, find, list, update, delete), get
/// sells over time, or fetch a product report. Extends [ResourceRepository].
class ProductRepository
    extends ResourceRepository<Product, ProductCreate, ProductUpdate> {
  ProductRepository({required super.client}) : super(table: 'products');

  @override
  ProductCreate createFromJson(json) => ProductCreate.fromJson(json);

  @override
  Map<String, dynamic> createToJson(ProductCreate model) => model.toJson();

  @override
  Product modelFromJson(json) => Product.fromJson(json);

  @override
  Map<String, dynamic> modelToJson(Product model) => model.toJson();

  @override
  ProductUpdate updateFromJson(json) => ProductUpdate.fromJson(json);

  @override
  Map<String, dynamic> updateToJson(ProductUpdate model) => model.toJson();

  /// List products with optional [storeId], [filterParams], [searchQuery], and paging. Returns [ListResponse] of [Product].
  @override
  Future<ListResponse<Product>> list({
    String? storeId,
    Map<String, dynamic>? filterParams,
    String? searchQuery,
    int? page,
    int? offset,
    int? limit,
    Map<String, dynamic>? params,
  }) {
    final Map<String, dynamic> merged = {
      if (params != null) ...params,
      if (storeId != null) 'store_id': storeId,
      if (filterParams != null) ...filterParams,
      if (filterParams == null && searchQuery?.isNotEmpty == true)
        'q': searchQuery,
    };
    return super.list(page: page, offset: offset, limit: limit, params: merged);
  }

  Future<Map<DateTime, int>> sells({
    required String productId,
    required String storeId,
  }) async {
    try {
      final response = await client.get(
        '/stores/$storeId/$table/$productId/sells',
      );
      developer.log('${response.data}');
      var sells = (response.data as Map).map(
        (key, value) =>
            MapEntry(DateTime.parse(key), int.tryParse(value.toString()) ?? 0),
      );
      return sells;
    } catch (e) {
      rethrow;
    }
  }

  Future<ProductReport> report({
    required String productId,
    required String storeId,
  }) async {
    try {
      final response = await client.get(
        '/stores/$storeId/$table/$productId/report',
      );
      return ProductReport.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Lite orders report for [productId] in [storeId].
  Future<LiteOrdersReport> liteOrdersReport({
    required String productId,
    required String storeId,
  }) async {
    final response = await client.get(
      '/stores/$storeId/$table/$productId/analytics/lor',
    );
    return LiteOrdersReport.fromApiResponse(response.data);
  }

  // ── Digital products: private files and the license key pool ──

  String _product(String storeId, String productId) =>
      '/stores/$storeId/$table/$productId';

  DigitalDelivery _digital(Response<dynamic> response) =>
      DigitalDelivery.fromJson(
        Map<String, dynamic>.from((response.data as Map)['digital'] as Map),
      );

  /// Sends [bytes] straight to private storage, then lists the file on the product.
  Future<DigitalDelivery> uploadDigitalFile({
    required String storeId,
    required String productId,
    required String name,
    required int size,
    required String mime,
    required Stream<List<int>> bytes,
    ProgressCallback? onProgress,
  }) async {
    final meta = {'name': name, 'size': size, 'mime': mime};
    final files = '${_product(storeId, productId)}/digital/files';
    final upload = (await client.post(files, data: meta)).data as Map;
    // The signed URL is not feeef's: no account headers.
    await Dio().put<void>(
      upload['uploadUrl'] as String,
      data: bytes,
      options: Options(
        headers: {
          ...Map<String, dynamic>.from(upload['headers'] as Map),
          Headers.contentLengthHeader: size,
        },
      ),
      onSendProgress: onProgress,
    );
    return _digital(
      await client.post('$files/${upload['id']}/confirm', data: meta),
    );
  }

  /// A download link that works for a few minutes.
  Future<String> digitalFileDownloadUrl({
    required String storeId,
    required String productId,
    required String fileId,
  }) async {
    final response = await client.get(
      '${_product(storeId, productId)}/digital/files/$fileId/download',
    );
    return (response.data as Map)['url'] as String;
  }

  Future<DigitalDelivery> deleteDigitalFile({
    required String storeId,
    required String productId,
    required String fileId,
  }) async => _digital(
    await client.delete(
      '${_product(storeId, productId)}/digital/files/$fileId',
    ),
  );

  /// Masked keys of one [state], and how many there are in each.
  Future<ProductKeysPage> listKeys({
    required String storeId,
    required String productId,
    required ProductKeyState state,
    int page = 1,
    int limit = 50,
  }) async {
    final response = await client.get(
      '${_product(storeId, productId)}/keys',
      queryParameters: {'state': state.name, 'page': page, 'limit': limit},
    );
    return ProductKeysPage.fromJson(
      Map<String, dynamic>.from(response.data as Map),
    );
  }

  /// Blank and duplicate codes are skipped.
  Future<({int added, int skipped})> importKeys({
    required String storeId,
    required String productId,
    required List<String> codes,
  }) async {
    final response = await client.post(
      '${_product(storeId, productId)}/keys',
      data: {'codes': codes},
    );
    final json = response.data as Map;
    return (
      added: (json['added'] as num).toInt(),
      skipped: (json['skipped'] as num).toInt(),
    );
  }

  /// Only a key that is still available.
  Future<void> deleteKey({
    required String storeId,
    required String productId,
    required String keyId,
  }) => client.delete('${_product(storeId, productId)}/keys/$keyId');
}
