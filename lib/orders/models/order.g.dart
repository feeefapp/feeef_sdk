// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Order _$OrderFromJson(Map<String, dynamic> json) => _Order(
  id: json['id'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  scheduledAt: json['scheduledAt'] == null
      ? null
      : DateTime.parse(json['scheduledAt'] as String),
  effectiveAt: json['effectiveAt'] == null
      ? null
      : DateTime.parse(json['effectiveAt'] as String),
  metadata: json['metadata'] as Map<String, dynamic>? ?? const {},
  claims: json['claims'] as Map<String, dynamic>?,
  references:
      (json['references'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  customerName: json['customerName'] as String?,
  customerPhone: json['customerPhone'] as String?,
  customerEmail: json['customerEmail'] as String?,
  customerNote: json['customerNote'] as String?,
  customerIp: json['customerIp'] as String?,
  internalNote: json['internalNote'] as String?,
  shippingAddress: json['shippingAddress'] as String?,
  shippingAddress2: json['shippingAddress2'] as String?,
  shippingCity: json['shippingCity'] as String?,
  shippingState: json['shippingState'] as String?,
  shippingCountry: json['shippingCountry'] as String?,
  shippingZip: json['shippingZip'] as String?,
  shippingGeo: orderGeoMatchFromJson(json['shippingGeo']),
  shippingNote: json['shippingNote'] as String?,
  trackingCode: json['trackingCode'] as String?,
  carrierAccountId: json['carrierAccountId'] as String?,
  parcelId: json['parcelId'] as String?,
  paymentMethodId: json['paymentMethodId'] as String?,
  shippingType: json['shippingType'] == null
      ? ShippingType.home
      : shippingTypeFromJson(json['shippingType']),
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  items: (json['items'] as List<dynamic>)
      .map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  subtotal: json['subtotal'] as num,
  shippingPrice: json['shippingPrice'] as num?,
  shippingBreakdown: shippingBreakdownFromJson(json['shippingBreakdown']),
  total: json['total'] as num,
  calculatedTotal: json['calculatedTotal'] as num,
  manualTotal: json['manualTotal'] as num?,
  discount: json['discount'] as num? ?? 0,
  coupon: json['coupon'] as String?,
  storeId: json['storeId'] as String,
  source: json['source'] as String?,
  confirmerId: json['confirmerId'] as String?,
  confirmedById: json['confirmedById'] as String?,
  confirmedAt: json['confirmedAt'] == null
      ? null
      : DateTime.parse(json['confirmedAt'] as String),
  status:
      $enumDecodeNullable(_$OrderStatusEnumMap, json['status']) ??
      OrderStatus.pending,
  paymentStatus:
      $enumDecodeNullable(_$PaymentStatusEnumMap, json['paymentStatus']) ??
      PaymentStatus.unpaid,
  deliveryStatus:
      $enumDecodeNullable(_$DeliveryStatusEnumMap, json['deliveryStatus']) ??
      DeliveryStatus.pending,
  customStatus: json['customStatus'] as String?,
  cancelReason: json['cancelReason'] as String?,
  statusId: json['statusId'] as String?,
  room: json['room'] as String?,
  kind: json['kind'] as String?,
  closeAs: json['closeAs'] as String?,
  cash: json['cash'] as String?,
  stock: json['stock'] as String?,
  buyerReports: orderBuyerReportsFromJson(json['buyerReports']),
  customFields: json['customFields'] as Map<String, dynamic>? ?? const {},
  store: _storeFromJson(json['store'] as Map<String, dynamic>?),
);

Map<String, dynamic> _$OrderToJson(_Order instance) => <String, dynamic>{
  'id': instance.id,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'scheduledAt': instance.scheduledAt?.toIso8601String(),
  'effectiveAt': instance.effectiveAt?.toIso8601String(),
  'metadata': instance.metadata,
  'claims': instance.claims,
  'references': instance.references,
  'customerName': instance.customerName,
  'customerPhone': instance.customerPhone,
  'customerEmail': instance.customerEmail,
  'customerNote': instance.customerNote,
  'customerIp': instance.customerIp,
  'internalNote': instance.internalNote,
  'shippingAddress': instance.shippingAddress,
  'shippingAddress2': instance.shippingAddress2,
  'shippingCity': instance.shippingCity,
  'shippingState': instance.shippingState,
  'shippingCountry': instance.shippingCountry,
  'shippingZip': instance.shippingZip,
  'shippingGeo': orderGeoMatchToJson(instance.shippingGeo),
  'shippingNote': instance.shippingNote,
  'trackingCode': instance.trackingCode,
  'carrierAccountId': instance.carrierAccountId,
  'parcelId': instance.parcelId,
  'paymentMethodId': instance.paymentMethodId,
  'shippingType': shippingTypeToJson(instance.shippingType),
  'tags': instance.tags,
  'items': instance.items.map((e) => e.toJson()).toList(),
  'subtotal': instance.subtotal,
  'shippingPrice': instance.shippingPrice,
  'shippingBreakdown': shippingBreakdownToJson(instance.shippingBreakdown),
  'total': instance.total,
  'calculatedTotal': instance.calculatedTotal,
  'manualTotal': instance.manualTotal,
  'discount': instance.discount,
  'coupon': instance.coupon,
  'storeId': instance.storeId,
  'source': instance.source,
  'confirmerId': instance.confirmerId,
  'confirmedById': instance.confirmedById,
  'confirmedAt': instance.confirmedAt?.toIso8601String(),
  'status': _$OrderStatusEnumMap[instance.status]!,
  'paymentStatus': _$PaymentStatusEnumMap[instance.paymentStatus]!,
  'deliveryStatus': _$DeliveryStatusEnumMap[instance.deliveryStatus]!,
  'customStatus': instance.customStatus,
  'cancelReason': instance.cancelReason,
  'statusId': instance.statusId,
  'room': instance.room,
  'kind': instance.kind,
  'closeAs': instance.closeAs,
  'cash': instance.cash,
  'stock': instance.stock,
  'buyerReports': orderBuyerReportsToJson(instance.buyerReports),
  'customFields': instance.customFields,
  'store': _storeToJson(instance.store),
};

const _$OrderStatusEnumMap = {
  OrderStatus.draft: 'draft',
  OrderStatus.pending: 'pending',
  OrderStatus.review: 'review',
  OrderStatus.accepted: 'accepted',
  OrderStatus.followup: 'followup',
  OrderStatus.processing: 'processing',
  OrderStatus.completed: 'completed',
  OrderStatus.cancelled: 'cancelled',
};

const _$PaymentStatusEnumMap = {
  PaymentStatus.unpaid: 'unpaid',
  PaymentStatus.paid: 'paid',
  PaymentStatus.received: 'received',
};

const _$DeliveryStatusEnumMap = {
  DeliveryStatus.pending: 'pending',
  DeliveryStatus.delivering: 'delivering',
  DeliveryStatus.delivered: 'delivered',
  DeliveryStatus.returned: 'returned',
};

_OrderCreate _$OrderCreateFromJson(Map<String, dynamic> json) => _OrderCreate(
  id: json['id'] as String?,
  customerName: json['customerName'] as String?,
  shippingNote: json['shippingNote'] as String?,
  customerPhone: json['customerPhone'] as String?,
  customerEmail: json['customerEmail'] as String?,
  customerNote: json['customerNote'] as String?,
  customerIp: json['customerIp'] as String?,
  shippingAddress: json['shippingAddress'] as String?,
  shippingAddress2: json['shippingAddress2'] as String?,
  shippingCity: json['shippingCity'] as String?,
  shippingState: json['shippingState'] as String?,
  shippingCountry: json['shippingCountry'] as String?,
  shippingZip: json['shippingZip'] as String?,
  shippingType: shippingTypeNullableFromJson(json['shippingType']),
  trackingCode: json['trackingCode'] as String?,
  paymentMethodId: json['paymentMethodId'] as String?,
  items: (json['items'] as List<dynamic>)
      .map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  internalNote: json['internalNote'] as String?,
  tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
  subtotal: json['subtotal'] as num?,
  shippingPrice: json['shippingPrice'] as num?,
  total: json['total'] as num?,
  manualTotal: json['manualTotal'] as num?,
  discount: json['discount'] as num?,
  coupon: json['coupon'] as String?,
  storeId: json['storeId'] as String,
  source: json['source'] as String?,
  statusId: json['statusId'] as String?,
  statusSlug: json['statusSlug'] as String?,
  paymentStatus: $enumDecodeNullable(
    _$PaymentStatusEnumMap,
    json['paymentStatus'],
  ),
  customFields: json['customFields'] as Map<String, dynamic>?,
  metadata: json['metadata'] as Map<String, dynamic>?,
  references: (json['references'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  scheduledAt: json['scheduledAt'] == null
      ? null
      : DateTime.parse(json['scheduledAt'] as String),
);

Map<String, dynamic> _$OrderCreateToJson(_OrderCreate instance) =>
    <String, dynamic>{
      'id': instance.id,
      'customerName': instance.customerName,
      'shippingNote': instance.shippingNote,
      'customerPhone': instance.customerPhone,
      'customerEmail': instance.customerEmail,
      'customerNote': instance.customerNote,
      'customerIp': instance.customerIp,
      'shippingAddress': instance.shippingAddress,
      'shippingAddress2': instance.shippingAddress2,
      'shippingCity': instance.shippingCity,
      'shippingState': instance.shippingState,
      'shippingCountry': instance.shippingCountry,
      'shippingZip': instance.shippingZip,
      'shippingType': shippingTypeNullableToJson(instance.shippingType),
      'trackingCode': instance.trackingCode,
      'paymentMethodId': instance.paymentMethodId,
      'items': instance.items.map((e) => e.toJson()).toList(),
      'internalNote': instance.internalNote,
      'tags': instance.tags,
      'subtotal': instance.subtotal,
      'shippingPrice': instance.shippingPrice,
      'total': instance.total,
      'manualTotal': instance.manualTotal,
      'discount': instance.discount,
      'coupon': instance.coupon,
      'storeId': instance.storeId,
      'source': instance.source,
      'statusId': instance.statusId,
      'statusSlug': instance.statusSlug,
      'paymentStatus': _$PaymentStatusEnumMap[instance.paymentStatus],
      'customFields': instance.customFields,
      'metadata': instance.metadata,
      'references': instance.references,
      'scheduledAt': instance.scheduledAt?.toIso8601String(),
    };

_OrderUpdate _$OrderUpdateFromJson(Map<String, dynamic> json) => _OrderUpdate(
  customerName: json['customerName'] as String?,
  shippingNote: json['shippingNote'] as String?,
  customerPhone: json['customerPhone'] as String?,
  customerEmail: json['customerEmail'] as String?,
  customerNote: json['customerNote'] as String?,
  customerIp: json['customerIp'] as String?,
  shippingAddress: json['shippingAddress'] as String?,
  shippingAddress2: json['shippingAddress2'] as String?,
  shippingCity: json['shippingCity'] as String?,
  shippingState: json['shippingState'] as String?,
  shippingCountry: json['shippingCountry'] as String?,
  shippingZip: json['shippingZip'] as String?,
  shippingType: shippingTypeNullableFromJson(json['shippingType']),
  trackingCode: json['trackingCode'] as String?,
  paymentMethodId: json['paymentMethodId'] as String?,
  items: (json['items'] as List<dynamic>?)
      ?.map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  subtotal: json['subtotal'] as num?,
  shippingPrice: json['shippingPrice'] as num?,
  total: json['total'] as num?,
  manualTotal: json['manualTotal'] as num?,
  discount: json['discount'] as num?,
  coupon: json['coupon'] as String?,
  source: json['source'] as String?,
  internalNote: json['internalNote'] as String?,
  tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
  storeId: json['storeId'] as String,
  paymentStatus: $enumDecodeNullable(
    _$PaymentStatusEnumMap,
    json['paymentStatus'],
  ),
  cancelReason: json['cancelReason'] as String?,
  customFields: json['customFields'] as Map<String, dynamic>?,
  metadata: json['metadata'] as Map<String, dynamic>?,
  references: (json['references'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  scheduledAt: json['scheduledAt'] == null
      ? null
      : DateTime.parse(json['scheduledAt'] as String),
);

Map<String, dynamic> _$OrderUpdateToJson(_OrderUpdate instance) =>
    <String, dynamic>{
      'customerName': instance.customerName,
      'shippingNote': instance.shippingNote,
      'customerPhone': instance.customerPhone,
      'customerEmail': instance.customerEmail,
      'customerNote': instance.customerNote,
      'customerIp': instance.customerIp,
      'shippingAddress': instance.shippingAddress,
      'shippingAddress2': instance.shippingAddress2,
      'shippingCity': instance.shippingCity,
      'shippingState': instance.shippingState,
      'shippingCountry': instance.shippingCountry,
      'shippingZip': instance.shippingZip,
      'shippingType': shippingTypeNullableToJson(instance.shippingType),
      'trackingCode': instance.trackingCode,
      'paymentMethodId': instance.paymentMethodId,
      'items': instance.items?.map((e) => e.toJson()).toList(),
      'subtotal': instance.subtotal,
      'shippingPrice': instance.shippingPrice,
      'total': instance.total,
      'manualTotal': instance.manualTotal,
      'discount': instance.discount,
      'coupon': instance.coupon,
      'source': instance.source,
      'internalNote': instance.internalNote,
      'tags': instance.tags,
      'storeId': instance.storeId,
      'paymentStatus': _$PaymentStatusEnumMap[instance.paymentStatus],
      'cancelReason': instance.cancelReason,
      'customFields': instance.customFields,
      'metadata': instance.metadata,
      'references': instance.references,
      'scheduledAt': instance.scheduledAt?.toIso8601String(),
    };

_OrderHistoryEvent _$OrderHistoryEventFromJson(Map<String, dynamic> json) =>
    _OrderHistoryEvent(
      createdAt: DateTime.parse(json['createdAt'] as String),
      phase: json['phase'] as String?,
      room: json['room'] as String?,
      kind: json['kind'] as String?,
      statusId: json['statusId'] as String?,
      closeAs: json['closeAs'] as String?,
      status:
          $enumDecodeNullable(_$OrderStatusEnumMap, json['status']) ??
          OrderStatus.pending,
      deliveryStatus:
          $enumDecodeNullable(
            _$DeliveryStatusEnumMap,
            json['deliveryStatus'],
          ) ??
          DeliveryStatus.pending,
      paymentStatus:
          $enumDecodeNullable(_$PaymentStatusEnumMap, json['paymentStatus']) ??
          PaymentStatus.unpaid,
      message: json['message'] as String? ?? '',
      code: json['code'] as String? ?? '',
      userId: json['userId'] as String? ?? '',
    );

Map<String, dynamic> _$OrderHistoryEventToJson(_OrderHistoryEvent instance) =>
    <String, dynamic>{
      'createdAt': instance.createdAt.toIso8601String(),
      'phase': instance.phase,
      'room': instance.room,
      'kind': instance.kind,
      'statusId': instance.statusId,
      'closeAs': instance.closeAs,
      'status': _$OrderStatusEnumMap[instance.status]!,
      'deliveryStatus': _$DeliveryStatusEnumMap[instance.deliveryStatus]!,
      'paymentStatus': _$PaymentStatusEnumMap[instance.paymentStatus]!,
      'message': instance.message,
      'code': instance.code,
      'userId': instance.userId,
    };
