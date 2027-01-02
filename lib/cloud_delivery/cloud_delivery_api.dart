import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:feeef/interfaces/helpers.dart';

import 'delivery_policy.dart';

export 'delivery_policy.dart';

String _cloudString(dynamic value, [String fallback = '']) {
  if (value == null) return fallback;
  final text = value.toString().trim();
  return text.isEmpty ? fallback : text;
}

String? _cloudStringOrNull(dynamic value) {
  if (value == null) return null;
  final text = value.toString().trim();
  return text.isEmpty ? null : text;
}

/// How a carrier's status updates reach a courier account, and whether they do.
class CloudWebhookStatus {
  const CloudWebhookStatus({
    this.mode = CloudWebhookMode.none,
    this.state = CloudWebhookState.off,
    this.url,
    this.polling = false,
    this.canRefresh = false,
    this.lastEventAt,
    this.error,
  });

  /// `auto`: Cloud tells the carrier our link · `manual`: the merchant pastes
  /// [url] in the carrier's dashboard · `none`: the carrier sends no updates.
  final CloudWebhookMode mode;
  final CloudWebhookState state;
  final String? url;

  /// Cloud also asks the carrier for statuses on a schedule.
  final bool polling;

  /// "Refresh statuses" can pull the carrier's current status for open parcels.
  final bool canRefresh;
  final String? lastEventAt;

  /// Why registering the link at the carrier failed.
  final String? error;

  factory CloudWebhookStatus.fromJson(Map<String, dynamic> json) {
    return CloudWebhookStatus(
      mode: CloudWebhookMode.parse(json['mode']),
      state: CloudWebhookState.parse(json['state']),
      url: _cloudStringOrNull(json['url']),
      polling: json['polling'] == true,
      canRefresh: json['canRefresh'] == true,
      lastEventAt: _cloudStringOrNull(json['lastEventAt']),
      error: _cloudStringOrNull(json['error']),
    );
  }

  static CloudWebhookStatus? fromJsonOrNull(Object? json) =>
      json is Map ? CloudWebhookStatus.fromJson(json.cast<String, dynamic>()) : null;

  Map<String, dynamic> toJson() => {
    'mode': mode.name,
    'state': state.name,
    'url': url,
    'polling': polling,
    'canRefresh': canRefresh,
    'lastEventAt': lastEventAt,
    'error': error,
  };

  bool get isAuto => mode == CloudWebhookMode.auto;
  bool get isManual => mode == CloudWebhookMode.manual;
  bool get hasWebhook => mode != CloudWebhookMode.none;
  bool get isHealthy => state == CloudWebhookState.active;
}

enum CloudWebhookMode {
  auto,
  manual,
  none;

  static CloudWebhookMode parse(Object? value) => CloudWebhookMode.values
      .firstWhere((m) => m.name == value, orElse: () => CloudWebhookMode.none);
}

enum CloudWebhookState {
  active,
  waiting,
  error,
  off;

  static CloudWebhookState parse(Object? value) => CloudWebhookState.values
      .firstWhere((s) => s.name == value, orElse: () => CloudWebhookState.off);
}

/// Cloud carrier account (Opencod / Feeef Cloud Parcel API).
class CloudCarrierAccount implements Model {
  const CloudCarrierAccount({
    required this.id,
    required this.courierId,
    required this.provider,
    required this.name,
    required this.isActive,
    this.samePriceAllWilayas = false,
    this.fees = const {},
    this.webhookUrl,
    this.webhook = const CloudWebhookStatus(),
    this.configPreview = const {},
    this.labelSource,
    this.createdAt,
    this.updatedAt,
    this.joinedExisting = false,
    this.deliveryPolicy,
    this.openShipments = 0,
  });

  /// This store's orders still on the road with the account (account list only).
  final int openShipments;

  /// This store's delivery override for the account; null = store default.
  final DeliveryPolicy? deliveryPolicy;

  @override
  final String id;
  final String courierId;
  final String provider;
  final String name;
  final bool isActive;
  final bool samePriceAllWilayas;
  final Map<String, dynamic> fees;
  final String? webhookUrl;

  /// Status-update link health; older Cloud builds omit it (then [CloudWebhookStatus.mode] is `none`).
  final CloudWebhookStatus webhook;
  final Map<String, dynamic> configPreview;
  final String? labelSource;
  final String? createdAt;
  final String? updatedAt;

  /// True when this login already had a Cloud account. The token is the same one.
  final bool joinedExisting;

  factory CloudCarrierAccount.fromJson(Map<String, dynamic> json) {
    return CloudCarrierAccount(
      id: _cloudString(json['id']),
      courierId: _cloudString(json['courierId']),
      provider: _cloudString(json['provider']),
      name: _cloudString(json['name']),
      isActive: json['isActive'] as bool? ?? true,
      samePriceAllWilayas: json['samePriceAllWilayas'] as bool? ?? false,
      fees: (json['fees'] as Map?)?.cast<String, dynamic>() ?? const {},
      webhookUrl: _cloudStringOrNull(json['webhookUrl']),
      webhook:
          CloudWebhookStatus.fromJsonOrNull(json['webhook']) ??
          CloudWebhookStatus(
            mode: _cloudStringOrNull(json['webhookUrl']) == null
                ? CloudWebhookMode.none
                : CloudWebhookMode.manual,
            state: _cloudStringOrNull(json['webhookUrl']) == null
                ? CloudWebhookState.off
                : CloudWebhookState.waiting,
            url: _cloudStringOrNull(json['webhookUrl']),
          ),
      configPreview:
          (json['configPreview'] as Map?)?.cast<String, dynamic>() ?? const {},
      labelSource: _cloudStringOrNull(json['labelSource']),
      createdAt: _cloudStringOrNull(json['createdAt']),
      updatedAt: _cloudStringOrNull(json['updatedAt']),
      joinedExisting: json['joinedExisting'] == true,
      deliveryPolicy: DeliveryPolicy.fromJsonOrNull(json['deliveryPolicy']),
      openShipments: (json['openShipments'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
    'deliveryPolicy': deliveryPolicy?.toJson(),
    'id': id,
    'courierId': courierId,
    'provider': provider,
    'name': name,
    'isActive': isActive,
    'samePriceAllWilayas': samePriceAllWilayas,
    'fees': fees,
    'webhookUrl': webhookUrl,
    'webhook': webhook.toJson(),
    'configPreview': configPreview,
    'labelSource': labelSource,
    'createdAt': createdAt,
    'updatedAt': updatedAt,
    'joinedExisting': joinedExisting,
    'openShipments': openShipments,
  };

  CloudCarrierAccount copyWith({
    String? name,
    bool? isActive,
    bool? samePriceAllWilayas,
    Map<String, dynamic>? fees,
    String? webhookUrl,
    CloudWebhookStatus? webhook,
    DeliveryPolicy? deliveryPolicy,
    bool clearDeliveryPolicy = false,
  }) {
    return CloudCarrierAccount(
      id: id,
      courierId: courierId,
      provider: provider,
      name: name ?? this.name,
      isActive: isActive ?? this.isActive,
      samePriceAllWilayas: samePriceAllWilayas ?? this.samePriceAllWilayas,
      fees: fees ?? this.fees,
      webhookUrl: webhookUrl ?? this.webhookUrl,
      webhook: webhook ?? this.webhook,
      configPreview: configPreview,
      labelSource: labelSource,
      createdAt: createdAt,
      updatedAt: updatedAt,
      deliveryPolicy: clearDeliveryPolicy
          ? null
          : (deliveryPolicy ?? this.deliveryPolicy),
      openShipments: openShipments,
    );
  }

  num? get homeFee => fees['home'] as num? ?? fees['express_home'] as num?;
  num? get stopdeskFee =>
      fees['stopdesk'] as num? ??
      fees['desk'] as num? ??
      fees['express_desk'] as num?;

  bool get hasWebhook => webhookUrl != null && webhookUrl!.isNotEmpty;

  /// Search haystack for Merchant [ResourceView] `q`.
  String get searchText => '$name $courierId $provider $id'.toLowerCase();
}

/// Cloud parcel row (subset used by Merchant management UI).
class CloudParcel implements Model {
  const CloudParcel({
    required this.id,
    this.tracking,
    this.reference,
    this.status,
    this.carrierAccountId,
    this.courierId,
    this.customerName,
    this.customerPhone,
    this.toState,
    this.toCity,
    this.deliveryType,
    this.codAmount,
    this.raw = const {},
  });

  @override
  final String id;
  final String? tracking;
  final String? reference;
  final String? status;
  final String? carrierAccountId;
  final String? courierId;
  final String? customerName;
  final String? customerPhone;
  final String? toState;
  final String? toCity;
  final String? deliveryType;
  final num? codAmount;
  final Map<String, dynamic> raw;

  factory CloudParcel.fromJson(Map<String, dynamic> json) {
    Map<String, dynamic>? recipient;
    final rec = json['recipient'] ?? json['to'];
    if (rec is Map) recipient = rec.cast<String, dynamic>();
    Map<String, dynamic>? dest;
    final d = json['destination'];
    if (d is Map) dest = d.cast<String, dynamic>();
    return CloudParcel(
      id: _cloudString(json['id']),
      tracking: _cloudStringOrNull(
        json['trackingId'] ?? json['tracking'] ?? json['trackingCode'],
      ),
      reference: _cloudStringOrNull(json['reference']),
      status: _cloudStringOrNull(json['status']),
      carrierAccountId: _cloudStringOrNull(json['carrierAccountId']),
      courierId: _cloudStringOrNull(json['courierId']),
      customerName:
          _cloudStringOrNull(json['customerName']) ??
          _cloudStringOrNull(recipient?['name']),
      customerPhone:
          _cloudStringOrNull(json['customerPhone']) ??
          _cloudStringOrNull(recipient?['phone']),
      toState:
          _cloudStringOrNull(json['toState']) ??
          _cloudStringOrNull(dest?['state'] ?? dest?['stateCode']) ??
          _cloudStringOrNull(recipient?['state']),
      toCity:
          _cloudStringOrNull(json['toCity']) ??
          _cloudStringOrNull(dest?['city'] ?? dest?['cityName']) ??
          _cloudStringOrNull(recipient?['city']),
      deliveryType: _cloudStringOrNull(
        json['deliveryType'] ?? dest?['deliveryType'],
      ),
      codAmount: json['codAmount'] as num?,
      raw: Map<String, dynamic>.from(json),
    );
  }

  Map<String, dynamic> toJson() => Map<String, dynamic>.from(raw);

  /// Copies the row, optionally replacing [status] in both the field and `raw`.
  CloudParcel copyWith({String? status}) {
    final nextRaw = Map<String, dynamic>.from(raw);
    if (status != null) nextRaw['status'] = status;
    return CloudParcel(
      id: id,
      tracking: tracking,
      reference: reference,
      status: status ?? this.status,
      carrierAccountId: carrierAccountId,
      courierId: courierId,
      customerName: customerName,
      customerPhone: customerPhone,
      toState: toState,
      toCity: toCity,
      deliveryType: deliveryType,
      codAmount: codAmount,
      raw: nextRaw,
    );
  }

  String get title => tracking ?? reference ?? id;

  String get searchText =>
      '$id ${tracking ?? ''} ${reference ?? ''} ${status ?? ''} ${customerName ?? ''} ${customerPhone ?? ''} ${toState ?? ''} ${toCity ?? ''}'
          .toLowerCase();
}

/// GEO catalog carrier (`GET /geo/couriers`) — Opencod connect-wizard source of truth.
class CloudCourier implements Model {
  const CloudCourier({
    required this.id,
    required this.adapter,
    required this.name,
    required this.displayName,
    this.logoUrl,
    this.active = true,
    this.operatingCountries = const [],
    this.locales = const {},
    this.raw = const {},
  });

  @override
  final String id;
  final String adapter;
  final String name;
  final String displayName;
  final String? logoUrl;
  final bool active;
  final List<String> operatingCountries;
  final Map<String, dynamic> locales;
  final Map<String, dynamic> raw;

  factory CloudCourier.fromJson(Map<String, dynamic> json) {
    final id = _cloudString(json['id'] ?? json['courierId']);
    final name = _cloudString(json['name'] ?? json['displayName'], id);
    return CloudCourier(
      id: id,
      adapter: _cloudString(json['adapter'], id),
      name: name,
      displayName: _cloudString(json['displayName'], name),
      logoUrl: _cloudStringOrNull(json['logoUrl'] ?? json['logo']),
      active: json['active'] != false,
      operatingCountries: (json['operatingCountries'] as List? ?? const [])
          .map((e) => e.toString())
          .toList(),
      locales: (json['locales'] as Map?)?.cast<String, dynamic>() ?? const {},
      raw: Map<String, dynamic>.from(json),
    );
  }

  Map<String, dynamic> toJson() => Map<String, dynamic>.from(raw);

  String get title => displayName.isNotEmpty ? displayName : name;

  String get searchText =>
      '$id $adapter $name $displayName ${operatingCountries.join(' ')}'
          .toLowerCase();
}

/// Project default for Cloud label printing (courier stickers vs branded ticket).
class CloudLabelSettings {
  const CloudLabelSettings({
    this.defaultMode = 'carrier',
    this.defaultTemplateId,
  });

  final String defaultMode;
  final String? defaultTemplateId;

  bool get preferCarrier => defaultMode != 'platform';

  factory CloudLabelSettings.fromJson(Map<String, dynamic> json) {
    return CloudLabelSettings(
      defaultMode: _cloudString(json['defaultMode'], 'carrier'),
      defaultTemplateId: _cloudStringOrNull(json['defaultTemplateId']),
    );
  }
}

/// Branded ticket template (A6 / 100×100, locale, sender).
class CloudLabelTemplate {
  const CloudLabelTemplate({
    required this.id,
    required this.name,
    this.size = 'a6',
    this.locale = 'fr',
    this.senderName = '',
    this.senderPhone = '',
    this.senderCity = '',
    this.logoUrl = '',
    this.showLogo = false,
    this.isDefault = false,
  });

  final String id;
  final String name;
  final String size;
  final String locale;
  final String senderName;
  final String senderPhone;
  final String senderCity;
  final String logoUrl;
  final bool showLogo;
  final bool isDefault;

  factory CloudLabelTemplate.fromJson(Map<String, dynamic> json) {
    return CloudLabelTemplate(
      id: _cloudString(json['id']),
      name: _cloudString(json['name']),
      size: _cloudString(json['size'], 'a6'),
      locale: _cloudString(json['locale'], 'fr'),
      senderName: _cloudString(json['senderName']),
      senderPhone: _cloudString(json['senderPhone']),
      senderCity: _cloudString(json['senderCity']),
      logoUrl: _cloudString(json['logoUrl']),
      showLogo: json['showLogo'] as bool? ?? false,
      isDefault: json['isDefault'] as bool? ?? false,
    );
  }
}

/// Ship error code: the order's products default to different courier
/// accounts, so the caller must pick one (`carrierAccountId`).
const String kMixedCourierAccountsCode = 'MIXED_COURIER_ACCOUNTS';

/// Courier account ids (`ca_…`) from a [kMixedCourierAccountsCode] answer, or
/// null when [errorOrBody] is something else.
///
/// Accepts a [DioException], the single-ship 409 body
/// (`{code, message, accounts}`), a sendMany `failed` row
/// (`{code, details: {accounts}}`) or a Cloud `{error: {...}}` wrapper.
List<String>? mixedCourierAccountsFrom(Object? errorOrBody) {
  Object? data = errorOrBody;
  if (data is DioException) data = data.response?.data;
  if (data is! Map) return null;
  final map = data['error'] is Map ? data['error'] as Map : data;
  if (map['code']?.toString() != kMixedCourierAccountsCode) return null;
  final details = map['details'];
  final raw = map['accounts'] ?? (details is Map ? details['accounts'] : null);
  if (raw is! List) return const [];
  return [
    for (final a in raw)
      if (a != null && '$a'.trim().isNotEmpty) '$a'.trim(),
  ];
}

/// Live quote row from Cloud Parcel quotes.
class CloudQuote implements Model {
  const CloudQuote({
    required this.id,
    required this.name,
    this.amount,
    this.available = true,
    this.reason,
    this.accountId,
    this.courierId,
    this.matched,
    this.suggestedPickupId,
    this.suggestedDestinations = const [],
    this.raw = const {},
  });

  @override
  final String id;
  final String name;
  final num? amount;
  final bool available;
  final String? reason;
  final String? accountId;
  final String? courierId;
  final String? matched;
  final String? suggestedPickupId;
  final List<CloudSuggestedDestination> suggestedDestinations;
  final Map<String, dynamic> raw;

  factory CloudQuote.fromJson(Map<String, dynamic> json, {int index = 0}) {
    final accountId = _cloudStringOrNull(json['accountId']);
    final courierId = _cloudStringOrNull(json['courierId']);
    final id = _cloudString(
      json['id'] ?? accountId ?? courierId ?? 'quote-$index',
    );
    final suggestions = <CloudSuggestedDestination>[];
    final rawList = json['suggestedDestinations'];
    if (rawList is List) {
      for (final item in rawList) {
        if (item is Map) {
          suggestions.add(
            CloudSuggestedDestination.fromJson(Map<String, dynamic>.from(item)),
          );
        }
      }
    }
    return CloudQuote(
      id: id,
      name: _cloudString(
        json['name'] ?? json['accountName'] ?? json['courierId'] ?? 'Quote',
      ),
      amount:
          json['amount'] as num? ??
          json['price'] as num? ??
          json['fee'] as num?,
      available: json['available'] != false,
      reason: _cloudStringOrNull(json['reason']),
      accountId: accountId,
      courierId: courierId,
      matched: _cloudStringOrNull(json['matched']),
      suggestedPickupId: _cloudStringOrNull(json['suggestedPickupId']),
      suggestedDestinations: suggestions,
      raw: Map<String, dynamic>.from(json),
    );
  }

  Map<String, dynamic> toJson() => Map<String, dynamic>.from(raw);

  String get searchText =>
      '$name ${accountId ?? ''} ${courierId ?? ''} ${reason ?? ''} ${amount ?? ''}'
          .toLowerCase();
}

/// Same-wilaya covered commune suggested when a quote/ship hits no_coverage.
class CloudSuggestedDestination {
  const CloudSuggestedDestination({
    required this.stateCode,
    required this.cityName,
    this.distanceKm,
    this.pickupId,
    this.placeLabel,
  });

  final String stateCode;
  final String cityName;
  final num? distanceKm;
  final String? pickupId;

  /// Desk name shown on the chip. [cityName] stays the commune written on the parcel.
  final String? placeLabel;

  factory CloudSuggestedDestination.fromJson(Map<String, dynamic> json) {
    return CloudSuggestedDestination(
      stateCode: _cloudString(json['stateCode']),
      cityName: _cloudString(json['cityName']),
      distanceKm: json['distanceKm'] as num?,
      pickupId: _cloudStringOrNull(json['pickupId']),
    );
  }

  Map<String, dynamic> toJson() => {
    'stateCode': stateCode,
    'cityName': cityName,
    if (distanceKm != null) 'distanceKm': distanceKm,
    if (pickupId != null) 'pickupId': pickupId,
  };

  String get label {
    final desk = placeLabel?.trim();
    final place =
        (desk != null &&
            desk.isNotEmpty &&
            desk.toLowerCase() != cityName.toLowerCase())
        ? '$desk · $cityName'
        : cityName;
    if (distanceKm == null) return place;
    final km = distanceKm!;
    if (km < 1) return '$place (<1 km)';
    return '$place (${km.round()} km)';
  }
}

/// Inbound Cloud webhook / status event for one carrier account.
class CloudWebhookEvent implements Model {
  const CloudWebhookEvent({
    required this.id,
    required this.type,
    this.createdAt,
    this.tracking,
    this.outcome,
    this.reason,
    this.raw = const {},
  });

  @override
  final String id;

  /// The carrier's own status word (`sortie_en_livraison`, `Livré`, …).
  final String type;
  final String? createdAt;
  final String? tracking;

  /// What Cloud did with it: `applied` · `ignored` · `unmapped` · `error`.
  final String? outcome;
  final String? reason;
  final Map<String, dynamic> raw;

  factory CloudWebhookEvent.fromJson(
    Map<String, dynamic> json, {
    int index = 0,
  }) {
    final type = _cloudString(
      json['rawStatus'] ?? json['type'] ?? json['event'] ?? json['status'],
      'event',
    );
    final createdAt = _cloudStringOrNull(json['createdAt'] ?? json['at']);
    final tracking = _cloudStringOrNull(
      json['tracking'] ?? json['trackingCode'] ?? json['trackingId'],
    );
    final id = _cloudString(
      json['id'] ?? '$type-${createdAt ?? index}-$tracking',
    );
    return CloudWebhookEvent(
      id: id,
      type: type,
      createdAt: createdAt,
      tracking: tracking,
      outcome: _cloudStringOrNull(json['outcome']),
      reason: _cloudStringOrNull(json['reason']),
      raw: Map<String, dynamic>.from(json),
    );
  }

  Map<String, dynamic> toJson() => Map<String, dynamic>.from(raw);

  String get searchText =>
      '$id $type ${createdAt ?? ''} ${tracking ?? ''}'.toLowerCase();
}

/// GEO stopdesk / pickup (`pkp_…`) for office delivery.
class CloudPickup implements Model {
  const CloudPickup({
    required this.id,
    required this.label,
    this.state,
    this.city,
    this.lat,
    this.lng,
    this.raw = const {},
  });

  @override
  final String id;
  final String label;
  final String? state;
  final String? city;

  /// Desk GPS when Geo published it. Null when the carrier has no coordinates.
  final double? lat;
  final double? lng;
  final Map<String, dynamic> raw;

  factory CloudPickup.fromJson(Map<String, dynamic> json) {
    final id = _cloudString(json['id']);
    final cityRaw = json['city'];
    String? cityName;
    String? stateCode;
    if (cityRaw is Map) {
      cityName = _cloudStringOrNull(cityRaw['name'] ?? cityRaw['displayName']);
      stateCode = _cloudStringOrNull(cityRaw['stateCode'] ?? cityRaw['state']);
    } else {
      cityName = _cloudStringOrNull(cityRaw ?? json['commune']);
    }
    final loc = json['location'];
    double? lat;
    double? lng;
    if (loc is Map) {
      final rawLat = loc['lat'];
      final rawLng = loc['lng'];
      if (rawLat is num) lat = rawLat.toDouble();
      if (rawLng is num) lng = rawLng.toDouble();
    }
    return CloudPickup(
      id: id,
      label: _cloudString(
        json['displayName'] ?? json['name'] ?? json['label'] ?? id,
      ),
      state:
          _cloudStringOrNull(json['state'] ?? json['stateCode']) ?? stateCode,
      city: cityName,
      lat: lat,
      lng: lng,
      raw: Map<String, dynamic>.from(json),
    );
  }

  Map<String, dynamic> toJson() => Map<String, dynamic>.from(raw);

  String get searchText =>
      '$id $label ${state ?? ''} ${city ?? ''}'.toLowerCase();
}

class CloudFeesMatrix {
  const CloudFeesMatrix({
    this.samePriceAllWilayas = false,
    this.defaults = const {},
    this.rows = const [],
  });

  final bool samePriceAllWilayas;
  final Map<String, dynamic> defaults;
  final List<Map<String, dynamic>> rows;

  factory CloudFeesMatrix.fromJson(Map<String, dynamic> json) {
    final rowsRaw = json['rows'] as List? ?? const [];
    return CloudFeesMatrix(
      samePriceAllWilayas: json['samePriceAllWilayas'] as bool? ?? false,
      defaults:
          (json['defaults'] as Map?)?.cast<String, dynamic>() ??
          (json['fees'] as Map?)?.cast<String, dynamic>() ??
          const {},
      rows: rowsRaw.map((e) => Map<String, dynamic>.from(e as Map)).toList(),
    );
  }
}

class CloudFeeImportJob {
  const CloudFeeImportJob({
    required this.id,
    required this.status,
    this.fromStateCode,
    this.total = 0,
    this.completed = 0,
    this.error,
  });

  final String id;
  final String status;
  final String? fromStateCode;
  final int total;
  final int completed;
  final String? error;

  bool get isRunning => status == 'queued' || status == 'processing';

  factory CloudFeeImportJob.fromJson(Map<String, dynamic> json) {
    return CloudFeeImportJob(
      id: json['id'] as String,
      status: json['status'] as String? ?? 'queued',
      fromStateCode: json['fromStateCode'] as String?,
      total: (json['total'] as num?)?.toInt() ?? 0,
      completed: (json['completed'] as num?)?.toInt() ?? 0,
      error: json['error'] as String?,
    );
  }
}

class CloudQuotesResult {
  const CloudQuotesResult({this.quotes = const [], this.recommended});

  final List<Map<String, dynamic>> quotes;
  final Map<String, dynamic>? recommended;

  factory CloudQuotesResult.fromJson(dynamic data) {
    if (data is List) {
      return CloudQuotesResult(
        quotes: data.map((e) => Map<String, dynamic>.from(e as Map)).toList(),
      );
    }
    if (data is Map) {
      final quotes = (data['quotes'] as List? ?? const [])
          .map((e) => Map<String, dynamic>.from(e as Map))
          .toList();
      final rec = data['recommended'];
      return CloudQuotesResult(
        quotes: quotes,
        recommended: rec is Map ? Map<String, dynamic>.from(rec) : null,
      );
    }
    return const CloudQuotesResult();
  }
}

/// A courier account in a [CloudSendPlan].
class CloudSendPlanAccount {
  const CloudSendPlanAccount({
    required this.id,
    required this.name,
    this.courierId = '',
    this.provider = '',
  });

  final String id;
  final String name;
  final String courierId;
  final String provider;

  factory CloudSendPlanAccount.fromJson(Map<String, dynamic> json) =>
      CloudSendPlanAccount(
        id: _cloudString(json['id']),
        name: _cloudString(json['name'], _cloudString(json['id'])),
        courierId: _cloudString(json['courierId']),
        provider: _cloudString(json['provider']),
      );
}

/// One order in a [CloudSendPlan]: the courier it is assigned to, if any.
class CloudSendPlanOrder {
  const CloudSendPlanOrder({
    required this.orderId,
    this.destination,
    this.accountId,
    this.source,
    this.mixed = const [],
    this.unlinkedAccountId,
    this.codAmount,
  });

  /// Cash the courier will collect (0 when paid); null from an older server.
  final num? codAmount;

  final String orderId;

  /// Key into [CloudSendPlan.destinations]; null without a wilaya.
  final String? destination;

  /// Linked account this order is assigned to; null when none applies.
  final String? accountId;

  /// `order` (checkout parcels) | `product` | `store`.
  final String? source;

  /// Linked accounts the order's products split across (pick one).
  final List<String> mixed;

  /// Assigned account that is no longer linked to the store.
  final String? unlinkedAccountId;

  factory CloudSendPlanOrder.fromJson(Map<String, dynamic> json) =>
      CloudSendPlanOrder(
        orderId: _cloudString(json['orderId']),
        destination: _cloudStringOrNull(json['destination']),
        accountId: _cloudStringOrNull(json['accountId']),
        source: _cloudStringOrNull(json['source']),
        mixed: [
          for (final id in (json['mixed'] as List? ?? const []))
            if (id != null && id.toString().isNotEmpty) id.toString(),
        ],
        unlinkedAccountId: _cloudStringOrNull(json['unlinkedAccountId']),
        codAmount: json['codAmount'] as num?,
      );
}

/// Every linked account's quote for one destination of a [CloudSendPlan].
class CloudSendPlanDestination {
  const CloudSendPlanDestination({
    required this.key,
    required this.state,
    this.city,
    this.deliveryType = 'home',
    this.quotes = const [],
    this.error,
  });

  final String key;
  final String state;
  final String? city;
  final String deliveryType;
  final List<CloudQuote> quotes;
  final String? error;

  factory CloudSendPlanDestination.fromJson(Map<String, dynamic> json) {
    final raw = json['quotes'] as List? ?? const [];
    return CloudSendPlanDestination(
      key: _cloudString(json['key']),
      state: _cloudString(json['state']),
      city: _cloudStringOrNull(json['city']),
      deliveryType: _cloudString(json['deliveryType'], 'home'),
      quotes: [
        for (var i = 0; i < raw.length; i++)
          if (raw[i] is Map)
            CloudQuote.fromJson(
              Map<String, dynamic>.from(raw[i] as Map),
              index: i,
            ),
      ],
      error: _cloudStringOrNull(json['error']),
    );
  }
}

/// `POST /stores/:id/orders/cloud-parcels/plan`: assigned couriers and quotes in one call.
class CloudSendPlan {
  const CloudSendPlan({
    this.accounts = const [],
    this.orders = const [],
    this.destinations = const {},
  });

  final List<CloudSendPlanAccount> accounts;
  final List<CloudSendPlanOrder> orders;

  /// By [CloudSendPlanDestination.key].
  final Map<String, CloudSendPlanDestination> destinations;

  factory CloudSendPlan.fromJson(dynamic data) {
    if (data is! Map) return const CloudSendPlan();
    List<Map<String, dynamic>> maps(Object? raw) => [
      for (final row in (raw as List? ?? const []))
        if (row is Map) Map<String, dynamic>.from(row),
    ];
    final destinations = maps(data['destinations'])
        .map(CloudSendPlanDestination.fromJson);
    return CloudSendPlan(
      accounts: maps(data['accounts'])
          .map(CloudSendPlanAccount.fromJson)
          .toList(),
      orders: maps(data['orders']).map(CloudSendPlanOrder.fromJson).toList(),
      destinations: {for (final d in destinations) d.key: d},
    );
  }
}

/// One row from batch `POST …/carrier-accounts/fees/resolve`.
class CloudFeeResolveRow {
  const CloudFeeResolveRow({
    required this.accountId,
    this.amount,
    this.matched = 'default',
    this.fees = const {},
  });

  final String accountId;
  final num? amount;
  final String matched;
  final Map<String, num?> fees;

  factory CloudFeeResolveRow.fromJson(Map<String, dynamic> json) {
    final feesRaw = json['fees'];
    final fees = <String, num?>{};
    if (feesRaw is Map) {
      for (final e in feesRaw.entries) {
        final v = e.value;
        fees[e.key.toString()] = v is num ? v : null;
      }
    }
    return CloudFeeResolveRow(
      accountId: (json['accountId'] ?? '').toString(),
      amount: json['amount'] as num?,
      matched: (json['matched'] ?? 'default').toString(),
      fees: fees,
    );
  }

  num? feeFor(String deliveryType) => fees[deliveryType];
}

/// One row from `POST /stores/:storeId/parcels:batch`.
class CloudParcelBatchItem {
  const CloudParcelBatchItem({
    required this.id,
    required this.ok,
    this.pending = false,
    this.error,
    this.code,
    this.details,
    this.parcel,
  });

  final String id;
  final bool ok;

  /// Cloud accepted the batch and is still working. Do not roll the row back.
  final bool pending;
  final String? error;
  final String? code;
  final Map<String, dynamic>? details;
  final CloudParcel? parcel;

  factory CloudParcelBatchItem.fromJson(Map<String, dynamic> json) {
    final raw = json['parcel'];
    return CloudParcelBatchItem(
      id: _cloudString(json['id']),
      ok: json['ok'] == true,
      pending: json['pending'] == true,
      error: _cloudStringOrNull(json['error']),
      code: _cloudStringOrNull(json['code']),
      details: json['details'] is Map
          ? Map<String, dynamic>.from(json['details'] as Map)
          : null,
      parcel: raw is Map
          ? CloudParcel.fromJson(Map<String, dynamic>.from(raw))
          : null,
    );
  }
}

/// Summary of a parcel batch. [succeeded] excludes [pending] rows.
class CloudParcelBatchResult {
  const CloudParcelBatchResult({
    required this.total,
    required this.succeeded,
    required this.failed,
    required this.pending,
    required this.results,
  });

  final int total;
  final int succeeded;
  final int failed;
  final int pending;
  final List<CloudParcelBatchItem> results;

  factory CloudParcelBatchResult.fromJson(Map<String, dynamic> json) {
    final rows = json['results'];
    return CloudParcelBatchResult(
      total: (json['total'] as num?)?.toInt() ?? 0,
      succeeded: (json['succeeded'] as num?)?.toInt() ?? 0,
      failed: (json['failed'] as num?)?.toInt() ?? 0,
      pending: (json['pending'] as num?)?.toInt() ?? 0,
      results: rows is List
          ? [
              for (final row in rows)
                if (row is Map)
                  CloudParcelBatchItem.fromJson(Map<String, dynamic>.from(row)),
            ]
          : const [],
    );
  }
}

/// Full management client for Cloud carrier-accounts + parcels via Feeef proxy.
class CloudDeliveryApi {
  CloudDeliveryApi({required this.client});

  final Dio client;

  Map<String, dynamic> _unwrapMap(Response res) {
    final data = res.data['data'];
    return Map<String, dynamic>.from(data as Map);
  }

  List<Map<String, dynamic>> _unwrapList(Response res) {
    final data = res.data['data'] as List? ?? const [];
    return data.map((e) => Map<String, dynamic>.from(e as Map)).toList();
  }

  Future<List<CloudCarrierAccount>> listCarrierAccounts(String storeId) async {
    final res = await client.get('/stores/$storeId/carrier-accounts');
    return _unwrapList(res).map(CloudCarrierAccount.fromJson).toList();
  }

  Future<CloudCarrierAccount> createCarrierAccount(
    String storeId, {
    required String courierId,
    required String name,
    required Map<String, dynamic> config,
    bool? samePriceAllWilayas,
    Map<String, dynamic>? fees,
    String? linkCode,
  }) async {
    final res = await client.post(
      '/stores/$storeId/carrier-accounts',
      data: {
        'courierId': courierId,
        'name': name,
        'config': config,
        if (linkCode != null && linkCode.isNotEmpty) 'linkCode': linkCode,
        if (samePriceAllWilayas != null)
          'samePriceAllWilayas': samePriceAllWilayas,
        if (fees != null) 'fees': fees,
      },
    );
    return CloudCarrierAccount.fromJson(_unwrapMap(res));
  }

  Future<CloudCarrierAccount> updateCarrierAccount(
    String storeId,
    String accountId,
    Map<String, dynamic> body,
  ) async {
    final res = await client.put(
      '/stores/$storeId/carrier-accounts/$accountId',
      data: body,
    );
    return CloudCarrierAccount.fromJson(_unwrapMap(res));
  }

  /// Save this store's delivery override for one account; `null` = inherit the store default.
  Future<CloudCarrierAccount> setCarrierAccountDeliveryPolicy(
    String storeId,
    String accountId,
    DeliveryPolicy? policy,
  ) => updateCarrierAccount(storeId, accountId, {
    'deliveryPolicy': policy == null || policy.isEmpty ? null : policy.toJson(),
  });

  Future<void> deleteCarrierAccount(String storeId, String accountId) async {
    await client.delete('/stores/$storeId/carrier-accounts/$accountId');
  }

  /// Catalog for the connect wizard. Omit [country] (or pass `ALL`) to include
  /// every operating country — Libya-only carriers (Turbo, AccurateSS) otherwise
  /// never appear when the default was Algeria.
  Future<List<CloudCourier>> listCouriers(
    String storeId, {
    String? country,
    String lang = 'fr',
  }) async {
    final res = await client.get(
      '/stores/$storeId/couriers',
      queryParameters: {
        'lang': lang,
        if (country != null && country.isNotEmpty) 'country': country,
      },
    );
    return _unwrapList(res)
        .map(CloudCourier.fromJson)
        .where((c) => c.id.isNotEmpty)
        .toList();
  }

  Future<Map<String, dynamic>> ecotrackLogin(
    String storeId, {
    required String baseUrl,
    required String email,
    required String password,
  }) async {
    final res = await client.post(
      '/stores/$storeId/carrier-accounts/ecotrack-login',
      data: {'baseUrl': baseUrl, 'email': email, 'password': password},
    );
    return _unwrapMap(res);
  }

  /// Maystro merchant web login (username/password → API token). Password is not stored.
  Future<Map<String, dynamic>> maystroLogin(
    String storeId, {
    required String username,
    required String password,
  }) async {
    final res = await client.post(
      '/stores/$storeId/carrier-accounts/maystro-login',
      data: {'username': username, 'password': password},
    );
    return _unwrapMap(res);
  }

  /// Accurate Logistics login (username/password → bearer token). Password is not stored.
  Future<Map<String, dynamic>> accuratessLogin(
    String storeId, {
    required String username,
    required String password,
    String? baseUrl,
  }) async {
    final res = await client.post(
      '/stores/$storeId/carrier-accounts/accuratess-login',
      data: {
        'username': username,
        'password': password,
        if (baseUrl != null && baseUrl.trim().isNotEmpty) 'baseUrl': baseUrl.trim(),
      },
    );
    return _unwrapMap(res);
  }

  Future<List<CloudParcel>> listParcels(
    String storeId, {
    Map<String, dynamic>? query,
  }) async {
    final res = await client.get(
      '/stores/$storeId/parcels',
      queryParameters: query,
    );
    return _unwrapList(res).map(CloudParcel.fromJson).toList();
  }

  Future<CloudParcel> createParcel(
    String storeId,
    Map<String, dynamic> body,
  ) async {
    final res = await client.post('/stores/$storeId/parcels', data: body);
    return CloudParcel.fromJson(_unwrapMap(res));
  }

  Future<CloudParcel> getParcel(String storeId, String parcelId) async {
    final res = await client.get('/stores/$storeId/parcels/$parcelId');
    return CloudParcel.fromJson(_unwrapMap(res));
  }

  Future<CloudParcel> updateParcel(
    String storeId,
    String parcelId,
    Map<String, dynamic> body,
  ) async {
    final res = await client.patch(
      '/stores/$storeId/parcels/$parcelId',
      data: body,
    );
    return CloudParcel.fromJson(_unwrapMap(res));
  }

  Future<CloudParcel> sendParcel(String storeId, String parcelId) async {
    final res = await client.post(
      '/stores/$storeId/parcels/$parcelId/send',
      data: const <String, dynamic>{},
    );
    return CloudParcel.fromJson(_unwrapMap(res));
  }

  Future<CloudParcel> syncParcel(String storeId, String parcelId) async {
    final res = await client.post(
      '/stores/$storeId/parcels/$parcelId/sync',
      data: const <String, dynamic>{},
    );
    return CloudParcel.fromJson(_unwrapMap(res));
  }

  Future<CloudParcel> cancelParcel(
    String storeId,
    String parcelId, {
    String? force,
  }) async {
    final res = await client.post(
      '/stores/$storeId/parcels/$parcelId/cancel',
      data: {if (force != null) 'force': force},
    );
    return CloudParcel.fromJson(_unwrapMap(res));
  }

  /// Send, sync, cancel, or delete many parcels in one request.
  Future<CloudParcelBatchResult> batchParcels(
    String storeId, {
    required String action,
    required List<CloudParcel> parcels,
  }) async {
    final res = await client.post(
      '/stores/$storeId/parcels:batch',
      data: {
        'action': action,
        'items': [
          for (final parcel in parcels)
            {
              'id': parcel.id,
              if (parcel.carrierAccountId != null &&
                  parcel.carrierAccountId!.isNotEmpty)
                'carrierAccountId': parcel.carrierAccountId,
            },
        ],
      },
      options: Options(receiveTimeout: const Duration(seconds: 120)),
    );
    return CloudParcelBatchResult.fromJson(_unwrapMap(res));
  }

  Future<void> deleteParcel(String storeId, String parcelId) async {
    await client.delete('/stores/$storeId/parcels/$parcelId');
  }

  Future<Uint8List> labelPdf(
    String storeId,
    String parcelId, {
    String? source,
    String? size,
    String? lang,
    String? templateId,
  }) async {
    final res = await client.get<List<int>>(
      '/stores/$storeId/parcels/$parcelId/label',
      queryParameters: {
        if (source != null) 'source': source,
        if (size != null) 'size': size,
        if (lang != null) 'lang': lang,
        if (templateId != null) 'templateId': templateId,
      },
      options: Options(
        responseType: ResponseType.bytes,
        receiveTimeout: const Duration(seconds: 30),
        // Override the client's Accept: application/json so a PDF body is
        // returned instead of a JSON error wrapper.
        headers: const {'Accept': 'application/pdf, application/json'},
      ),
    );
    return Uint8List.fromList(res.data ?? const []);
  }

  /// Merged PDF for many parcels (Cloud POST /parcels/labels).
  Future<CloudLabelsBulkResponse> labelsPdf(
    String storeId,
    List<String> parcelIds, {
    String? source,
    String? size,
    String? lang,
    String? templateId,
  }) async {
    final res = await client.post<List<int>>(
      '/stores/$storeId/parcels/labels',
      data: {
        'parcelIds': parcelIds,
        if (source != null) 'source': source,
        if (size != null) 'size': size,
        if (lang != null) 'lang': lang,
        if (templateId != null) 'templateId': templateId,
      },
      options: Options(
        responseType: ResponseType.bytes,
        receiveTimeout: const Duration(seconds: 120),
        headers: const {'Accept': 'application/pdf, application/json'},
      ),
    );
    return CloudLabelsBulkResponse.fromResponse(res);
  }

  Future<CloudLabelSettings> getLabelSettings(String storeId) async {
    final res = await client.get('/stores/$storeId/label-settings');
    return CloudLabelSettings.fromJson(_unwrapMap(res));
  }

  Future<CloudLabelSettings> updateLabelSettings(
    String storeId, {
    String? defaultMode,
    String? defaultTemplateId,
    bool clearDefaultTemplate = false,
  }) async {
    final res = await client.patch(
      '/stores/$storeId/label-settings',
      data: {
        if (defaultMode != null) 'defaultMode': defaultMode,
        if (clearDefaultTemplate)
          'defaultTemplateId': null
        else if (defaultTemplateId != null)
          'defaultTemplateId': defaultTemplateId,
      },
    );
    return CloudLabelSettings.fromJson(_unwrapMap(res));
  }

  Future<List<CloudLabelTemplate>> listLabelTemplates(String storeId) async {
    final res = await client.get('/stores/$storeId/label-templates');
    return [
      for (final row in _unwrapList(res)) CloudLabelTemplate.fromJson(row),
    ];
  }

  Future<CloudLabelTemplate> createLabelTemplate(
    String storeId,
    Map<String, dynamic> body,
  ) async {
    final res = await client.post(
      '/stores/$storeId/label-templates',
      data: body,
    );
    return CloudLabelTemplate.fromJson(_unwrapMap(res));
  }

  Future<CloudLabelTemplate> updateLabelTemplate(
    String storeId,
    String templateId,
    Map<String, dynamic> body,
  ) async {
    final res = await client.patch(
      '/stores/$storeId/label-templates/$templateId',
      data: body,
    );
    return CloudLabelTemplate.fromJson(_unwrapMap(res));
  }

  Future<List<Map<String, dynamic>>> listParcelEvents(
    String storeId,
    String parcelId,
  ) async {
    final res = await client.get('/stores/$storeId/parcels/$parcelId/events');
    return _unwrapList(res);
  }

  Future<CloudQuotesResult> quoteResult(
    String storeId, {
    required String state,
    String? city,
    required String deliveryType,
    String? carrierAccountId,
    String country = 'DZ',
  }) async {
    final res = await client.post(
      '/stores/$storeId/carrier-accounts/quotes',
      data: {
        'country': country,
        'state': state,
        if (city != null && city.isNotEmpty) 'city': city,
        'deliveryType': deliveryType,
        if (carrierAccountId != null) 'carrierAccountId': carrierAccountId,
        'includeUnavailable': true,
      },
    );
    return CloudQuotesResult.fromJson(res.data['data']);
  }

  /// Batch fee resolve for create-parcel — one destination, every account.
  Future<List<CloudFeeResolveRow>> resolveFeesBatch(
    String storeId, {
    required String state,
    String? city,
    String deliveryType = 'home',
    List<String>? accountIds,
    String country = 'DZ',
  }) async {
    final res = await client.post(
      '/stores/$storeId/carrier-accounts/fees/resolve',
      data: {
        'country': country,
        'state': state,
        if (city != null && city.isNotEmpty) 'city': city,
        'deliveryType': deliveryType,
        if (accountIds != null) 'accountIds': accountIds,
      },
    );
    return [
      for (final row in _unwrapList(res)) CloudFeeResolveRow.fromJson(row),
    ];
  }

  Future<CloudFeesMatrix> getFees(String storeId, String accountId) async {
    final res = await client.get(
      '/stores/$storeId/carrier-accounts/$accountId/fees',
    );
    return CloudFeesMatrix.fromJson(_unwrapMap(res));
  }

  Future<CloudFeesMatrix> putFees(
    String storeId,
    String accountId,
    Map<String, dynamic> body,
  ) async {
    final res = await client.put(
      '/stores/$storeId/carrier-accounts/$accountId/fees',
      data: body,
    );
    return CloudFeesMatrix.fromJson(_unwrapMap(res));
  }

  Future<CloudFeeImportJob> queueFeeImport(
    String storeId,
    String accountId, {
    String? fromStateCode,
  }) async {
    final res = await client.post(
      '/stores/$storeId/carrier-accounts/$accountId/fees/import',
      data: {
        'wait': false,
        if (fromStateCode != null) 'fromStateCode': fromStateCode,
      },
    );
    return CloudFeeImportJob.fromJson(_unwrapMap(res));
  }

  Future<CloudFeeImportJob> feeImportJob(
    String storeId,
    String accountId,
    String jobId,
  ) async {
    final res = await client.get(
      '/stores/$storeId/carrier-accounts/$accountId/fees/import/$jobId',
    );
    return CloudFeeImportJob.fromJson(_unwrapMap(res));
  }

  /// Queue Cloud fee import, poll until terminal, return the new matrix.
  Future<CloudFeesMatrix> importFeesAndWait(
    String storeId,
    String accountId, {
    String? fromStateCode,
    void Function(CloudFeeImportJob job)? onProgress,
  }) async {
    var job = await queueFeeImport(
      storeId,
      accountId,
      fromStateCode: fromStateCode,
    );
    onProgress?.call(job);
    final deadline = DateTime.now().add(const Duration(minutes: 10));
    while (job.isRunning) {
      if (DateTime.now().isAfter(deadline)) {
        throw Exception(
          'Fee import is still running at the carrier — retry in a moment.',
        );
      }
      await Future<void>.delayed(const Duration(milliseconds: 1250));
      job = await feeImportJob(storeId, accountId, job.id);
      onProgress?.call(job);
    }
    if (job.status == 'failed') {
      throw Exception(
        job.error ?? 'The carrier failed to provide its rate card.',
      );
    }
    // Import writes the matrix in one shot at the end — brief retries cover
    // gateway lag before GET …/fees sees the new rows.
    CloudFeesMatrix? matrix;
    for (var attempt = 0; attempt < 5; attempt++) {
      if (attempt > 0) {
        await Future<void>.delayed(Duration(milliseconds: 400 * attempt));
      }
      matrix = await getFees(storeId, accountId);
      if (matrix.rows.isNotEmpty) return matrix;
    }
    throw Exception('The carrier returned no rates.');
  }

  Future<Map<String, dynamic>> syncAccount(
    String storeId,
    String accountId,
  ) async {
    final res = await client.post(
      '/stores/$storeId/carrier-accounts/$accountId/sync',
    );
    return _unwrapMap(res);
  }

  /// Verifies the account's status-update link and repairs it where Cloud can
  /// (ZR Express: re-registers at the carrier). A failure is on [CloudCarrierAccount.webhook].
  Future<CloudCarrierAccount> checkWebhook(
    String storeId,
    String accountId,
  ) async {
    final res = await client.post(
      '/stores/$storeId/carrier-accounts/$accountId/webhook/check',
    );
    return CloudCarrierAccount.fromJson(_unwrapMap(res));
  }

  Future<List<Map<String, dynamic>>> listWebhookEvents(
    String storeId,
    String accountId, {
    int limit = 50,
  }) async {
    final res = await client.get(
      '/stores/$storeId/carrier-accounts/$accountId/webhook-events',
      queryParameters: {'limit': limit},
    );
    return _unwrapList(res);
  }

  Future<List<Map<String, dynamic>>> listRemoteParcels(
    String storeId,
    String accountId, {
    required String startDate,
    required String endDate,
  }) async {
    final res = await client.get(
      '/stores/$storeId/carrier-accounts/$accountId/remote-parcels',
      queryParameters: {'startDate': startDate, 'endDate': endDate},
    );
    return _unwrapList(res);
  }

  Future<Map<String, dynamic>> importRemoteParcels(
    String storeId,
    String accountId,
    Map<String, dynamic> body,
  ) async {
    final res = await client.post(
      '/stores/$storeId/carrier-accounts/$accountId/import',
      data: body,
    );
    return _unwrapMap(res);
  }

  Future<List<Map<String, dynamic>>> listCourierFees(
    String storeId, {
    String? accountId,
    bool unassigned = false,
  }) async {
    final res = await client.get(
      unassigned
          ? '/stores/$storeId/courier-fees/unassigned'
          : '/stores/$storeId/courier-fees',
      queryParameters: {
        if (!unassigned && accountId != null) 'accountId': accountId,
      },
    );
    return _unwrapList(res);
  }

  /// Replaces the store's unassigned (no courier) fee card in one shot — the
  /// default delivery prices. [rows] use `stateCode: '*'` for the whole country
  /// and `cityName: null` for a state-wide price; an empty list clears the card.
  Future<List<Map<String, dynamic>>> replaceUnassignedCourierFees(
    String storeId,
    List<Map<String, dynamic>> rows,
  ) async {
    final res = await client.put(
      '/stores/$storeId/courier-fees/unassigned',
      data: {'rows': rows},
    );
    return _unwrapList(res);
  }

  Future<Map<String, dynamic>> createCourierFee(
    String storeId,
    Map<String, dynamic> body,
  ) async {
    final res = await client.post('/stores/$storeId/courier-fees', data: body);
    return _unwrapMap(res);
  }

  Future<Map<String, dynamic>> updateCourierFee(
    String storeId,
    String feeId,
    Map<String, dynamic> body,
  ) async {
    final res = await client.patch(
      '/stores/$storeId/courier-fees/$feeId',
      data: body,
    );
    return _unwrapMap(res);
  }

  Future<void> deleteCourierFee(String storeId, String feeId) async {
    await client.delete('/stores/$storeId/courier-fees/$feeId');
  }

  /// GEO stopdesk offices (`pkp_…`) — required when shipping `stopdesk`.
  Future<List<Map<String, dynamic>>> listPickups({
    String country = 'DZ',
    String? courier,
    String? state,
    String? city,
    String lang = 'fr',
  }) async {
    final res = await client.get(
      '/geo/pickups',
      queryParameters: {
        'country': country,
        'lang': lang,
        if (courier != null && courier.isNotEmpty) 'courier': courier,
        if (state != null && state.isNotEmpty) 'state': state,
        if (city != null && city.isNotEmpty) 'city': city,
      },
    );
    return _unwrapList(res);
  }

  /// Ships one order. Without [carrierAccountId] the backend uses the order
  /// products' default courier account (`Product.shippingFeeId`), else the
  /// store's; it answers 409 [kMixedCourierAccountsCode] when the products
  /// default to different accounts (see [mixedCourierAccountsFrom]).
  Future<Map<String, dynamic>> shipOrder(
    String storeId,
    String orderId, {
    String? carrierAccountId,
    String? pickupId,
    String? note,
    String coverageFallback = 'nearest_covered',
    Map<String, dynamic>? destinationOverride,
  }) async {
    final res = await client.post(
      '/stores/$storeId/orders/$orderId/cloud-parcels/send',
      data: {
        if (carrierAccountId != null && carrierAccountId.isNotEmpty)
          'carrierAccountId': carrierAccountId,
        if (pickupId != null && pickupId.isNotEmpty) 'pickupId': pickupId,
        if (note != null && note.isNotEmpty) 'note': note,
        // Always send the flag. Omitting `none` makes the API default back to
        // `nearest_covered`, so the sheet toggle would not turn nearest cover off.
        'coverageFallback': coverageFallback,
        if (destinationOverride != null)
          'destinationOverride': destinationOverride,
      },
    );
    return _unwrapMap(res);
  }

  /// Plans a send for [orderIds] (at most 500): each order's assigned courier
  /// and every linked account's quote per destination, in one call.
  Future<CloudSendPlan> planSend(
    String storeId, {
    required List<String> orderIds,
  }) async {
    final res = await client.post(
      '/stores/$storeId/orders/cloud-parcels/plan',
      options: Options(receiveTimeout: const Duration(minutes: 2)),
      data: {'orderIds': orderIds},
    );
    return CloudSendPlan.fromJson(res.data['data']);
  }

  /// Ships many orders. An item's own `carrierAccountId` wins over
  /// [carrierAccountId]. Without either, each order uses its
  /// products' default courier account; mixed orders come back in `failed`
  /// with code [kMixedCourierAccountsCode] and `details.accounts`.
  Future<Map<String, dynamic>> shipOrders(
    String storeId, {
    required List<Map<String, dynamic>> items,
    String? carrierAccountId,
    String? note,
    String coverageFallback = 'nearest_covered',
  }) async {
    // A selection of up to 500 stays one request. Cloud splits it into the
    // courier's 50–100 parcel calls and rests 1–5s between those chunks.
    // The call stays open until that finishes.
    final res = await client.post(
      '/stores/$storeId/orders/cloud-parcels/sendMany',
      options: Options(
        receiveTimeout: const Duration(minutes: 15),
        sendTimeout: const Duration(minutes: 2),
      ),
      data: {
        'items': items,
        if (carrierAccountId != null && carrierAccountId.isNotEmpty)
          'carrierAccountId': carrierAccountId,
        if (note != null && note.isNotEmpty) 'note': note,
        // Always send the flag. Omitting `none` makes the API default back to
        // `nearest_covered`, so the sheet toggle would not turn nearest cover off.
        'coverageFallback': coverageFallback,
      },
    );
    return _unwrapMap(res);
  }

  /// Detach one order from Cloud delivery (`POST .../unsend`).
  ///
  /// [force] (default true) detaches even when the courier cancel fails — wrong
  /// tracking, or the parcel is already gone at the courier. With `false` the
  /// courier error is thrown and the order stays linked.
  Future<Map<String, dynamic>> unsendOrder(
    String storeId,
    String orderId, {
    bool force = true,
  }) async {
    final res = await client.post(
      '/stores/$storeId/orders/$orderId/cloud-parcels/unsend',
      data: {'force': force},
    );
    return _unwrapMap(res);
  }

  /// Detach many orders from Cloud delivery (`POST .../unsendMany`).
  ///
  /// One request per 200 ids. Parcel cancels are batched on the server.
  /// [CloudUnsendManyResult.failed] is keyed by order id.
  ///
  /// [force] has the same meaning as on [unsendOrder]; orders whose courier
  /// cancel failed are listed in [CloudUnsendManyResult.failed] when it is false.
  Future<CloudUnsendManyResult> unsendOrders(
    String storeId,
    List<String> orderIds, {
    bool force = true,
  }) async {
    if (orderIds.isEmpty) {
      return const CloudUnsendManyResult(detachedIds: [], failed: {});
    }
    const chunkSize = 200;
    if (orderIds.length <= chunkSize) {
      return _unsendOrdersOnce(storeId, orderIds, force: force);
    }
    final detachedIds = <String>[];
    final failed = <String, String>{};
    for (var start = 0; start < orderIds.length; start += chunkSize) {
      final end = start + chunkSize > orderIds.length
          ? orderIds.length
          : start + chunkSize;
      final part = await _unsendOrdersOnce(
        storeId,
        orderIds.sublist(start, end),
        force: force,
      );
      detachedIds.addAll(part.detachedIds);
      failed.addAll(part.failed);
    }
    return CloudUnsendManyResult(detachedIds: detachedIds, failed: failed);
  }

  Future<CloudUnsendManyResult> _unsendOrdersOnce(
    String storeId,
    List<String> orderIds, {
    required bool force,
  }) async {
    try {
      final res = await client.post(
        '/stores/$storeId/orders/cloud-parcels/unsendMany',
        data: {'orderIds': orderIds, 'force': force},
      );
      return CloudUnsendManyResult.fromJson(_unwrapMap(res));
    } on DioException catch (e) {
      final data = e.response?.data;
      if (data is Map) {
        final inner = data['data'] ?? data;
        if (inner is Map &&
            (inner['detached'] != null || inner['failed'] != null)) {
          return CloudUnsendManyResult.fromJson(
            Map<String, dynamic>.from(inner),
          );
        }
      }
      rethrow;
    }
  }
}

/// Partial result of [CloudDeliveryApi.unsendOrders].
class CloudUnsendManyResult {
  const CloudUnsendManyResult({
    required this.detachedIds,
    required this.failed,
  });

  final List<String> detachedIds;
  final Map<String, String> failed;

  bool get allFailed => detachedIds.isEmpty && failed.isNotEmpty;

  factory CloudUnsendManyResult.fromJson(Map<String, dynamic> json) {
    final detachedIds = <String>[];
    final detached = json['detached'];
    if (detached is List) {
      for (final row in detached) {
        if (row is Map) {
          final id = row['orderId']?.toString().trim() ?? '';
          if (id.isNotEmpty) detachedIds.add(id);
        }
      }
    }
    final failed = <String, String>{};
    final failedRaw = json['failed'];
    if (failedRaw is List) {
      for (final row in failedRaw) {
        if (row is Map) {
          final id = row['orderId']?.toString().trim() ?? '';
          if (id.isEmpty) continue;
          failed[id] = row['message']?.toString() ?? 'Could not detach order';
        }
      }
    }
    return CloudUnsendManyResult(detachedIds: detachedIds, failed: failed);
  }
}

/// Merged label PDF plus optional Feeef proxy warnings (`X-Feeef-Cloud-Label-Warnings`).
class CloudLabelsBulkResponse {
  const CloudLabelsBulkResponse({
    required this.bytes,
    this.skippedParcelIds = const [],
    this.failedAccounts = const [],
    this.trace,
  });

  final Uint8List bytes;
  final List<String> skippedParcelIds;
  final List<CloudLabelBulkAccountFailure> failedAccounts;

  /// JSON from `X-Feeef-Label-Trace`: Feeef, Cloud, and courier step timings.
  final Map<String, dynamic>? trace;

  /// One line for a snackbar. Null when the API did not send a trace.
  String? get traceSummary {
    final summary = trace?['summary'];
    if (summary is String && summary.trim().isNotEmpty) return summary.trim();
    return null;
  }

  static CloudLabelsBulkResponse fromResponse(Response<List<int>> res) {
    final bytes = Uint8List.fromList(res.data ?? const []);
    final warnings = _parseWarningsHeader(res.headers);
    return CloudLabelsBulkResponse(
      bytes: bytes,
      skippedParcelIds: warnings.skippedParcelIds,
      failedAccounts: warnings.failedAccounts,
      trace: _parseTraceHeader(res.headers),
    );
  }

  static Map<String, dynamic>? _parseTraceHeader(Headers headers) {
    final raw =
        headers.value('x-feeef-label-trace') ??
        headers.value('X-Feeef-Label-Trace');
    if (raw == null || raw.trim().isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) return decoded;
      if (decoded is Map) return Map<String, dynamic>.from(decoded);
    } catch (_) {}
    return null;
  }

  static _LabelWarningHeader _parseWarningsHeader(Headers headers) {
    final raw =
        headers.value('x-feeef-cloud-label-warnings') ??
        headers.value('X-Feeef-Cloud-Label-Warnings');
    if (raw == null || raw.trim().isEmpty) {
      return const _LabelWarningHeader();
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return const _LabelWarningHeader();
      final skipped = <String>[];
      final rawSkipped = decoded['skippedParcelIds'];
      if (rawSkipped is List) {
        for (final id in rawSkipped) {
          final text = id?.toString().trim() ?? '';
          if (text.isNotEmpty) skipped.add(text);
        }
      }
      final failed = <CloudLabelBulkAccountFailure>[];
      final rawFailed = decoded['failedAccounts'];
      if (rawFailed is List) {
        for (final row in rawFailed) {
          if (row is! Map) continue;
          final accountId = row['carrierAccountId']?.toString() ?? '';
          final error = row['error']?.toString() ?? '';
          if (accountId.isEmpty && error.isEmpty) continue;
          failed.add(
            CloudLabelBulkAccountFailure(
              carrierAccountId: accountId,
              error: error,
            ),
          );
        }
      }
      return _LabelWarningHeader(
        skippedParcelIds: skipped,
        failedAccounts: failed,
      );
    } catch (_) {
      return const _LabelWarningHeader();
    }
  }
}

class CloudLabelBulkAccountFailure {
  const CloudLabelBulkAccountFailure({
    required this.carrierAccountId,
    required this.error,
  });

  final String carrierAccountId;
  final String error;
}

class _LabelWarningHeader {
  const _LabelWarningHeader({
    this.skippedParcelIds = const [],
    this.failedAccounts = const [],
  });

  final List<String> skippedParcelIds;
  final List<CloudLabelBulkAccountFailure> failedAccounts;
}
