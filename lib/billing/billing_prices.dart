/// Server prices for store plans and paid integrations, with offers applied
/// (promo codes, automatic sales such as Black Friday). The apps show these
/// numbers as they are and never recompute them.
library;

num _num(Object? v) => v is num ? v : num.tryParse('$v') ?? 0;

Map<String, String>? _label(Object? v) =>
    v is Map ? v.map((k, value) => MapEntry('$k', '$value')) : null;

/// Picks the label for [locale] (then en, then any).
String? offerLabelFor(Map<String, String>? label, String locale) {
  if (label == null || label.isEmpty) return null;
  return label[locale] ?? label['en'] ?? label.values.first;
}

/// The offer behind a price.
class OfferSummary {
  final String id;

  /// null = automatic sale.
  final String? code;
  final Map<String, String>? label;

  /// Percent off, or null for a fixed amount ([amountOff]).
  final num? percent;
  final num? amountOff;

  /// Discounted billing periods; null = every period.
  final int? periods;
  final DateTime? endsAt;
  final bool stack;

  const OfferSummary({
    required this.id,
    this.code,
    this.label,
    this.percent,
    this.amountOff,
    this.periods,
    this.endsAt,
    this.stack = false,
  });

  factory OfferSummary.fromJson(Map<String, dynamic> json) => OfferSummary(
    id: '${json['id']}',
    code: json['code'] as String?,
    label: _label(json['label']),
    percent: json['percent'] == null ? null : _num(json['percent']),
    amountOff: json['amountOff'] == null ? null : _num(json['amountOff']),
    periods: (json['periods'] as num?)?.toInt(),
    endsAt: json['endsAt'] == null
        ? null
        : DateTime.tryParse('${json['endsAt']}'),
    stack: json['stack'] == true,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'code': code,
    'label': label,
    'percent': percent,
    'amountOff': amountOff,
    'periods': periods,
    'endsAt': endsAt?.toIso8601String(),
    'stack': stack,
  };
}

/// One plan term or paid integration, priced for the store's owner.
class PriceQuote {
  /// `plan:pro`, `integration:inventory`.
  final String target;
  final int months;

  /// List price of one period before any discount.
  final num regular;

  /// Each period's price without an offer (multi-month discount included).
  final num standard;

  /// What the first period costs now.
  final num price;

  /// (regular − price) / regular, one decimal.
  final num discountPercent;

  /// DZD off each of the first [periods] periods.
  final num amountOff;

  /// Discounted periods; null = every period.
  final int? periods;
  final OfferSummary? offer;

  const PriceQuote({
    required this.target,
    required this.months,
    required this.regular,
    required this.standard,
    required this.price,
    required this.discountPercent,
    required this.amountOff,
    this.periods,
    this.offer,
  });

  bool get isPlan => target.startsWith('plan:');
  String get item => target.substring(target.indexOf(':') + 1);

  /// Something is off the list price.
  bool get isDiscounted => price < regular;

  /// What later periods cost once the offer's periods are over.
  num get renewalPrice => offer != null && periods == null ? price : standard;

  factory PriceQuote.fromJson(Map<String, dynamic> json) => PriceQuote(
    target: '${json['target']}',
    months: (json['months'] as num?)?.toInt() ?? 1,
    regular: _num(json['regular']),
    standard: _num(json['standard']),
    price: _num(json['price']),
    discountPercent: _num(json['discountPercent']),
    amountOff: _num(json['amountOff']),
    periods: (json['periods'] as num?)?.toInt(),
    offer: json['offer'] is Map
        ? OfferSummary.fromJson(Map<String, dynamic>.from(json['offer'] as Map))
        : null,
  );

  Map<String, dynamic> toJson() => {
    'target': target,
    'months': months,
    'regular': regular,
    'standard': standard,
    'price': price,
    'discountPercent': discountPercent,
    'amountOff': amountOff,
    'periods': periods,
    'offer': offer?.toJson(),
  };
}

/// Whether the promo code sent to [BillingPrices] applies here.
class PromoCodeStatus {
  final bool valid;

  /// `PROMO_NOT_FOUND`, `PROMO_EXPIRED`, `PROMO_NOT_APPLICABLE`, … when invalid.
  final String? code;
  final String? message;

  const PromoCodeStatus({required this.valid, this.code, this.message});

  factory PromoCodeStatus.fromJson(Map<String, dynamic> json) =>
      PromoCodeStatus(
        valid: json['valid'] == true,
        code: json['code'] as String?,
        message: json['message'] as String?,
      );
}

/// `GET /stores/:id/billing/prices`.
class BillingPrices {
  final List<PriceQuote> plans;
  final List<PriceQuote> integrations;

  /// null when no code was sent.
  final PromoCodeStatus? code;

  const BillingPrices({
    this.plans = const [],
    this.integrations = const [],
    this.code,
  });

  factory BillingPrices.fromJson(Map<String, dynamic> json) {
    List<PriceQuote> list(Object? v) => v is List
        ? v
              .whereType<Map>()
              .map((e) => PriceQuote.fromJson(Map<String, dynamic>.from(e)))
              .toList()
        : const [];
    return BillingPrices(
      plans: list(json['plans']),
      integrations: list(json['integrations']),
      code: json['code'] is Map
          ? PromoCodeStatus.fromJson(
              Map<String, dynamic>.from(json['code'] as Map),
            )
          : null,
    );
  }

  /// The quote of plan [planId] (`pro`, `ultra`, `free`) for [months].
  PriceQuote? plan(String planId, int months) {
    final id = planId == 'premium' || planId == 'vip' ? 'pro' : planId;
    for (final q in plans) {
      if (q.target == 'plan:$id' && (id == 'free' || q.months == months)) {
        return q;
      }
    }
    return null;
  }

  /// The quote of a paid integration.
  PriceQuote? integration(String id) {
    for (final q in integrations) {
      if (q.target == 'integration:$id') return q;
    }
    return null;
  }
}

/// The offer running on a paid subscription (store plan metadata `discount`,
/// integration entry `discount`).
class SubscriptionDiscount {
  final String? offerId;

  /// DZD saved on each discounted period.
  final num amountOff;

  /// Discounted periods; null = every period.
  final int? periods;

  /// What the next renewal costs.
  final num nextRenewalPrice;

  const SubscriptionDiscount({
    this.offerId,
    required this.amountOff,
    this.periods,
    required this.nextRenewalPrice,
  });

  static SubscriptionDiscount? maybeFromJson(Object? json) {
    if (json is! Map) return null;
    return SubscriptionDiscount(
      offerId: json['offerId'] as String?,
      amountOff: _num(json['amountOff']),
      periods: (json['periods'] as num?)?.toInt(),
      nextRenewalPrice: _num(json['nextRenewalPrice']),
    );
  }

  Map<String, dynamic> toJson() => {
    'offerId': offerId,
    'amountOff': amountOff,
    'periods': periods,
    'nextRenewalPrice': nextRenewalPrice,
  };
}

/// An automatic sale from `/v1/configs` `sales` (banners). Show it only while
/// [isRunning]; the server prices purchases itself.
class PublicSale {
  final String id;
  final Map<String, String>? label;

  /// `plan:pro`, `plan:*`, `integration:inventory`, `integration:*`.
  final List<String> appliesTo;
  final List<List<num>> discount;
  final int minMonths;
  final num? amountOff;
  final int? periods;
  final bool stack;
  final bool newCustomersOnly;
  final DateTime? startsAt;
  final DateTime? endsAt;

  const PublicSale({
    required this.id,
    this.label,
    this.appliesTo = const [],
    this.discount = const [],
    this.minMonths = 1,
    this.amountOff,
    this.periods,
    this.stack = false,
    this.newCustomersOnly = false,
    this.startsAt,
    this.endsAt,
  });

  bool isRunning([DateTime? now]) {
    final t = now ?? DateTime.now();
    if (startsAt != null && t.isBefore(startsAt!)) return false;
    if (endsAt != null && t.isAfter(endsAt!)) return false;
    return true;
  }

  /// The highest percent it gives (badges: "up to 50%").
  num get topPercent => discount.isEmpty
      ? 0
      : discount
            .map((k) => k.length > 1 ? k[1] : 0)
            .reduce((a, b) => a > b ? a : b);

  factory PublicSale.fromJson(Map<String, dynamic> json) => PublicSale(
    id: '${json['id']}',
    label: _label(json['label']),
    appliesTo:
        (json['appliesTo'] as List?)?.map((e) => '$e').toList() ?? const [],
    discount:
        (json['discount'] as List?)
            ?.whereType<List>()
            .map((k) => k.map(_num).toList())
            .toList() ??
        const [],
    minMonths: (json['minMonths'] as num?)?.toInt() ?? 1,
    amountOff: json['amountOff'] == null ? null : _num(json['amountOff']),
    periods: (json['periods'] as num?)?.toInt(),
    stack: json['stack'] == true,
    newCustomersOnly: json['newCustomersOnly'] == true,
    startsAt: json['startsAt'] == null
        ? null
        : DateTime.tryParse('${json['startsAt']}'),
    endsAt: json['endsAt'] == null
        ? null
        : DateTime.tryParse('${json['endsAt']}'),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'label': label,
    'appliesTo': appliesTo,
    'discount': discount,
    'minMonths': minMonths,
    'amountOff': amountOff,
    'periods': periods,
    'stack': stack,
    'newCustomersOnly': newCustomersOnly,
    'startsAt': startsAt?.toIso8601String(),
    'endsAt': endsAt?.toIso8601String(),
  };
}
