/// What the buyer said about their order in Feeef Store.
enum OrderBuyerReportKind {
  /// "I didn't order this".
  notMe('not_me'),
  problem('problem'),

  /// "Please cancel it", once the shop has started on it.
  cancel('cancel');

  const OrderBuyerReportKind(this.value);

  /// The API name, also used in the resolve path.
  final String value;
}

/// A buyer's report on an order. It changes nothing on the order itself.
class OrderBuyerReport {
  const OrderBuyerReport({
    required this.kind,
    this.reason,
    this.note,
    this.createdAt,
    this.resolvedAt,
  });

  final OrderBuyerReportKind kind;

  /// For a problem: `late`, `wrong` or `broken`.
  final String? reason;
  final String? note;
  final DateTime? createdAt;

  /// When the store handled it; null while it waits.
  final DateTime? resolvedAt;

  bool get isOpen => resolvedAt == null;

  /// Null for a kind this version does not know.
  static OrderBuyerReport? tryParse(Object? value) {
    if (value is! Map) return null;
    final kind = OrderBuyerReportKind.values
        .where((k) => k.value == value['kind'])
        .firstOrNull;
    if (kind == null) return null;
    return OrderBuyerReport(
      kind: kind,
      reason: value['reason'] as String?,
      note: value['note'] as String?,
      createdAt: DateTime.tryParse('${value['createdAt']}'),
      resolvedAt: DateTime.tryParse('${value['resolvedAt']}'),
    );
  }

  Map<String, dynamic> toJson() => {
    'kind': kind.value,
    'reason': reason,
    'note': note,
    'createdAt': createdAt?.toIso8601String(),
    'resolvedAt': resolvedAt?.toIso8601String(),
  };

  @override
  bool operator ==(Object other) =>
      other is OrderBuyerReport &&
      other.kind == kind &&
      other.reason == reason &&
      other.note == note &&
      other.createdAt == createdAt &&
      other.resolvedAt == resolvedAt;

  @override
  int get hashCode => Object.hash(kind, reason, note, createdAt, resolvedAt);
}

List<OrderBuyerReport>? orderBuyerReportsFromJson(Object? json) => json is List
    ? json.map(OrderBuyerReport.tryParse).nonNulls.toList()
    : null;

List<Map<String, dynamic>>? orderBuyerReportsToJson(
  List<OrderBuyerReport>? reports,
) => reports?.map((r) => r.toJson()).toList();
