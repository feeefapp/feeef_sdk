import 'dart:developer' as developer;

import 'package:dio/dio.dart';

import 'package:feeef/billing/billing_prices.dart';
import 'package:feeef/core/list_response.dart';
import 'package:feeef/core/model_repository.dart';
import 'package:feeef/core/validation/validation_exception.dart';
import 'package:feeef/interfaces/embadded/store.dart' as embadded;
import 'package:feeef/interfaces/embadded/store_summary.dart';
import 'package:feeef/interfaces/embadded/store_order_status_counts.dart';
import 'package:feeef/mixins/repository_mixins.dart';
import 'package:feeef/orders/models/lite_orders_report.dart';
import 'package:feeef/stores/models/store.dart';
import 'package:feeef/stores/store_invites_repository.dart';

/// Repository for Store CRUD and store-specific API (members, domain, subscription).
///
/// Use when you need to list/create/update/delete stores, manage members and invites,
/// attach custom domains, or handle subscription (upgrade, charge, pay due, IAP).
/// Composes [ModelCreateMixin], [ModelFindMixin], [ModelListMixin], [ModelUpdateMixin], [ModelDeleteMixin].
class StoreRepository extends ModelRepository<Store>
    with
        ModelCreateMixin<Store, StoreCreate>,
        ModelFindMixin<Store>,
        ModelListMixin<Store>,
        ModelUpdateMixin<Store, StoreUpdate>,
        ModelDeleteMixin<Store> {
  StoreRepository({required super.client}) : super(table: 'stores');

  @override
  StoreCreate createFromJson(json) => StoreCreate.fromJson(json);

  @override
  Map<String, dynamic> createToJson(StoreCreate model) => model.toJson();

  @override
  Store modelFromJson(json) {
    if (json["integrations"] is List) {
      json["integrations"] = null;
    }
    return Store.fromJson(json);
  }

  @override
  Map<String, dynamic> modelToJson(Store model) => model.toJson();

  @override
  StoreUpdate updateFromJson(json) => StoreUpdate.fromJson(json);

  @override
  Map<String, dynamic> updateToJson(StoreUpdate model) => model.toJson();

  /// Lists stores accessible to the current user. Optional [userId] filter, [page]/[offset]/[limit] for paging.
  /// Returns [ListResponse] of [Store]. Use when building store pickers or dashboards.
  ///
  /// Sends `user` (not `user_id`) so backend [StoreFilter.user] includes owned + member stores.
  @override
  Future<ListResponse<Store>> list({
    String? userId,
    int? page,
    int? offset,
    int? limit,
    Map<String, dynamic>? params,
  }) {
    return super.list(
      page: page,
      offset: offset,
      limit: limit,
      params: {if (userId != null) 'user': userId, ...?params},
    );
  }

  /// Backfill `projectId` for legacy stores (finance/inventory). Returns the updated store.
  Future<Store> ensureProject({required String id}) async {
    final response = await client.post('/$table/$id/ensure-project');
    final data = response.data;
    if (data is Map<String, dynamic> && data['store'] is Map<String, dynamic>) {
      return modelFromJson(data['store']);
    }
    throw StateError('Invalid ensure-project response');
  }

  /// Store summary metrics for [id] in the optional [from]–[to] date range. Returns [StoreSummary].
  Future<StoreSummary> summary({
    required String id,
    DateTime? from,
    DateTime? to,
  }) async {
    final response = await client.get(
      '/$table/$id/summary',
      queryParameters: {
        if (from != null) 'from': from.toString(),
        if (to != null) 'to': to.toString(),
      },
    );
    return StoreSummary.fromJson(response.data);
  }

  /// Resolved checkout address rules of store [storeId] for ISO-2 [country].
  /// Public; no auth. `GET /stores/:storeId/address-rules?country=XX`.
  Future<StoreAddressRules> addressRules(
    String storeId, {
    required String country,
  }) async {
    final response = await client.get(
      '/$table/$storeId/address-rules',
      queryParameters: {'country': country},
    );
    return StoreAddressRules.fromJson(
      Map<String, dynamic>.from(response.data as Map),
    );
  }

  /// All-time operational order status counts for the orders tab badges.
  Future<StoreOrderStatusCounts> orderStatusCounts({required String id}) async {
    final response = await client.get('/$table/$id/orders/status-counts');
    return StoreOrderStatusCounts.fromJson(
      Map<String, dynamic>.from(response.data as Map),
    );
  }

  /// Order counts by date for store [id]. Returns map of date → count. Use for charts.
  Future<Map<DateTime, int>> chart({required String id}) async {
    final response = await client.get('/$table/$id/chart');
    developer.log('${response.data["orders"]}');
    Map<DateTime, int> chartData = {};
    for (var key in (response.data["orders"] as Map).keys) {
      chartData[DateTime.parse(key)] = int.parse(
        response.data["orders"][key].toString(),
      );
    }
    var chartData0 = chartData.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));
    return Map.fromEntries(chartData0.map((e) => MapEntry(e.key, e.value)));
  }

  /// Lite orders report for store [id] (auth required).
  Future<LiteOrdersReport> liteOrdersReport({required String id}) async {
    final response = await client.get('/$table/$id/analytics/lor');
    return LiteOrdersReport.fromApiResponse(response.data);
  }

  /// Batch store LOR for dashboard lists — returns only stores the caller may view.
  Future<Map<String, LiteOrdersReport>> liteOrdersReportBatch({
    required List<String> storeIds,
  }) async {
    if (storeIds.isEmpty) return {};
    final response = await client.post(
      '/$table/analytics/lor/batch',
      data: {'storeIds': storeIds},
    );
    final body = response.data;
    final out = <String, LiteOrdersReport>{};
    if (body is! Map) return out;
    final map = Map<String, dynamic>.from(body);
    final lorMap = map['lor'];
    if (lorMap is! Map) return out;
    for (final entry in lorMap.entries) {
      final value = entry.value;
      if (value is Map) {
        out['${entry.key}'] = LiteOrdersReport.fromJson(
          Map<String, dynamic>.from(value),
        );
      }
    }
    return out;
  }

  Future<embadded.StoreMember> addMember({
    String? name,
    required String storeId,
    required String email,
    required embadded.StoreMemberRole role,
    Map<String, dynamic>? metadata = const {},
    List<String>? scopes,
  }) async {
    try {
      var res = await client.post(
        '/$table/$storeId/members',
        data: {
          'email': email,
          'role': role.name,
          if (name != null) 'name': name,
          if (metadata != {}) 'metadata': metadata,
          if (scopes != null && scopes.isNotEmpty) 'scopes': scopes,
        },
      );
      var storeMember = embadded.StoreMember.fromJson(res.data);
      return storeMember;
    } on DioException catch (e) {
      if (e.response?.statusCode == 422) {
        var errors = FeeefValidationException.fromJson(e.response?.data);
        throw errors;
      }
      rethrow;
    }
  }

  Future<embadded.StoreMember> editMember({
    String? name,
    required String storeId,
    required String memberId,
    embadded.StoreMemberRole? role,
    Map<String, dynamic>? metadata = const {},
    List<String>? scopes,
  }) async {
    try {
      var res = await client.put(
        '/$table/$storeId/members/$memberId',
        data: {
          if (name != null) 'name': name,
          if (role != null) 'role': role.name,
          // Use isNotEmpty — `metadata != {}` is unreliable across Map instances.
          if (metadata != null && metadata.isNotEmpty) 'metadata': metadata,
          if (scopes != null) 'scopes': scopes,
        },
      );
      var storeMember = embadded.StoreMember.fromJson(res.data);
      return storeMember;
    } on DioException catch (e) {
      if (e.response?.statusCode == 422) {
        var errors = FeeefValidationException.fromJson(e.response?.data);
        throw errors;
      }
      rethrow;
    }
  }

  Future<void> removeMember({
    required String storeId,
    required String memberId,
  }) async {
    try {
      await client.delete('/$table/$storeId/members/$memberId');
    } on DioException catch (e) {
      if (e.response?.statusCode == 422) {
        var errors = FeeefValidationException.fromJson(e.response?.data);
        throw errors;
      }
      rethrow;
    }
  }

  /// Store invites sub-repo. Use [ff.stores.invites.list], [ff.stores.invites.create], etc.
  StoreInvitesRepository get invites =>
      StoreInvitesRepository(client: client, table: table);

  Future<Map<String, dynamic>> addCustomDomain({
    required String storeId,
    required String name,
  }) async {
    final res = await client.post(
      '/$table/$storeId/domain',
      data: {'name': name},
    );
    return Map<String, dynamic>.from(res.data as Map);
  }

  Future<Map<String, dynamic>> getCustomDomainStatus({
    required String storeId,
  }) async {
    final res = await client.get('/$table/$storeId/domain/status');
    return Map<String, dynamic>.from(res.data as Map);
  }

  Future<Map<String, dynamic>> verifyCustomDomain({
    required String storeId,
  }) async {
    final res = await client.post('/$table/$storeId/domain/verify');
    return Map<String, dynamic>.from(res.data as Map);
  }

  Future<Map<String, dynamic>> checkCustomDomainVerification({
    required String storeId,
  }) async {
    final res = await client.get('/$table/$storeId/domain/verification-check');
    return Map<String, dynamic>.from(res.data as Map);
  }

  Future<Map<String, dynamic>> checkDnsRecords({
    required String storeId,
    required String method,
  }) async {
    final res = await client.post(
      '/$table/$storeId/domain/check-dns',
      data: {'method': method},
    );
    return Map<String, dynamic>.from(res.data as Map);
  }

  Future<Map<String, dynamic>> removeCustomDomain({
    required String storeId,
  }) async {
    final res = await client.delete('/$table/$storeId/domain');
    return Map<String, dynamic>.from(res.data as Map);
  }

  /// Upgrades or renews a store's subscription. Optional [code] for a promo code.
  Future<void> upgrade({
    required String id,
    required StoreSubscriptionType plan,
    required int months,
    String? code,
  }) async {
    try {
      await client.post(
        '/$table/$id/subscription/upgrade',
        data: {
          'plan': plan.name,
          'months': months,
          if (code != null && code.isNotEmpty) 'code': code,
        },
      );
    } on DioException catch (e) {
      if (e.response?.statusCode == 422) {
        var errors = FeeefValidationException.fromJson(e.response?.data);
        throw errors;
      }
      rethrow;
    }
  }

  /// What every plan term and paid integration costs this store's owner now,
  /// with running sales and an optional promo [code] applied.
  Future<BillingPrices> billingPrices({
    required String storeId,
    String? code,
  }) async {
    final response = await client.get(
      '/$table/$storeId/billing/prices',
      queryParameters: {
        if (code != null && code.trim().isNotEmpty) 'code': code.trim(),
      },
    );
    return BillingPrices.fromJson(
      Map<String, dynamic>.from(response.data as Map),
    );
  }

  Future<void> charge({required String id, required int points}) async {
    try {
      await client.post(
        '/$table/$id/subscription/charge',
        data: {'points': points},
      );
    } on DioException catch (e) {
      if (e.response?.statusCode == 422) {
        var errors = FeeefValidationException.fromJson(e.response?.data);
        throw errors;
      }
      rethrow;
    }
  }

  /// Subscribe to a paid integration (wallet charge).
  Future<Map<String, dynamic>> subscribeIntegration({
    required String storeId,
    required String integrationId,
  }) async {
    final res = await client.post(
      '/$table/$storeId/integrations/subscription/subscribe',
      data: {'integrationId': integrationId},
    );
    return Map<String, dynamic>.from(res.data as Map);
  }

  /// Cancel auto-renew for a paid integration.
  Future<Map<String, dynamic>> cancelIntegrationSubscription({
    required String storeId,
    required String integrationId,
  }) async {
    final res = await client.post(
      '/$table/$storeId/integrations/subscription/cancel',
      data: {'integrationId': integrationId},
    );
    return Map<String, dynamic>.from(res.data as Map);
  }

  /// Activates the store after trial (requires min wallet top-up on server).
  Future<Map<String, dynamic>> activateStore({required String storeId}) async {
    try {
      final response = await client.post(
        '/$table/$storeId/subscription/activate',
      );
      return response.data as Map<String, dynamic>;
    } on DioException catch (e) {
      if (e.response?.statusCode == 422) {
        throw FeeefValidationException.fromJson(e.response?.data);
      }
      rethrow;
    }
  }

  /// Pays [amount] due points. `payWith: 'checkout'` returns
  /// `{payWith: 'cloud', invoiceId, checkoutUrl, amount}`: open the URL and poll
  /// [dueInvoiceStatus]. [idempotencyKey] makes a retried tap reuse the same payment.
  Future<Map<String, dynamic>> payDue({
    required String storeId,
    required double amount,
    String? payWith,
    String? returnUrl,
    String? idempotencyKey,
  }) async {
    try {
      final response = await client.post(
        '/$table/$storeId/subscription/payDue',
        data: {'amount': amount, 'payWith': ?payWith, 'returnUrl': ?returnUrl},
        options: idempotencyKey == null
            ? null
            : Options(headers: {'Idempotency-Key': idempotencyKey}),
      );
      return Map<String, dynamic>.from(response.data as Map);
    } on DioException catch (e) {
      if (e.response?.statusCode == 422) {
        var errors = FeeefValidationException.fromJson(e.response?.data);
        throw errors;
      }
      rethrow;
    }
  }

  /// Status of a store-due Cloud invoice opened by [payDue] with `payWith: 'checkout'`:
  /// `{invoiceId, status, paid, points, amount, remainingDue}`.
  Future<Map<String, dynamic>> dueInvoiceStatus({
    required String storeId,
    required String invoiceId,
  }) async {
    try {
      final response = await client.get(
        '/$table/$storeId/subscription/due-invoices/$invoiceId',
      );
      return Map<String, dynamic>.from(response.data as Map);
    } on DioException catch (e) {
      if (e.response?.statusCode == 422) {
        var errors = FeeefValidationException.fromJson(e.response?.data);
        throw errors;
      }
      rethrow;
    }
  }

  /// Buys / renews a plan through Feeef Cloud billing.
  ///
  /// `payWith: 'wallet'` debits now → `{payWith: 'wallet', subscription}`.
  /// `checkout` → `{payWith: 'cloud', invoiceId, checkoutUrl, amount}`: open the URL (every
  /// gateway + manual method with proof upload) and poll [planInvoiceStatus].
  Future<Map<String, dynamic>> planCheckout({
    required String storeId,
    required String plan,
    required int months,
    String? code,
    String payWith = 'checkout',
    String? paymentMethod,
    String? returnUrl,
    String? idempotencyKey,
  }) async {
    try {
      final response = await client.post(
        '/$table/$storeId/subscription/checkout',
        data: {
          'plan': plan,
          'months': months,
          'payWith': payWith,
          'code': ?code,
          'paymentMethod': ?paymentMethod,
          'returnUrl': ?returnUrl,
        },
        options: idempotencyKey == null
            ? null
            : Options(headers: {'Idempotency-Key': idempotencyKey}),
      );
      return Map<String, dynamic>.from(response.data as Map);
    } on DioException catch (e) {
      if (e.response?.statusCode == 422) {
        throw FeeefValidationException.fromJson(e.response?.data);
      }
      rethrow;
    }
  }

  /// Status of a plan invoice opened by [planCheckout]:
  /// `{invoiceId, status, paid, amount, subscription}`.
  Future<Map<String, dynamic>> planInvoiceStatus({
    required String storeId,
    required String invoiceId,
  }) async {
    final response = await client.get(
      '/$table/$storeId/subscription/invoices/$invoiceId',
    );
    return Map<String, dynamic>.from(response.data as Map);
  }

  Future<void> buyMonthWithIap({
    required String storeId,
    required String platform,
    required String productId,
    required String transactionId,
    required String verificationData,
    String? originalTransactionId,
    String? bundleId,
    String? packageName,
  }) async {
    try {
      await client.post(
        '/$table/$storeId/subscription/buyMonthWithIap',
        data: {
          'storeId': storeId,
          'platform': platform,
          'productId': productId,
          'transactionId': transactionId,
          'verificationData': verificationData,
          if (originalTransactionId != null)
            'originalTransactionId': originalTransactionId,
          if (bundleId != null) 'bundleId': bundleId,
          if (packageName != null) 'packageName': packageName,
        },
      );
    } on DioException catch (e) {
      if (e.response?.statusCode == 422) {
        var errors = FeeefValidationException.fromJson(e.response?.data);
        throw errors;
      }
      rethrow;
    }
  }
}
