import 'package:dio/dio.dart';

enum StoreDepositState {
  awaitingSubmission('awaiting_submission'),
  awaitingReview('awaiting_review'),
  needsInformation('needs_information'),
  creditProcessing('credit_processing'),
  credited('credited'),
  rejected('rejected'),
  canceled('canceled'),
  expired('expired'),
  creditFailed('credit_failed');

  const StoreDepositState(this.wire);
  final String wire;
}

/// Where the merchant saw the money.
enum StoreDepositBasis {
  ccpStatement('ccp_statement'),
  bankStatement('bank_statement'),
  walletHistory('wallet_history'),
  cashReceipt('cash_receipt'),
  other('other');

  const StoreDepositBasis(this.wire);
  final String wire;
}

/// A manual payment (BaridiMob, CCP, bank…) of a store order.
class StoreDeposit {
  const StoreDeposit({
    required this.id,
    required this.state,
    required this.amount,
    required this.currency,
    this.createdAt,
    this.reference,
    this.payerReference,
    this.payerNote,
    this.orderId,
    this.customerName,
    this.customerPhone,
    this.orderTotal,
    this.orderPaymentStatus,
    this.canReview = false,
    this.evidence = const [],
    this.lastReason,
  });

  final String id;

  /// Null for a state this version does not know.
  final StoreDepositState? state;

  /// In currency units (the API sends micro-units).
  final num amount;
  final String currency;

  /// When the buyer sent it.
  final DateTime? createdAt;
  final String? reference;
  final String? payerReference;
  final String? payerNote;
  final String? orderId;
  final String? customerName;
  final String? customerPhone;
  final num? orderTotal;

  /// `unpaid`, `paid` or `received`, as the order says now.
  final String? orderPaymentStatus;

  /// The rest is only set by [StoreDepositsRepository.get].
  final bool canReview;
  final List<({String id, String? name})> evidence;

  /// What the merchant last wrote to the buyer.
  final String? lastReason;

  factory StoreDeposit.fromJson(Map<String, dynamic> json) {
    final order = json['order'] as Map? ?? const {};
    final reasons = [
      for (final review in json['reviews'] as List? ?? const [])
        if ((review as Map)['reason'] case final String reason) reason,
    ];
    return StoreDeposit(
      id: json['id'] as String,
      state: StoreDepositState.values
          .where((s) => s.wire == json['state'])
          .firstOrNull,
      amount: num.parse('${json['amount']}') / 1000000,
      currency: json['currency'] as String? ?? '',
      createdAt: DateTime.tryParse(
        '${json['submitted_at'] ?? json['created_at'] ?? ''}',
      ),
      reference: json['payment_reference'] as String?,
      payerReference: json['payer_reference'] as String?,
      payerNote: json['payer_note'] as String?,
      orderId: order['id'] as String?,
      customerName: order['customerName'] as String?,
      customerPhone: order['customerPhone'] as String?,
      orderTotal: order['total'] as num?,
      orderPaymentStatus: order['paymentStatus'] as String?,
      canReview: json['canReview'] == true,
      evidence: [
        for (final file in json['evidence'] as List? ?? const [])
          (id: '${(file as Map)['id']}', name: file['filename'] as String?),
      ],
      lastReason: reasons.lastOrNull,
    );
  }
}

class StoreDepositsPage {
  const StoreDepositsPage({
    required this.data,
    required this.canReview,
    this.nextCursor,
  });

  final List<StoreDeposit> data;

  /// False: the store must reconnect Feeef Cloud to decide.
  final bool canReview;
  final String? nextCursor;
}

/// Manual payments of store orders, for the merchant to accept or not
/// (`stores/:id/payments/deposits`).
class StoreDepositsRepository {
  StoreDepositsRepository({required this.client});

  final Dio client;

  String _base(String storeId) =>
      '/stores/${Uri.encodeComponent(storeId)}/payments/deposits';

  String _one(String storeId, String depositId) =>
      '${_base(storeId)}/${Uri.encodeComponent(depositId)}';

  Future<StoreDepositsPage> list(
    String storeId, {
    StoreDepositState state = StoreDepositState.awaitingReview,
    String? cursor,
  }) async {
    final response = await client.get(
      _base(storeId),
      queryParameters: {'state': state.wire, 'cursor': ?cursor},
    );
    final json = response.data as Map;
    return StoreDepositsPage(
      data: [
        for (final row in json['data'] as List? ?? const [])
          StoreDeposit.fromJson(Map<String, dynamic>.from(row as Map)),
      ],
      canReview: json['canReview'] == true,
      nextCursor: json['nextCursor'] as String?,
    );
  }

  Future<StoreDeposit> get(String storeId, String depositId) async {
    final response = await client.get(_one(storeId, depositId));
    return StoreDeposit.fromJson(
      Map<String, dynamic>.from(response.data as Map),
    );
  }

  /// A proof file's bytes and its content type.
  Future<({List<int> bytes, String mime})> evidence(
    String storeId,
    String depositId,
    String evidenceId,
  ) async {
    final response = await client.get<List<int>>(
      '${_one(storeId, depositId)}/evidence/${Uri.encodeComponent(evidenceId)}',
      options: Options(responseType: ResponseType.bytes),
    );
    return (
      bytes: response.data!,
      mime:
          response.headers.value(Headers.contentTypeHeader) ??
          'application/octet-stream',
    );
  }

  /// Receipts waiting for the merchant, and payments buyers started and did not finish.
  Future<({int receipts, int inProgress})> pending(String storeId) async {
    final response = await client.get('${_base(storeId)}/pending');
    final json = response.data as Map;
    return (
      receipts: json['receipts'] as int? ?? 0,
      inProgress: json['inProgress'] as int? ?? 0,
    );
  }

  /// The order becomes paid, and its digital products are sent. Returns what happened to
  /// the order (`partially_paid` when the receipt is less than its total).
  Future<String?> approve(
    String storeId,
    String depositId, {
    required StoreDepositBasis basis,
  }) async {
    final response = await client.post(
      '${_one(storeId, depositId)}/approve',
      data: {'basis': basis.wire},
    );
    return (response.data as Map?)?['outcome'] as String?;
  }

  /// The buyer reads [reason].
  Future<void> reject(String storeId, String depositId, String reason) => client
      .post('${_one(storeId, depositId)}/reject', data: {'reason': reason});

  /// Asks the buyer for more (a clearer receipt…). They read [reason].
  Future<void> requestInformation(
    String storeId,
    String depositId,
    String reason,
  ) => client.post(
    '${_one(storeId, depositId)}/request-information',
    data: {'reason': reason},
  );
}
