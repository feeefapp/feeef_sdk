import 'package:feeef/finance/recurring.dart';
import 'package:dio/dio.dart';
import 'package:feeef/core/batch_models.dart';
import 'package:feeef/core/list_response.dart';
import 'package:feeef/core/resource_repository.dart';
import 'package:feeef/finance/models/finance_models.dart';
import 'package:feeef/interfaces/helpers.dart';
import 'package:feeef/mixins/repository_batch_mixins.dart';

int? _financeAsInt(dynamic value) {
  if (value == null) return null;
  if (value is int) return value;
  if (value is num) return value.toInt();
  return int.tryParse(value.toString());
}

List<dynamic> _coerceFinanceJsonList(dynamic rawData) {
  if (rawData is List) return rawData;
  if (rawData is Map && rawData.isNotEmpty) {
    if (rawData.values.every((v) => v is Map)) {
      return rawData.values.toList();
    }
  }
  return const [];
}

/// Parses plain arrays and Lucid paginator payloads (`{ meta, data }`).
ListResponse<T> parseFinanceListResponse<T>(
  dynamic body,
  T Function(dynamic) modelFromJson,
) {
  if (body is List) {
    final items = body
        .whereType<Map>()
        .map((e) => modelFromJson(Map<String, dynamic>.from(e)))
        .toList();
    return ListResponse(
      data: items,
      total: items.length,
      page: 1,
      limit: items.length,
    );
  }

  if (body is Map) {
    final map = Map<String, dynamic>.from(body);
    final meta = map['meta'] is Map
        ? Map<String, dynamic>.from(map['meta'] as Map)
        : null;
    final rows = _coerceFinanceJsonList(map['data'])
        .whereType<Map>()
        .map((e) => modelFromJson(Map<String, dynamic>.from(e)))
        .toList();
    return ListResponse(
      data: rows,
      total: _financeAsInt(meta?['total'] ?? map['total']) ?? rows.length,
      page: _financeAsInt(meta?['currentPage'] ?? meta?['current_page']),
      limit: _financeAsInt(meta?['perPage'] ?? meta?['per_page']),
    );
  }

  return ListResponse(data: const []);
}

Map<String, dynamic> _financeListQuery({
  Map<String, dynamic>? params,
  int? page,
  int? offset,
  int? limit,
}) {
  final qp = <String, dynamic>{...?params};
  final q = qp.remove('q') ?? qp.remove('searchQuery');
  if (q != null && q.toString().trim().isNotEmpty) {
    qp['search'] = q.toString().trim();
  }
  return {
    if (page != null) 'page': page,
    if (offset != null) 'offset': offset,
    if (limit != null) 'limit': limit,
    ...qp,
  };
}

bool _hasFinanceProjectId(Map<String, dynamic>? params) {
  final pid = params?['projectId']?.toString();
  return pid != null && pid.isNotEmpty;
}

String _financePdfUrl(dynamic data) {
  if (data is Map) {
    final url = data['fileUrl']?.toString();
    if (url != null && url.isNotEmpty) return url;
  }
  throw StateError('Expected PDF URL response with fileUrl');
}

Future<String> _requestFinancePdfUrl(
  Dio client, {
  required String method,
  required String path,
  Map<String, dynamic>? queryParameters,
  Map<String, dynamic>? body,
}) async {
  final response = method == 'GET'
      ? await client.get(path, queryParameters: queryParameters)
      : await client.post(path, data: body);
  return _financePdfUrl(response.data);
}

/// Finance API entry point (Phase 1: procurement).
///
/// Prefer the sub-repositories: [suppliers], [purchaseOrders], [purchaseReceipts].
/// All endpoints are project-scoped — pass `projectId` in `params`.
class FinanceRepository {
  final Dio client;
  late final SupplierResourceRepository suppliers;
  late final PurchaseOrderResourceRepository purchaseOrders;
  late final PurchaseReceiptResourceRepository purchaseReceipts;
  // Phase 2
  late final FinancialAccountResourceRepository financialAccounts;
  late final SupplierBillResourceRepository supplierBills;
  late final SupplierPaymentResourceRepository supplierPayments;
  late final CustomerPaymentResourceRepository customerPayments;
  late final ExpenseResourceRepository expenses;
  late final ExpenseCategoryResourceRepository expenseCategories;
  late final OtherIncomeResourceRepository otherIncomes;
  late final OtherIncomeCategoryResourceRepository otherIncomeCategories;
  late final ReceivableResourceRepository receivables;
  // Phase 3 GL
  late final GlAccountResourceRepository glAccounts;
  late final JournalEntryResourceRepository journalEntries;
  late final FinanceTransferResourceRepository transfers;

  /// Investors (`ff.finance.investors`): who put money in and took it out.
  late final FinanceInvestorResourceRepository investors;

  /// Recurring expenses and what is to pay (`ff.finance.recurring`).
  late final RecurringRepository recurring;

  FinanceRepository({required this.client}) {
    recurring = RecurringRepository(client: client);
    suppliers = SupplierResourceRepository(client: client);
    purchaseOrders = PurchaseOrderResourceRepository(client: client);
    purchaseReceipts = PurchaseReceiptResourceRepository(client: client);
    financialAccounts = FinancialAccountResourceRepository(client: client);
    supplierBills = SupplierBillResourceRepository(client: client);
    supplierPayments = SupplierPaymentResourceRepository(client: client);
    customerPayments = CustomerPaymentResourceRepository(client: client);
    expenses = ExpenseResourceRepository(client: client);
    expenseCategories = ExpenseCategoryResourceRepository(client: client);
    otherIncomes = OtherIncomeResourceRepository(client: client);
    otherIncomeCategories = OtherIncomeCategoryResourceRepository(
      client: client,
    );
    receivables = ReceivableResourceRepository(client: client);
    glAccounts = GlAccountResourceRepository(client: client);
    journalEntries = JournalEntryResourceRepository(client: client);
    transfers = FinanceTransferResourceRepository(client: client);
    investors = FinanceInvestorResourceRepository(client: client);
  }

  /// Post a receipt: stock goods into inventory at batch cost (idempotent).
  Future<PurchaseReceipt> postReceipt({
    required String projectId,
    required String id,
  }) => purchaseReceipts.post(projectId: projectId, id: id);

  /// Void a posted receipt: reverse its stock-in.
  ///
  /// Pass [voidPayments]: true for merchant undo (clears bill payments first).
  Future<PurchaseReceipt> voidReceipt({
    required String projectId,
    required String id,
    bool voidPayments = false,
  }) => purchaseReceipts.void$(
    projectId: projectId,
    id: id,
    voidPayments: voidPayments,
  );

  /// Wipes all project-scoped finance data (owner-only). Requires [confirm] == `RESET`.
  Future<void> resetData({
    required String projectId,
    String confirm = 'RESET',
  }) async {
    await client.post(
      '/finance/reset',
      data: {'projectId': projectId, 'confirm': confirm},
    );
  }

  /// Record a customer / COD payment against an order.
  Future<CustomerPayment> collectPayment({
    required String orderId,
    required CollectCustomerPaymentInput data,
  }) async {
    final response = await client.post(
      '/finance/orders/$orderId/collect',
      data: data.toJson(),
      queryParameters: {'projectId': data.projectId},
    );
    return CustomerPayment.fromJson(response.data as Map<String, dynamic>);
  }

  // ─── Reports ──────────────────────────────────────────────────────────────

  Future<FinanceOverview> overview({
    required String projectId,
    String? from,
    String? to,

    /// Tape filter: `all` | `in` | `out` | `transfer`.
    String? kind,
  }) async {
    final response = await client.get(
      '/finance/reports/overview',
      queryParameters: {
        'projectId': projectId,
        if (from != null) 'from': from,
        if (to != null) 'to': to,
        if (kind != null && kind.isNotEmpty && kind != 'all') 'kind': kind,
      },
    );
    return FinanceOverview.fromJson(response.data as Map<String, dynamic>);
  }

  /// Opencod Receive — courier COD lump-sum into a wallet.
  Future<FinanceCourierPayment> createCourierPayment({
    required String projectId,
    required String financialAccountId,
    required double amount,
    String? companyIntegrationId,
    String? partnerName,
    String? note,
  }) async {
    final response = await client.post(
      '/finance/payments',
      data: {
        'projectId': projectId,
        'financialAccountId': financialAccountId,
        'walletId': financialAccountId,
        'amount': amount,
        if (companyIntegrationId != null)
          'companyIntegrationId': companyIntegrationId,
        if (partnerName != null) 'partnerName': partnerName,
        if (note != null) 'note': note,
      },
    );
    final map = response.data is Map
        ? Map<String, dynamic>.from(response.data as Map)
        : <String, dynamic>{};
    final data = map['data'] is Map
        ? Map<String, dynamic>.from(map['data'] as Map)
        : map;
    return FinanceCourierPayment.fromJson(data);
  }

  Future<ListResponse<FinanceCourierPayment>> listCourierPayments({
    required String projectId,
    int? page,
    int? limit,
    String? q,
  }) async {
    final response = await client.get(
      '/finance/payments',
      queryParameters: {
        'projectId': projectId,
        if (page != null) 'page': page,
        if (limit != null) 'limit': limit,
        if (q != null && q.isNotEmpty) 'q': q,
      },
    );
    return parseFinanceListResponse(response.data, (e) {
      return FinanceCourierPayment.fromJson(
        Map<String, dynamic>.from(e as Map),
      );
    });
  }

  Future<void> deleteCourierPayment({
    required String projectId,
    required String id,
  }) async {
    await client.delete(
      '/finance/payments/$id',
      data: {'projectId': projectId},
    );
  }

  /// Opencod Movement — unstructured cash in/out on one wallet.
  Future<Map<String, dynamic>> walletFlow({
    required String projectId,
    required String financialAccountId,
    required String kind, // in | out
    required double amount,
    String? note,

    /// In → investor contribution; out → investor withdraw (needs [equityKind]).
    /// Without an investor, "out" counts as an expense.
    String? investorId,
    FinanceEquityKind? equityKind,
    bool allowOverReturn = false,
  }) async {
    final response = await client.post(
      '/finance/wallets/flow',
      data: {
        'projectId': projectId,
        'financialAccountId': financialAccountId,
        'walletId': financialAccountId,
        'kind': kind,
        'amount': amount,
        if (note != null) 'note': note,
        if (investorId != null) 'investorId': investorId,
        if (equityKind != null)
          'equityKind': financeEquityKindToApi(equityKind),
        if (allowOverReturn) 'allowOverReturn': true,
      },
    );
    final map = response.data is Map
        ? Map<String, dynamic>.from(response.data as Map)
        : <String, dynamic>{};
    return map['data'] is Map
        ? Map<String, dynamic>.from(map['data'] as Map)
        : map;
  }

  Future<FinancePayout> createPayout({
    required String projectId,
    required String payoutType,
    required String beneficiaryName,
    double? amountDue,
    double? amountPaid,
    String? financialAccountId,
    String? note,
  }) async {
    final response = await client.post(
      '/finance/payouts',
      data: {
        'projectId': projectId,
        'payoutType': payoutType,
        'beneficiaryName': beneficiaryName,
        if (amountDue != null) 'amountDue': amountDue,
        if (amountPaid != null) 'amountPaid': amountPaid,
        if (financialAccountId != null) ...{
          'financialAccountId': financialAccountId,
          'walletId': financialAccountId,
        },
        if (note != null) 'note': note,
      },
    );
    final map = response.data is Map
        ? Map<String, dynamic>.from(response.data as Map)
        : <String, dynamic>{};
    final data = map['data'] is Map
        ? Map<String, dynamic>.from(map['data'] as Map)
        : map;
    return FinancePayout.fromJson(data);
  }

  Future<ListResponse<FinancePayout>> listPayouts({
    required String projectId,
    String? type,
    int? page,
    int? limit,
  }) async {
    final response = await client.get(
      '/finance/payouts',
      queryParameters: {
        'projectId': projectId,
        if (type != null) 'type': type,
        if (page != null) 'page': page,
        if (limit != null) 'limit': limit,
      },
    );
    return parseFinanceListResponse(response.data, (e) {
      return FinancePayout.fromJson(Map<String, dynamic>.from(e as Map));
    });
  }

  Future<void> deletePayout({
    required String projectId,
    required String id,
  }) async {
    await client.delete('/finance/payouts/$id', data: {'projectId': projectId});
  }

  Future<FinancePayout> settlePayout({
    required String projectId,
    required String id,
    required double amountPaid,
    required String financialAccountId,
    String? note,
  }) async {
    final response = await client.post(
      '/finance/payouts/$id/settle',
      data: {
        'projectId': projectId,
        'amountPaid': amountPaid,
        'financialAccountId': financialAccountId,
        'walletId': financialAccountId,
        if (note != null) 'note': note,
      },
    );
    final map = response.data is Map
        ? Map<String, dynamic>.from(response.data as Map)
        : <String, dynamic>{};
    final data = map['data'] is Map
        ? Map<String, dynamic>.from(map['data'] as Map)
        : map;
    return FinancePayout.fromJson(data);
  }

  Future<FinanceCharge> createCharge({
    required String projectId,
    required String name,
    required double amount,
    required String chargeType,
    String? category,
    String? financialAccountId,
    String? note,
  }) async {
    final response = await client.post(
      '/finance/charges',
      data: {
        'projectId': projectId,
        'name': name,
        'amount': amount,
        'chargeType': chargeType,
        if (category != null) 'category': category,
        if (financialAccountId != null) ...{
          'financialAccountId': financialAccountId,
          'walletId': financialAccountId,
        },
        if (note != null) 'note': note,
      },
    );
    final map = response.data is Map
        ? Map<String, dynamic>.from(response.data as Map)
        : <String, dynamic>{};
    final data = map['data'] is Map
        ? Map<String, dynamic>.from(map['data'] as Map)
        : map;
    return FinanceCharge.fromJson(data);
  }

  Future<ListResponse<FinanceCharge>> listCharges({
    required String projectId,
    String? tab,
    int? page,
    int? limit,
  }) async {
    final response = await client.get(
      '/finance/charges',
      queryParameters: {
        'projectId': projectId,
        if (tab != null) 'tab': tab,
        if (page != null) 'page': page,
        if (limit != null) 'limit': limit,
      },
    );
    return parseFinanceListResponse(response.data, (e) {
      return FinanceCharge.fromJson(Map<String, dynamic>.from(e as Map));
    });
  }

  Future<void> deleteCharge({
    required String projectId,
    required String id,
  }) async {
    await client.delete('/finance/charges/$id', data: {'projectId': projectId});
  }

  Future<CashPosition> cashPosition({required String projectId}) async {
    final response = await client.get(
      '/finance/reports/cash-position',
      queryParameters: {'projectId': projectId},
    );
    return CashPosition.fromJson(response.data as Map<String, dynamic>);
  }

  Future<AgingResult> apAging({required String projectId}) async {
    final response = await client.get(
      '/finance/reports/ap-aging',
      queryParameters: {'projectId': projectId},
    );
    return AgingResult.fromJson(response.data as Map<String, dynamic>);
  }

  Future<AgingResult> arAging({required String projectId}) async {
    final response = await client.get(
      '/finance/reports/ar-aging',
      queryParameters: {'projectId': projectId},
    );
    return AgingResult.fromJson(response.data as Map<String, dynamic>);
  }

  Future<PnlReport> pnl({
    required String projectId,
    String? from,
    String? to,
    String? groupBy,
  }) async {
    final response = await client.get(
      '/finance/reports/pnl',
      queryParameters: {
        'projectId': projectId,
        if (from != null) 'from': from,
        if (to != null) 'to': to,
        if (groupBy != null) 'groupBy': groupBy,
      },
    );
    return PnlReport.fromJson(response.data as Map<String, dynamic>);
  }

  Future<TrialBalanceReport> trialBalance({
    required String projectId,
    String? asOf,
  }) async {
    final response = await client.get(
      '/finance/reports/trial-balance',
      queryParameters: {'projectId': projectId, if (asOf != null) 'asOf': asOf},
    );
    return TrialBalanceReport.fromJson(response.data as Map<String, dynamic>);
  }

  Future<BalanceSheetReport> balanceSheet({
    required String projectId,
    String? asOf,
  }) async {
    final response = await client.get(
      '/finance/reports/balance-sheet',
      queryParameters: {'projectId': projectId, if (asOf != null) 'asOf': asOf},
    );
    return BalanceSheetReport.fromJson(response.data as Map<String, dynamic>);
  }

  Future<List<AccountingPeriod>> listAccountingPeriods({
    required String projectId,
  }) async {
    final response = await client.get(
      '/finance/accounting-periods',
      queryParameters: {'projectId': projectId},
    );
    final data = response.data['data'] ?? response.data;
    return (data as List)
        .whereType<Map>()
        .map((e) => AccountingPeriod.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<AccountingPeriod> lockAccountingPeriod({
    required String projectId,
    required String id,
  }) async {
    final response = await client.post(
      '/finance/accounting-periods/$id/lock',
      queryParameters: {'projectId': projectId},
    );
    return AccountingPeriod.fromJson(response.data as Map<String, dynamic>);
  }

  Future<AccountingPeriod> unlockAccountingPeriod({
    required String projectId,
    required String id,
  }) async {
    final response = await client.post(
      '/finance/accounting-periods/$id/unlock',
      queryParameters: {'projectId': projectId},
    );
    return AccountingPeriod.fromJson(response.data as Map<String, dynamic>);
  }

  Future<JournalEntry> closeFiscalYear({
    required String projectId,
    required int year,
  }) async {
    final response = await client.post(
      '/finance/accounting-periods/close-year',
      data: {'projectId': projectId, 'year': year},
    );
    return JournalEntry.fromJson(response.data as Map<String, dynamic>);
  }
}

// ─── Suppliers ────────────────────────────────────────────────────────────────

class SupplierResourceRepository
    extends ResourceRepository<Supplier, SupplierCreate, SupplierUpdate>
    with ModelDeleteManyMixin<Supplier> {
  SupplierResourceRepository({required Dio client})
    : super(client: client, table: 'finance/suppliers');

  @override
  Supplier modelFromJson(dynamic json) =>
      Supplier.fromJson(json as Map<String, dynamic>);

  @override
  Map<String, dynamic> modelToJson(Supplier model) => model.toJson();

  @override
  SupplierCreate createFromJson(dynamic json) {
    final m = Map<String, dynamic>.from(json as Map);
    return SupplierCreate(
      projectId: m['projectId'] as String? ?? '',
      name: m['name'] as String? ?? '',
      code: m['code'] as String?,
      phone: m['phone'] as String?,
      email: m['email'] as String?,
      taxId: m['taxId'] as String?,
      address: m['address'] as Map<String, dynamic>?,
      paymentTerms: m['paymentTerms'] as String?,
      metadata: m['metadata'] as Map<String, dynamic>?,
    );
  }

  @override
  Map<String, dynamic> createToJson(SupplierCreate model) => model.toJson();

  @override
  SupplierUpdate updateFromJson(dynamic json) {
    final m = Map<String, dynamic>.from(json as Map);
    return SupplierUpdate(
      name: m['name'] as String?,
      code: m['code'] as String?,
      phone: m['phone'] as String?,
      email: m['email'] as String?,
      taxId: m['taxId'] as String?,
      address: m['address'] as Map<String, dynamic>?,
      paymentTerms: m['paymentTerms'] as String?,
      metadata: m['metadata'] as Map<String, dynamic>?,
      setToNull:
          (m['setToNull'] as List?)?.map((e) => e.toString()).toList() ??
          const [],
    );
  }

  @override
  Map<String, dynamic> updateToJson(SupplierUpdate model) => model.toJson();

  @override
  Future<ListResponse<Supplier>> list({
    int? page,
    int? offset,
    int? limit,
    Map<String, dynamic>? params,
  }) async {
    if (!_hasFinanceProjectId(params)) {
      return ListResponse(data: const []);
    }
    final response = await client.get(
      '/finance/suppliers',
      queryParameters: _financeListQuery(
        params: params,
        page: page,
        offset: offset,
        limit: limit,
      ),
      cancelToken: modelListCancelToken,
    );
    return parseFinanceListResponse(response.data, modelFromJson);
  }

  @override
  Future<Supplier> create({
    required SupplierCreate data,
    Map<String, dynamic>? params,
  }) async {
    final response = await client.post(
      '/finance/suppliers',
      data: {...data.toJson(), if (params != null) ...params},
      cancelToken: modelCreateCancelToken,
    );
    final model = modelFromJson(response.data);
    addToCreateStream(model);
    return model;
  }

  @override
  Future<Supplier> update({
    required String id,
    Supplier? old,
    required SupplierUpdate data,
    Map<String, dynamic>? params,
  }) async {
    final response = await client.put(
      '/finance/suppliers/$id',
      data: {...data.toUpdateJson(), if (params != null) ...params},
      cancelToken: modelUpdateCancelToken,
    );
    final model = modelFromJson(response.data);
    addToUpdateStream(id, data);
    return model;
  }

  @override
  Future<void> delete({
    required String id,
    Map<String, dynamic>? params,
  }) async {
    await client.delete(
      '/finance/suppliers/$id',
      queryParameters: params,
      cancelToken: modelDeleteCancelToken,
    );
  }
}

// ─── Purchase orders ──────────────────────────────────────────────────────────

class PurchaseOrderResourceRepository
    extends
        ResourceRepository<
          PurchaseOrder,
          PurchaseOrderCreate,
          PurchaseOrderUpdate
        > {
  PurchaseOrderResourceRepository({required Dio client})
    : super(client: client, table: 'finance/purchase-orders');

  @override
  PurchaseOrder modelFromJson(dynamic json) =>
      PurchaseOrder.fromJson(json as Map<String, dynamic>);

  @override
  Map<String, dynamic> modelToJson(PurchaseOrder model) => model.toJson();

  @override
  PurchaseOrderCreate createFromJson(dynamic json) {
    final m = Map<String, dynamic>.from(json as Map);
    final rawItems = m['items'];
    return PurchaseOrderCreate(
      projectId: m['projectId'] as String? ?? '',
      supplierId: m['supplierId'] as String? ?? '',
      reference: m['reference'] as String?,
      notes: m['notes'] as String?,
      currency: m['currency'] as String?,
      items: rawItems is List
          ? rawItems
                .whereType<Map>()
                .map(
                  (e) =>
                      PurchaseOrderItem.fromJson(Map<String, dynamic>.from(e)),
                )
                .toList()
          : const [],
    );
  }

  @override
  Map<String, dynamic> createToJson(PurchaseOrderCreate model) =>
      model.toJson();

  @override
  PurchaseOrderUpdate updateFromJson(dynamic json) {
    final m = Map<String, dynamic>.from(json as Map);
    final rawItems = m['items'];
    return PurchaseOrderUpdate(
      reference: m['reference'] as String?,
      notes: m['notes'] as String?,
      currency: m['currency'] as String?,
      items: rawItems is List
          ? rawItems
                .whereType<Map>()
                .map(
                  (e) =>
                      PurchaseOrderItem.fromJson(Map<String, dynamic>.from(e)),
                )
                .toList()
          : null,
      setToNull:
          (m['setToNull'] as List?)?.map((e) => e.toString()).toList() ??
          const [],
    );
  }

  @override
  Map<String, dynamic> updateToJson(PurchaseOrderUpdate model) =>
      model.toJson();

  @override
  Future<ListResponse<PurchaseOrder>> list({
    int? page,
    int? offset,
    int? limit,
    Map<String, dynamic>? params,
  }) async {
    if (!_hasFinanceProjectId(params)) {
      return ListResponse(data: const []);
    }
    final response = await client.get(
      '/finance/purchase-orders',
      queryParameters: _financeListQuery(
        params: params,
        page: page,
        offset: offset,
        limit: limit,
      ),
      cancelToken: modelListCancelToken,
    );
    return parseFinanceListResponse(response.data, modelFromJson);
  }

  @override
  Future<PurchaseOrder> create({
    required PurchaseOrderCreate data,
    Map<String, dynamic>? params,
  }) async {
    final response = await client.post(
      '/finance/purchase-orders',
      data: {...data.toJson(), if (params != null) ...params},
      cancelToken: modelCreateCancelToken,
    );
    final model = modelFromJson(response.data);
    addToCreateStream(model);
    return model;
  }

  @override
  Future<PurchaseOrder> update({
    required String id,
    PurchaseOrder? old,
    required PurchaseOrderUpdate data,
    Map<String, dynamic>? params,
  }) async {
    final response = await client.put(
      '/finance/purchase-orders/$id',
      data: {...data.toUpdateJson(), if (params != null) ...params},
      cancelToken: modelUpdateCancelToken,
    );
    final model = modelFromJson(response.data);
    addToUpdateStream(id, data);
    return model;
  }

  @override
  Future<void> delete({
    required String id,
    Map<String, dynamic>? params,
  }) async {
    throw UnsupportedError(
      'Purchase orders cannot be deleted; cancel instead.',
    );
  }

  /// Transition the PO to `sent`.
  Future<PurchaseOrder> send({
    required String projectId,
    required String id,
  }) async {
    final response = await client.post(
      '/finance/purchase-orders/$id/send',
      queryParameters: {'projectId': projectId},
    );
    return modelFromJson(response.data);
  }

  /// Transition the PO to `cancelled`.
  Future<PurchaseOrder> cancel({
    required String projectId,
    required String id,
  }) async {
    final response = await client.post(
      '/finance/purchase-orders/$id/cancel',
      queryParameters: {'projectId': projectId},
    );
    return modelFromJson(response.data);
  }

  /// Set an explicit status (state machine enforced server-side).
  Future<PurchaseOrder> setStatus({
    required String projectId,
    required String id,
    required PurchaseOrderStatus status,
  }) async {
    final response = await client.post(
      '/finance/purchase-orders/$id/status',
      data: {'status': status.name},
      queryParameters: {'projectId': projectId},
    );
    return modelFromJson(response.data);
  }

  /// Batch send draft POs (`POST /finance/purchase-orders:batchSend`).
  Future<BatchResult<PurchaseOrder>> batchSend({
    required BatchDeleteRequest request,
  }) => postBatchAction<PurchaseOrder>(
    action: 'batchSend',
    body: request.toJson(),
    resourceFromJson: modelFromJson,
  );

  /// Batch cancel POs (`POST /finance/purchase-orders:batchCancel`).
  Future<BatchResult<PurchaseOrder>> batchCancel({
    required BatchDeleteRequest request,
  }) => postBatchAction<PurchaseOrder>(
    action: 'batchCancel',
    body: request.toJson(),
    resourceFromJson: modelFromJson,
  );

  /// Public URL for a single purchase order PDF (`GET .../pdf`).
  Future<String> pdfUrl({required String projectId, required String id}) =>
      _requestFinancePdfUrl(
        client,
        method: 'GET',
        path: '/finance/purchase-orders/$id/pdf',
        queryParameters: {'projectId': projectId},
      );

  /// Merged PDF URL for multiple POs (`POST ...:batchPdf`).
  Future<String> batchPdfUrl({required BatchDeleteRequest request}) =>
      _requestFinancePdfUrl(
        client,
        method: 'POST',
        path: '/finance/purchase-orders:batchPdf',
        body: request.toJson(),
      );
}

// ─── Purchase receipts ────────────────────────────────────────────────────────

class PurchaseReceiptResourceRepository
    extends
        ResourceRepository<
          PurchaseReceipt,
          PurchaseReceiptCreate,
          PurchaseReceiptUpdate
        > {
  PurchaseReceiptResourceRepository({required Dio client})
    : super(client: client, table: 'finance/purchase-receipts');

  @override
  PurchaseReceipt modelFromJson(dynamic json) =>
      PurchaseReceipt.fromJson(json as Map<String, dynamic>);

  @override
  Map<String, dynamic> modelToJson(PurchaseReceipt model) => model.toJson();

  @override
  PurchaseReceiptCreate createFromJson(dynamic json) {
    final m = Map<String, dynamic>.from(json as Map);
    final rawLines = m['lines'];
    return PurchaseReceiptCreate(
      projectId: m['projectId'] as String? ?? '',
      supplierId: m['supplierId'] as String? ?? '',
      purchaseOrderId: m['purchaseOrderId'] as String?,
      warehouseId: m['warehouseId'] as String?,
      reference: m['reference'] as String?,
      notes: m['notes'] as String?,
      lines: rawLines is List
          ? rawLines.whereType<Map>().map((e) {
              final l = Map<String, dynamic>.from(e);
              return PurchaseReceiptLineInput(
                sku: l['sku'] as String,
                productId: l['productId'] as String?,
                variantPath: l['variantPath'] as String?,
                batch: l['batch'] as String?,
                qtyReceived: (l['qtyReceived'] as num?)?.toInt() ?? 0,
                unitCost: (l['unitCost'] as num?)?.toDouble() ?? 0,
                poLineIndex: (l['poLineIndex'] as num?)?.toInt(),
              );
            }).toList()
          : const [],
    );
  }

  @override
  Map<String, dynamic> createToJson(PurchaseReceiptCreate model) =>
      model.toJson();

  @override
  PurchaseReceiptUpdate updateFromJson(dynamic json) {
    final m = Map<String, dynamic>.from(json as Map);
    final rawAttachments = m['attachments'];
    return PurchaseReceiptUpdate(
      reference: m['reference'] as String?,
      notes: m['notes'] as String?,
      attachments: rawAttachments is List
          ? rawAttachments.map((e) => e.toString()).toList()
          : null,
    );
  }

  @override
  Map<String, dynamic> updateToJson(PurchaseReceiptUpdate model) =>
      model.toJson();

  @override
  Future<PurchaseReceipt> find({
    required String id,
    Map<String, dynamic>? params,
  }) async {
    final response = await client.get(
      '/finance/purchase-receipts/$id',
      queryParameters: params,
      cancelToken: modelFindCancelToken,
    );
    return modelFromJson(response.data);
  }

  @override
  Future<ListResponse<PurchaseReceipt>> list({
    int? page,
    int? offset,
    int? limit,
    Map<String, dynamic>? params,
  }) async {
    if (!_hasFinanceProjectId(params)) {
      return ListResponse(data: const []);
    }
    final response = await client.get(
      '/finance/purchase-receipts',
      queryParameters: _financeListQuery(
        params: params,
        page: page,
        offset: offset,
        limit: limit,
      ),
      cancelToken: modelListCancelToken,
    );
    return parseFinanceListResponse(response.data, modelFromJson);
  }

  @override
  Future<PurchaseReceipt> create({
    required PurchaseReceiptCreate data,
    Map<String, dynamic>? params,
  }) async {
    final response = await client.post(
      '/finance/purchase-receipts',
      data: {...data.toJson(), if (params != null) ...params},
      cancelToken: modelCreateCancelToken,
    );
    final model = modelFromJson(response.data);
    addToCreateStream(model);
    return model;
  }

  @override
  Future<PurchaseReceipt> update({
    required String id,
    PurchaseReceipt? old,
    required PurchaseReceiptUpdate data,
    Map<String, dynamic>? params,
  }) async {
    final response = await client.put(
      '/finance/purchase-receipts/$id',
      data: {...data.toJson(), if (params != null) ...params},
      cancelToken: modelUpdateCancelToken,
    );
    final model = modelFromJson(response.data);
    addToUpdateStream(id, data);
    return model;
  }

  @override
  Future<void> delete({
    required String id,
    Map<String, dynamic>? params,
  }) async {
    await client.delete(
      '/finance/purchase-receipts/$id',
      queryParameters: params,
      cancelToken: modelDeleteCancelToken,
    );
  }

  /// Post the receipt: stock goods into inventory at batch cost (idempotent).
  Future<PurchaseReceipt> post({
    required String projectId,
    required String id,
  }) async {
    final response = await client.post(
      '/finance/purchase-receipts/$id/post',
      queryParameters: {'projectId': projectId},
    );
    return modelFromJson(response.data);
  }

  /// Void a posted receipt: reverse its stock-in. Named `void$` (Dart keyword).
  ///
  /// When [voidPayments] is true, linked supplier-bill payments are cleared in
  /// the same server transaction (one-shot merchant "Undo stock-in").
  Future<PurchaseReceipt> void$({
    required String projectId,
    required String id,
    bool voidPayments = false,
  }) async {
    final response = await client.post(
      '/finance/purchase-receipts/$id/void',
      queryParameters: {'projectId': projectId},
      data: {if (voidPayments) 'voidPayments': true},
    );
    final data = Map<String, dynamic>.from(response.data as Map);
    final receipt = modelFromJson(data);
    // Server always voids to `voided`; harden if a nested/legacy payload mis-parses.
    if (receipt.status == PurchaseReceiptStatus.voided) return receipt;
    final statusRaw = (data['status'] ?? '').toString().toLowerCase();
    if (statusRaw == 'voided' || statusRaw == 'void') {
      return PurchaseReceipt(
        id: receipt.id.isNotEmpty ? receipt.id : id,
        projectId: receipt.projectId.isNotEmpty ? receipt.projectId : projectId,
        supplierId: receipt.supplierId,
        purchaseOrderId: receipt.purchaseOrderId,
        warehouseId: receipt.warehouseId,
        status: PurchaseReceiptStatus.voided,
        reference: receipt.reference,
        receivedAt: receipt.receivedAt,
        postedAt: receipt.postedAt,
        voidedAt: receipt.voidedAt ?? DateTime.now(),
        notes: receipt.notes,
        totalCost: receipt.totalCost,
        attachments: receipt.attachments,
        lines: receipt.lines,
      );
    }
    return receipt;
  }

  /// Batch post draft receipts (`POST /finance/purchase-receipts:batchPost`).
  Future<BatchResult<PurchaseReceipt>> batchPost({
    required BatchDeleteRequest request,
  }) => postBatchAction<PurchaseReceipt>(
    action: 'batchPost',
    body: request.toJson(),
    resourceFromJson: modelFromJson,
  );

  /// Batch void posted receipts (`POST /finance/purchase-receipts:batchVoid`).
  Future<BatchResult<PurchaseReceipt>> batchVoid({
    required BatchDeleteRequest request,
  }) => postBatchAction<PurchaseReceipt>(
    action: 'batchVoid',
    body: request.toJson(),
    resourceFromJson: modelFromJson,
  );

  /// Public URL for a single receipt PDF (`GET .../pdf`).
  Future<String> pdfUrl({required String projectId, required String id}) =>
      _requestFinancePdfUrl(
        client,
        method: 'GET',
        path: '/finance/purchase-receipts/$id/pdf',
        queryParameters: {'projectId': projectId},
      );

  /// Merged PDF URL for multiple receipts (`POST ...:batchPdf`).
  Future<String> batchPdfUrl({required BatchDeleteRequest request}) =>
      _requestFinancePdfUrl(
        client,
        method: 'POST',
        path: '/finance/purchase-receipts:batchPdf',
        body: request.toJson(),
      );
}

// ─── Phase 2: financial accounts ────────────────────────────────────────────────

class FinancialAccountResourceRepository
    extends
        ResourceRepository<
          FinancialAccount,
          FinancialAccountCreate,
          FinancialAccountUpdate
        >
    with ModelDeleteManyMixin<FinancialAccount> {
  FinancialAccountResourceRepository({required Dio client})
    : super(client: client, table: 'finance/financial-accounts');

  @override
  FinancialAccount modelFromJson(dynamic json) =>
      FinancialAccount.fromJson(json as Map<String, dynamic>);

  @override
  Map<String, dynamic> modelToJson(FinancialAccount model) => model.toJson();

  @override
  Future<ListResponse<FinancialAccount>> list({
    int? page,
    int? offset,
    int? limit,
    Map<String, dynamic>? params,
  }) async {
    if (!_hasFinanceProjectId(params)) {
      return ListResponse(data: const []);
    }
    final response = await client.get(
      '/finance/financial-accounts',
      queryParameters: _financeListQuery(
        params: params,
        page: page,
        offset: offset,
        limit: limit,
      ),
      cancelToken: modelListCancelToken,
    );
    return parseFinanceListResponse(response.data, modelFromJson);
  }

  @override
  Future<FinancialAccount> create({
    required FinancialAccountCreate data,
    Map<String, dynamic>? params,
  }) async {
    final response = await client.post(
      '/finance/financial-accounts',
      data: {...data.toJson(), if (params != null) ...params},
      cancelToken: modelCreateCancelToken,
    );
    final model = modelFromJson(response.data);
    addToCreateStream(model);
    return model;
  }

  @override
  Future<FinancialAccount> update({
    required String id,
    FinancialAccount? old,
    required FinancialAccountUpdate data,
    Map<String, dynamic>? params,
  }) async {
    final response = await client.put(
      '/finance/financial-accounts/$id',
      data: {...data.toUpdateJson(), if (params != null) ...params},
      cancelToken: modelUpdateCancelToken,
    );
    final model = modelFromJson(response.data);
    addToUpdateStream(id, data);
    return model;
  }

  @override
  FinancialAccountCreate createFromJson(dynamic json) {
    final m = Map<String, dynamic>.from(json as Map);
    return FinancialAccountCreate(
      projectId: m['projectId'] as String? ?? '',
      name: m['name'] as String? ?? '',
      currency: m['currency'] as String?,
      metadata: m['metadata'] as Map<String, dynamic>?,
    );
  }

  @override
  Map<String, dynamic> createToJson(FinancialAccountCreate model) =>
      model.toJson();

  @override
  FinancialAccountUpdate updateFromJson(dynamic json) {
    final m = Map<String, dynamic>.from(json as Map);
    return FinancialAccountUpdate(
      name: m['name'] as String?,
      currency: m['currency'] as String?,
      metadata: m['metadata'] as Map<String, dynamic>?,
      setToNull:
          (m['setToNull'] as List?)?.map((e) => e.toString()).toList() ??
          const [],
    );
  }

  @override
  Map<String, dynamic> updateToJson(FinancialAccountUpdate model) =>
      model.toJson();
}

// ─── Phase 2: supplier bills ────────────────────────────────────────────────────

class SupplierBillResourceRepository
    extends
        ResourceRepository<
          SupplierBill,
          SupplierBillCreate,
          PurchaseReceiptUpdate
        > {
  SupplierBillResourceRepository({required Dio client})
    : super(client: client, table: 'finance/supplier-bills');

  @override
  SupplierBill modelFromJson(dynamic json) =>
      SupplierBill.fromJson(json as Map<String, dynamic>);

  @override
  Map<String, dynamic> modelToJson(SupplierBill model) => model.toJson();

  @override
  SupplierBillCreate createFromJson(dynamic json) {
    final m = Map<String, dynamic>.from(json as Map);
    return SupplierBillCreate(
      projectId: m['projectId'] as String? ?? '',
      supplierId: m['supplierId'] as String? ?? '',
      purchaseReceiptId: m['purchaseReceiptId'] as String?,
      reference: m['reference'] as String?,
      billDate: m['billDate'] != null
          ? DateTime.parse(m['billDate'] as String)
          : DateTime.now(),
      dueDate: m['dueDate'] != null
          ? DateTime.tryParse(m['dueDate'] as String)
          : null,
      currency: m['currency'] as String?,
      totalAmount: (m['totalAmount'] as num?)?.toDouble() ?? 0,
      notes: m['notes'] as String?,
    );
  }

  @override
  Map<String, dynamic> createToJson(SupplierBillCreate model) => model.toJson();

  @override
  PurchaseReceiptUpdate updateFromJson(dynamic json) =>
      const PurchaseReceiptUpdate();

  @override
  Map<String, dynamic> updateToJson(PurchaseReceiptUpdate model) =>
      model.toJson();

  @override
  Future<SupplierBill> update({
    required String id,
    SupplierBill? old,
    required PurchaseReceiptUpdate data,
    Map<String, dynamic>? params,
  }) async {
    throw UnsupportedError('Supplier bills are managed via payments.');
  }

  @override
  Future<void> delete({
    required String id,
    Map<String, dynamic>? params,
  }) async {
    throw UnsupportedError('Supplier bills cannot be deleted; void instead.');
  }

  @override
  Future<ListResponse<SupplierBill>> list({
    int? page,
    int? offset,
    int? limit,
    Map<String, dynamic>? params,
  }) async {
    if (!_hasFinanceProjectId(params)) {
      return ListResponse(data: const []);
    }
    final response = await client.get(
      '/finance/supplier-bills',
      queryParameters: _financeListQuery(
        params: params,
        page: page,
        offset: offset,
        limit: limit,
      ),
      cancelToken: modelListCancelToken,
    );
    return parseFinanceListResponse(response.data, modelFromJson);
  }

  /// Record a (partial) payment against a bill.
  Future<SupplierBill> pay({
    required String id,
    required PaySupplierBillInput data,
  }) async {
    final response = await client.post(
      '/finance/supplier-bills/$id/pay',
      data: data.toJson(),
      queryParameters: {'projectId': data.projectId},
    );
    // Server returns `{ bill, payment }`.
    final body = response.data as Map<String, dynamic>;
    return SupplierBill.fromJson(body['bill'] as Map<String, dynamic>);
  }

  /// Batch pay full remaining balance on each bill.
  Future<BatchResult<SupplierBill>> batchPay({
    required BatchPaySupplierBillsRequest request,
  }) => postBatchAction<SupplierBill>(
    action: 'batchPay',
    body: request.toJson(),
    resourceFromJson: modelFromJson,
  );

  /// Batch void all payments on each bill.
  Future<BatchResult<SupplierBill>> batchVoidPayments({
    required BatchDeleteRequest request,
  }) => postBatchAction<SupplierBill>(
    action: 'batchVoidPayments',
    body: request.toJson(),
    resourceFromJson: modelFromJson,
  );

  /// Public URL for a single supplier bill PDF (`GET .../pdf`).
  Future<String> pdfUrl({required String projectId, required String id}) =>
      _requestFinancePdfUrl(
        client,
        method: 'GET',
        path: '/finance/supplier-bills/$id/pdf',
        queryParameters: {'projectId': projectId},
      );

  /// Merged PDF URL for multiple bills (`POST ...:batchPdf`).
  Future<String> batchPdfUrl({required BatchDeleteRequest request}) =>
      _requestFinancePdfUrl(
        client,
        method: 'POST',
        path: '/finance/supplier-bills:batchPdf',
        body: request.toJson(),
      );
}

// ─── Phase 2: supplier payments ─────────────────────────────────────────────────

class SupplierPaymentResourceRepository
    extends
        ResourceRepository<
          SupplierPayment,
          PaySupplierBillInputModel,
          PurchaseReceiptUpdate
        > {
  SupplierPaymentResourceRepository({required Dio client})
    : super(client: client, table: 'finance/supplier-payments');

  @override
  SupplierPayment modelFromJson(dynamic json) =>
      SupplierPayment.fromJson(json as Map<String, dynamic>);

  @override
  Map<String, dynamic> modelToJson(SupplierPayment model) => model.toJson();

  @override
  PaySupplierBillInputModel createFromJson(dynamic json) =>
      const PaySupplierBillInputModel();

  @override
  Map<String, dynamic> createToJson(PaySupplierBillInputModel model) =>
      model.toJson();

  @override
  PurchaseReceiptUpdate updateFromJson(dynamic json) =>
      const PurchaseReceiptUpdate();

  @override
  Map<String, dynamic> updateToJson(PurchaseReceiptUpdate model) =>
      model.toJson();

  @override
  Future<SupplierPayment> create({
    required PaySupplierBillInputModel data,
    Map<String, dynamic>? params,
  }) async {
    throw UnsupportedError('Record payments via supplierBills.pay().');
  }

  @override
  Future<SupplierPayment> update({
    required String id,
    SupplierPayment? old,
    required PurchaseReceiptUpdate data,
    Map<String, dynamic>? params,
  }) async {
    throw UnsupportedError('Supplier payments are immutable; void instead.');
  }

  /// Void a payment and recompute the parent bill.
  Future<SupplierBill> void$({
    required String projectId,
    required String id,
  }) async {
    final response = await client.post(
      '/finance/supplier-payments/$id/void',
      queryParameters: {'projectId': projectId},
    );
    return SupplierBill.fromJson(response.data as Map<String, dynamic>);
  }
}

// ─── Phase 2: customer payments ─────────────────────────────────────────────────

class CustomerPaymentResourceRepository
    extends
        ResourceRepository<
          CustomerPayment,
          PaySupplierBillInputModel,
          PurchaseReceiptUpdate
        > {
  CustomerPaymentResourceRepository({required Dio client})
    : super(client: client, table: 'finance/customer-payments');

  @override
  CustomerPayment modelFromJson(dynamic json) =>
      CustomerPayment.fromJson(json as Map<String, dynamic>);

  @override
  Map<String, dynamic> modelToJson(CustomerPayment model) => model.toJson();

  @override
  PaySupplierBillInputModel createFromJson(dynamic json) =>
      const PaySupplierBillInputModel();

  @override
  Map<String, dynamic> createToJson(PaySupplierBillInputModel model) =>
      model.toJson();

  @override
  PurchaseReceiptUpdate updateFromJson(dynamic json) =>
      const PurchaseReceiptUpdate();

  @override
  Map<String, dynamic> updateToJson(PurchaseReceiptUpdate model) =>
      model.toJson();

  @override
  Future<CustomerPayment> create({
    required PaySupplierBillInputModel data,
    Map<String, dynamic>? params,
  }) async {
    throw UnsupportedError(
      'Record payments via FinanceRepository.collectPayment().',
    );
  }

  @override
  Future<CustomerPayment> update({
    required String id,
    CustomerPayment? old,
    required PurchaseReceiptUpdate data,
    Map<String, dynamic>? params,
  }) async {
    throw UnsupportedError('Customer payments are immutable; void instead.');
  }

  /// Void a customer payment.
  Future<void> void$({required String projectId, required String id}) async {
    await client.post(
      '/finance/customer-payments/$id/void',
      queryParameters: {'projectId': projectId},
    );
  }
}

/// Placeholder create type for payment repositories whose creation happens via
/// dedicated endpoints (`supplier-bills/pay`, `orders/collect`).
class PaySupplierBillInputModel implements ModelCreate {
  const PaySupplierBillInputModel();

  @override
  Map<String, dynamic> toJson() => const {};
}

// ─── Phase 2: receivables (derived, read-only) ────────────────────────────────

class ReceivableNoopCreate implements ModelCreate {
  const ReceivableNoopCreate();

  @override
  Map<String, dynamic> toJson() => const {};
}

class ReceivableNoopUpdate implements ModelUpdate {
  const ReceivableNoopUpdate();

  @override
  Map<String, dynamic> toJson() => const {};

  @override
  List<String> get setToNull => const [];
}

class ReceivableResourceRepository
    extends
        ResourceRepository<
          Receivable,
          ReceivableNoopCreate,
          ReceivableNoopUpdate
        > {
  ReceivableResourceRepository({required Dio client})
    : super(client: client, table: 'finance/receivables');

  @override
  Receivable modelFromJson(dynamic json) =>
      Receivable.fromJson(json as Map<String, dynamic>);

  @override
  Map<String, dynamic> modelToJson(Receivable model) => {
    'orderId': model.orderId,
  };

  @override
  ReceivableNoopCreate createFromJson(dynamic json) =>
      const ReceivableNoopCreate();

  @override
  Map<String, dynamic> createToJson(ReceivableNoopCreate model) =>
      model.toJson();

  @override
  ReceivableNoopUpdate updateFromJson(dynamic json) =>
      const ReceivableNoopUpdate();

  @override
  Map<String, dynamic> updateToJson(ReceivableNoopUpdate model) =>
      model.toUpdateJson();

  /// GET /finance/receivables/:orderId — receivable + order scoped by [projectId].
  @override
  Future<Receivable> find({
    required String id,
    Map<String, dynamic>? params,
  }) async {
    final detail = await findDetail(orderId: id, params: params);
    return detail.receivable;
  }

  /// Loads receivable balances and the linked order by [orderId] (not a generic
  /// `GET /orders/:id` — uses finance project scope).
  Future<ReceivableDetail> findDetail({
    required String orderId,
    Map<String, dynamic>? params,
  }) async {
    if (!_hasFinanceProjectId(params)) {
      throw StateError('projectId is required to load a receivable detail');
    }
    final response = await client.get(
      '/finance/receivables/$orderId',
      queryParameters: params,
      cancelToken: modelFindCancelToken,
    );
    return ReceivableDetail.fromJson(
      Map<String, dynamic>.from(response.data as Map),
    );
  }

  @override
  Future<ListResponse<Receivable>> list({
    int? page,
    int? offset,
    int? limit,
    Map<String, dynamic>? params,
  }) async {
    if (!_hasFinanceProjectId(params)) {
      return ListResponse(data: const []);
    }
    final response = await client.get(
      '/finance/receivables',
      queryParameters: _financeListQuery(
        params: params,
        page: page,
        offset: offset,
        limit: limit,
      ),
      cancelToken: modelListCancelToken,
    );
    return parseFinanceListResponse(response.data, modelFromJson);
  }

  @override
  Future<Receivable> create({
    required ReceivableNoopCreate data,
    Map<String, dynamic>? params,
  }) async {
    throw UnsupportedError('Receivables are derived from orders.');
  }

  @override
  Future<Receivable> update({
    required String id,
    Receivable? old,
    required ReceivableNoopUpdate data,
    Map<String, dynamic>? params,
  }) async {
    throw UnsupportedError('Receivables are read-only.');
  }

  @override
  Future<void> delete({
    required String id,
    Map<String, dynamic>? params,
  }) async {
    throw UnsupportedError('Receivables are read-only.');
  }

  /// Batch collect full remaining balance on each open receivable (by order id).
  Future<BatchResult<Receivable>> batchCollect({
    required BatchCollectReceivablesRequest request,
  }) => postBatchAction<Receivable>(
    action: 'batchCollect',
    body: request.toJson(),
    resourceFromJson: modelFromJson,
  );
}

// ─── Phase 2: expenses ──────────────────────────────────────────────────────────

class ExpenseResourceRepository
    extends ResourceRepository<Expense, ExpenseCreate, ExpenseUpdate>
    with ModelDeleteManyMixin<Expense> {
  ExpenseResourceRepository({required Dio client})
    : super(client: client, table: 'finance/expenses');

  @override
  Expense modelFromJson(dynamic json) =>
      Expense.fromJson(json as Map<String, dynamic>);

  @override
  Map<String, dynamic> modelToJson(Expense model) => model.toJson();

  @override
  ExpenseCreate createFromJson(dynamic json) {
    final m = Map<String, dynamic>.from(json as Map);
    return ExpenseCreate(
      projectId: m['projectId'] as String? ?? '',
      categoryId: m['categoryId'] as String?,
      supplierId: m['supplierId'] as String?,
      financialAccountId: m['financialAccountId'] as String?,
      amount: (m['amount'] as num?)?.toDouble() ?? 0,
      currency: m['currency'] as String?,
      spentAt: m['spentAt'] != null
          ? DateTime.parse(m['spentAt'] as String)
          : DateTime.now(),
      paymentMethod: m['paymentMethod'] as String?,
      reference: m['reference'] as String?,
      note: m['note'] as String?,
    );
  }

  @override
  Map<String, dynamic> createToJson(ExpenseCreate model) => model.toJson();

  @override
  ExpenseUpdate updateFromJson(dynamic json) {
    final m = Map<String, dynamic>.from(json as Map);
    return ExpenseUpdate(
      categoryId: m['categoryId'] as String?,
      supplierId: m['supplierId'] as String?,
      financialAccountId: m['financialAccountId'] as String?,
      amount: (m['amount'] as num?)?.toDouble(),
      currency: m['currency'] as String?,
      paymentMethod: m['paymentMethod'] as String?,
      reference: m['reference'] as String?,
      note: m['note'] as String?,
      setToNull:
          (m['setToNull'] as List?)?.map((e) => e.toString()).toList() ??
          const [],
    );
  }

  @override
  Map<String, dynamic> updateToJson(ExpenseUpdate model) => model.toJson();

  @override
  Future<ListResponse<Expense>> list({
    int? page,
    int? offset,
    int? limit,
    Map<String, dynamic>? params,
  }) async {
    if (!_hasFinanceProjectId(params)) {
      return ListResponse(data: const []);
    }
    final response = await client.get(
      '/finance/expenses',
      queryParameters: _financeListQuery(
        params: params,
        page: page,
        offset: offset,
        limit: limit,
      ),
      cancelToken: modelListCancelToken,
    );
    return parseFinanceListResponse(response.data, modelFromJson);
  }
}

// ─── Phase 2: expense categories ────────────────────────────────────────────────

class ExpenseCategoryResourceRepository
    extends
        ResourceRepository<
          ExpenseCategory,
          ExpenseCategoryCreate,
          ExpenseCategoryUpdate
        >
    with ModelDeleteManyMixin<ExpenseCategory> {
  ExpenseCategoryResourceRepository({required Dio client})
    : super(client: client, table: 'finance/expense-categories');

  @override
  ExpenseCategory modelFromJson(dynamic json) =>
      ExpenseCategory.fromJson(json as Map<String, dynamic>);

  @override
  Map<String, dynamic> modelToJson(ExpenseCategory model) => model.toJson();

  @override
  ExpenseCategoryCreate createFromJson(dynamic json) {
    final m = Map<String, dynamic>.from(json as Map);
    return ExpenseCategoryCreate(
      projectId: m['projectId'] as String? ?? '',
      name: m['name'] as String? ?? '',
      parentId: m['parentId'] as String?,
      metadata: m['metadata'] as Map<String, dynamic>?,
    );
  }

  @override
  Map<String, dynamic> createToJson(ExpenseCategoryCreate model) =>
      model.toJson();

  @override
  ExpenseCategoryUpdate updateFromJson(dynamic json) {
    final m = Map<String, dynamic>.from(json as Map);
    return ExpenseCategoryUpdate(
      name: m['name'] as String?,
      parentId: m['parentId'] as String?,
      metadata: m['metadata'] as Map<String, dynamic>?,
      setToNull:
          (m['setToNull'] as List?)?.map((e) => e.toString()).toList() ??
          const [],
    );
  }

  @override
  Map<String, dynamic> updateToJson(ExpenseCategoryUpdate model) =>
      model.toJson();

  @override
  Future<ListResponse<ExpenseCategory>> list({
    int? page,
    int? offset,
    int? limit,
    Map<String, dynamic>? params,
  }) async {
    if (!_hasFinanceProjectId(params)) {
      return ListResponse(data: const []);
    }
    final response = await client.get(
      '/finance/expense-categories',
      queryParameters: _financeListQuery(
        params: params,
        page: page,
        offset: offset,
        limit: limit,
      ),
      cancelToken: modelListCancelToken,
    );
    return parseFinanceListResponse(response.data, modelFromJson);
  }
}

// ─── Phase 2: other incomes ─────────────────────────────────────────────────────

class OtherIncomeResourceRepository
    extends
        ResourceRepository<OtherIncome, OtherIncomeCreate, OtherIncomeUpdate>
    with ModelDeleteManyMixin<OtherIncome> {
  OtherIncomeResourceRepository({required Dio client})
    : super(client: client, table: 'finance/other-incomes');

  @override
  OtherIncome modelFromJson(dynamic json) =>
      OtherIncome.fromJson(json as Map<String, dynamic>);

  @override
  Map<String, dynamic> modelToJson(OtherIncome model) => model.toJson();

  @override
  OtherIncomeCreate createFromJson(dynamic json) {
    final m = Map<String, dynamic>.from(json as Map);
    return OtherIncomeCreate(
      projectId: m['projectId'] as String? ?? '',
      categoryId: m['categoryId'] as String?,
      financialAccountId: m['financialAccountId'] as String?,
      amount: (m['amount'] as num?)?.toDouble() ?? 0,
      currency: m['currency'] as String?,
      receivedAt: m['receivedAt'] != null
          ? DateTime.parse(m['receivedAt'] as String)
          : DateTime.now(),
      paymentMethod: m['paymentMethod'] as String?,
      reference: m['reference'] as String?,
      note: m['note'] as String?,
    );
  }

  @override
  Map<String, dynamic> createToJson(OtherIncomeCreate model) => model.toJson();

  @override
  OtherIncomeUpdate updateFromJson(dynamic json) {
    final m = Map<String, dynamic>.from(json as Map);
    return OtherIncomeUpdate(
      categoryId: m['categoryId'] as String?,
      financialAccountId: m['financialAccountId'] as String?,
      amount: (m['amount'] as num?)?.toDouble(),
      currency: m['currency'] as String?,
      paymentMethod: m['paymentMethod'] as String?,
      reference: m['reference'] as String?,
      note: m['note'] as String?,
      setToNull:
          (m['setToNull'] as List?)?.map((e) => e.toString()).toList() ??
          const [],
    );
  }

  @override
  Map<String, dynamic> updateToJson(OtherIncomeUpdate model) => model.toJson();

  @override
  Future<ListResponse<OtherIncome>> list({
    int? page,
    int? offset,
    int? limit,
    Map<String, dynamic>? params,
  }) async {
    if (!_hasFinanceProjectId(params)) {
      return ListResponse(data: const []);
    }
    final response = await client.get(
      '/finance/other-incomes',
      queryParameters: _financeListQuery(
        params: params,
        page: page,
        offset: offset,
        limit: limit,
      ),
      cancelToken: modelListCancelToken,
    );
    return parseFinanceListResponse(response.data, modelFromJson);
  }
}

// ─── Phase 2: other income categories ───────────────────────────────────────────

class OtherIncomeCategoryResourceRepository
    extends
        ResourceRepository<
          OtherIncomeCategory,
          OtherIncomeCategoryCreate,
          OtherIncomeCategoryUpdate
        >
    with ModelDeleteManyMixin<OtherIncomeCategory> {
  OtherIncomeCategoryResourceRepository({required Dio client})
    : super(client: client, table: 'finance/other-income-categories');

  @override
  OtherIncomeCategory modelFromJson(dynamic json) =>
      OtherIncomeCategory.fromJson(json as Map<String, dynamic>);

  @override
  Map<String, dynamic> modelToJson(OtherIncomeCategory model) => model.toJson();

  @override
  OtherIncomeCategoryCreate createFromJson(dynamic json) {
    final m = Map<String, dynamic>.from(json as Map);
    return OtherIncomeCategoryCreate(
      projectId: m['projectId'] as String? ?? '',
      name: m['name'] as String? ?? '',
      parentId: m['parentId'] as String?,
      metadata: (m['metadata'] as Map?)?.cast<String, dynamic>(),
    );
  }

  @override
  Map<String, dynamic> createToJson(OtherIncomeCategoryCreate model) =>
      model.toJson();

  @override
  OtherIncomeCategoryUpdate updateFromJson(dynamic json) {
    final m = Map<String, dynamic>.from(json as Map);
    return OtherIncomeCategoryUpdate(
      name: m['name'] as String?,
      parentId: m['parentId'] as String?,
      metadata: (m['metadata'] as Map?)?.cast<String, dynamic>(),
      setToNull:
          (m['setToNull'] as List?)?.map((e) => e.toString()).toList() ??
          const [],
    );
  }

  @override
  Map<String, dynamic> updateToJson(OtherIncomeCategoryUpdate model) =>
      model.toJson();

  @override
  Future<ListResponse<OtherIncomeCategory>> list({
    int? page,
    int? offset,
    int? limit,
    Map<String, dynamic>? params,
  }) async {
    if (!_hasFinanceProjectId(params)) {
      return ListResponse(data: const []);
    }
    final response = await client.get(
      '/finance/other-income-categories',
      queryParameters: _financeListQuery(
        params: params,
        page: page,
        offset: offset,
        limit: limit,
      ),
      cancelToken: modelListCancelToken,
    );
    return parseFinanceListResponse(response.data, modelFromJson);
  }
}

// ─── Phase 3: GL accounts ─────────────────────────────────────────────────────

class GlAccountResourceRepository
    extends ResourceRepository<GlAccount, GlAccountCreate, GlAccountUpdate> {
  GlAccountResourceRepository({required Dio client})
    : super(client: client, table: 'finance/gl-accounts');

  @override
  GlAccount modelFromJson(dynamic json) =>
      GlAccount.fromJson(json as Map<String, dynamic>);

  @override
  Map<String, dynamic> modelToJson(GlAccount model) => model.toJson();

  @override
  GlAccountCreate createFromJson(dynamic json) {
    final m = Map<String, dynamic>.from(json as Map);
    return GlAccountCreate(
      projectId: m['projectId'] as String,
      code: m['code'] as String,
      name: m['name'] as String,
      type: GlAccountType.values.firstWhere(
        (e) => e.name == m['type'],
        orElse: () => GlAccountType.asset,
      ),
      parentId: m['parentId'] as String?,
      currency: m['currency'] as String?,
    );
  }

  @override
  Map<String, dynamic> createToJson(GlAccountCreate model) => model.toJson();

  @override
  GlAccountUpdate updateFromJson(dynamic json) {
    final m = Map<String, dynamic>.from(json as Map);
    return GlAccountUpdate(
      code: m['code'] as String?,
      name: m['name'] as String?,
      type: m['type'] != null
          ? GlAccountType.values.firstWhere((e) => e.name == m['type'])
          : null,
      parentId: m['parentId'] as String?,
      currency: m['currency'] as String?,
      setToNull:
          (m['setToNull'] as List?)?.map((e) => e.toString()).toList() ??
          const [],
    );
  }

  @override
  Map<String, dynamic> updateToJson(GlAccountUpdate model) => model.toJson();

  @override
  Future<ListResponse<GlAccount>> list({
    int? page,
    int? offset,
    int? limit,
    Map<String, dynamic>? params,
  }) async {
    if (!_hasFinanceProjectId(params)) {
      return ListResponse(data: const []);
    }
    final response = await client.get(
      '/finance/gl-accounts',
      queryParameters: _financeListQuery(
        params: params,
        page: page,
        offset: offset,
        limit: limit,
      ),
      cancelToken: modelListCancelToken,
    );
    return parseFinanceListResponse(response.data, modelFromJson);
  }
}

// ─── Phase 3: journal entries ───────────────────────────────────────────────────

class JournalEntryResourceRepository
    extends
        ResourceRepository<
          JournalEntry,
          ManualJournalEntryCreate,
          JournalEntryNoopUpdate
        > {
  JournalEntryResourceRepository({required Dio client})
    : super(client: client, table: 'finance/journal-entries');

  @override
  JournalEntry modelFromJson(dynamic json) =>
      JournalEntry.fromJson(json as Map<String, dynamic>);

  @override
  Map<String, dynamic> modelToJson(JournalEntry model) => {'id': model.id};

  @override
  ManualJournalEntryCreate createFromJson(dynamic json) {
    final m = Map<String, dynamic>.from(json as Map);
    final lines = (m['lines'] as List?) ?? const [];
    return ManualJournalEntryCreate(
      projectId: m['projectId'] as String,
      entryDate: m['entryDate'] as String,
      journalCode: m['journalCode'] as String?,
      memo: m['memo'] as String?,
      lines: lines.whereType<Map>().map((e) {
        final row = Map<String, dynamic>.from(e);
        return ManualJournalLineInput(
          accountId: row['accountId'] as String,
          debit: (row['debit'] as num?)?.toDouble() ?? 0,
          credit: (row['credit'] as num?)?.toDouble() ?? 0,
          memo: row['memo'] as String?,
        );
      }).toList(),
    );
  }

  @override
  Map<String, dynamic> createToJson(ManualJournalEntryCreate model) =>
      model.toJson();

  @override
  JournalEntryNoopUpdate updateFromJson(dynamic json) =>
      const JournalEntryNoopUpdate();

  @override
  Map<String, dynamic> updateToJson(JournalEntryNoopUpdate model) =>
      model.toJson();

  @override
  Future<ListResponse<JournalEntry>> list({
    int? page,
    int? offset,
    int? limit,
    Map<String, dynamic>? params,
  }) async {
    if (!_hasFinanceProjectId(params)) {
      return ListResponse(data: const []);
    }
    final response = await client.get(
      '/finance/journal-entries',
      queryParameters: _financeListQuery(
        params: params,
        page: page,
        offset: offset,
        limit: limit,
      ),
      cancelToken: modelListCancelToken,
    );
    return parseFinanceListResponse(response.data, modelFromJson);
  }

  /// Reverse a posted journal entry.
  Future<JournalEntry> reverse({
    required String projectId,
    required String id,
    String? entryDate,
  }) async {
    final response = await client.post(
      '/finance/journal-entries/$id/reverse',
      queryParameters: {
        'projectId': projectId,
        if (entryDate != null) 'entryDate': entryDate,
      },
    );
    return modelFromJson(response.data);
  }
}

/// Finance-lite transfers — money timeline (capital, transfer, withdraw, …).
class FinanceTransferResourceRepository
    extends
        ResourceRepository<
          FinanceTransfer,
          FinanceTransferCreate,
          FinanceTransferNoopUpdate
        > {
  FinanceTransferResourceRepository({required Dio client})
    : super(client: client, table: 'finance/transfers');

  @override
  FinanceTransfer modelFromJson(dynamic json) =>
      FinanceTransfer.fromJson(json as Map<String, dynamic>);

  @override
  Map<String, dynamic> modelToJson(FinanceTransfer model) => model.toJson();

  @override
  FinanceTransferCreate createFromJson(dynamic json) {
    final m = Map<String, dynamic>.from(json as Map);
    return FinanceTransferCreate(
      projectId: m['projectId'] as String? ?? '',
      amount: (m['amount'] as num?)?.toDouble() ?? 0,
      type: financeTransferTypeFrom(m['type'] as String?),
      occurredAt: m['occurredAt'] != null
          ? DateTime.tryParse(m['occurredAt'].toString())
          : null,
      fromAccountId: m['fromAccountId'] as String?,
      toAccountId: m['toAccountId'] as String?,
      categoryId: m['categoryId'] as String?,
      partyType: m['partyType'] as String?,
      partyId: m['partyId'] as String?,
      referenceType: m['referenceType'] as String?,
      referenceId: m['referenceId'] as String?,
      note: m['note'] as String?,
      attachmentUrl: m['attachmentUrl'] as String?,
      investorId: m['investorId'] as String?,
      equityKind: financeEquityKindFrom(m['equityKind'] as String?),
      allowOverReturn: m['allowOverReturn'] == true,
    );
  }

  @override
  Map<String, dynamic> createToJson(FinanceTransferCreate model) =>
      model.toJson();

  @override
  FinanceTransferNoopUpdate updateFromJson(dynamic json) =>
      const FinanceTransferNoopUpdate();

  @override
  Map<String, dynamic> updateToJson(FinanceTransferNoopUpdate model) =>
      model.toJson();

  @override
  Future<ListResponse<FinanceTransfer>> list({
    int? page,
    int? offset,
    int? limit,
    Map<String, dynamic>? params,
  }) async {
    if (!_hasFinanceProjectId(params)) {
      return ListResponse(data: const []);
    }
    final response = await client.get(
      '/finance/transfers',
      queryParameters: _financeListQuery(
        params: params,
        page: page,
        offset: offset,
        limit: limit,
      ),
      cancelToken: modelListCancelToken,
    );
    return parseFinanceListResponse(response.data, modelFromJson);
  }

  @override
  Future<FinanceTransfer> create({
    required FinanceTransferCreate data,
    Map<String, dynamic>? params,
  }) async {
    final response = await client.post(
      '/finance/transfers',
      data: {...data.toJson(), if (params != null) ...params},
      cancelToken: modelCreateCancelToken,
    );
    final model = modelFromJson(response.data);
    addToCreateStream(model);
    return model;
  }

  /// Soft-void a transfer (excluded from balances).
  Future<FinanceTransfer> void$({
    required String projectId,
    required String id,
  }) async {
    final response = await client.post(
      '/finance/transfers/$id/void',
      data: {'projectId': projectId},
    );
    return modelFromJson(response.data);
  }

  /// Set or clear the investor on a capital / withdraw row. The server voids
  /// the row and returns a tagged copy (same amount, date, wallet).
  Future<FinanceTransfer> reassign({
    required String projectId,
    required String id,
    required String? investorId,
    FinanceEquityKind? equityKind,
    bool allowOverReturn = false,
  }) async {
    final response = await client.post(
      '/finance/transfers/$id/reassign',
      data: {
        'projectId': projectId,
        'investorId': investorId,
        if (equityKind != null)
          'equityKind': financeEquityKindToApi(equityKind),
        if (allowOverReturn) 'allowOverReturn': true,
      },
    );
    return modelFromJson(response.data);
  }
}

/// Finance investors (docs/finance-investors/PLAN.md). Balances come from
/// tagged transfers: list an investor's rows with
/// `transfers.list(params: {'projectId': …, 'investorId': …})`.
class FinanceInvestorResourceRepository
    extends
        ResourceRepository<
          FinanceInvestor,
          FinanceInvestorCreate,
          FinanceInvestorUpdate
        > {
  FinanceInvestorResourceRepository({required Dio client})
    : super(client: client, table: 'finance/investors');

  @override
  FinanceInvestor modelFromJson(dynamic json) =>
      FinanceInvestor.fromJson(Map<String, dynamic>.from(json as Map));

  @override
  Map<String, dynamic> modelToJson(FinanceInvestor model) => model.toJson();

  @override
  FinanceInvestorCreate createFromJson(dynamic json) {
    final m = Map<String, dynamic>.from(json as Map);
    return FinanceInvestorCreate(
      projectId: m['projectId'] as String? ?? '',
      name: m['name'] as String? ?? '',
      userId: m['userId'] as String?,
      phone: m['phone'] as String?,
      note: m['note'] as String?,
      sharePercent: (m['sharePercent'] as num?)?.toDouble(),
      openingCapital: (m['openingCapital'] as num?)?.toDouble(),
      openingAsOf: m['openingAsOf'] != null
          ? DateTime.tryParse(m['openingAsOf'].toString())
          : null,
      joinedOn: m['joinedOn'] != null
          ? DateTime.tryParse(m['joinedOn'].toString())
          : null,
    );
  }

  @override
  Map<String, dynamic> createToJson(FinanceInvestorCreate model) =>
      model.toJson();

  @override
  FinanceInvestorUpdate updateFromJson(dynamic json) {
    final m = Map<String, dynamic>.from(json as Map);
    return FinanceInvestorUpdate(
      name: m['name'] as String?,
      userId: m['userId'] as String?,
      phone: m['phone'] as String?,
      note: m['note'] as String?,
      sharePercent: (m['sharePercent'] as num?)?.toDouble(),
      openingCapital: (m['openingCapital'] as num?)?.toDouble(),
      openingAsOf: m['openingAsOf'] != null
          ? DateTime.tryParse(m['openingAsOf'].toString())
          : null,
      status: m['status'] == 'left'
          ? FinanceInvestorStatus.left
          : m['status'] == 'active'
          ? FinanceInvestorStatus.active
          : null,
      leftOn: m['leftOn'] != null
          ? DateTime.tryParse(m['leftOn'].toString())
          : null,
      setToNull:
          (m['setToNull'] as List?)?.map((e) => e.toString()).toList() ??
          const [],
    );
  }

  @override
  Map<String, dynamic> updateToJson(FinanceInvestorUpdate model) =>
      model.toJson();

  @override
  Future<ListResponse<FinanceInvestor>> list({
    int? page,
    int? offset,
    int? limit,
    Map<String, dynamic>? params,
  }) async {
    if (!_hasFinanceProjectId(params)) {
      return ListResponse(data: const []);
    }
    final response = await client.get(
      '/finance/investors',
      queryParameters: _financeListQuery(
        params: params,
        page: page,
        offset: offset,
        limit: limit,
      ),
      cancelToken: modelListCancelToken,
    );
    return parseFinanceListResponse(response.data, modelFromJson);
  }

  @override
  Future<FinanceInvestor> create({
    required FinanceInvestorCreate data,
    Map<String, dynamic>? params,
  }) async {
    final response = await client.post(
      '/finance/investors',
      data: {...data.toJson(), if (params != null) ...params},
      cancelToken: modelCreateCancelToken,
    );
    final model = modelFromJson(response.data);
    addToCreateStream(model);
    return model;
  }

  @override
  Future<FinanceInvestor> update({
    required String id,
    FinanceInvestor? old,
    required FinanceInvestorUpdate data,
    Map<String, dynamic>? params,
  }) async {
    final response = await client.put(
      '/finance/investors/$id',
      data: {...data.toUpdateJson(), if (params != null) ...params},
      cancelToken: modelUpdateCancelToken,
    );
    final model = modelFromJson(response.data);
    addToUpdateStream(id, data);
    return model;
  }

  @override
  Future<void> delete({
    required String id,
    Map<String, dynamic>? params,
  }) async {
    await client.delete(
      '/finance/investors/$id',
      queryParameters: params,
      cancelToken: modelDeleteCancelToken,
    );
  }

  /// Every investor with balances, plus the project check line.
  Future<FinanceInvestorsSummary> summary({required String projectId}) async {
    final response = await client.get(
      '/finance/investors/summary',
      queryParameters: {'projectId': projectId},
    );
    return FinanceInvestorsSummary.fromJson(
      Map<String, dynamic>.from(response.data as Map),
    );
  }

  /// One investor with its balance.
  Future<FinanceInvestorWithBalance> detail({required String id}) async {
    final response = await client.get('/finance/investors/$id');
    final map = Map<String, dynamic>.from(response.data as Map);
    return FinanceInvestorWithBalance.fromJson(
      map['data'] is Map ? Map<String, dynamic>.from(map['data'] as Map) : map,
    );
  }
}
