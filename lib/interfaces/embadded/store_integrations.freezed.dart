// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'store_integrations.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StoreIntegrations {

 Map<String, dynamic>? get metadata;/// Global Meta integration — credentials shared by every Meta feature.
/// Ads live here today; pixels may move over from [metaPixel] later.
 MetaIntegration? get meta; MetaPixelIntegration? get metaPixel; TiktokPixelIntegration? get tiktokPixel; SnapchatPixelIntegration? get snapchatPixel;/// Ad pixel event rules for Meta, TikTok and Snapchat (null = the defaults,
/// [kDefaultPixelEventRules]).
 PixelEvents? get pixelEvents; GoogleAnalyticsIntegration? get googleAnalytics; GoogleTagsIntegration? get googleTags;/// Microsoft Clarity (trackingCode public in storefront; apiKey never in public JSON).
 ClarityIntegration? get clarity; AiIntegration? get ai; YalidineDeliveryIntegration? get yalidine; EcotrackDeliveryIntegration? get ecotrack; EcomanagerDeliveryIntegration? get ecomanager; ProcolisDeliveryIntegration? get procolis; NoestDeliveryIntegration? get noest; OrderdzDeliveryIntegration? get orderdz; ZimouExpressDeliveryIntegration? get zimou; ZrexpressDeliveryIntegration? get zrexpress; MdmExpressDeliveryIntegration? get mdmExpress;/// Feeef Delivery (Near Delivery white-label) — merchants never hold Near API keys.
 FeeefDeliveryIntegration? get feeefDelivery; MaystroDeliveryIntegration? get maystroDelivery;/// Codpilot mini-ERP (order confirmation / COD ops) — not a carrier.
 CodpilotIntegration? get codpilot; GoogleSheetsIntegration? get googleSheet; WebhooksIntegration? get webhooks; SecurityIntegration? get security; CustomFieldsIntegration? get customFields; ReviewsIntegration? get reviews; PaymentIntegration? get payment; DispatcherIntegration? get dispatcher;/// Inventory module (warehouses, stock, order reserve/consume).
 StoreInventoryIntegration? get inventory;/// Finance module (procurement, accounting).
 StoreFinanceIntegration? get finance;/// Point of sale: the tills (`feeef_pos`). Needs [inventory] and [finance].
 StorePosIntegration? get pos;/// Store-owned website pages (monthly integration).
 StorePagesIntegration? get pages;/// Inbound platform connectors (Shopify, YouCan, Google Sheets, …).
 ConnectorsIntegration? get connectors;/// WhatsApp & SMS order messages (Feeef Cloud Messaging): rules and the confirmation
/// question.
 MessagingIntegration? get messaging; Map<String, dynamic>? get sms; Map<String, dynamic>? get telegram;
/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoreIntegrationsCopyWith<StoreIntegrations> get copyWith => _$StoreIntegrationsCopyWithImpl<StoreIntegrations>(this as StoreIntegrations, _$identity);

  /// Serializes this StoreIntegrations to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StoreIntegrations;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoreIntegrations&&const DeepCollectionEquality().equals(other.metadata, _this.metadata)&&(identical(other.meta, _this.meta) || other.meta == _this.meta)&&(identical(other.metaPixel, _this.metaPixel) || other.metaPixel == _this.metaPixel)&&(identical(other.tiktokPixel, _this.tiktokPixel) || other.tiktokPixel == _this.tiktokPixel)&&(identical(other.snapchatPixel, _this.snapchatPixel) || other.snapchatPixel == _this.snapchatPixel)&&(identical(other.pixelEvents, _this.pixelEvents) || other.pixelEvents == _this.pixelEvents)&&(identical(other.googleAnalytics, _this.googleAnalytics) || other.googleAnalytics == _this.googleAnalytics)&&(identical(other.googleTags, _this.googleTags) || other.googleTags == _this.googleTags)&&(identical(other.clarity, _this.clarity) || other.clarity == _this.clarity)&&(identical(other.ai, _this.ai) || other.ai == _this.ai)&&(identical(other.yalidine, _this.yalidine) || other.yalidine == _this.yalidine)&&(identical(other.ecotrack, _this.ecotrack) || other.ecotrack == _this.ecotrack)&&(identical(other.ecomanager, _this.ecomanager) || other.ecomanager == _this.ecomanager)&&(identical(other.procolis, _this.procolis) || other.procolis == _this.procolis)&&(identical(other.noest, _this.noest) || other.noest == _this.noest)&&(identical(other.orderdz, _this.orderdz) || other.orderdz == _this.orderdz)&&(identical(other.zimou, _this.zimou) || other.zimou == _this.zimou)&&(identical(other.zrexpress, _this.zrexpress) || other.zrexpress == _this.zrexpress)&&(identical(other.mdmExpress, _this.mdmExpress) || other.mdmExpress == _this.mdmExpress)&&(identical(other.feeefDelivery, _this.feeefDelivery) || other.feeefDelivery == _this.feeefDelivery)&&(identical(other.maystroDelivery, _this.maystroDelivery) || other.maystroDelivery == _this.maystroDelivery)&&(identical(other.codpilot, _this.codpilot) || other.codpilot == _this.codpilot)&&(identical(other.googleSheet, _this.googleSheet) || other.googleSheet == _this.googleSheet)&&(identical(other.webhooks, _this.webhooks) || other.webhooks == _this.webhooks)&&(identical(other.security, _this.security) || other.security == _this.security)&&(identical(other.customFields, _this.customFields) || other.customFields == _this.customFields)&&(identical(other.reviews, _this.reviews) || other.reviews == _this.reviews)&&(identical(other.payment, _this.payment) || other.payment == _this.payment)&&(identical(other.dispatcher, _this.dispatcher) || other.dispatcher == _this.dispatcher)&&(identical(other.inventory, _this.inventory) || other.inventory == _this.inventory)&&(identical(other.finance, _this.finance) || other.finance == _this.finance)&&(identical(other.pos, _this.pos) || other.pos == _this.pos)&&(identical(other.pages, _this.pages) || other.pages == _this.pages)&&(identical(other.connectors, _this.connectors) || other.connectors == _this.connectors)&&(identical(other.messaging, _this.messaging) || other.messaging == _this.messaging)&&const DeepCollectionEquality().equals(other.sms, _this.sms)&&const DeepCollectionEquality().equals(other.telegram, _this.telegram));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StoreIntegrations;
  return Object.hashAll([runtimeType,const DeepCollectionEquality().hash(_this.metadata),_this.meta,_this.metaPixel,_this.tiktokPixel,_this.snapchatPixel,_this.pixelEvents,_this.googleAnalytics,_this.googleTags,_this.clarity,_this.ai,_this.yalidine,_this.ecotrack,_this.ecomanager,_this.procolis,_this.noest,_this.orderdz,_this.zimou,_this.zrexpress,_this.mdmExpress,_this.feeefDelivery,_this.maystroDelivery,_this.codpilot,_this.googleSheet,_this.webhooks,_this.security,_this.customFields,_this.reviews,_this.payment,_this.dispatcher,_this.inventory,_this.finance,_this.pos,_this.pages,_this.connectors,_this.messaging,const DeepCollectionEquality().hash(_this.sms),const DeepCollectionEquality().hash(_this.telegram)]);
}

@override
String toString() {
  final _this = this as StoreIntegrations;
  return 'StoreIntegrations(metadata: ${_this.metadata}, meta: ${_this.meta}, metaPixel: ${_this.metaPixel}, tiktokPixel: ${_this.tiktokPixel}, snapchatPixel: ${_this.snapchatPixel}, pixelEvents: ${_this.pixelEvents}, googleAnalytics: ${_this.googleAnalytics}, googleTags: ${_this.googleTags}, clarity: ${_this.clarity}, ai: ${_this.ai}, yalidine: ${_this.yalidine}, ecotrack: ${_this.ecotrack}, ecomanager: ${_this.ecomanager}, procolis: ${_this.procolis}, noest: ${_this.noest}, orderdz: ${_this.orderdz}, zimou: ${_this.zimou}, zrexpress: ${_this.zrexpress}, mdmExpress: ${_this.mdmExpress}, feeefDelivery: ${_this.feeefDelivery}, maystroDelivery: ${_this.maystroDelivery}, codpilot: ${_this.codpilot}, googleSheet: ${_this.googleSheet}, webhooks: ${_this.webhooks}, security: ${_this.security}, customFields: ${_this.customFields}, reviews: ${_this.reviews}, payment: ${_this.payment}, dispatcher: ${_this.dispatcher}, inventory: ${_this.inventory}, finance: ${_this.finance}, pos: ${_this.pos}, pages: ${_this.pages}, connectors: ${_this.connectors}, messaging: ${_this.messaging}, sms: ${_this.sms}, telegram: ${_this.telegram})';
}


}

/// @nodoc
abstract mixin class $StoreIntegrationsCopyWith<$Res>  {
  factory $StoreIntegrationsCopyWith(StoreIntegrations value, $Res Function(StoreIntegrations) _then) = _$StoreIntegrationsCopyWithImpl;
@useResult
$Res call({
 Map<String, dynamic>? metadata, MetaIntegration? meta, MetaPixelIntegration? metaPixel, TiktokPixelIntegration? tiktokPixel, SnapchatPixelIntegration? snapchatPixel, PixelEvents? pixelEvents, GoogleAnalyticsIntegration? googleAnalytics, GoogleTagsIntegration? googleTags, ClarityIntegration? clarity, AiIntegration? ai, YalidineDeliveryIntegration? yalidine, EcotrackDeliveryIntegration? ecotrack, EcomanagerDeliveryIntegration? ecomanager, ProcolisDeliveryIntegration? procolis, NoestDeliveryIntegration? noest, OrderdzDeliveryIntegration? orderdz, ZimouExpressDeliveryIntegration? zimou, ZrexpressDeliveryIntegration? zrexpress, MdmExpressDeliveryIntegration? mdmExpress, FeeefDeliveryIntegration? feeefDelivery, MaystroDeliveryIntegration? maystroDelivery, CodpilotIntegration? codpilot, GoogleSheetsIntegration? googleSheet, WebhooksIntegration? webhooks, SecurityIntegration? security, CustomFieldsIntegration? customFields, ReviewsIntegration? reviews, PaymentIntegration? payment, DispatcherIntegration? dispatcher, StoreInventoryIntegration? inventory, StoreFinanceIntegration? finance, StorePosIntegration? pos, StorePagesIntegration? pages, ConnectorsIntegration? connectors, MessagingIntegration? messaging, Map<String, dynamic>? sms, Map<String, dynamic>? telegram
});


$MetaIntegrationCopyWith<$Res>? get meta;$MetaPixelIntegrationCopyWith<$Res>? get metaPixel;$TiktokPixelIntegrationCopyWith<$Res>? get tiktokPixel;$SnapchatPixelIntegrationCopyWith<$Res>? get snapchatPixel;$PixelEventsCopyWith<$Res>? get pixelEvents;$GoogleAnalyticsIntegrationCopyWith<$Res>? get googleAnalytics;$GoogleTagsIntegrationCopyWith<$Res>? get googleTags;$ClarityIntegrationCopyWith<$Res>? get clarity;$AiIntegrationCopyWith<$Res>? get ai;$YalidineDeliveryIntegrationCopyWith<$Res>? get yalidine;$EcotrackDeliveryIntegrationCopyWith<$Res>? get ecotrack;$EcomanagerDeliveryIntegrationCopyWith<$Res>? get ecomanager;$ProcolisDeliveryIntegrationCopyWith<$Res>? get procolis;$NoestDeliveryIntegrationCopyWith<$Res>? get noest;$OrderdzDeliveryIntegrationCopyWith<$Res>? get orderdz;$ZimouExpressDeliveryIntegrationCopyWith<$Res>? get zimou;$ZrexpressDeliveryIntegrationCopyWith<$Res>? get zrexpress;$MdmExpressDeliveryIntegrationCopyWith<$Res>? get mdmExpress;$FeeefDeliveryIntegrationCopyWith<$Res>? get feeefDelivery;$MaystroDeliveryIntegrationCopyWith<$Res>? get maystroDelivery;$CodpilotIntegrationCopyWith<$Res>? get codpilot;$GoogleSheetsIntegrationCopyWith<$Res>? get googleSheet;$WebhooksIntegrationCopyWith<$Res>? get webhooks;$SecurityIntegrationCopyWith<$Res>? get security;$CustomFieldsIntegrationCopyWith<$Res>? get customFields;$ReviewsIntegrationCopyWith<$Res>? get reviews;$PaymentIntegrationCopyWith<$Res>? get payment;$DispatcherIntegrationCopyWith<$Res>? get dispatcher;$StoreInventoryIntegrationCopyWith<$Res>? get inventory;$StoreFinanceIntegrationCopyWith<$Res>? get finance;$StorePosIntegrationCopyWith<$Res>? get pos;$StorePagesIntegrationCopyWith<$Res>? get pages;$ConnectorsIntegrationCopyWith<$Res>? get connectors;$MessagingIntegrationCopyWith<$Res>? get messaging;

}
/// @nodoc
class _$StoreIntegrationsCopyWithImpl<$Res>
    implements $StoreIntegrationsCopyWith<$Res> {
  _$StoreIntegrationsCopyWithImpl(this._self, this._then);

  final StoreIntegrations _self;
  final $Res Function(StoreIntegrations) _then;

/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? metadata = freezed,Object? meta = freezed,Object? metaPixel = freezed,Object? tiktokPixel = freezed,Object? snapchatPixel = freezed,Object? pixelEvents = freezed,Object? googleAnalytics = freezed,Object? googleTags = freezed,Object? clarity = freezed,Object? ai = freezed,Object? yalidine = freezed,Object? ecotrack = freezed,Object? ecomanager = freezed,Object? procolis = freezed,Object? noest = freezed,Object? orderdz = freezed,Object? zimou = freezed,Object? zrexpress = freezed,Object? mdmExpress = freezed,Object? feeefDelivery = freezed,Object? maystroDelivery = freezed,Object? codpilot = freezed,Object? googleSheet = freezed,Object? webhooks = freezed,Object? security = freezed,Object? customFields = freezed,Object? reviews = freezed,Object? payment = freezed,Object? dispatcher = freezed,Object? inventory = freezed,Object? finance = freezed,Object? pos = freezed,Object? pages = freezed,Object? connectors = freezed,Object? messaging = freezed,Object? sms = freezed,Object? telegram = freezed,}) {
  return _then(StoreIntegrations(
metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,meta: freezed == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as MetaIntegration?,metaPixel: freezed == metaPixel ? _self.metaPixel : metaPixel // ignore: cast_nullable_to_non_nullable
as MetaPixelIntegration?,tiktokPixel: freezed == tiktokPixel ? _self.tiktokPixel : tiktokPixel // ignore: cast_nullable_to_non_nullable
as TiktokPixelIntegration?,snapchatPixel: freezed == snapchatPixel ? _self.snapchatPixel : snapchatPixel // ignore: cast_nullable_to_non_nullable
as SnapchatPixelIntegration?,pixelEvents: freezed == pixelEvents ? _self.pixelEvents : pixelEvents // ignore: cast_nullable_to_non_nullable
as PixelEvents?,googleAnalytics: freezed == googleAnalytics ? _self.googleAnalytics : googleAnalytics // ignore: cast_nullable_to_non_nullable
as GoogleAnalyticsIntegration?,googleTags: freezed == googleTags ? _self.googleTags : googleTags // ignore: cast_nullable_to_non_nullable
as GoogleTagsIntegration?,clarity: freezed == clarity ? _self.clarity : clarity // ignore: cast_nullable_to_non_nullable
as ClarityIntegration?,ai: freezed == ai ? _self.ai : ai // ignore: cast_nullable_to_non_nullable
as AiIntegration?,yalidine: freezed == yalidine ? _self.yalidine : yalidine // ignore: cast_nullable_to_non_nullable
as YalidineDeliveryIntegration?,ecotrack: freezed == ecotrack ? _self.ecotrack : ecotrack // ignore: cast_nullable_to_non_nullable
as EcotrackDeliveryIntegration?,ecomanager: freezed == ecomanager ? _self.ecomanager : ecomanager // ignore: cast_nullable_to_non_nullable
as EcomanagerDeliveryIntegration?,procolis: freezed == procolis ? _self.procolis : procolis // ignore: cast_nullable_to_non_nullable
as ProcolisDeliveryIntegration?,noest: freezed == noest ? _self.noest : noest // ignore: cast_nullable_to_non_nullable
as NoestDeliveryIntegration?,orderdz: freezed == orderdz ? _self.orderdz : orderdz // ignore: cast_nullable_to_non_nullable
as OrderdzDeliveryIntegration?,zimou: freezed == zimou ? _self.zimou : zimou // ignore: cast_nullable_to_non_nullable
as ZimouExpressDeliveryIntegration?,zrexpress: freezed == zrexpress ? _self.zrexpress : zrexpress // ignore: cast_nullable_to_non_nullable
as ZrexpressDeliveryIntegration?,mdmExpress: freezed == mdmExpress ? _self.mdmExpress : mdmExpress // ignore: cast_nullable_to_non_nullable
as MdmExpressDeliveryIntegration?,feeefDelivery: freezed == feeefDelivery ? _self.feeefDelivery : feeefDelivery // ignore: cast_nullable_to_non_nullable
as FeeefDeliveryIntegration?,maystroDelivery: freezed == maystroDelivery ? _self.maystroDelivery : maystroDelivery // ignore: cast_nullable_to_non_nullable
as MaystroDeliveryIntegration?,codpilot: freezed == codpilot ? _self.codpilot : codpilot // ignore: cast_nullable_to_non_nullable
as CodpilotIntegration?,googleSheet: freezed == googleSheet ? _self.googleSheet : googleSheet // ignore: cast_nullable_to_non_nullable
as GoogleSheetsIntegration?,webhooks: freezed == webhooks ? _self.webhooks : webhooks // ignore: cast_nullable_to_non_nullable
as WebhooksIntegration?,security: freezed == security ? _self.security : security // ignore: cast_nullable_to_non_nullable
as SecurityIntegration?,customFields: freezed == customFields ? _self.customFields : customFields // ignore: cast_nullable_to_non_nullable
as CustomFieldsIntegration?,reviews: freezed == reviews ? _self.reviews : reviews // ignore: cast_nullable_to_non_nullable
as ReviewsIntegration?,payment: freezed == payment ? _self.payment : payment // ignore: cast_nullable_to_non_nullable
as PaymentIntegration?,dispatcher: freezed == dispatcher ? _self.dispatcher : dispatcher // ignore: cast_nullable_to_non_nullable
as DispatcherIntegration?,inventory: freezed == inventory ? _self.inventory : inventory // ignore: cast_nullable_to_non_nullable
as StoreInventoryIntegration?,finance: freezed == finance ? _self.finance : finance // ignore: cast_nullable_to_non_nullable
as StoreFinanceIntegration?,pos: freezed == pos ? _self.pos : pos // ignore: cast_nullable_to_non_nullable
as StorePosIntegration?,pages: freezed == pages ? _self.pages : pages // ignore: cast_nullable_to_non_nullable
as StorePagesIntegration?,connectors: freezed == connectors ? _self.connectors : connectors // ignore: cast_nullable_to_non_nullable
as ConnectorsIntegration?,messaging: freezed == messaging ? _self.messaging : messaging // ignore: cast_nullable_to_non_nullable
as MessagingIntegration?,sms: freezed == sms ? _self.sms : sms // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,telegram: freezed == telegram ? _self.telegram : telegram // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}
/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MetaIntegrationCopyWith<$Res>? get meta {
    if (_self.meta == null) {
    return null;
  }

  return $MetaIntegrationCopyWith<$Res>(_self.meta!, (value) {
    return _then(_self.copyWith(meta: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MetaPixelIntegrationCopyWith<$Res>? get metaPixel {
    if (_self.metaPixel == null) {
    return null;
  }

  return $MetaPixelIntegrationCopyWith<$Res>(_self.metaPixel!, (value) {
    return _then(_self.copyWith(metaPixel: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TiktokPixelIntegrationCopyWith<$Res>? get tiktokPixel {
    if (_self.tiktokPixel == null) {
    return null;
  }

  return $TiktokPixelIntegrationCopyWith<$Res>(_self.tiktokPixel!, (value) {
    return _then(_self.copyWith(tiktokPixel: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SnapchatPixelIntegrationCopyWith<$Res>? get snapchatPixel {
    if (_self.snapchatPixel == null) {
    return null;
  }

  return $SnapchatPixelIntegrationCopyWith<$Res>(_self.snapchatPixel!, (value) {
    return _then(_self.copyWith(snapchatPixel: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PixelEventsCopyWith<$Res>? get pixelEvents {
    if (_self.pixelEvents == null) {
    return null;
  }

  return $PixelEventsCopyWith<$Res>(_self.pixelEvents!, (value) {
    return _then(_self.copyWith(pixelEvents: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GoogleAnalyticsIntegrationCopyWith<$Res>? get googleAnalytics {
    if (_self.googleAnalytics == null) {
    return null;
  }

  return $GoogleAnalyticsIntegrationCopyWith<$Res>(_self.googleAnalytics!, (value) {
    return _then(_self.copyWith(googleAnalytics: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GoogleTagsIntegrationCopyWith<$Res>? get googleTags {
    if (_self.googleTags == null) {
    return null;
  }

  return $GoogleTagsIntegrationCopyWith<$Res>(_self.googleTags!, (value) {
    return _then(_self.copyWith(googleTags: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClarityIntegrationCopyWith<$Res>? get clarity {
    if (_self.clarity == null) {
    return null;
  }

  return $ClarityIntegrationCopyWith<$Res>(_self.clarity!, (value) {
    return _then(_self.copyWith(clarity: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AiIntegrationCopyWith<$Res>? get ai {
    if (_self.ai == null) {
    return null;
  }

  return $AiIntegrationCopyWith<$Res>(_self.ai!, (value) {
    return _then(_self.copyWith(ai: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$YalidineDeliveryIntegrationCopyWith<$Res>? get yalidine {
    if (_self.yalidine == null) {
    return null;
  }

  return $YalidineDeliveryIntegrationCopyWith<$Res>(_self.yalidine!, (value) {
    return _then(_self.copyWith(yalidine: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EcotrackDeliveryIntegrationCopyWith<$Res>? get ecotrack {
    if (_self.ecotrack == null) {
    return null;
  }

  return $EcotrackDeliveryIntegrationCopyWith<$Res>(_self.ecotrack!, (value) {
    return _then(_self.copyWith(ecotrack: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EcomanagerDeliveryIntegrationCopyWith<$Res>? get ecomanager {
    if (_self.ecomanager == null) {
    return null;
  }

  return $EcomanagerDeliveryIntegrationCopyWith<$Res>(_self.ecomanager!, (value) {
    return _then(_self.copyWith(ecomanager: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProcolisDeliveryIntegrationCopyWith<$Res>? get procolis {
    if (_self.procolis == null) {
    return null;
  }

  return $ProcolisDeliveryIntegrationCopyWith<$Res>(_self.procolis!, (value) {
    return _then(_self.copyWith(procolis: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoestDeliveryIntegrationCopyWith<$Res>? get noest {
    if (_self.noest == null) {
    return null;
  }

  return $NoestDeliveryIntegrationCopyWith<$Res>(_self.noest!, (value) {
    return _then(_self.copyWith(noest: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderdzDeliveryIntegrationCopyWith<$Res>? get orderdz {
    if (_self.orderdz == null) {
    return null;
  }

  return $OrderdzDeliveryIntegrationCopyWith<$Res>(_self.orderdz!, (value) {
    return _then(_self.copyWith(orderdz: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ZimouExpressDeliveryIntegrationCopyWith<$Res>? get zimou {
    if (_self.zimou == null) {
    return null;
  }

  return $ZimouExpressDeliveryIntegrationCopyWith<$Res>(_self.zimou!, (value) {
    return _then(_self.copyWith(zimou: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ZrexpressDeliveryIntegrationCopyWith<$Res>? get zrexpress {
    if (_self.zrexpress == null) {
    return null;
  }

  return $ZrexpressDeliveryIntegrationCopyWith<$Res>(_self.zrexpress!, (value) {
    return _then(_self.copyWith(zrexpress: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MdmExpressDeliveryIntegrationCopyWith<$Res>? get mdmExpress {
    if (_self.mdmExpress == null) {
    return null;
  }

  return $MdmExpressDeliveryIntegrationCopyWith<$Res>(_self.mdmExpress!, (value) {
    return _then(_self.copyWith(mdmExpress: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FeeefDeliveryIntegrationCopyWith<$Res>? get feeefDelivery {
    if (_self.feeefDelivery == null) {
    return null;
  }

  return $FeeefDeliveryIntegrationCopyWith<$Res>(_self.feeefDelivery!, (value) {
    return _then(_self.copyWith(feeefDelivery: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MaystroDeliveryIntegrationCopyWith<$Res>? get maystroDelivery {
    if (_self.maystroDelivery == null) {
    return null;
  }

  return $MaystroDeliveryIntegrationCopyWith<$Res>(_self.maystroDelivery!, (value) {
    return _then(_self.copyWith(maystroDelivery: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CodpilotIntegrationCopyWith<$Res>? get codpilot {
    if (_self.codpilot == null) {
    return null;
  }

  return $CodpilotIntegrationCopyWith<$Res>(_self.codpilot!, (value) {
    return _then(_self.copyWith(codpilot: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GoogleSheetsIntegrationCopyWith<$Res>? get googleSheet {
    if (_self.googleSheet == null) {
    return null;
  }

  return $GoogleSheetsIntegrationCopyWith<$Res>(_self.googleSheet!, (value) {
    return _then(_self.copyWith(googleSheet: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WebhooksIntegrationCopyWith<$Res>? get webhooks {
    if (_self.webhooks == null) {
    return null;
  }

  return $WebhooksIntegrationCopyWith<$Res>(_self.webhooks!, (value) {
    return _then(_self.copyWith(webhooks: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityIntegrationCopyWith<$Res>? get security {
    if (_self.security == null) {
    return null;
  }

  return $SecurityIntegrationCopyWith<$Res>(_self.security!, (value) {
    return _then(_self.copyWith(security: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomFieldsIntegrationCopyWith<$Res>? get customFields {
    if (_self.customFields == null) {
    return null;
  }

  return $CustomFieldsIntegrationCopyWith<$Res>(_self.customFields!, (value) {
    return _then(_self.copyWith(customFields: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewsIntegrationCopyWith<$Res>? get reviews {
    if (_self.reviews == null) {
    return null;
  }

  return $ReviewsIntegrationCopyWith<$Res>(_self.reviews!, (value) {
    return _then(_self.copyWith(reviews: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentIntegrationCopyWith<$Res>? get payment {
    if (_self.payment == null) {
    return null;
  }

  return $PaymentIntegrationCopyWith<$Res>(_self.payment!, (value) {
    return _then(_self.copyWith(payment: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DispatcherIntegrationCopyWith<$Res>? get dispatcher {
    if (_self.dispatcher == null) {
    return null;
  }

  return $DispatcherIntegrationCopyWith<$Res>(_self.dispatcher!, (value) {
    return _then(_self.copyWith(dispatcher: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StoreInventoryIntegrationCopyWith<$Res>? get inventory {
    if (_self.inventory == null) {
    return null;
  }

  return $StoreInventoryIntegrationCopyWith<$Res>(_self.inventory!, (value) {
    return _then(_self.copyWith(inventory: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StoreFinanceIntegrationCopyWith<$Res>? get finance {
    if (_self.finance == null) {
    return null;
  }

  return $StoreFinanceIntegrationCopyWith<$Res>(_self.finance!, (value) {
    return _then(_self.copyWith(finance: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorePosIntegrationCopyWith<$Res>? get pos {
    if (_self.pos == null) {
    return null;
  }

  return $StorePosIntegrationCopyWith<$Res>(_self.pos!, (value) {
    return _then(_self.copyWith(pos: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorePagesIntegrationCopyWith<$Res>? get pages {
    if (_self.pages == null) {
    return null;
  }

  return $StorePagesIntegrationCopyWith<$Res>(_self.pages!, (value) {
    return _then(_self.copyWith(pages: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConnectorsIntegrationCopyWith<$Res>? get connectors {
    if (_self.connectors == null) {
    return null;
  }

  return $ConnectorsIntegrationCopyWith<$Res>(_self.connectors!, (value) {
    return _then(_self.copyWith(connectors: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessagingIntegrationCopyWith<$Res>? get messaging {
    if (_self.messaging == null) {
    return null;
  }

  return $MessagingIntegrationCopyWith<$Res>(_self.messaging!, (value) {
    return _then(_self.copyWith(messaging: value));
  });
}
}


/// Adds pattern-matching-related methods to [StoreIntegrations].
extension StoreIntegrationsPatterns on StoreIntegrations {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoreIntegrations value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoreIntegrations() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoreIntegrations value)  $default,){
final _that = this;
switch (_that) {
case _StoreIntegrations():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoreIntegrations value)?  $default,){
final _that = this;
switch (_that) {
case _StoreIntegrations() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, dynamic>? metadata,  MetaIntegration? meta,  MetaPixelIntegration? metaPixel,  TiktokPixelIntegration? tiktokPixel,  SnapchatPixelIntegration? snapchatPixel,  PixelEvents? pixelEvents,  GoogleAnalyticsIntegration? googleAnalytics,  GoogleTagsIntegration? googleTags,  ClarityIntegration? clarity,  AiIntegration? ai,  YalidineDeliveryIntegration? yalidine,  EcotrackDeliveryIntegration? ecotrack,  EcomanagerDeliveryIntegration? ecomanager,  ProcolisDeliveryIntegration? procolis,  NoestDeliveryIntegration? noest,  OrderdzDeliveryIntegration? orderdz,  ZimouExpressDeliveryIntegration? zimou,  ZrexpressDeliveryIntegration? zrexpress,  MdmExpressDeliveryIntegration? mdmExpress,  FeeefDeliveryIntegration? feeefDelivery,  MaystroDeliveryIntegration? maystroDelivery,  CodpilotIntegration? codpilot,  GoogleSheetsIntegration? googleSheet,  WebhooksIntegration? webhooks,  SecurityIntegration? security,  CustomFieldsIntegration? customFields,  ReviewsIntegration? reviews,  PaymentIntegration? payment,  DispatcherIntegration? dispatcher,  StoreInventoryIntegration? inventory,  StoreFinanceIntegration? finance,  StorePosIntegration? pos,  StorePagesIntegration? pages,  ConnectorsIntegration? connectors,  MessagingIntegration? messaging,  Map<String, dynamic>? sms,  Map<String, dynamic>? telegram)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoreIntegrations() when $default != null:
return $default(_that.metadata,_that.meta,_that.metaPixel,_that.tiktokPixel,_that.snapchatPixel,_that.pixelEvents,_that.googleAnalytics,_that.googleTags,_that.clarity,_that.ai,_that.yalidine,_that.ecotrack,_that.ecomanager,_that.procolis,_that.noest,_that.orderdz,_that.zimou,_that.zrexpress,_that.mdmExpress,_that.feeefDelivery,_that.maystroDelivery,_that.codpilot,_that.googleSheet,_that.webhooks,_that.security,_that.customFields,_that.reviews,_that.payment,_that.dispatcher,_that.inventory,_that.finance,_that.pos,_that.pages,_that.connectors,_that.messaging,_that.sms,_that.telegram);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, dynamic>? metadata,  MetaIntegration? meta,  MetaPixelIntegration? metaPixel,  TiktokPixelIntegration? tiktokPixel,  SnapchatPixelIntegration? snapchatPixel,  PixelEvents? pixelEvents,  GoogleAnalyticsIntegration? googleAnalytics,  GoogleTagsIntegration? googleTags,  ClarityIntegration? clarity,  AiIntegration? ai,  YalidineDeliveryIntegration? yalidine,  EcotrackDeliveryIntegration? ecotrack,  EcomanagerDeliveryIntegration? ecomanager,  ProcolisDeliveryIntegration? procolis,  NoestDeliveryIntegration? noest,  OrderdzDeliveryIntegration? orderdz,  ZimouExpressDeliveryIntegration? zimou,  ZrexpressDeliveryIntegration? zrexpress,  MdmExpressDeliveryIntegration? mdmExpress,  FeeefDeliveryIntegration? feeefDelivery,  MaystroDeliveryIntegration? maystroDelivery,  CodpilotIntegration? codpilot,  GoogleSheetsIntegration? googleSheet,  WebhooksIntegration? webhooks,  SecurityIntegration? security,  CustomFieldsIntegration? customFields,  ReviewsIntegration? reviews,  PaymentIntegration? payment,  DispatcherIntegration? dispatcher,  StoreInventoryIntegration? inventory,  StoreFinanceIntegration? finance,  StorePosIntegration? pos,  StorePagesIntegration? pages,  ConnectorsIntegration? connectors,  MessagingIntegration? messaging,  Map<String, dynamic>? sms,  Map<String, dynamic>? telegram)  $default,) {final _that = this;
switch (_that) {
case _StoreIntegrations():
return $default(_that.metadata,_that.meta,_that.metaPixel,_that.tiktokPixel,_that.snapchatPixel,_that.pixelEvents,_that.googleAnalytics,_that.googleTags,_that.clarity,_that.ai,_that.yalidine,_that.ecotrack,_that.ecomanager,_that.procolis,_that.noest,_that.orderdz,_that.zimou,_that.zrexpress,_that.mdmExpress,_that.feeefDelivery,_that.maystroDelivery,_that.codpilot,_that.googleSheet,_that.webhooks,_that.security,_that.customFields,_that.reviews,_that.payment,_that.dispatcher,_that.inventory,_that.finance,_that.pos,_that.pages,_that.connectors,_that.messaging,_that.sms,_that.telegram);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, dynamic>? metadata,  MetaIntegration? meta,  MetaPixelIntegration? metaPixel,  TiktokPixelIntegration? tiktokPixel,  SnapchatPixelIntegration? snapchatPixel,  PixelEvents? pixelEvents,  GoogleAnalyticsIntegration? googleAnalytics,  GoogleTagsIntegration? googleTags,  ClarityIntegration? clarity,  AiIntegration? ai,  YalidineDeliveryIntegration? yalidine,  EcotrackDeliveryIntegration? ecotrack,  EcomanagerDeliveryIntegration? ecomanager,  ProcolisDeliveryIntegration? procolis,  NoestDeliveryIntegration? noest,  OrderdzDeliveryIntegration? orderdz,  ZimouExpressDeliveryIntegration? zimou,  ZrexpressDeliveryIntegration? zrexpress,  MdmExpressDeliveryIntegration? mdmExpress,  FeeefDeliveryIntegration? feeefDelivery,  MaystroDeliveryIntegration? maystroDelivery,  CodpilotIntegration? codpilot,  GoogleSheetsIntegration? googleSheet,  WebhooksIntegration? webhooks,  SecurityIntegration? security,  CustomFieldsIntegration? customFields,  ReviewsIntegration? reviews,  PaymentIntegration? payment,  DispatcherIntegration? dispatcher,  StoreInventoryIntegration? inventory,  StoreFinanceIntegration? finance,  StorePosIntegration? pos,  StorePagesIntegration? pages,  ConnectorsIntegration? connectors,  MessagingIntegration? messaging,  Map<String, dynamic>? sms,  Map<String, dynamic>? telegram)?  $default,) {final _that = this;
switch (_that) {
case _StoreIntegrations() when $default != null:
return $default(_that.metadata,_that.meta,_that.metaPixel,_that.tiktokPixel,_that.snapchatPixel,_that.pixelEvents,_that.googleAnalytics,_that.googleTags,_that.clarity,_that.ai,_that.yalidine,_that.ecotrack,_that.ecomanager,_that.procolis,_that.noest,_that.orderdz,_that.zimou,_that.zrexpress,_that.mdmExpress,_that.feeefDelivery,_that.maystroDelivery,_that.codpilot,_that.googleSheet,_that.webhooks,_that.security,_that.customFields,_that.reviews,_that.payment,_that.dispatcher,_that.inventory,_that.finance,_that.pos,_that.pages,_that.connectors,_that.messaging,_that.sms,_that.telegram);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StoreIntegrations extends StoreIntegrations {
  const _StoreIntegrations({ Map<String, dynamic>? metadata = const {}, this.meta, this.metaPixel, this.tiktokPixel, this.snapchatPixel, this.pixelEvents, this.googleAnalytics, this.googleTags, this.clarity, this.ai, this.yalidine, this.ecotrack, this.ecomanager, this.procolis, this.noest, this.orderdz, this.zimou, this.zrexpress, this.mdmExpress, this.feeefDelivery, this.maystroDelivery, this.codpilot, this.googleSheet, this.webhooks, this.security, this.customFields, this.reviews, this.payment, this.dispatcher, this.inventory, this.finance, this.pos, this.pages, this.connectors, this.messaging,  Map<String, dynamic>? sms = const {},  Map<String, dynamic>? telegram = const {}}): _metadata = metadata,_sms = sms,_telegram = telegram,super._();
  factory _StoreIntegrations.fromJson(Map<String, dynamic> json) => _$StoreIntegrationsFromJson(json);

 final  Map<String, dynamic>? _metadata;
@override@JsonKey() Map<String, dynamic>? get metadata {
  final value = _metadata;
  if (value == null) return null;
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

/// Global Meta integration — credentials shared by every Meta feature.
/// Ads live here today; pixels may move over from [metaPixel] later.
@override final  MetaIntegration? meta;
@override final  MetaPixelIntegration? metaPixel;
@override final  TiktokPixelIntegration? tiktokPixel;
@override final  SnapchatPixelIntegration? snapchatPixel;
/// Ad pixel event rules for Meta, TikTok and Snapchat (null = the defaults,
/// [kDefaultPixelEventRules]).
@override final  PixelEvents? pixelEvents;
@override final  GoogleAnalyticsIntegration? googleAnalytics;
@override final  GoogleTagsIntegration? googleTags;
/// Microsoft Clarity (trackingCode public in storefront; apiKey never in public JSON).
@override final  ClarityIntegration? clarity;
@override final  AiIntegration? ai;
@override final  YalidineDeliveryIntegration? yalidine;
@override final  EcotrackDeliveryIntegration? ecotrack;
@override final  EcomanagerDeliveryIntegration? ecomanager;
@override final  ProcolisDeliveryIntegration? procolis;
@override final  NoestDeliveryIntegration? noest;
@override final  OrderdzDeliveryIntegration? orderdz;
@override final  ZimouExpressDeliveryIntegration? zimou;
@override final  ZrexpressDeliveryIntegration? zrexpress;
@override final  MdmExpressDeliveryIntegration? mdmExpress;
/// Feeef Delivery (Near Delivery white-label) — merchants never hold Near API keys.
@override final  FeeefDeliveryIntegration? feeefDelivery;
@override final  MaystroDeliveryIntegration? maystroDelivery;
/// Codpilot mini-ERP (order confirmation / COD ops) — not a carrier.
@override final  CodpilotIntegration? codpilot;
@override final  GoogleSheetsIntegration? googleSheet;
@override final  WebhooksIntegration? webhooks;
@override final  SecurityIntegration? security;
@override final  CustomFieldsIntegration? customFields;
@override final  ReviewsIntegration? reviews;
@override final  PaymentIntegration? payment;
@override final  DispatcherIntegration? dispatcher;
/// Inventory module (warehouses, stock, order reserve/consume).
@override final  StoreInventoryIntegration? inventory;
/// Finance module (procurement, accounting).
@override final  StoreFinanceIntegration? finance;
/// Point of sale: the tills (`feeef_pos`). Needs [inventory] and [finance].
@override final  StorePosIntegration? pos;
/// Store-owned website pages (monthly integration).
@override final  StorePagesIntegration? pages;
/// Inbound platform connectors (Shopify, YouCan, Google Sheets, …).
@override final  ConnectorsIntegration? connectors;
/// WhatsApp & SMS order messages (Feeef Cloud Messaging): rules and the confirmation
/// question.
@override final  MessagingIntegration? messaging;
 final  Map<String, dynamic>? _sms;
@override@JsonKey() Map<String, dynamic>? get sms {
  final value = _sms;
  if (value == null) return null;
  if (_sms is EqualUnmodifiableMapView) return _sms;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _telegram;
@override@JsonKey() Map<String, dynamic>? get telegram {
  final value = _telegram;
  if (value == null) return null;
  if (_telegram is EqualUnmodifiableMapView) return _telegram;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoreIntegrationsCopyWith<_StoreIntegrations> get copyWith => __$StoreIntegrationsCopyWithImpl<_StoreIntegrations>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoreIntegrationsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoreIntegrations&&const DeepCollectionEquality().equals(other.metadata, _metadata)&&(identical(other.meta, meta) || other.meta == meta)&&(identical(other.metaPixel, metaPixel) || other.metaPixel == metaPixel)&&(identical(other.tiktokPixel, tiktokPixel) || other.tiktokPixel == tiktokPixel)&&(identical(other.snapchatPixel, snapchatPixel) || other.snapchatPixel == snapchatPixel)&&(identical(other.pixelEvents, pixelEvents) || other.pixelEvents == pixelEvents)&&(identical(other.googleAnalytics, googleAnalytics) || other.googleAnalytics == googleAnalytics)&&(identical(other.googleTags, googleTags) || other.googleTags == googleTags)&&(identical(other.clarity, clarity) || other.clarity == clarity)&&(identical(other.ai, ai) || other.ai == ai)&&(identical(other.yalidine, yalidine) || other.yalidine == yalidine)&&(identical(other.ecotrack, ecotrack) || other.ecotrack == ecotrack)&&(identical(other.ecomanager, ecomanager) || other.ecomanager == ecomanager)&&(identical(other.procolis, procolis) || other.procolis == procolis)&&(identical(other.noest, noest) || other.noest == noest)&&(identical(other.orderdz, orderdz) || other.orderdz == orderdz)&&(identical(other.zimou, zimou) || other.zimou == zimou)&&(identical(other.zrexpress, zrexpress) || other.zrexpress == zrexpress)&&(identical(other.mdmExpress, mdmExpress) || other.mdmExpress == mdmExpress)&&(identical(other.feeefDelivery, feeefDelivery) || other.feeefDelivery == feeefDelivery)&&(identical(other.maystroDelivery, maystroDelivery) || other.maystroDelivery == maystroDelivery)&&(identical(other.codpilot, codpilot) || other.codpilot == codpilot)&&(identical(other.googleSheet, googleSheet) || other.googleSheet == googleSheet)&&(identical(other.webhooks, webhooks) || other.webhooks == webhooks)&&(identical(other.security, security) || other.security == security)&&(identical(other.customFields, customFields) || other.customFields == customFields)&&(identical(other.reviews, reviews) || other.reviews == reviews)&&(identical(other.payment, payment) || other.payment == payment)&&(identical(other.dispatcher, dispatcher) || other.dispatcher == dispatcher)&&(identical(other.inventory, inventory) || other.inventory == inventory)&&(identical(other.finance, finance) || other.finance == finance)&&(identical(other.pos, pos) || other.pos == pos)&&(identical(other.pages, pages) || other.pages == pages)&&(identical(other.connectors, connectors) || other.connectors == connectors)&&(identical(other.messaging, messaging) || other.messaging == messaging)&&const DeepCollectionEquality().equals(other.sms, _sms)&&const DeepCollectionEquality().equals(other.telegram, _telegram));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,const DeepCollectionEquality().hash(_metadata),meta,metaPixel,tiktokPixel,snapchatPixel,pixelEvents,googleAnalytics,googleTags,clarity,ai,yalidine,ecotrack,ecomanager,procolis,noest,orderdz,zimou,zrexpress,mdmExpress,feeefDelivery,maystroDelivery,codpilot,googleSheet,webhooks,security,customFields,reviews,payment,dispatcher,inventory,finance,pos,pages,connectors,messaging,const DeepCollectionEquality().hash(_sms),const DeepCollectionEquality().hash(_telegram)]);
}

@override
String toString() {
    return 'StoreIntegrations(metadata: $metadata, meta: $meta, metaPixel: $metaPixel, tiktokPixel: $tiktokPixel, snapchatPixel: $snapchatPixel, pixelEvents: $pixelEvents, googleAnalytics: $googleAnalytics, googleTags: $googleTags, clarity: $clarity, ai: $ai, yalidine: $yalidine, ecotrack: $ecotrack, ecomanager: $ecomanager, procolis: $procolis, noest: $noest, orderdz: $orderdz, zimou: $zimou, zrexpress: $zrexpress, mdmExpress: $mdmExpress, feeefDelivery: $feeefDelivery, maystroDelivery: $maystroDelivery, codpilot: $codpilot, googleSheet: $googleSheet, webhooks: $webhooks, security: $security, customFields: $customFields, reviews: $reviews, payment: $payment, dispatcher: $dispatcher, inventory: $inventory, finance: $finance, pos: $pos, pages: $pages, connectors: $connectors, messaging: $messaging, sms: $sms, telegram: $telegram)';
}


}

/// @nodoc
abstract mixin class _$StoreIntegrationsCopyWith<$Res> implements $StoreIntegrationsCopyWith<$Res> {
  factory _$StoreIntegrationsCopyWith(_StoreIntegrations value, $Res Function(_StoreIntegrations) _then) = __$StoreIntegrationsCopyWithImpl;
@override @useResult
$Res call({
 Map<String, dynamic>? metadata, MetaIntegration? meta, MetaPixelIntegration? metaPixel, TiktokPixelIntegration? tiktokPixel, SnapchatPixelIntegration? snapchatPixel, PixelEvents? pixelEvents, GoogleAnalyticsIntegration? googleAnalytics, GoogleTagsIntegration? googleTags, ClarityIntegration? clarity, AiIntegration? ai, YalidineDeliveryIntegration? yalidine, EcotrackDeliveryIntegration? ecotrack, EcomanagerDeliveryIntegration? ecomanager, ProcolisDeliveryIntegration? procolis, NoestDeliveryIntegration? noest, OrderdzDeliveryIntegration? orderdz, ZimouExpressDeliveryIntegration? zimou, ZrexpressDeliveryIntegration? zrexpress, MdmExpressDeliveryIntegration? mdmExpress, FeeefDeliveryIntegration? feeefDelivery, MaystroDeliveryIntegration? maystroDelivery, CodpilotIntegration? codpilot, GoogleSheetsIntegration? googleSheet, WebhooksIntegration? webhooks, SecurityIntegration? security, CustomFieldsIntegration? customFields, ReviewsIntegration? reviews, PaymentIntegration? payment, DispatcherIntegration? dispatcher, StoreInventoryIntegration? inventory, StoreFinanceIntegration? finance, StorePosIntegration? pos, StorePagesIntegration? pages, ConnectorsIntegration? connectors, MessagingIntegration? messaging, Map<String, dynamic>? sms, Map<String, dynamic>? telegram
});


@override $MetaIntegrationCopyWith<$Res>? get meta;@override $MetaPixelIntegrationCopyWith<$Res>? get metaPixel;@override $TiktokPixelIntegrationCopyWith<$Res>? get tiktokPixel;@override $SnapchatPixelIntegrationCopyWith<$Res>? get snapchatPixel;@override $PixelEventsCopyWith<$Res>? get pixelEvents;@override $GoogleAnalyticsIntegrationCopyWith<$Res>? get googleAnalytics;@override $GoogleTagsIntegrationCopyWith<$Res>? get googleTags;@override $ClarityIntegrationCopyWith<$Res>? get clarity;@override $AiIntegrationCopyWith<$Res>? get ai;@override $YalidineDeliveryIntegrationCopyWith<$Res>? get yalidine;@override $EcotrackDeliveryIntegrationCopyWith<$Res>? get ecotrack;@override $EcomanagerDeliveryIntegrationCopyWith<$Res>? get ecomanager;@override $ProcolisDeliveryIntegrationCopyWith<$Res>? get procolis;@override $NoestDeliveryIntegrationCopyWith<$Res>? get noest;@override $OrderdzDeliveryIntegrationCopyWith<$Res>? get orderdz;@override $ZimouExpressDeliveryIntegrationCopyWith<$Res>? get zimou;@override $ZrexpressDeliveryIntegrationCopyWith<$Res>? get zrexpress;@override $MdmExpressDeliveryIntegrationCopyWith<$Res>? get mdmExpress;@override $FeeefDeliveryIntegrationCopyWith<$Res>? get feeefDelivery;@override $MaystroDeliveryIntegrationCopyWith<$Res>? get maystroDelivery;@override $CodpilotIntegrationCopyWith<$Res>? get codpilot;@override $GoogleSheetsIntegrationCopyWith<$Res>? get googleSheet;@override $WebhooksIntegrationCopyWith<$Res>? get webhooks;@override $SecurityIntegrationCopyWith<$Res>? get security;@override $CustomFieldsIntegrationCopyWith<$Res>? get customFields;@override $ReviewsIntegrationCopyWith<$Res>? get reviews;@override $PaymentIntegrationCopyWith<$Res>? get payment;@override $DispatcherIntegrationCopyWith<$Res>? get dispatcher;@override $StoreInventoryIntegrationCopyWith<$Res>? get inventory;@override $StoreFinanceIntegrationCopyWith<$Res>? get finance;@override $StorePosIntegrationCopyWith<$Res>? get pos;@override $StorePagesIntegrationCopyWith<$Res>? get pages;@override $ConnectorsIntegrationCopyWith<$Res>? get connectors;@override $MessagingIntegrationCopyWith<$Res>? get messaging;

}
/// @nodoc
class __$StoreIntegrationsCopyWithImpl<$Res>
    implements _$StoreIntegrationsCopyWith<$Res> {
  __$StoreIntegrationsCopyWithImpl(this._self, this._then);

  final _StoreIntegrations _self;
  final $Res Function(_StoreIntegrations) _then;

/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? metadata = freezed,Object? meta = freezed,Object? metaPixel = freezed,Object? tiktokPixel = freezed,Object? snapchatPixel = freezed,Object? pixelEvents = freezed,Object? googleAnalytics = freezed,Object? googleTags = freezed,Object? clarity = freezed,Object? ai = freezed,Object? yalidine = freezed,Object? ecotrack = freezed,Object? ecomanager = freezed,Object? procolis = freezed,Object? noest = freezed,Object? orderdz = freezed,Object? zimou = freezed,Object? zrexpress = freezed,Object? mdmExpress = freezed,Object? feeefDelivery = freezed,Object? maystroDelivery = freezed,Object? codpilot = freezed,Object? googleSheet = freezed,Object? webhooks = freezed,Object? security = freezed,Object? customFields = freezed,Object? reviews = freezed,Object? payment = freezed,Object? dispatcher = freezed,Object? inventory = freezed,Object? finance = freezed,Object? pos = freezed,Object? pages = freezed,Object? connectors = freezed,Object? messaging = freezed,Object? sms = freezed,Object? telegram = freezed,}) {
  return _then(_StoreIntegrations(
metadata: freezed == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,meta: freezed == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as MetaIntegration?,metaPixel: freezed == metaPixel ? _self.metaPixel : metaPixel // ignore: cast_nullable_to_non_nullable
as MetaPixelIntegration?,tiktokPixel: freezed == tiktokPixel ? _self.tiktokPixel : tiktokPixel // ignore: cast_nullable_to_non_nullable
as TiktokPixelIntegration?,snapchatPixel: freezed == snapchatPixel ? _self.snapchatPixel : snapchatPixel // ignore: cast_nullable_to_non_nullable
as SnapchatPixelIntegration?,pixelEvents: freezed == pixelEvents ? _self.pixelEvents : pixelEvents // ignore: cast_nullable_to_non_nullable
as PixelEvents?,googleAnalytics: freezed == googleAnalytics ? _self.googleAnalytics : googleAnalytics // ignore: cast_nullable_to_non_nullable
as GoogleAnalyticsIntegration?,googleTags: freezed == googleTags ? _self.googleTags : googleTags // ignore: cast_nullable_to_non_nullable
as GoogleTagsIntegration?,clarity: freezed == clarity ? _self.clarity : clarity // ignore: cast_nullable_to_non_nullable
as ClarityIntegration?,ai: freezed == ai ? _self.ai : ai // ignore: cast_nullable_to_non_nullable
as AiIntegration?,yalidine: freezed == yalidine ? _self.yalidine : yalidine // ignore: cast_nullable_to_non_nullable
as YalidineDeliveryIntegration?,ecotrack: freezed == ecotrack ? _self.ecotrack : ecotrack // ignore: cast_nullable_to_non_nullable
as EcotrackDeliveryIntegration?,ecomanager: freezed == ecomanager ? _self.ecomanager : ecomanager // ignore: cast_nullable_to_non_nullable
as EcomanagerDeliveryIntegration?,procolis: freezed == procolis ? _self.procolis : procolis // ignore: cast_nullable_to_non_nullable
as ProcolisDeliveryIntegration?,noest: freezed == noest ? _self.noest : noest // ignore: cast_nullable_to_non_nullable
as NoestDeliveryIntegration?,orderdz: freezed == orderdz ? _self.orderdz : orderdz // ignore: cast_nullable_to_non_nullable
as OrderdzDeliveryIntegration?,zimou: freezed == zimou ? _self.zimou : zimou // ignore: cast_nullable_to_non_nullable
as ZimouExpressDeliveryIntegration?,zrexpress: freezed == zrexpress ? _self.zrexpress : zrexpress // ignore: cast_nullable_to_non_nullable
as ZrexpressDeliveryIntegration?,mdmExpress: freezed == mdmExpress ? _self.mdmExpress : mdmExpress // ignore: cast_nullable_to_non_nullable
as MdmExpressDeliveryIntegration?,feeefDelivery: freezed == feeefDelivery ? _self.feeefDelivery : feeefDelivery // ignore: cast_nullable_to_non_nullable
as FeeefDeliveryIntegration?,maystroDelivery: freezed == maystroDelivery ? _self.maystroDelivery : maystroDelivery // ignore: cast_nullable_to_non_nullable
as MaystroDeliveryIntegration?,codpilot: freezed == codpilot ? _self.codpilot : codpilot // ignore: cast_nullable_to_non_nullable
as CodpilotIntegration?,googleSheet: freezed == googleSheet ? _self.googleSheet : googleSheet // ignore: cast_nullable_to_non_nullable
as GoogleSheetsIntegration?,webhooks: freezed == webhooks ? _self.webhooks : webhooks // ignore: cast_nullable_to_non_nullable
as WebhooksIntegration?,security: freezed == security ? _self.security : security // ignore: cast_nullable_to_non_nullable
as SecurityIntegration?,customFields: freezed == customFields ? _self.customFields : customFields // ignore: cast_nullable_to_non_nullable
as CustomFieldsIntegration?,reviews: freezed == reviews ? _self.reviews : reviews // ignore: cast_nullable_to_non_nullable
as ReviewsIntegration?,payment: freezed == payment ? _self.payment : payment // ignore: cast_nullable_to_non_nullable
as PaymentIntegration?,dispatcher: freezed == dispatcher ? _self.dispatcher : dispatcher // ignore: cast_nullable_to_non_nullable
as DispatcherIntegration?,inventory: freezed == inventory ? _self.inventory : inventory // ignore: cast_nullable_to_non_nullable
as StoreInventoryIntegration?,finance: freezed == finance ? _self.finance : finance // ignore: cast_nullable_to_non_nullable
as StoreFinanceIntegration?,pos: freezed == pos ? _self.pos : pos // ignore: cast_nullable_to_non_nullable
as StorePosIntegration?,pages: freezed == pages ? _self.pages : pages // ignore: cast_nullable_to_non_nullable
as StorePagesIntegration?,connectors: freezed == connectors ? _self.connectors : connectors // ignore: cast_nullable_to_non_nullable
as ConnectorsIntegration?,messaging: freezed == messaging ? _self.messaging : messaging // ignore: cast_nullable_to_non_nullable
as MessagingIntegration?,sms: freezed == sms ? _self._sms : sms // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,telegram: freezed == telegram ? _self._telegram : telegram // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MetaIntegrationCopyWith<$Res>? get meta {
    if (_self.meta == null) {
    return null;
  }

  return $MetaIntegrationCopyWith<$Res>(_self.meta!, (value) {
    return _then(_self.copyWith(meta: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MetaPixelIntegrationCopyWith<$Res>? get metaPixel {
    if (_self.metaPixel == null) {
    return null;
  }

  return $MetaPixelIntegrationCopyWith<$Res>(_self.metaPixel!, (value) {
    return _then(_self.copyWith(metaPixel: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TiktokPixelIntegrationCopyWith<$Res>? get tiktokPixel {
    if (_self.tiktokPixel == null) {
    return null;
  }

  return $TiktokPixelIntegrationCopyWith<$Res>(_self.tiktokPixel!, (value) {
    return _then(_self.copyWith(tiktokPixel: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SnapchatPixelIntegrationCopyWith<$Res>? get snapchatPixel {
    if (_self.snapchatPixel == null) {
    return null;
  }

  return $SnapchatPixelIntegrationCopyWith<$Res>(_self.snapchatPixel!, (value) {
    return _then(_self.copyWith(snapchatPixel: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PixelEventsCopyWith<$Res>? get pixelEvents {
    if (_self.pixelEvents == null) {
    return null;
  }

  return $PixelEventsCopyWith<$Res>(_self.pixelEvents!, (value) {
    return _then(_self.copyWith(pixelEvents: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GoogleAnalyticsIntegrationCopyWith<$Res>? get googleAnalytics {
    if (_self.googleAnalytics == null) {
    return null;
  }

  return $GoogleAnalyticsIntegrationCopyWith<$Res>(_self.googleAnalytics!, (value) {
    return _then(_self.copyWith(googleAnalytics: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GoogleTagsIntegrationCopyWith<$Res>? get googleTags {
    if (_self.googleTags == null) {
    return null;
  }

  return $GoogleTagsIntegrationCopyWith<$Res>(_self.googleTags!, (value) {
    return _then(_self.copyWith(googleTags: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClarityIntegrationCopyWith<$Res>? get clarity {
    if (_self.clarity == null) {
    return null;
  }

  return $ClarityIntegrationCopyWith<$Res>(_self.clarity!, (value) {
    return _then(_self.copyWith(clarity: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AiIntegrationCopyWith<$Res>? get ai {
    if (_self.ai == null) {
    return null;
  }

  return $AiIntegrationCopyWith<$Res>(_self.ai!, (value) {
    return _then(_self.copyWith(ai: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$YalidineDeliveryIntegrationCopyWith<$Res>? get yalidine {
    if (_self.yalidine == null) {
    return null;
  }

  return $YalidineDeliveryIntegrationCopyWith<$Res>(_self.yalidine!, (value) {
    return _then(_self.copyWith(yalidine: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EcotrackDeliveryIntegrationCopyWith<$Res>? get ecotrack {
    if (_self.ecotrack == null) {
    return null;
  }

  return $EcotrackDeliveryIntegrationCopyWith<$Res>(_self.ecotrack!, (value) {
    return _then(_self.copyWith(ecotrack: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EcomanagerDeliveryIntegrationCopyWith<$Res>? get ecomanager {
    if (_self.ecomanager == null) {
    return null;
  }

  return $EcomanagerDeliveryIntegrationCopyWith<$Res>(_self.ecomanager!, (value) {
    return _then(_self.copyWith(ecomanager: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProcolisDeliveryIntegrationCopyWith<$Res>? get procolis {
    if (_self.procolis == null) {
    return null;
  }

  return $ProcolisDeliveryIntegrationCopyWith<$Res>(_self.procolis!, (value) {
    return _then(_self.copyWith(procolis: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoestDeliveryIntegrationCopyWith<$Res>? get noest {
    if (_self.noest == null) {
    return null;
  }

  return $NoestDeliveryIntegrationCopyWith<$Res>(_self.noest!, (value) {
    return _then(_self.copyWith(noest: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderdzDeliveryIntegrationCopyWith<$Res>? get orderdz {
    if (_self.orderdz == null) {
    return null;
  }

  return $OrderdzDeliveryIntegrationCopyWith<$Res>(_self.orderdz!, (value) {
    return _then(_self.copyWith(orderdz: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ZimouExpressDeliveryIntegrationCopyWith<$Res>? get zimou {
    if (_self.zimou == null) {
    return null;
  }

  return $ZimouExpressDeliveryIntegrationCopyWith<$Res>(_self.zimou!, (value) {
    return _then(_self.copyWith(zimou: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ZrexpressDeliveryIntegrationCopyWith<$Res>? get zrexpress {
    if (_self.zrexpress == null) {
    return null;
  }

  return $ZrexpressDeliveryIntegrationCopyWith<$Res>(_self.zrexpress!, (value) {
    return _then(_self.copyWith(zrexpress: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MdmExpressDeliveryIntegrationCopyWith<$Res>? get mdmExpress {
    if (_self.mdmExpress == null) {
    return null;
  }

  return $MdmExpressDeliveryIntegrationCopyWith<$Res>(_self.mdmExpress!, (value) {
    return _then(_self.copyWith(mdmExpress: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FeeefDeliveryIntegrationCopyWith<$Res>? get feeefDelivery {
    if (_self.feeefDelivery == null) {
    return null;
  }

  return $FeeefDeliveryIntegrationCopyWith<$Res>(_self.feeefDelivery!, (value) {
    return _then(_self.copyWith(feeefDelivery: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MaystroDeliveryIntegrationCopyWith<$Res>? get maystroDelivery {
    if (_self.maystroDelivery == null) {
    return null;
  }

  return $MaystroDeliveryIntegrationCopyWith<$Res>(_self.maystroDelivery!, (value) {
    return _then(_self.copyWith(maystroDelivery: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CodpilotIntegrationCopyWith<$Res>? get codpilot {
    if (_self.codpilot == null) {
    return null;
  }

  return $CodpilotIntegrationCopyWith<$Res>(_self.codpilot!, (value) {
    return _then(_self.copyWith(codpilot: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GoogleSheetsIntegrationCopyWith<$Res>? get googleSheet {
    if (_self.googleSheet == null) {
    return null;
  }

  return $GoogleSheetsIntegrationCopyWith<$Res>(_self.googleSheet!, (value) {
    return _then(_self.copyWith(googleSheet: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WebhooksIntegrationCopyWith<$Res>? get webhooks {
    if (_self.webhooks == null) {
    return null;
  }

  return $WebhooksIntegrationCopyWith<$Res>(_self.webhooks!, (value) {
    return _then(_self.copyWith(webhooks: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityIntegrationCopyWith<$Res>? get security {
    if (_self.security == null) {
    return null;
  }

  return $SecurityIntegrationCopyWith<$Res>(_self.security!, (value) {
    return _then(_self.copyWith(security: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomFieldsIntegrationCopyWith<$Res>? get customFields {
    if (_self.customFields == null) {
    return null;
  }

  return $CustomFieldsIntegrationCopyWith<$Res>(_self.customFields!, (value) {
    return _then(_self.copyWith(customFields: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewsIntegrationCopyWith<$Res>? get reviews {
    if (_self.reviews == null) {
    return null;
  }

  return $ReviewsIntegrationCopyWith<$Res>(_self.reviews!, (value) {
    return _then(_self.copyWith(reviews: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentIntegrationCopyWith<$Res>? get payment {
    if (_self.payment == null) {
    return null;
  }

  return $PaymentIntegrationCopyWith<$Res>(_self.payment!, (value) {
    return _then(_self.copyWith(payment: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DispatcherIntegrationCopyWith<$Res>? get dispatcher {
    if (_self.dispatcher == null) {
    return null;
  }

  return $DispatcherIntegrationCopyWith<$Res>(_self.dispatcher!, (value) {
    return _then(_self.copyWith(dispatcher: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StoreInventoryIntegrationCopyWith<$Res>? get inventory {
    if (_self.inventory == null) {
    return null;
  }

  return $StoreInventoryIntegrationCopyWith<$Res>(_self.inventory!, (value) {
    return _then(_self.copyWith(inventory: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StoreFinanceIntegrationCopyWith<$Res>? get finance {
    if (_self.finance == null) {
    return null;
  }

  return $StoreFinanceIntegrationCopyWith<$Res>(_self.finance!, (value) {
    return _then(_self.copyWith(finance: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorePosIntegrationCopyWith<$Res>? get pos {
    if (_self.pos == null) {
    return null;
  }

  return $StorePosIntegrationCopyWith<$Res>(_self.pos!, (value) {
    return _then(_self.copyWith(pos: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorePagesIntegrationCopyWith<$Res>? get pages {
    if (_self.pages == null) {
    return null;
  }

  return $StorePagesIntegrationCopyWith<$Res>(_self.pages!, (value) {
    return _then(_self.copyWith(pages: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConnectorsIntegrationCopyWith<$Res>? get connectors {
    if (_self.connectors == null) {
    return null;
  }

  return $ConnectorsIntegrationCopyWith<$Res>(_self.connectors!, (value) {
    return _then(_self.copyWith(connectors: value));
  });
}/// Create a copy of StoreIntegrations
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessagingIntegrationCopyWith<$Res>? get messaging {
    if (_self.messaging == null) {
    return null;
  }

  return $MessagingIntegrationCopyWith<$Res>(_self.messaging!, (value) {
    return _then(_self.copyWith(messaging: value));
  });
}
}


/// @nodoc
mixin _$PixelStatusRule {

 String get id; PixelStatusDimension get dimension; String get equals; MetaPixelEvent? get metaEvent; TiktokPixelEvent? get tiktokEvent; SnapchatPixelEvent? get snapchatEvent;/// When set, takes precedence over [metaEvent] (Meta CAPI custom name).
 String? get metaCustomEvent; String? get tiktokCustomEvent;/// Overrides [snapchatEvent]. Snap name such as `CUSTOM_EVENT_1`.
 String? get snapchatCustomEvent;
/// Create a copy of PixelStatusRule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PixelStatusRuleCopyWith<PixelStatusRule> get copyWith => _$PixelStatusRuleCopyWithImpl<PixelStatusRule>(this as PixelStatusRule, _$identity);

  /// Serializes this PixelStatusRule to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PixelStatusRule;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PixelStatusRule&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.dimension, _this.dimension) || other.dimension == _this.dimension)&&(identical(other.equals, _this.equals) || other.equals == _this.equals)&&(identical(other.metaEvent, _this.metaEvent) || other.metaEvent == _this.metaEvent)&&(identical(other.tiktokEvent, _this.tiktokEvent) || other.tiktokEvent == _this.tiktokEvent)&&(identical(other.snapchatEvent, _this.snapchatEvent) || other.snapchatEvent == _this.snapchatEvent)&&(identical(other.metaCustomEvent, _this.metaCustomEvent) || other.metaCustomEvent == _this.metaCustomEvent)&&(identical(other.tiktokCustomEvent, _this.tiktokCustomEvent) || other.tiktokCustomEvent == _this.tiktokCustomEvent)&&(identical(other.snapchatCustomEvent, _this.snapchatCustomEvent) || other.snapchatCustomEvent == _this.snapchatCustomEvent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PixelStatusRule;
  return Object.hash(runtimeType,_this.id,_this.dimension,_this.equals,_this.metaEvent,_this.tiktokEvent,_this.snapchatEvent,_this.metaCustomEvent,_this.tiktokCustomEvent,_this.snapchatCustomEvent);
}

@override
String toString() {
  final _this = this as PixelStatusRule;
  return 'PixelStatusRule(id: ${_this.id}, dimension: ${_this.dimension}, equals: ${_this.equals}, metaEvent: ${_this.metaEvent}, tiktokEvent: ${_this.tiktokEvent}, snapchatEvent: ${_this.snapchatEvent}, metaCustomEvent: ${_this.metaCustomEvent}, tiktokCustomEvent: ${_this.tiktokCustomEvent}, snapchatCustomEvent: ${_this.snapchatCustomEvent})';
}


}

/// @nodoc
abstract mixin class $PixelStatusRuleCopyWith<$Res>  {
  factory $PixelStatusRuleCopyWith(PixelStatusRule value, $Res Function(PixelStatusRule) _then) = _$PixelStatusRuleCopyWithImpl;
@useResult
$Res call({
 String id, PixelStatusDimension dimension, String equals, MetaPixelEvent? metaEvent, TiktokPixelEvent? tiktokEvent, SnapchatPixelEvent? snapchatEvent, String? metaCustomEvent, String? tiktokCustomEvent, String? snapchatCustomEvent
});




}
/// @nodoc
class _$PixelStatusRuleCopyWithImpl<$Res>
    implements $PixelStatusRuleCopyWith<$Res> {
  _$PixelStatusRuleCopyWithImpl(this._self, this._then);

  final PixelStatusRule _self;
  final $Res Function(PixelStatusRule) _then;

/// Create a copy of PixelStatusRule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? dimension = null,Object? equals = null,Object? metaEvent = freezed,Object? tiktokEvent = freezed,Object? snapchatEvent = freezed,Object? metaCustomEvent = freezed,Object? tiktokCustomEvent = freezed,Object? snapchatCustomEvent = freezed,}) {
  return _then(PixelStatusRule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dimension: null == dimension ? _self.dimension : dimension // ignore: cast_nullable_to_non_nullable
as PixelStatusDimension,equals: null == equals ? _self.equals : equals // ignore: cast_nullable_to_non_nullable
as String,metaEvent: freezed == metaEvent ? _self.metaEvent : metaEvent // ignore: cast_nullable_to_non_nullable
as MetaPixelEvent?,tiktokEvent: freezed == tiktokEvent ? _self.tiktokEvent : tiktokEvent // ignore: cast_nullable_to_non_nullable
as TiktokPixelEvent?,snapchatEvent: freezed == snapchatEvent ? _self.snapchatEvent : snapchatEvent // ignore: cast_nullable_to_non_nullable
as SnapchatPixelEvent?,metaCustomEvent: freezed == metaCustomEvent ? _self.metaCustomEvent : metaCustomEvent // ignore: cast_nullable_to_non_nullable
as String?,tiktokCustomEvent: freezed == tiktokCustomEvent ? _self.tiktokCustomEvent : tiktokCustomEvent // ignore: cast_nullable_to_non_nullable
as String?,snapchatCustomEvent: freezed == snapchatCustomEvent ? _self.snapchatCustomEvent : snapchatCustomEvent // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PixelStatusRule].
extension PixelStatusRulePatterns on PixelStatusRule {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PixelStatusRule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PixelStatusRule() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PixelStatusRule value)  $default,){
final _that = this;
switch (_that) {
case _PixelStatusRule():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PixelStatusRule value)?  $default,){
final _that = this;
switch (_that) {
case _PixelStatusRule() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  PixelStatusDimension dimension,  String equals,  MetaPixelEvent? metaEvent,  TiktokPixelEvent? tiktokEvent,  SnapchatPixelEvent? snapchatEvent,  String? metaCustomEvent,  String? tiktokCustomEvent,  String? snapchatCustomEvent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PixelStatusRule() when $default != null:
return $default(_that.id,_that.dimension,_that.equals,_that.metaEvent,_that.tiktokEvent,_that.snapchatEvent,_that.metaCustomEvent,_that.tiktokCustomEvent,_that.snapchatCustomEvent);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  PixelStatusDimension dimension,  String equals,  MetaPixelEvent? metaEvent,  TiktokPixelEvent? tiktokEvent,  SnapchatPixelEvent? snapchatEvent,  String? metaCustomEvent,  String? tiktokCustomEvent,  String? snapchatCustomEvent)  $default,) {final _that = this;
switch (_that) {
case _PixelStatusRule():
return $default(_that.id,_that.dimension,_that.equals,_that.metaEvent,_that.tiktokEvent,_that.snapchatEvent,_that.metaCustomEvent,_that.tiktokCustomEvent,_that.snapchatCustomEvent);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  PixelStatusDimension dimension,  String equals,  MetaPixelEvent? metaEvent,  TiktokPixelEvent? tiktokEvent,  SnapchatPixelEvent? snapchatEvent,  String? metaCustomEvent,  String? tiktokCustomEvent,  String? snapchatCustomEvent)?  $default,) {final _that = this;
switch (_that) {
case _PixelStatusRule() when $default != null:
return $default(_that.id,_that.dimension,_that.equals,_that.metaEvent,_that.tiktokEvent,_that.snapchatEvent,_that.metaCustomEvent,_that.tiktokCustomEvent,_that.snapchatCustomEvent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PixelStatusRule implements PixelStatusRule {
  const _PixelStatusRule({required this.id, required this.dimension, required this.equals, this.metaEvent, this.tiktokEvent, this.snapchatEvent, this.metaCustomEvent, this.tiktokCustomEvent, this.snapchatCustomEvent});
  factory _PixelStatusRule.fromJson(Map<String, dynamic> json) => _$PixelStatusRuleFromJson(json);

@override final  String id;
@override final  PixelStatusDimension dimension;
@override final  String equals;
@override final  MetaPixelEvent? metaEvent;
@override final  TiktokPixelEvent? tiktokEvent;
@override final  SnapchatPixelEvent? snapchatEvent;
/// When set, takes precedence over [metaEvent] (Meta CAPI custom name).
@override final  String? metaCustomEvent;
@override final  String? tiktokCustomEvent;
/// Overrides [snapchatEvent]. Snap name such as `CUSTOM_EVENT_1`.
@override final  String? snapchatCustomEvent;

/// Create a copy of PixelStatusRule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PixelStatusRuleCopyWith<_PixelStatusRule> get copyWith => __$PixelStatusRuleCopyWithImpl<_PixelStatusRule>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PixelStatusRuleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PixelStatusRule&&(identical(other.id, id) || other.id == id)&&(identical(other.dimension, dimension) || other.dimension == dimension)&&(identical(other.equals, equals) || other.equals == equals)&&(identical(other.metaEvent, metaEvent) || other.metaEvent == metaEvent)&&(identical(other.tiktokEvent, tiktokEvent) || other.tiktokEvent == tiktokEvent)&&(identical(other.snapchatEvent, snapchatEvent) || other.snapchatEvent == snapchatEvent)&&(identical(other.metaCustomEvent, metaCustomEvent) || other.metaCustomEvent == metaCustomEvent)&&(identical(other.tiktokCustomEvent, tiktokCustomEvent) || other.tiktokCustomEvent == tiktokCustomEvent)&&(identical(other.snapchatCustomEvent, snapchatCustomEvent) || other.snapchatCustomEvent == snapchatCustomEvent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,dimension,equals,metaEvent,tiktokEvent,snapchatEvent,metaCustomEvent,tiktokCustomEvent,snapchatCustomEvent);
}

@override
String toString() {
    return 'PixelStatusRule(id: $id, dimension: $dimension, equals: $equals, metaEvent: $metaEvent, tiktokEvent: $tiktokEvent, snapchatEvent: $snapchatEvent, metaCustomEvent: $metaCustomEvent, tiktokCustomEvent: $tiktokCustomEvent, snapchatCustomEvent: $snapchatCustomEvent)';
}


}

/// @nodoc
abstract mixin class _$PixelStatusRuleCopyWith<$Res> implements $PixelStatusRuleCopyWith<$Res> {
  factory _$PixelStatusRuleCopyWith(_PixelStatusRule value, $Res Function(_PixelStatusRule) _then) = __$PixelStatusRuleCopyWithImpl;
@override @useResult
$Res call({
 String id, PixelStatusDimension dimension, String equals, MetaPixelEvent? metaEvent, TiktokPixelEvent? tiktokEvent, SnapchatPixelEvent? snapchatEvent, String? metaCustomEvent, String? tiktokCustomEvent, String? snapchatCustomEvent
});




}
/// @nodoc
class __$PixelStatusRuleCopyWithImpl<$Res>
    implements _$PixelStatusRuleCopyWith<$Res> {
  __$PixelStatusRuleCopyWithImpl(this._self, this._then);

  final _PixelStatusRule _self;
  final $Res Function(_PixelStatusRule) _then;

/// Create a copy of PixelStatusRule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? dimension = null,Object? equals = null,Object? metaEvent = freezed,Object? tiktokEvent = freezed,Object? snapchatEvent = freezed,Object? metaCustomEvent = freezed,Object? tiktokCustomEvent = freezed,Object? snapchatCustomEvent = freezed,}) {
  return _then(_PixelStatusRule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dimension: null == dimension ? _self.dimension : dimension // ignore: cast_nullable_to_non_nullable
as PixelStatusDimension,equals: null == equals ? _self.equals : equals // ignore: cast_nullable_to_non_nullable
as String,metaEvent: freezed == metaEvent ? _self.metaEvent : metaEvent // ignore: cast_nullable_to_non_nullable
as MetaPixelEvent?,tiktokEvent: freezed == tiktokEvent ? _self.tiktokEvent : tiktokEvent // ignore: cast_nullable_to_non_nullable
as TiktokPixelEvent?,snapchatEvent: freezed == snapchatEvent ? _self.snapchatEvent : snapchatEvent // ignore: cast_nullable_to_non_nullable
as SnapchatPixelEvent?,metaCustomEvent: freezed == metaCustomEvent ? _self.metaCustomEvent : metaCustomEvent // ignore: cast_nullable_to_non_nullable
as String?,tiktokCustomEvent: freezed == tiktokCustomEvent ? _self.tiktokCustomEvent : tiktokCustomEvent // ignore: cast_nullable_to_non_nullable
as String?,snapchatCustomEvent: freezed == snapchatCustomEvent ? _self.snapchatCustomEvent : snapchatCustomEvent // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$FacebookMarketingOAuth {

 String get accessToken; String get tokenType; int? get expiresIn; String? get expiresAt; List<String> get scopes;
/// Create a copy of FacebookMarketingOAuth
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FacebookMarketingOAuthCopyWith<FacebookMarketingOAuth> get copyWith => _$FacebookMarketingOAuthCopyWithImpl<FacebookMarketingOAuth>(this as FacebookMarketingOAuth, _$identity);

  /// Serializes this FacebookMarketingOAuth to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FacebookMarketingOAuth;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FacebookMarketingOAuth&&(identical(other.accessToken, _this.accessToken) || other.accessToken == _this.accessToken)&&(identical(other.tokenType, _this.tokenType) || other.tokenType == _this.tokenType)&&(identical(other.expiresIn, _this.expiresIn) || other.expiresIn == _this.expiresIn)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&const DeepCollectionEquality().equals(other.scopes, _this.scopes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FacebookMarketingOAuth;
  return Object.hash(runtimeType,_this.accessToken,_this.tokenType,_this.expiresIn,_this.expiresAt,const DeepCollectionEquality().hash(_this.scopes));
}

@override
String toString() {
  final _this = this as FacebookMarketingOAuth;
  return 'FacebookMarketingOAuth(accessToken: ${_this.accessToken}, tokenType: ${_this.tokenType}, expiresIn: ${_this.expiresIn}, expiresAt: ${_this.expiresAt}, scopes: ${_this.scopes})';
}


}

/// @nodoc
abstract mixin class $FacebookMarketingOAuthCopyWith<$Res>  {
  factory $FacebookMarketingOAuthCopyWith(FacebookMarketingOAuth value, $Res Function(FacebookMarketingOAuth) _then) = _$FacebookMarketingOAuthCopyWithImpl;
@useResult
$Res call({
 String accessToken, String tokenType, int? expiresIn, String? expiresAt, List<String> scopes
});




}
/// @nodoc
class _$FacebookMarketingOAuthCopyWithImpl<$Res>
    implements $FacebookMarketingOAuthCopyWith<$Res> {
  _$FacebookMarketingOAuthCopyWithImpl(this._self, this._then);

  final FacebookMarketingOAuth _self;
  final $Res Function(FacebookMarketingOAuth) _then;

/// Create a copy of FacebookMarketingOAuth
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accessToken = null,Object? tokenType = null,Object? expiresIn = freezed,Object? expiresAt = freezed,Object? scopes = null,}) {
  return _then(FacebookMarketingOAuth(
accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,tokenType: null == tokenType ? _self.tokenType : tokenType // ignore: cast_nullable_to_non_nullable
as String,expiresIn: freezed == expiresIn ? _self.expiresIn : expiresIn // ignore: cast_nullable_to_non_nullable
as int?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as String?,scopes: null == scopes ? _self.scopes : scopes // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [FacebookMarketingOAuth].
extension FacebookMarketingOAuthPatterns on FacebookMarketingOAuth {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FacebookMarketingOAuth value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FacebookMarketingOAuth() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FacebookMarketingOAuth value)  $default,){
final _that = this;
switch (_that) {
case _FacebookMarketingOAuth():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FacebookMarketingOAuth value)?  $default,){
final _that = this;
switch (_that) {
case _FacebookMarketingOAuth() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String accessToken,  String tokenType,  int? expiresIn,  String? expiresAt,  List<String> scopes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FacebookMarketingOAuth() when $default != null:
return $default(_that.accessToken,_that.tokenType,_that.expiresIn,_that.expiresAt,_that.scopes);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String accessToken,  String tokenType,  int? expiresIn,  String? expiresAt,  List<String> scopes)  $default,) {final _that = this;
switch (_that) {
case _FacebookMarketingOAuth():
return $default(_that.accessToken,_that.tokenType,_that.expiresIn,_that.expiresAt,_that.scopes);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String accessToken,  String tokenType,  int? expiresIn,  String? expiresAt,  List<String> scopes)?  $default,) {final _that = this;
switch (_that) {
case _FacebookMarketingOAuth() when $default != null:
return $default(_that.accessToken,_that.tokenType,_that.expiresIn,_that.expiresAt,_that.scopes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FacebookMarketingOAuth extends FacebookMarketingOAuth {
  const _FacebookMarketingOAuth({required this.accessToken, this.tokenType = 'bearer', this.expiresIn, this.expiresAt,  List<String> scopes = const []}): _scopes = scopes,super._();
  factory _FacebookMarketingOAuth.fromJson(Map<String, dynamic> json) => _$FacebookMarketingOAuthFromJson(json);

@override final  String accessToken;
@override@JsonKey() final  String tokenType;
@override final  int? expiresIn;
@override final  String? expiresAt;
 final  List<String> _scopes;
@override@JsonKey() List<String> get scopes {
  if (_scopes is EqualUnmodifiableListView) return _scopes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_scopes);
}


/// Create a copy of FacebookMarketingOAuth
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FacebookMarketingOAuthCopyWith<_FacebookMarketingOAuth> get copyWith => __$FacebookMarketingOAuthCopyWithImpl<_FacebookMarketingOAuth>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FacebookMarketingOAuthToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FacebookMarketingOAuth&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.tokenType, tokenType) || other.tokenType == tokenType)&&(identical(other.expiresIn, expiresIn) || other.expiresIn == expiresIn)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&const DeepCollectionEquality().equals(other.scopes, _scopes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,accessToken,tokenType,expiresIn,expiresAt,const DeepCollectionEquality().hash(_scopes));
}

@override
String toString() {
    return 'FacebookMarketingOAuth(accessToken: $accessToken, tokenType: $tokenType, expiresIn: $expiresIn, expiresAt: $expiresAt, scopes: $scopes)';
}


}

/// @nodoc
abstract mixin class _$FacebookMarketingOAuthCopyWith<$Res> implements $FacebookMarketingOAuthCopyWith<$Res> {
  factory _$FacebookMarketingOAuthCopyWith(_FacebookMarketingOAuth value, $Res Function(_FacebookMarketingOAuth) _then) = __$FacebookMarketingOAuthCopyWithImpl;
@override @useResult
$Res call({
 String accessToken, String tokenType, int? expiresIn, String? expiresAt, List<String> scopes
});




}
/// @nodoc
class __$FacebookMarketingOAuthCopyWithImpl<$Res>
    implements _$FacebookMarketingOAuthCopyWith<$Res> {
  __$FacebookMarketingOAuthCopyWithImpl(this._self, this._then);

  final _FacebookMarketingOAuth _self;
  final $Res Function(_FacebookMarketingOAuth) _then;

/// Create a copy of FacebookMarketingOAuth
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accessToken = null,Object? tokenType = null,Object? expiresIn = freezed,Object? expiresAt = freezed,Object? scopes = null,}) {
  return _then(_FacebookMarketingOAuth(
accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,tokenType: null == tokenType ? _self.tokenType : tokenType // ignore: cast_nullable_to_non_nullable
as String,expiresIn: freezed == expiresIn ? _self.expiresIn : expiresIn // ignore: cast_nullable_to_non_nullable
as int?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as String?,scopes: null == scopes ? _self._scopes : scopes // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$MetaAdAccountRef {

/// Graph node id, `act_123`.
 String get id;/// Bare numeric id, `123`.
 String get accountId; String? get name; String? get currency; String? get timezoneName; int? get accountStatus;
/// Create a copy of MetaAdAccountRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MetaAdAccountRefCopyWith<MetaAdAccountRef> get copyWith => _$MetaAdAccountRefCopyWithImpl<MetaAdAccountRef>(this as MetaAdAccountRef, _$identity);

  /// Serializes this MetaAdAccountRef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MetaAdAccountRef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MetaAdAccountRef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.accountId, _this.accountId) || other.accountId == _this.accountId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.timezoneName, _this.timezoneName) || other.timezoneName == _this.timezoneName)&&(identical(other.accountStatus, _this.accountStatus) || other.accountStatus == _this.accountStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MetaAdAccountRef;
  return Object.hash(runtimeType,_this.id,_this.accountId,_this.name,_this.currency,_this.timezoneName,_this.accountStatus);
}

@override
String toString() {
  final _this = this as MetaAdAccountRef;
  return 'MetaAdAccountRef(id: ${_this.id}, accountId: ${_this.accountId}, name: ${_this.name}, currency: ${_this.currency}, timezoneName: ${_this.timezoneName}, accountStatus: ${_this.accountStatus})';
}


}

/// @nodoc
abstract mixin class $MetaAdAccountRefCopyWith<$Res>  {
  factory $MetaAdAccountRefCopyWith(MetaAdAccountRef value, $Res Function(MetaAdAccountRef) _then) = _$MetaAdAccountRefCopyWithImpl;
@useResult
$Res call({
 String id, String accountId, String? name, String? currency, String? timezoneName, int? accountStatus
});




}
/// @nodoc
class _$MetaAdAccountRefCopyWithImpl<$Res>
    implements $MetaAdAccountRefCopyWith<$Res> {
  _$MetaAdAccountRefCopyWithImpl(this._self, this._then);

  final MetaAdAccountRef _self;
  final $Res Function(MetaAdAccountRef) _then;

/// Create a copy of MetaAdAccountRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? accountId = null,Object? name = freezed,Object? currency = freezed,Object? timezoneName = freezed,Object? accountStatus = freezed,}) {
  return _then(MetaAdAccountRef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,timezoneName: freezed == timezoneName ? _self.timezoneName : timezoneName // ignore: cast_nullable_to_non_nullable
as String?,accountStatus: freezed == accountStatus ? _self.accountStatus : accountStatus // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [MetaAdAccountRef].
extension MetaAdAccountRefPatterns on MetaAdAccountRef {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MetaAdAccountRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MetaAdAccountRef() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MetaAdAccountRef value)  $default,){
final _that = this;
switch (_that) {
case _MetaAdAccountRef():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MetaAdAccountRef value)?  $default,){
final _that = this;
switch (_that) {
case _MetaAdAccountRef() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String accountId,  String? name,  String? currency,  String? timezoneName,  int? accountStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MetaAdAccountRef() when $default != null:
return $default(_that.id,_that.accountId,_that.name,_that.currency,_that.timezoneName,_that.accountStatus);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String accountId,  String? name,  String? currency,  String? timezoneName,  int? accountStatus)  $default,) {final _that = this;
switch (_that) {
case _MetaAdAccountRef():
return $default(_that.id,_that.accountId,_that.name,_that.currency,_that.timezoneName,_that.accountStatus);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String accountId,  String? name,  String? currency,  String? timezoneName,  int? accountStatus)?  $default,) {final _that = this;
switch (_that) {
case _MetaAdAccountRef() when $default != null:
return $default(_that.id,_that.accountId,_that.name,_that.currency,_that.timezoneName,_that.accountStatus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MetaAdAccountRef extends MetaAdAccountRef {
  const _MetaAdAccountRef({required this.id, this.accountId = '', this.name, this.currency, this.timezoneName, this.accountStatus}): super._();
  factory _MetaAdAccountRef.fromJson(Map<String, dynamic> json) => _$MetaAdAccountRefFromJson(json);

/// Graph node id, `act_123`.
@override final  String id;
/// Bare numeric id, `123`.
@override@JsonKey() final  String accountId;
@override final  String? name;
@override final  String? currency;
@override final  String? timezoneName;
@override final  int? accountStatus;

/// Create a copy of MetaAdAccountRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MetaAdAccountRefCopyWith<_MetaAdAccountRef> get copyWith => __$MetaAdAccountRefCopyWithImpl<_MetaAdAccountRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MetaAdAccountRefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MetaAdAccountRef&&(identical(other.id, id) || other.id == id)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.name, name) || other.name == name)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.timezoneName, timezoneName) || other.timezoneName == timezoneName)&&(identical(other.accountStatus, accountStatus) || other.accountStatus == accountStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,accountId,name,currency,timezoneName,accountStatus);
}

@override
String toString() {
    return 'MetaAdAccountRef(id: $id, accountId: $accountId, name: $name, currency: $currency, timezoneName: $timezoneName, accountStatus: $accountStatus)';
}


}

/// @nodoc
abstract mixin class _$MetaAdAccountRefCopyWith<$Res> implements $MetaAdAccountRefCopyWith<$Res> {
  factory _$MetaAdAccountRefCopyWith(_MetaAdAccountRef value, $Res Function(_MetaAdAccountRef) _then) = __$MetaAdAccountRefCopyWithImpl;
@override @useResult
$Res call({
 String id, String accountId, String? name, String? currency, String? timezoneName, int? accountStatus
});




}
/// @nodoc
class __$MetaAdAccountRefCopyWithImpl<$Res>
    implements _$MetaAdAccountRefCopyWith<$Res> {
  __$MetaAdAccountRefCopyWithImpl(this._self, this._then);

  final _MetaAdAccountRef _self;
  final $Res Function(_MetaAdAccountRef) _then;

/// Create a copy of MetaAdAccountRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? accountId = null,Object? name = freezed,Object? currency = freezed,Object? timezoneName = freezed,Object? accountStatus = freezed,}) {
  return _then(_MetaAdAccountRef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,timezoneName: freezed == timezoneName ? _self.timezoneName : timezoneName // ignore: cast_nullable_to_non_nullable
as String?,accountStatus: freezed == accountStatus ? _self.accountStatus : accountStatus // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$MetaAdsConfig {

 bool get active; List<MetaAdAccountRef> get adAccounts; String? get defaultAdAccountId;/// Default insights window for the dashboard, e.g. `last_7d`.
 String get defaultDatePreset;/// Extra hosts that count as this store's storefront when matching ad links.
 List<String> get extraStoreHosts; Map<String, dynamic> get metadata;
/// Create a copy of MetaAdsConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MetaAdsConfigCopyWith<MetaAdsConfig> get copyWith => _$MetaAdsConfigCopyWithImpl<MetaAdsConfig>(this as MetaAdsConfig, _$identity);

  /// Serializes this MetaAdsConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MetaAdsConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MetaAdsConfig&&(identical(other.active, _this.active) || other.active == _this.active)&&const DeepCollectionEquality().equals(other.adAccounts, _this.adAccounts)&&(identical(other.defaultAdAccountId, _this.defaultAdAccountId) || other.defaultAdAccountId == _this.defaultAdAccountId)&&(identical(other.defaultDatePreset, _this.defaultDatePreset) || other.defaultDatePreset == _this.defaultDatePreset)&&const DeepCollectionEquality().equals(other.extraStoreHosts, _this.extraStoreHosts)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MetaAdsConfig;
  return Object.hash(runtimeType,_this.active,const DeepCollectionEquality().hash(_this.adAccounts),_this.defaultAdAccountId,_this.defaultDatePreset,const DeepCollectionEquality().hash(_this.extraStoreHosts),const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as MetaAdsConfig;
  return 'MetaAdsConfig(active: ${_this.active}, adAccounts: ${_this.adAccounts}, defaultAdAccountId: ${_this.defaultAdAccountId}, defaultDatePreset: ${_this.defaultDatePreset}, extraStoreHosts: ${_this.extraStoreHosts}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $MetaAdsConfigCopyWith<$Res>  {
  factory $MetaAdsConfigCopyWith(MetaAdsConfig value, $Res Function(MetaAdsConfig) _then) = _$MetaAdsConfigCopyWithImpl;
@useResult
$Res call({
 bool active, List<MetaAdAccountRef> adAccounts, String? defaultAdAccountId, String defaultDatePreset, List<String> extraStoreHosts, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$MetaAdsConfigCopyWithImpl<$Res>
    implements $MetaAdsConfigCopyWith<$Res> {
  _$MetaAdsConfigCopyWithImpl(this._self, this._then);

  final MetaAdsConfig _self;
  final $Res Function(MetaAdsConfig) _then;

/// Create a copy of MetaAdsConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = null,Object? adAccounts = null,Object? defaultAdAccountId = freezed,Object? defaultDatePreset = null,Object? extraStoreHosts = null,Object? metadata = null,}) {
  return _then(MetaAdsConfig(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,adAccounts: null == adAccounts ? _self.adAccounts : adAccounts // ignore: cast_nullable_to_non_nullable
as List<MetaAdAccountRef>,defaultAdAccountId: freezed == defaultAdAccountId ? _self.defaultAdAccountId : defaultAdAccountId // ignore: cast_nullable_to_non_nullable
as String?,defaultDatePreset: null == defaultDatePreset ? _self.defaultDatePreset : defaultDatePreset // ignore: cast_nullable_to_non_nullable
as String,extraStoreHosts: null == extraStoreHosts ? _self.extraStoreHosts : extraStoreHosts // ignore: cast_nullable_to_non_nullable
as List<String>,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [MetaAdsConfig].
extension MetaAdsConfigPatterns on MetaAdsConfig {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MetaAdsConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MetaAdsConfig() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MetaAdsConfig value)  $default,){
final _that = this;
switch (_that) {
case _MetaAdsConfig():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MetaAdsConfig value)?  $default,){
final _that = this;
switch (_that) {
case _MetaAdsConfig() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool active,  List<MetaAdAccountRef> adAccounts,  String? defaultAdAccountId,  String defaultDatePreset,  List<String> extraStoreHosts,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MetaAdsConfig() when $default != null:
return $default(_that.active,_that.adAccounts,_that.defaultAdAccountId,_that.defaultDatePreset,_that.extraStoreHosts,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool active,  List<MetaAdAccountRef> adAccounts,  String? defaultAdAccountId,  String defaultDatePreset,  List<String> extraStoreHosts,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _MetaAdsConfig():
return $default(_that.active,_that.adAccounts,_that.defaultAdAccountId,_that.defaultDatePreset,_that.extraStoreHosts,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool active,  List<MetaAdAccountRef> adAccounts,  String? defaultAdAccountId,  String defaultDatePreset,  List<String> extraStoreHosts,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _MetaAdsConfig() when $default != null:
return $default(_that.active,_that.adAccounts,_that.defaultAdAccountId,_that.defaultDatePreset,_that.extraStoreHosts,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MetaAdsConfig extends MetaAdsConfig {
  const _MetaAdsConfig({this.active = true,  List<MetaAdAccountRef> adAccounts = const [], this.defaultAdAccountId, this.defaultDatePreset = 'last_7d',  List<String> extraStoreHosts = const [],  Map<String, dynamic> metadata = const {}}): _adAccounts = adAccounts,_extraStoreHosts = extraStoreHosts,_metadata = metadata,super._();
  factory _MetaAdsConfig.fromJson(Map<String, dynamic> json) => _$MetaAdsConfigFromJson(json);

@override@JsonKey() final  bool active;
 final  List<MetaAdAccountRef> _adAccounts;
@override@JsonKey() List<MetaAdAccountRef> get adAccounts {
  if (_adAccounts is EqualUnmodifiableListView) return _adAccounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_adAccounts);
}

@override final  String? defaultAdAccountId;
/// Default insights window for the dashboard, e.g. `last_7d`.
@override@JsonKey() final  String defaultDatePreset;
/// Extra hosts that count as this store's storefront when matching ad links.
 final  List<String> _extraStoreHosts;
/// Extra hosts that count as this store's storefront when matching ad links.
@override@JsonKey() List<String> get extraStoreHosts {
  if (_extraStoreHosts is EqualUnmodifiableListView) return _extraStoreHosts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_extraStoreHosts);
}

 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of MetaAdsConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MetaAdsConfigCopyWith<_MetaAdsConfig> get copyWith => __$MetaAdsConfigCopyWithImpl<_MetaAdsConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MetaAdsConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MetaAdsConfig&&(identical(other.active, active) || other.active == active)&&const DeepCollectionEquality().equals(other.adAccounts, _adAccounts)&&(identical(other.defaultAdAccountId, defaultAdAccountId) || other.defaultAdAccountId == defaultAdAccountId)&&(identical(other.defaultDatePreset, defaultDatePreset) || other.defaultDatePreset == defaultDatePreset)&&const DeepCollectionEquality().equals(other.extraStoreHosts, _extraStoreHosts)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,active,const DeepCollectionEquality().hash(_adAccounts),defaultAdAccountId,defaultDatePreset,const DeepCollectionEquality().hash(_extraStoreHosts),const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'MetaAdsConfig(active: $active, adAccounts: $adAccounts, defaultAdAccountId: $defaultAdAccountId, defaultDatePreset: $defaultDatePreset, extraStoreHosts: $extraStoreHosts, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$MetaAdsConfigCopyWith<$Res> implements $MetaAdsConfigCopyWith<$Res> {
  factory _$MetaAdsConfigCopyWith(_MetaAdsConfig value, $Res Function(_MetaAdsConfig) _then) = __$MetaAdsConfigCopyWithImpl;
@override @useResult
$Res call({
 bool active, List<MetaAdAccountRef> adAccounts, String? defaultAdAccountId, String defaultDatePreset, List<String> extraStoreHosts, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$MetaAdsConfigCopyWithImpl<$Res>
    implements _$MetaAdsConfigCopyWith<$Res> {
  __$MetaAdsConfigCopyWithImpl(this._self, this._then);

  final _MetaAdsConfig _self;
  final $Res Function(_MetaAdsConfig) _then;

/// Create a copy of MetaAdsConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = null,Object? adAccounts = null,Object? defaultAdAccountId = freezed,Object? defaultDatePreset = null,Object? extraStoreHosts = null,Object? metadata = null,}) {
  return _then(_MetaAdsConfig(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,adAccounts: null == adAccounts ? _self._adAccounts : adAccounts // ignore: cast_nullable_to_non_nullable
as List<MetaAdAccountRef>,defaultAdAccountId: freezed == defaultAdAccountId ? _self.defaultAdAccountId : defaultAdAccountId // ignore: cast_nullable_to_non_nullable
as String?,defaultDatePreset: null == defaultDatePreset ? _self.defaultDatePreset : defaultDatePreset // ignore: cast_nullable_to_non_nullable
as String,extraStoreHosts: null == extraStoreHosts ? _self._extraStoreHosts : extraStoreHosts // ignore: cast_nullable_to_non_nullable
as List<String>,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$MetaAccountRef {

 String get id; String? get name;
/// Create a copy of MetaAccountRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MetaAccountRefCopyWith<MetaAccountRef> get copyWith => _$MetaAccountRefCopyWithImpl<MetaAccountRef>(this as MetaAccountRef, _$identity);

  /// Serializes this MetaAccountRef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MetaAccountRef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MetaAccountRef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MetaAccountRef;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as MetaAccountRef;
  return 'MetaAccountRef(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $MetaAccountRefCopyWith<$Res>  {
  factory $MetaAccountRefCopyWith(MetaAccountRef value, $Res Function(MetaAccountRef) _then) = _$MetaAccountRefCopyWithImpl;
@useResult
$Res call({
 String id, String? name
});




}
/// @nodoc
class _$MetaAccountRefCopyWithImpl<$Res>
    implements $MetaAccountRefCopyWith<$Res> {
  _$MetaAccountRefCopyWithImpl(this._self, this._then);

  final MetaAccountRef _self;
  final $Res Function(MetaAccountRef) _then;

/// Create a copy of MetaAccountRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = freezed,}) {
  return _then(MetaAccountRef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MetaAccountRef].
extension MetaAccountRefPatterns on MetaAccountRef {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MetaAccountRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MetaAccountRef() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MetaAccountRef value)  $default,){
final _that = this;
switch (_that) {
case _MetaAccountRef():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MetaAccountRef value)?  $default,){
final _that = this;
switch (_that) {
case _MetaAccountRef() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MetaAccountRef() when $default != null:
return $default(_that.id,_that.name);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? name)  $default,) {final _that = this;
switch (_that) {
case _MetaAccountRef():
return $default(_that.id,_that.name);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? name)?  $default,) {final _that = this;
switch (_that) {
case _MetaAccountRef() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MetaAccountRef extends MetaAccountRef {
  const _MetaAccountRef({required this.id, this.name}): super._();
  factory _MetaAccountRef.fromJson(Map<String, dynamic> json) => _$MetaAccountRefFromJson(json);

@override final  String id;
@override final  String? name;

/// Create a copy of MetaAccountRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MetaAccountRefCopyWith<_MetaAccountRef> get copyWith => __$MetaAccountRefCopyWithImpl<_MetaAccountRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MetaAccountRefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MetaAccountRef&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'MetaAccountRef(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$MetaAccountRefCopyWith<$Res> implements $MetaAccountRefCopyWith<$Res> {
  factory _$MetaAccountRefCopyWith(_MetaAccountRef value, $Res Function(_MetaAccountRef) _then) = __$MetaAccountRefCopyWithImpl;
@override @useResult
$Res call({
 String id, String? name
});




}
/// @nodoc
class __$MetaAccountRefCopyWithImpl<$Res>
    implements _$MetaAccountRefCopyWith<$Res> {
  __$MetaAccountRefCopyWithImpl(this._self, this._then);

  final _MetaAccountRef _self;
  final $Res Function(_MetaAccountRef) _then;

/// Create a copy of MetaAccountRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = freezed,}) {
  return _then(_MetaAccountRef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MetaIntegration {

 bool get active;/// Present once connected; name may be absent.
 MetaAccountRef? get account; MetaAdsConfig? get ads; Map<String, dynamic> get metadata;
/// Create a copy of MetaIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MetaIntegrationCopyWith<MetaIntegration> get copyWith => _$MetaIntegrationCopyWithImpl<MetaIntegration>(this as MetaIntegration, _$identity);

  /// Serializes this MetaIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MetaIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MetaIntegration&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.account, _this.account) || other.account == _this.account)&&(identical(other.ads, _this.ads) || other.ads == _this.ads)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MetaIntegration;
  return Object.hash(runtimeType,_this.active,_this.account,_this.ads,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as MetaIntegration;
  return 'MetaIntegration(active: ${_this.active}, account: ${_this.account}, ads: ${_this.ads}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $MetaIntegrationCopyWith<$Res>  {
  factory $MetaIntegrationCopyWith(MetaIntegration value, $Res Function(MetaIntegration) _then) = _$MetaIntegrationCopyWithImpl;
@useResult
$Res call({
 bool active, MetaAccountRef? account, MetaAdsConfig? ads, Map<String, dynamic> metadata
});


$MetaAccountRefCopyWith<$Res>? get account;$MetaAdsConfigCopyWith<$Res>? get ads;

}
/// @nodoc
class _$MetaIntegrationCopyWithImpl<$Res>
    implements $MetaIntegrationCopyWith<$Res> {
  _$MetaIntegrationCopyWithImpl(this._self, this._then);

  final MetaIntegration _self;
  final $Res Function(MetaIntegration) _then;

/// Create a copy of MetaIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = null,Object? account = freezed,Object? ads = freezed,Object? metadata = null,}) {
  return _then(MetaIntegration(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,account: freezed == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as MetaAccountRef?,ads: freezed == ads ? _self.ads : ads // ignore: cast_nullable_to_non_nullable
as MetaAdsConfig?,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}
/// Create a copy of MetaIntegration
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MetaAccountRefCopyWith<$Res>? get account {
    if (_self.account == null) {
    return null;
  }

  return $MetaAccountRefCopyWith<$Res>(_self.account!, (value) {
    return _then(_self.copyWith(account: value));
  });
}/// Create a copy of MetaIntegration
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MetaAdsConfigCopyWith<$Res>? get ads {
    if (_self.ads == null) {
    return null;
  }

  return $MetaAdsConfigCopyWith<$Res>(_self.ads!, (value) {
    return _then(_self.copyWith(ads: value));
  });
}
}


/// Adds pattern-matching-related methods to [MetaIntegration].
extension MetaIntegrationPatterns on MetaIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MetaIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MetaIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MetaIntegration value)  $default,){
final _that = this;
switch (_that) {
case _MetaIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MetaIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _MetaIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool active,  MetaAccountRef? account,  MetaAdsConfig? ads,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MetaIntegration() when $default != null:
return $default(_that.active,_that.account,_that.ads,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool active,  MetaAccountRef? account,  MetaAdsConfig? ads,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _MetaIntegration():
return $default(_that.active,_that.account,_that.ads,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool active,  MetaAccountRef? account,  MetaAdsConfig? ads,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _MetaIntegration() when $default != null:
return $default(_that.active,_that.account,_that.ads,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MetaIntegration extends MetaIntegration {
  const _MetaIntegration({this.active = false, this.account, this.ads,  Map<String, dynamic> metadata = const {}}): _metadata = metadata,super._();
  factory _MetaIntegration.fromJson(Map<String, dynamic> json) => _$MetaIntegrationFromJson(json);

@override@JsonKey() final  bool active;
/// Present once connected; name may be absent.
@override final  MetaAccountRef? account;
@override final  MetaAdsConfig? ads;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of MetaIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MetaIntegrationCopyWith<_MetaIntegration> get copyWith => __$MetaIntegrationCopyWithImpl<_MetaIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MetaIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MetaIntegration&&(identical(other.active, active) || other.active == active)&&(identical(other.account, account) || other.account == account)&&(identical(other.ads, ads) || other.ads == ads)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,active,account,ads,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'MetaIntegration(active: $active, account: $account, ads: $ads, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$MetaIntegrationCopyWith<$Res> implements $MetaIntegrationCopyWith<$Res> {
  factory _$MetaIntegrationCopyWith(_MetaIntegration value, $Res Function(_MetaIntegration) _then) = __$MetaIntegrationCopyWithImpl;
@override @useResult
$Res call({
 bool active, MetaAccountRef? account, MetaAdsConfig? ads, Map<String, dynamic> metadata
});


@override $MetaAccountRefCopyWith<$Res>? get account;@override $MetaAdsConfigCopyWith<$Res>? get ads;

}
/// @nodoc
class __$MetaIntegrationCopyWithImpl<$Res>
    implements _$MetaIntegrationCopyWith<$Res> {
  __$MetaIntegrationCopyWithImpl(this._self, this._then);

  final _MetaIntegration _self;
  final $Res Function(_MetaIntegration) _then;

/// Create a copy of MetaIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = null,Object? account = freezed,Object? ads = freezed,Object? metadata = null,}) {
  return _then(_MetaIntegration(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,account: freezed == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as MetaAccountRef?,ads: freezed == ads ? _self.ads : ads // ignore: cast_nullable_to_non_nullable
as MetaAdsConfig?,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

/// Create a copy of MetaIntegration
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MetaAccountRefCopyWith<$Res>? get account {
    if (_self.account == null) {
    return null;
  }

  return $MetaAccountRefCopyWith<$Res>(_self.account!, (value) {
    return _then(_self.copyWith(account: value));
  });
}/// Create a copy of MetaIntegration
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MetaAdsConfigCopyWith<$Res>? get ads {
    if (_self.ads == null) {
    return null;
  }

  return $MetaAdsConfigCopyWith<$Res>(_self.ads!, (value) {
    return _then(_self.copyWith(ads: value));
  });
}
}


/// @nodoc
mixin _$MetaPixelIntegration {

 String get id; List<MetaPixel> get pixels; bool get active; Map<String, dynamic> get metadata;/// Facebook Marketing OAuth data - for accessing pixels via API
 FacebookMarketingOAuth? get oauth2;/// Where to send events: server (CAPI), client (store frontend), or both. Null = auto.
 PixelReportMode? get mode;/// When true, Purchase value = sale − product/variant cost − shipping, and
/// events go server-only (CAPI). Off by default.
 bool get reportProfit;
/// Create a copy of MetaPixelIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MetaPixelIntegrationCopyWith<MetaPixelIntegration> get copyWith => _$MetaPixelIntegrationCopyWithImpl<MetaPixelIntegration>(this as MetaPixelIntegration, _$identity);

  /// Serializes this MetaPixelIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MetaPixelIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MetaPixelIntegration&&(identical(other.id, _this.id) || other.id == _this.id)&&const DeepCollectionEquality().equals(other.pixels, _this.pixels)&&(identical(other.active, _this.active) || other.active == _this.active)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata)&&(identical(other.oauth2, _this.oauth2) || other.oauth2 == _this.oauth2)&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.reportProfit, _this.reportProfit) || other.reportProfit == _this.reportProfit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MetaPixelIntegration;
  return Object.hash(runtimeType,_this.id,const DeepCollectionEquality().hash(_this.pixels),_this.active,const DeepCollectionEquality().hash(_this.metadata),_this.oauth2,_this.mode,_this.reportProfit);
}

@override
String toString() {
  final _this = this as MetaPixelIntegration;
  return 'MetaPixelIntegration(id: ${_this.id}, pixels: ${_this.pixels}, active: ${_this.active}, metadata: ${_this.metadata}, oauth2: ${_this.oauth2}, mode: ${_this.mode}, reportProfit: ${_this.reportProfit})';
}


}

/// @nodoc
abstract mixin class $MetaPixelIntegrationCopyWith<$Res>  {
  factory $MetaPixelIntegrationCopyWith(MetaPixelIntegration value, $Res Function(MetaPixelIntegration) _then) = _$MetaPixelIntegrationCopyWithImpl;
@useResult
$Res call({
 String id, List<MetaPixel> pixels, bool active, Map<String, dynamic> metadata, FacebookMarketingOAuth? oauth2, PixelReportMode? mode, bool reportProfit
});


$FacebookMarketingOAuthCopyWith<$Res>? get oauth2;

}
/// @nodoc
class _$MetaPixelIntegrationCopyWithImpl<$Res>
    implements $MetaPixelIntegrationCopyWith<$Res> {
  _$MetaPixelIntegrationCopyWithImpl(this._self, this._then);

  final MetaPixelIntegration _self;
  final $Res Function(MetaPixelIntegration) _then;

/// Create a copy of MetaPixelIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? pixels = null,Object? active = null,Object? metadata = null,Object? oauth2 = freezed,Object? mode = freezed,Object? reportProfit = null,}) {
  return _then(MetaPixelIntegration(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,pixels: null == pixels ? _self.pixels : pixels // ignore: cast_nullable_to_non_nullable
as List<MetaPixel>,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,oauth2: freezed == oauth2 ? _self.oauth2 : oauth2 // ignore: cast_nullable_to_non_nullable
as FacebookMarketingOAuth?,mode: freezed == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as PixelReportMode?,reportProfit: null == reportProfit ? _self.reportProfit : reportProfit // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of MetaPixelIntegration
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FacebookMarketingOAuthCopyWith<$Res>? get oauth2 {
    if (_self.oauth2 == null) {
    return null;
  }

  return $FacebookMarketingOAuthCopyWith<$Res>(_self.oauth2!, (value) {
    return _then(_self.copyWith(oauth2: value));
  });
}
}


/// Adds pattern-matching-related methods to [MetaPixelIntegration].
extension MetaPixelIntegrationPatterns on MetaPixelIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MetaPixelIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MetaPixelIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MetaPixelIntegration value)  $default,){
final _that = this;
switch (_that) {
case _MetaPixelIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MetaPixelIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _MetaPixelIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  List<MetaPixel> pixels,  bool active,  Map<String, dynamic> metadata,  FacebookMarketingOAuth? oauth2,  PixelReportMode? mode,  bool reportProfit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MetaPixelIntegration() when $default != null:
return $default(_that.id,_that.pixels,_that.active,_that.metadata,_that.oauth2,_that.mode,_that.reportProfit);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  List<MetaPixel> pixels,  bool active,  Map<String, dynamic> metadata,  FacebookMarketingOAuth? oauth2,  PixelReportMode? mode,  bool reportProfit)  $default,) {final _that = this;
switch (_that) {
case _MetaPixelIntegration():
return $default(_that.id,_that.pixels,_that.active,_that.metadata,_that.oauth2,_that.mode,_that.reportProfit);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  List<MetaPixel> pixels,  bool active,  Map<String, dynamic> metadata,  FacebookMarketingOAuth? oauth2,  PixelReportMode? mode,  bool reportProfit)?  $default,) {final _that = this;
switch (_that) {
case _MetaPixelIntegration() when $default != null:
return $default(_that.id,_that.pixels,_that.active,_that.metadata,_that.oauth2,_that.mode,_that.reportProfit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MetaPixelIntegration extends MetaPixelIntegration {
  const _MetaPixelIntegration({this.id = 'default',  List<MetaPixel> pixels = const [], this.active = true,  Map<String, dynamic> metadata = const {}, this.oauth2, this.mode, this.reportProfit = false}): _pixels = pixels,_metadata = metadata,super._();
  factory _MetaPixelIntegration.fromJson(Map<String, dynamic> json) => _$MetaPixelIntegrationFromJson(json);

@override@JsonKey() final  String id;
 final  List<MetaPixel> _pixels;
@override@JsonKey() List<MetaPixel> get pixels {
  if (_pixels is EqualUnmodifiableListView) return _pixels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pixels);
}

@override@JsonKey() final  bool active;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}

/// Facebook Marketing OAuth data - for accessing pixels via API
@override final  FacebookMarketingOAuth? oauth2;
/// Where to send events: server (CAPI), client (store frontend), or both. Null = auto.
@override final  PixelReportMode? mode;
/// When true, Purchase value = sale − product/variant cost − shipping, and
/// events go server-only (CAPI). Off by default.
@override@JsonKey() final  bool reportProfit;

/// Create a copy of MetaPixelIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MetaPixelIntegrationCopyWith<_MetaPixelIntegration> get copyWith => __$MetaPixelIntegrationCopyWithImpl<_MetaPixelIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MetaPixelIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MetaPixelIntegration&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.pixels, _pixels)&&(identical(other.active, active) || other.active == active)&&const DeepCollectionEquality().equals(other.metadata, _metadata)&&(identical(other.oauth2, oauth2) || other.oauth2 == oauth2)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.reportProfit, reportProfit) || other.reportProfit == reportProfit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_pixels),active,const DeepCollectionEquality().hash(_metadata),oauth2,mode,reportProfit);
}

@override
String toString() {
    return 'MetaPixelIntegration(id: $id, pixels: $pixels, active: $active, metadata: $metadata, oauth2: $oauth2, mode: $mode, reportProfit: $reportProfit)';
}


}

/// @nodoc
abstract mixin class _$MetaPixelIntegrationCopyWith<$Res> implements $MetaPixelIntegrationCopyWith<$Res> {
  factory _$MetaPixelIntegrationCopyWith(_MetaPixelIntegration value, $Res Function(_MetaPixelIntegration) _then) = __$MetaPixelIntegrationCopyWithImpl;
@override @useResult
$Res call({
 String id, List<MetaPixel> pixels, bool active, Map<String, dynamic> metadata, FacebookMarketingOAuth? oauth2, PixelReportMode? mode, bool reportProfit
});


@override $FacebookMarketingOAuthCopyWith<$Res>? get oauth2;

}
/// @nodoc
class __$MetaPixelIntegrationCopyWithImpl<$Res>
    implements _$MetaPixelIntegrationCopyWith<$Res> {
  __$MetaPixelIntegrationCopyWithImpl(this._self, this._then);

  final _MetaPixelIntegration _self;
  final $Res Function(_MetaPixelIntegration) _then;

/// Create a copy of MetaPixelIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? pixels = null,Object? active = null,Object? metadata = null,Object? oauth2 = freezed,Object? mode = freezed,Object? reportProfit = null,}) {
  return _then(_MetaPixelIntegration(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,pixels: null == pixels ? _self._pixels : pixels // ignore: cast_nullable_to_non_nullable
as List<MetaPixel>,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,oauth2: freezed == oauth2 ? _self.oauth2 : oauth2 // ignore: cast_nullable_to_non_nullable
as FacebookMarketingOAuth?,mode: freezed == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as PixelReportMode?,reportProfit: null == reportProfit ? _self.reportProfit : reportProfit // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of MetaPixelIntegration
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FacebookMarketingOAuthCopyWith<$Res>? get oauth2 {
    if (_self.oauth2 == null) {
    return null;
  }

  return $FacebookMarketingOAuthCopyWith<$Res>(_self.oauth2!, (value) {
    return _then(_self.copyWith(oauth2: value));
  });
}
}


/// @nodoc
mixin _$MetaPixel {

 String get name; String get id; String? get key;
/// Create a copy of MetaPixel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MetaPixelCopyWith<MetaPixel> get copyWith => _$MetaPixelCopyWithImpl<MetaPixel>(this as MetaPixel, _$identity);

  /// Serializes this MetaPixel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MetaPixel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MetaPixel&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.key, _this.key) || other.key == _this.key));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MetaPixel;
  return Object.hash(runtimeType,_this.name,_this.id,_this.key);
}

@override
String toString() {
  final _this = this as MetaPixel;
  return 'MetaPixel(name: ${_this.name}, id: ${_this.id}, key: ${_this.key})';
}


}

/// @nodoc
abstract mixin class $MetaPixelCopyWith<$Res>  {
  factory $MetaPixelCopyWith(MetaPixel value, $Res Function(MetaPixel) _then) = _$MetaPixelCopyWithImpl;
@useResult
$Res call({
 String name, String id, String? key
});




}
/// @nodoc
class _$MetaPixelCopyWithImpl<$Res>
    implements $MetaPixelCopyWith<$Res> {
  _$MetaPixelCopyWithImpl(this._self, this._then);

  final MetaPixel _self;
  final $Res Function(MetaPixel) _then;

/// Create a copy of MetaPixel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? id = null,Object? key = freezed,}) {
  return _then(MetaPixel(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,key: freezed == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MetaPixel].
extension MetaPixelPatterns on MetaPixel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MetaPixel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MetaPixel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MetaPixel value)  $default,){
final _that = this;
switch (_that) {
case _MetaPixel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MetaPixel value)?  $default,){
final _that = this;
switch (_that) {
case _MetaPixel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String id,  String? key)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MetaPixel() when $default != null:
return $default(_that.name,_that.id,_that.key);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String id,  String? key)  $default,) {final _that = this;
switch (_that) {
case _MetaPixel():
return $default(_that.name,_that.id,_that.key);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String id,  String? key)?  $default,) {final _that = this;
switch (_that) {
case _MetaPixel() when $default != null:
return $default(_that.name,_that.id,_that.key);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MetaPixel extends MetaPixel {
  const _MetaPixel({this.name = 'إسم البكسل', required this.id, this.key}): super._();
  factory _MetaPixel.fromJson(Map<String, dynamic> json) => _$MetaPixelFromJson(json);

@override@JsonKey() final  String name;
@override final  String id;
@override final  String? key;

/// Create a copy of MetaPixel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MetaPixelCopyWith<_MetaPixel> get copyWith => __$MetaPixelCopyWithImpl<_MetaPixel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MetaPixelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MetaPixel&&(identical(other.name, name) || other.name == name)&&(identical(other.id, id) || other.id == id)&&(identical(other.key, key) || other.key == key));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,id,key);
}

@override
String toString() {
    return 'MetaPixel(name: $name, id: $id, key: $key)';
}


}

/// @nodoc
abstract mixin class _$MetaPixelCopyWith<$Res> implements $MetaPixelCopyWith<$Res> {
  factory _$MetaPixelCopyWith(_MetaPixel value, $Res Function(_MetaPixel) _then) = __$MetaPixelCopyWithImpl;
@override @useResult
$Res call({
 String name, String id, String? key
});




}
/// @nodoc
class __$MetaPixelCopyWithImpl<$Res>
    implements _$MetaPixelCopyWith<$Res> {
  __$MetaPixelCopyWithImpl(this._self, this._then);

  final _MetaPixel _self;
  final $Res Function(_MetaPixel) _then;

/// Create a copy of MetaPixel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? id = null,Object? key = freezed,}) {
  return _then(_MetaPixel(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,key: freezed == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$TiktokPixelIntegration {

 String get id; List<TiktokPixel> get pixels; bool get active; Map<String, dynamic> get metadata;/// Where to send events: server, client, or both. Null = auto.
 PixelReportMode? get mode;/// When true, Purchase value = sale − product/variant cost − shipping, and
/// events go server-only. Off by default.
 bool get reportProfit;
/// Create a copy of TiktokPixelIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TiktokPixelIntegrationCopyWith<TiktokPixelIntegration> get copyWith => _$TiktokPixelIntegrationCopyWithImpl<TiktokPixelIntegration>(this as TiktokPixelIntegration, _$identity);

  /// Serializes this TiktokPixelIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TiktokPixelIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TiktokPixelIntegration&&(identical(other.id, _this.id) || other.id == _this.id)&&const DeepCollectionEquality().equals(other.pixels, _this.pixels)&&(identical(other.active, _this.active) || other.active == _this.active)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata)&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.reportProfit, _this.reportProfit) || other.reportProfit == _this.reportProfit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TiktokPixelIntegration;
  return Object.hash(runtimeType,_this.id,const DeepCollectionEquality().hash(_this.pixels),_this.active,const DeepCollectionEquality().hash(_this.metadata),_this.mode,_this.reportProfit);
}

@override
String toString() {
  final _this = this as TiktokPixelIntegration;
  return 'TiktokPixelIntegration(id: ${_this.id}, pixels: ${_this.pixels}, active: ${_this.active}, metadata: ${_this.metadata}, mode: ${_this.mode}, reportProfit: ${_this.reportProfit})';
}


}

/// @nodoc
abstract mixin class $TiktokPixelIntegrationCopyWith<$Res>  {
  factory $TiktokPixelIntegrationCopyWith(TiktokPixelIntegration value, $Res Function(TiktokPixelIntegration) _then) = _$TiktokPixelIntegrationCopyWithImpl;
@useResult
$Res call({
 String id, List<TiktokPixel> pixels, bool active, Map<String, dynamic> metadata, PixelReportMode? mode, bool reportProfit
});




}
/// @nodoc
class _$TiktokPixelIntegrationCopyWithImpl<$Res>
    implements $TiktokPixelIntegrationCopyWith<$Res> {
  _$TiktokPixelIntegrationCopyWithImpl(this._self, this._then);

  final TiktokPixelIntegration _self;
  final $Res Function(TiktokPixelIntegration) _then;

/// Create a copy of TiktokPixelIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? pixels = null,Object? active = null,Object? metadata = null,Object? mode = freezed,Object? reportProfit = null,}) {
  return _then(TiktokPixelIntegration(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,pixels: null == pixels ? _self.pixels : pixels // ignore: cast_nullable_to_non_nullable
as List<TiktokPixel>,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,mode: freezed == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as PixelReportMode?,reportProfit: null == reportProfit ? _self.reportProfit : reportProfit // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TiktokPixelIntegration].
extension TiktokPixelIntegrationPatterns on TiktokPixelIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TiktokPixelIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TiktokPixelIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TiktokPixelIntegration value)  $default,){
final _that = this;
switch (_that) {
case _TiktokPixelIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TiktokPixelIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _TiktokPixelIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  List<TiktokPixel> pixels,  bool active,  Map<String, dynamic> metadata,  PixelReportMode? mode,  bool reportProfit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TiktokPixelIntegration() when $default != null:
return $default(_that.id,_that.pixels,_that.active,_that.metadata,_that.mode,_that.reportProfit);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  List<TiktokPixel> pixels,  bool active,  Map<String, dynamic> metadata,  PixelReportMode? mode,  bool reportProfit)  $default,) {final _that = this;
switch (_that) {
case _TiktokPixelIntegration():
return $default(_that.id,_that.pixels,_that.active,_that.metadata,_that.mode,_that.reportProfit);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  List<TiktokPixel> pixels,  bool active,  Map<String, dynamic> metadata,  PixelReportMode? mode,  bool reportProfit)?  $default,) {final _that = this;
switch (_that) {
case _TiktokPixelIntegration() when $default != null:
return $default(_that.id,_that.pixels,_that.active,_that.metadata,_that.mode,_that.reportProfit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TiktokPixelIntegration extends TiktokPixelIntegration {
  const _TiktokPixelIntegration({this.id = 'default',  List<TiktokPixel> pixels = const [], this.active = true,  Map<String, dynamic> metadata = const {}, this.mode, this.reportProfit = false}): _pixels = pixels,_metadata = metadata,super._();
  factory _TiktokPixelIntegration.fromJson(Map<String, dynamic> json) => _$TiktokPixelIntegrationFromJson(json);

@override@JsonKey() final  String id;
 final  List<TiktokPixel> _pixels;
@override@JsonKey() List<TiktokPixel> get pixels {
  if (_pixels is EqualUnmodifiableListView) return _pixels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pixels);
}

@override@JsonKey() final  bool active;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}

/// Where to send events: server, client, or both. Null = auto.
@override final  PixelReportMode? mode;
/// When true, Purchase value = sale − product/variant cost − shipping, and
/// events go server-only. Off by default.
@override@JsonKey() final  bool reportProfit;

/// Create a copy of TiktokPixelIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TiktokPixelIntegrationCopyWith<_TiktokPixelIntegration> get copyWith => __$TiktokPixelIntegrationCopyWithImpl<_TiktokPixelIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TiktokPixelIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TiktokPixelIntegration&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.pixels, _pixels)&&(identical(other.active, active) || other.active == active)&&const DeepCollectionEquality().equals(other.metadata, _metadata)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.reportProfit, reportProfit) || other.reportProfit == reportProfit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_pixels),active,const DeepCollectionEquality().hash(_metadata),mode,reportProfit);
}

@override
String toString() {
    return 'TiktokPixelIntegration(id: $id, pixels: $pixels, active: $active, metadata: $metadata, mode: $mode, reportProfit: $reportProfit)';
}


}

/// @nodoc
abstract mixin class _$TiktokPixelIntegrationCopyWith<$Res> implements $TiktokPixelIntegrationCopyWith<$Res> {
  factory _$TiktokPixelIntegrationCopyWith(_TiktokPixelIntegration value, $Res Function(_TiktokPixelIntegration) _then) = __$TiktokPixelIntegrationCopyWithImpl;
@override @useResult
$Res call({
 String id, List<TiktokPixel> pixels, bool active, Map<String, dynamic> metadata, PixelReportMode? mode, bool reportProfit
});




}
/// @nodoc
class __$TiktokPixelIntegrationCopyWithImpl<$Res>
    implements _$TiktokPixelIntegrationCopyWith<$Res> {
  __$TiktokPixelIntegrationCopyWithImpl(this._self, this._then);

  final _TiktokPixelIntegration _self;
  final $Res Function(_TiktokPixelIntegration) _then;

/// Create a copy of TiktokPixelIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? pixels = null,Object? active = null,Object? metadata = null,Object? mode = freezed,Object? reportProfit = null,}) {
  return _then(_TiktokPixelIntegration(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,pixels: null == pixels ? _self._pixels : pixels // ignore: cast_nullable_to_non_nullable
as List<TiktokPixel>,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,mode: freezed == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as PixelReportMode?,reportProfit: null == reportProfit ? _self.reportProfit : reportProfit // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$TiktokPixel {

 String get name; String get id; String? get accessToken;
/// Create a copy of TiktokPixel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TiktokPixelCopyWith<TiktokPixel> get copyWith => _$TiktokPixelCopyWithImpl<TiktokPixel>(this as TiktokPixel, _$identity);

  /// Serializes this TiktokPixel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TiktokPixel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TiktokPixel&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.accessToken, _this.accessToken) || other.accessToken == _this.accessToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TiktokPixel;
  return Object.hash(runtimeType,_this.name,_this.id,_this.accessToken);
}

@override
String toString() {
  final _this = this as TiktokPixel;
  return 'TiktokPixel(name: ${_this.name}, id: ${_this.id}, accessToken: ${_this.accessToken})';
}


}

/// @nodoc
abstract mixin class $TiktokPixelCopyWith<$Res>  {
  factory $TiktokPixelCopyWith(TiktokPixel value, $Res Function(TiktokPixel) _then) = _$TiktokPixelCopyWithImpl;
@useResult
$Res call({
 String name, String id, String? accessToken
});




}
/// @nodoc
class _$TiktokPixelCopyWithImpl<$Res>
    implements $TiktokPixelCopyWith<$Res> {
  _$TiktokPixelCopyWithImpl(this._self, this._then);

  final TiktokPixel _self;
  final $Res Function(TiktokPixel) _then;

/// Create a copy of TiktokPixel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? id = null,Object? accessToken = freezed,}) {
  return _then(TiktokPixel(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,accessToken: freezed == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TiktokPixel].
extension TiktokPixelPatterns on TiktokPixel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TiktokPixel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TiktokPixel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TiktokPixel value)  $default,){
final _that = this;
switch (_that) {
case _TiktokPixel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TiktokPixel value)?  $default,){
final _that = this;
switch (_that) {
case _TiktokPixel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String id,  String? accessToken)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TiktokPixel() when $default != null:
return $default(_that.name,_that.id,_that.accessToken);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String id,  String? accessToken)  $default,) {final _that = this;
switch (_that) {
case _TiktokPixel():
return $default(_that.name,_that.id,_that.accessToken);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String id,  String? accessToken)?  $default,) {final _that = this;
switch (_that) {
case _TiktokPixel() when $default != null:
return $default(_that.name,_that.id,_that.accessToken);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TiktokPixel extends TiktokPixel {
  const _TiktokPixel({this.name = 'TikTok Pixel', required this.id, this.accessToken}): super._();
  factory _TiktokPixel.fromJson(Map<String, dynamic> json) => _$TiktokPixelFromJson(json);

@override@JsonKey() final  String name;
@override final  String id;
@override final  String? accessToken;

/// Create a copy of TiktokPixel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TiktokPixelCopyWith<_TiktokPixel> get copyWith => __$TiktokPixelCopyWithImpl<_TiktokPixel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TiktokPixelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TiktokPixel&&(identical(other.name, name) || other.name == name)&&(identical(other.id, id) || other.id == id)&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,id,accessToken);
}

@override
String toString() {
    return 'TiktokPixel(name: $name, id: $id, accessToken: $accessToken)';
}


}

/// @nodoc
abstract mixin class _$TiktokPixelCopyWith<$Res> implements $TiktokPixelCopyWith<$Res> {
  factory _$TiktokPixelCopyWith(_TiktokPixel value, $Res Function(_TiktokPixel) _then) = __$TiktokPixelCopyWithImpl;
@override @useResult
$Res call({
 String name, String id, String? accessToken
});




}
/// @nodoc
class __$TiktokPixelCopyWithImpl<$Res>
    implements _$TiktokPixelCopyWith<$Res> {
  __$TiktokPixelCopyWithImpl(this._self, this._then);

  final _TiktokPixel _self;
  final $Res Function(_TiktokPixel) _then;

/// Create a copy of TiktokPixel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? id = null,Object? accessToken = freezed,}) {
  return _then(_TiktokPixel(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,accessToken: freezed == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SnapchatPixelIntegration {

 String get id; List<SnapchatPixel> get pixels; bool get active; Map<String, dynamic> get metadata;/// Where to send events: server (CAPI), client (`snaptr`), or both. Null = auto.
 PixelReportMode? get mode;/// When true, Purchase value = sale − product/variant cost − shipping, and
/// events go server-only. Off by default.
 bool get reportProfit;
/// Create a copy of SnapchatPixelIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SnapchatPixelIntegrationCopyWith<SnapchatPixelIntegration> get copyWith => _$SnapchatPixelIntegrationCopyWithImpl<SnapchatPixelIntegration>(this as SnapchatPixelIntegration, _$identity);

  /// Serializes this SnapchatPixelIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SnapchatPixelIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SnapchatPixelIntegration&&(identical(other.id, _this.id) || other.id == _this.id)&&const DeepCollectionEquality().equals(other.pixels, _this.pixels)&&(identical(other.active, _this.active) || other.active == _this.active)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata)&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.reportProfit, _this.reportProfit) || other.reportProfit == _this.reportProfit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SnapchatPixelIntegration;
  return Object.hash(runtimeType,_this.id,const DeepCollectionEquality().hash(_this.pixels),_this.active,const DeepCollectionEquality().hash(_this.metadata),_this.mode,_this.reportProfit);
}

@override
String toString() {
  final _this = this as SnapchatPixelIntegration;
  return 'SnapchatPixelIntegration(id: ${_this.id}, pixels: ${_this.pixels}, active: ${_this.active}, metadata: ${_this.metadata}, mode: ${_this.mode}, reportProfit: ${_this.reportProfit})';
}


}

/// @nodoc
abstract mixin class $SnapchatPixelIntegrationCopyWith<$Res>  {
  factory $SnapchatPixelIntegrationCopyWith(SnapchatPixelIntegration value, $Res Function(SnapchatPixelIntegration) _then) = _$SnapchatPixelIntegrationCopyWithImpl;
@useResult
$Res call({
 String id, List<SnapchatPixel> pixels, bool active, Map<String, dynamic> metadata, PixelReportMode? mode, bool reportProfit
});




}
/// @nodoc
class _$SnapchatPixelIntegrationCopyWithImpl<$Res>
    implements $SnapchatPixelIntegrationCopyWith<$Res> {
  _$SnapchatPixelIntegrationCopyWithImpl(this._self, this._then);

  final SnapchatPixelIntegration _self;
  final $Res Function(SnapchatPixelIntegration) _then;

/// Create a copy of SnapchatPixelIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? pixels = null,Object? active = null,Object? metadata = null,Object? mode = freezed,Object? reportProfit = null,}) {
  return _then(SnapchatPixelIntegration(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,pixels: null == pixels ? _self.pixels : pixels // ignore: cast_nullable_to_non_nullable
as List<SnapchatPixel>,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,mode: freezed == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as PixelReportMode?,reportProfit: null == reportProfit ? _self.reportProfit : reportProfit // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SnapchatPixelIntegration].
extension SnapchatPixelIntegrationPatterns on SnapchatPixelIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SnapchatPixelIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SnapchatPixelIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SnapchatPixelIntegration value)  $default,){
final _that = this;
switch (_that) {
case _SnapchatPixelIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SnapchatPixelIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _SnapchatPixelIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  List<SnapchatPixel> pixels,  bool active,  Map<String, dynamic> metadata,  PixelReportMode? mode,  bool reportProfit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SnapchatPixelIntegration() when $default != null:
return $default(_that.id,_that.pixels,_that.active,_that.metadata,_that.mode,_that.reportProfit);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  List<SnapchatPixel> pixels,  bool active,  Map<String, dynamic> metadata,  PixelReportMode? mode,  bool reportProfit)  $default,) {final _that = this;
switch (_that) {
case _SnapchatPixelIntegration():
return $default(_that.id,_that.pixels,_that.active,_that.metadata,_that.mode,_that.reportProfit);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  List<SnapchatPixel> pixels,  bool active,  Map<String, dynamic> metadata,  PixelReportMode? mode,  bool reportProfit)?  $default,) {final _that = this;
switch (_that) {
case _SnapchatPixelIntegration() when $default != null:
return $default(_that.id,_that.pixels,_that.active,_that.metadata,_that.mode,_that.reportProfit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SnapchatPixelIntegration extends SnapchatPixelIntegration {
  const _SnapchatPixelIntegration({this.id = 'default',  List<SnapchatPixel> pixels = const [], this.active = true,  Map<String, dynamic> metadata = const {}, this.mode, this.reportProfit = false}): _pixels = pixels,_metadata = metadata,super._();
  factory _SnapchatPixelIntegration.fromJson(Map<String, dynamic> json) => _$SnapchatPixelIntegrationFromJson(json);

@override@JsonKey() final  String id;
 final  List<SnapchatPixel> _pixels;
@override@JsonKey() List<SnapchatPixel> get pixels {
  if (_pixels is EqualUnmodifiableListView) return _pixels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pixels);
}

@override@JsonKey() final  bool active;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}

/// Where to send events: server (CAPI), client (`snaptr`), or both. Null = auto.
@override final  PixelReportMode? mode;
/// When true, Purchase value = sale − product/variant cost − shipping, and
/// events go server-only. Off by default.
@override@JsonKey() final  bool reportProfit;

/// Create a copy of SnapchatPixelIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SnapchatPixelIntegrationCopyWith<_SnapchatPixelIntegration> get copyWith => __$SnapchatPixelIntegrationCopyWithImpl<_SnapchatPixelIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SnapchatPixelIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SnapchatPixelIntegration&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.pixels, _pixels)&&(identical(other.active, active) || other.active == active)&&const DeepCollectionEquality().equals(other.metadata, _metadata)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.reportProfit, reportProfit) || other.reportProfit == reportProfit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_pixels),active,const DeepCollectionEquality().hash(_metadata),mode,reportProfit);
}

@override
String toString() {
    return 'SnapchatPixelIntegration(id: $id, pixels: $pixels, active: $active, metadata: $metadata, mode: $mode, reportProfit: $reportProfit)';
}


}

/// @nodoc
abstract mixin class _$SnapchatPixelIntegrationCopyWith<$Res> implements $SnapchatPixelIntegrationCopyWith<$Res> {
  factory _$SnapchatPixelIntegrationCopyWith(_SnapchatPixelIntegration value, $Res Function(_SnapchatPixelIntegration) _then) = __$SnapchatPixelIntegrationCopyWithImpl;
@override @useResult
$Res call({
 String id, List<SnapchatPixel> pixels, bool active, Map<String, dynamic> metadata, PixelReportMode? mode, bool reportProfit
});




}
/// @nodoc
class __$SnapchatPixelIntegrationCopyWithImpl<$Res>
    implements _$SnapchatPixelIntegrationCopyWith<$Res> {
  __$SnapchatPixelIntegrationCopyWithImpl(this._self, this._then);

  final _SnapchatPixelIntegration _self;
  final $Res Function(_SnapchatPixelIntegration) _then;

/// Create a copy of SnapchatPixelIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? pixels = null,Object? active = null,Object? metadata = null,Object? mode = freezed,Object? reportProfit = null,}) {
  return _then(_SnapchatPixelIntegration(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,pixels: null == pixels ? _self._pixels : pixels // ignore: cast_nullable_to_non_nullable
as List<SnapchatPixel>,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,mode: freezed == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as PixelReportMode?,reportProfit: null == reportProfit ? _self.reportProfit : reportProfit // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$SnapchatPixel {

 String get name; String get id; String? get accessToken;
/// Create a copy of SnapchatPixel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SnapchatPixelCopyWith<SnapchatPixel> get copyWith => _$SnapchatPixelCopyWithImpl<SnapchatPixel>(this as SnapchatPixel, _$identity);

  /// Serializes this SnapchatPixel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SnapchatPixel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SnapchatPixel&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.accessToken, _this.accessToken) || other.accessToken == _this.accessToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SnapchatPixel;
  return Object.hash(runtimeType,_this.name,_this.id,_this.accessToken);
}

@override
String toString() {
  final _this = this as SnapchatPixel;
  return 'SnapchatPixel(name: ${_this.name}, id: ${_this.id}, accessToken: ${_this.accessToken})';
}


}

/// @nodoc
abstract mixin class $SnapchatPixelCopyWith<$Res>  {
  factory $SnapchatPixelCopyWith(SnapchatPixel value, $Res Function(SnapchatPixel) _then) = _$SnapchatPixelCopyWithImpl;
@useResult
$Res call({
 String name, String id, String? accessToken
});




}
/// @nodoc
class _$SnapchatPixelCopyWithImpl<$Res>
    implements $SnapchatPixelCopyWith<$Res> {
  _$SnapchatPixelCopyWithImpl(this._self, this._then);

  final SnapchatPixel _self;
  final $Res Function(SnapchatPixel) _then;

/// Create a copy of SnapchatPixel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? id = null,Object? accessToken = freezed,}) {
  return _then(SnapchatPixel(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,accessToken: freezed == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SnapchatPixel].
extension SnapchatPixelPatterns on SnapchatPixel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SnapchatPixel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SnapchatPixel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SnapchatPixel value)  $default,){
final _that = this;
switch (_that) {
case _SnapchatPixel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SnapchatPixel value)?  $default,){
final _that = this;
switch (_that) {
case _SnapchatPixel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String id,  String? accessToken)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SnapchatPixel() when $default != null:
return $default(_that.name,_that.id,_that.accessToken);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String id,  String? accessToken)  $default,) {final _that = this;
switch (_that) {
case _SnapchatPixel():
return $default(_that.name,_that.id,_that.accessToken);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String id,  String? accessToken)?  $default,) {final _that = this;
switch (_that) {
case _SnapchatPixel() when $default != null:
return $default(_that.name,_that.id,_that.accessToken);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SnapchatPixel extends SnapchatPixel {
  const _SnapchatPixel({this.name = 'Snapchat Pixel', required this.id, this.accessToken}): super._();
  factory _SnapchatPixel.fromJson(Map<String, dynamic> json) => _$SnapchatPixelFromJson(json);

@override@JsonKey() final  String name;
@override final  String id;
@override final  String? accessToken;

/// Create a copy of SnapchatPixel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SnapchatPixelCopyWith<_SnapchatPixel> get copyWith => __$SnapchatPixelCopyWithImpl<_SnapchatPixel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SnapchatPixelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SnapchatPixel&&(identical(other.name, name) || other.name == name)&&(identical(other.id, id) || other.id == id)&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,id,accessToken);
}

@override
String toString() {
    return 'SnapchatPixel(name: $name, id: $id, accessToken: $accessToken)';
}


}

/// @nodoc
abstract mixin class _$SnapchatPixelCopyWith<$Res> implements $SnapchatPixelCopyWith<$Res> {
  factory _$SnapchatPixelCopyWith(_SnapchatPixel value, $Res Function(_SnapchatPixel) _then) = __$SnapchatPixelCopyWithImpl;
@override @useResult
$Res call({
 String name, String id, String? accessToken
});




}
/// @nodoc
class __$SnapchatPixelCopyWithImpl<$Res>
    implements _$SnapchatPixelCopyWith<$Res> {
  __$SnapchatPixelCopyWithImpl(this._self, this._then);

  final _SnapchatPixel _self;
  final $Res Function(_SnapchatPixel) _then;

/// Create a copy of SnapchatPixel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? id = null,Object? accessToken = freezed,}) {
  return _then(_SnapchatPixel(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,accessToken: freezed == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$GoogleAnalyticsIntegration {

 String get id; bool get active; Map<String, dynamic> get metadata;
/// Create a copy of GoogleAnalyticsIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoogleAnalyticsIntegrationCopyWith<GoogleAnalyticsIntegration> get copyWith => _$GoogleAnalyticsIntegrationCopyWithImpl<GoogleAnalyticsIntegration>(this as GoogleAnalyticsIntegration, _$identity);

  /// Serializes this GoogleAnalyticsIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GoogleAnalyticsIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoogleAnalyticsIntegration&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.active, _this.active) || other.active == _this.active)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GoogleAnalyticsIntegration;
  return Object.hash(runtimeType,_this.id,_this.active,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as GoogleAnalyticsIntegration;
  return 'GoogleAnalyticsIntegration(id: ${_this.id}, active: ${_this.active}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $GoogleAnalyticsIntegrationCopyWith<$Res>  {
  factory $GoogleAnalyticsIntegrationCopyWith(GoogleAnalyticsIntegration value, $Res Function(GoogleAnalyticsIntegration) _then) = _$GoogleAnalyticsIntegrationCopyWithImpl;
@useResult
$Res call({
 String id, bool active, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$GoogleAnalyticsIntegrationCopyWithImpl<$Res>
    implements $GoogleAnalyticsIntegrationCopyWith<$Res> {
  _$GoogleAnalyticsIntegrationCopyWithImpl(this._self, this._then);

  final GoogleAnalyticsIntegration _self;
  final $Res Function(GoogleAnalyticsIntegration) _then;

/// Create a copy of GoogleAnalyticsIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? active = null,Object? metadata = null,}) {
  return _then(GoogleAnalyticsIntegration(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [GoogleAnalyticsIntegration].
extension GoogleAnalyticsIntegrationPatterns on GoogleAnalyticsIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GoogleAnalyticsIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GoogleAnalyticsIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GoogleAnalyticsIntegration value)  $default,){
final _that = this;
switch (_that) {
case _GoogleAnalyticsIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GoogleAnalyticsIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _GoogleAnalyticsIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  bool active,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GoogleAnalyticsIntegration() when $default != null:
return $default(_that.id,_that.active,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  bool active,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _GoogleAnalyticsIntegration():
return $default(_that.id,_that.active,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  bool active,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _GoogleAnalyticsIntegration() when $default != null:
return $default(_that.id,_that.active,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GoogleAnalyticsIntegration extends GoogleAnalyticsIntegration {
  const _GoogleAnalyticsIntegration({this.id = "EMPTY", this.active = false,  Map<String, dynamic> metadata = const {}}): _metadata = metadata,super._();
  factory _GoogleAnalyticsIntegration.fromJson(Map<String, dynamic> json) => _$GoogleAnalyticsIntegrationFromJson(json);

@override@JsonKey() final  String id;
@override@JsonKey() final  bool active;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of GoogleAnalyticsIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GoogleAnalyticsIntegrationCopyWith<_GoogleAnalyticsIntegration> get copyWith => __$GoogleAnalyticsIntegrationCopyWithImpl<_GoogleAnalyticsIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GoogleAnalyticsIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GoogleAnalyticsIntegration&&(identical(other.id, id) || other.id == id)&&(identical(other.active, active) || other.active == active)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,active,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'GoogleAnalyticsIntegration(id: $id, active: $active, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$GoogleAnalyticsIntegrationCopyWith<$Res> implements $GoogleAnalyticsIntegrationCopyWith<$Res> {
  factory _$GoogleAnalyticsIntegrationCopyWith(_GoogleAnalyticsIntegration value, $Res Function(_GoogleAnalyticsIntegration) _then) = __$GoogleAnalyticsIntegrationCopyWithImpl;
@override @useResult
$Res call({
 String id, bool active, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$GoogleAnalyticsIntegrationCopyWithImpl<$Res>
    implements _$GoogleAnalyticsIntegrationCopyWith<$Res> {
  __$GoogleAnalyticsIntegrationCopyWithImpl(this._self, this._then);

  final _GoogleAnalyticsIntegration _self;
  final $Res Function(_GoogleAnalyticsIntegration) _then;

/// Create a copy of GoogleAnalyticsIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? active = null,Object? metadata = null,}) {
  return _then(_GoogleAnalyticsIntegration(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$GoogleTagsIntegration {

/// Google tag id (`G-…`, `AW-…` or `GTM-…`). The backend, feeef.js and the storefront call it
/// `id`; empty when not set (an inactive row may have none).
 String get id; bool get active; Map<String, dynamic> get metadata;
/// Create a copy of GoogleTagsIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoogleTagsIntegrationCopyWith<GoogleTagsIntegration> get copyWith => _$GoogleTagsIntegrationCopyWithImpl<GoogleTagsIntegration>(this as GoogleTagsIntegration, _$identity);

  /// Serializes this GoogleTagsIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GoogleTagsIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoogleTagsIntegration&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.active, _this.active) || other.active == _this.active)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GoogleTagsIntegration;
  return Object.hash(runtimeType,_this.id,_this.active,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as GoogleTagsIntegration;
  return 'GoogleTagsIntegration(id: ${_this.id}, active: ${_this.active}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $GoogleTagsIntegrationCopyWith<$Res>  {
  factory $GoogleTagsIntegrationCopyWith(GoogleTagsIntegration value, $Res Function(GoogleTagsIntegration) _then) = _$GoogleTagsIntegrationCopyWithImpl;
@useResult
$Res call({
 String id, bool active, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$GoogleTagsIntegrationCopyWithImpl<$Res>
    implements $GoogleTagsIntegrationCopyWith<$Res> {
  _$GoogleTagsIntegrationCopyWithImpl(this._self, this._then);

  final GoogleTagsIntegration _self;
  final $Res Function(GoogleTagsIntegration) _then;

/// Create a copy of GoogleTagsIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? active = null,Object? metadata = null,}) {
  return _then(GoogleTagsIntegration(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [GoogleTagsIntegration].
extension GoogleTagsIntegrationPatterns on GoogleTagsIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GoogleTagsIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GoogleTagsIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GoogleTagsIntegration value)  $default,){
final _that = this;
switch (_that) {
case _GoogleTagsIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GoogleTagsIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _GoogleTagsIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  bool active,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GoogleTagsIntegration() when $default != null:
return $default(_that.id,_that.active,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  bool active,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _GoogleTagsIntegration():
return $default(_that.id,_that.active,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  bool active,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _GoogleTagsIntegration() when $default != null:
return $default(_that.id,_that.active,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GoogleTagsIntegration extends GoogleTagsIntegration {
  const _GoogleTagsIntegration({this.id = '', this.active = true,  Map<String, dynamic> metadata = const {}}): _metadata = metadata,super._();
  factory _GoogleTagsIntegration.fromJson(Map<String, dynamic> json) => _$GoogleTagsIntegrationFromJson(json);

/// Google tag id (`G-…`, `AW-…` or `GTM-…`). The backend, feeef.js and the storefront call it
/// `id`; empty when not set (an inactive row may have none).
@override@JsonKey() final  String id;
@override@JsonKey() final  bool active;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of GoogleTagsIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GoogleTagsIntegrationCopyWith<_GoogleTagsIntegration> get copyWith => __$GoogleTagsIntegrationCopyWithImpl<_GoogleTagsIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GoogleTagsIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GoogleTagsIntegration&&(identical(other.id, id) || other.id == id)&&(identical(other.active, active) || other.active == active)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,active,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'GoogleTagsIntegration(id: $id, active: $active, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$GoogleTagsIntegrationCopyWith<$Res> implements $GoogleTagsIntegrationCopyWith<$Res> {
  factory _$GoogleTagsIntegrationCopyWith(_GoogleTagsIntegration value, $Res Function(_GoogleTagsIntegration) _then) = __$GoogleTagsIntegrationCopyWithImpl;
@override @useResult
$Res call({
 String id, bool active, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$GoogleTagsIntegrationCopyWithImpl<$Res>
    implements _$GoogleTagsIntegrationCopyWith<$Res> {
  __$GoogleTagsIntegrationCopyWithImpl(this._self, this._then);

  final _GoogleTagsIntegration _self;
  final $Res Function(_GoogleTagsIntegration) _then;

/// Create a copy of GoogleTagsIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? active = null,Object? metadata = null,}) {
  return _then(_GoogleTagsIntegration(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$ClarityIntegration {

 bool get active;/// Clarity project id. Never null after parse — use empty when unset.
 String get trackingCode; String? get apiKey; Map<String, dynamic> get metadata;
/// Create a copy of ClarityIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClarityIntegrationCopyWith<ClarityIntegration> get copyWith => _$ClarityIntegrationCopyWithImpl<ClarityIntegration>(this as ClarityIntegration, _$identity);

  /// Serializes this ClarityIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ClarityIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClarityIntegration&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.trackingCode, _this.trackingCode) || other.trackingCode == _this.trackingCode)&&(identical(other.apiKey, _this.apiKey) || other.apiKey == _this.apiKey)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ClarityIntegration;
  return Object.hash(runtimeType,_this.active,_this.trackingCode,_this.apiKey,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as ClarityIntegration;
  return 'ClarityIntegration(active: ${_this.active}, trackingCode: ${_this.trackingCode}, apiKey: ${_this.apiKey}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $ClarityIntegrationCopyWith<$Res>  {
  factory $ClarityIntegrationCopyWith(ClarityIntegration value, $Res Function(ClarityIntegration) _then) = _$ClarityIntegrationCopyWithImpl;
@useResult
$Res call({
 bool active, String trackingCode, String? apiKey, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$ClarityIntegrationCopyWithImpl<$Res>
    implements $ClarityIntegrationCopyWith<$Res> {
  _$ClarityIntegrationCopyWithImpl(this._self, this._then);

  final ClarityIntegration _self;
  final $Res Function(ClarityIntegration) _then;

/// Create a copy of ClarityIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = null,Object? trackingCode = null,Object? apiKey = freezed,Object? metadata = null,}) {
  return _then(ClarityIntegration(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,trackingCode: null == trackingCode ? _self.trackingCode : trackingCode // ignore: cast_nullable_to_non_nullable
as String,apiKey: freezed == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String?,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [ClarityIntegration].
extension ClarityIntegrationPatterns on ClarityIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClarityIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClarityIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClarityIntegration value)  $default,){
final _that = this;
switch (_that) {
case _ClarityIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClarityIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _ClarityIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool active,  String trackingCode,  String? apiKey,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClarityIntegration() when $default != null:
return $default(_that.active,_that.trackingCode,_that.apiKey,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool active,  String trackingCode,  String? apiKey,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _ClarityIntegration():
return $default(_that.active,_that.trackingCode,_that.apiKey,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool active,  String trackingCode,  String? apiKey,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _ClarityIntegration() when $default != null:
return $default(_that.active,_that.trackingCode,_that.apiKey,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClarityIntegration extends ClarityIntegration {
  const _ClarityIntegration({this.active = true, this.trackingCode = '', this.apiKey,  Map<String, dynamic> metadata = const {}}): _metadata = metadata,super._();
  factory _ClarityIntegration.fromJson(Map<String, dynamic> json) => _$ClarityIntegrationFromJson(json);

@override@JsonKey() final  bool active;
/// Clarity project id. Never null after parse — use empty when unset.
@override@JsonKey() final  String trackingCode;
@override final  String? apiKey;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of ClarityIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClarityIntegrationCopyWith<_ClarityIntegration> get copyWith => __$ClarityIntegrationCopyWithImpl<_ClarityIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClarityIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClarityIntegration&&(identical(other.active, active) || other.active == active)&&(identical(other.trackingCode, trackingCode) || other.trackingCode == trackingCode)&&(identical(other.apiKey, apiKey) || other.apiKey == apiKey)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,active,trackingCode,apiKey,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'ClarityIntegration(active: $active, trackingCode: $trackingCode, apiKey: $apiKey, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$ClarityIntegrationCopyWith<$Res> implements $ClarityIntegrationCopyWith<$Res> {
  factory _$ClarityIntegrationCopyWith(_ClarityIntegration value, $Res Function(_ClarityIntegration) _then) = __$ClarityIntegrationCopyWithImpl;
@override @useResult
$Res call({
 bool active, String trackingCode, String? apiKey, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$ClarityIntegrationCopyWithImpl<$Res>
    implements _$ClarityIntegrationCopyWith<$Res> {
  __$ClarityIntegrationCopyWithImpl(this._self, this._then);

  final _ClarityIntegration _self;
  final $Res Function(_ClarityIntegration) _then;

/// Create a copy of ClarityIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = null,Object? trackingCode = null,Object? apiKey = freezed,Object? metadata = null,}) {
  return _then(_ClarityIntegration(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,trackingCode: null == trackingCode ? _self.trackingCode : trackingCode // ignore: cast_nullable_to_non_nullable
as String,apiKey: freezed == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String?,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$AiIntegration {

 bool get active; String? get apiKey; String get planningModel; String get textModel; String get imageModel; Map<String, dynamic> get metadata;
/// Create a copy of AiIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiIntegrationCopyWith<AiIntegration> get copyWith => _$AiIntegrationCopyWithImpl<AiIntegration>(this as AiIntegration, _$identity);

  /// Serializes this AiIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AiIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiIntegration&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.apiKey, _this.apiKey) || other.apiKey == _this.apiKey)&&(identical(other.planningModel, _this.planningModel) || other.planningModel == _this.planningModel)&&(identical(other.textModel, _this.textModel) || other.textModel == _this.textModel)&&(identical(other.imageModel, _this.imageModel) || other.imageModel == _this.imageModel)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AiIntegration;
  return Object.hash(runtimeType,_this.active,_this.apiKey,_this.planningModel,_this.textModel,_this.imageModel,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as AiIntegration;
  return 'AiIntegration(active: ${_this.active}, apiKey: ${_this.apiKey}, planningModel: ${_this.planningModel}, textModel: ${_this.textModel}, imageModel: ${_this.imageModel}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $AiIntegrationCopyWith<$Res>  {
  factory $AiIntegrationCopyWith(AiIntegration value, $Res Function(AiIntegration) _then) = _$AiIntegrationCopyWithImpl;
@useResult
$Res call({
 bool active, String? apiKey, String planningModel, String textModel, String imageModel, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$AiIntegrationCopyWithImpl<$Res>
    implements $AiIntegrationCopyWith<$Res> {
  _$AiIntegrationCopyWithImpl(this._self, this._then);

  final AiIntegration _self;
  final $Res Function(AiIntegration) _then;

/// Create a copy of AiIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = null,Object? apiKey = freezed,Object? planningModel = null,Object? textModel = null,Object? imageModel = null,Object? metadata = null,}) {
  return _then(AiIntegration(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,apiKey: freezed == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String?,planningModel: null == planningModel ? _self.planningModel : planningModel // ignore: cast_nullable_to_non_nullable
as String,textModel: null == textModel ? _self.textModel : textModel // ignore: cast_nullable_to_non_nullable
as String,imageModel: null == imageModel ? _self.imageModel : imageModel // ignore: cast_nullable_to_non_nullable
as String,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [AiIntegration].
extension AiIntegrationPatterns on AiIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AiIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AiIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AiIntegration value)  $default,){
final _that = this;
switch (_that) {
case _AiIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AiIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _AiIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool active,  String? apiKey,  String planningModel,  String textModel,  String imageModel,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AiIntegration() when $default != null:
return $default(_that.active,_that.apiKey,_that.planningModel,_that.textModel,_that.imageModel,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool active,  String? apiKey,  String planningModel,  String textModel,  String imageModel,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _AiIntegration():
return $default(_that.active,_that.apiKey,_that.planningModel,_that.textModel,_that.imageModel,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool active,  String? apiKey,  String planningModel,  String textModel,  String imageModel,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _AiIntegration() when $default != null:
return $default(_that.active,_that.apiKey,_that.planningModel,_that.textModel,_that.imageModel,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AiIntegration extends AiIntegration {
  const _AiIntegration({this.active = true, this.apiKey, this.planningModel = 'gemini-3.1-pro-preview', this.textModel = 'gemini-flash-lite-latest', this.imageModel = 'gemini-3.1-flash-image-preview',  Map<String, dynamic> metadata = const {}}): _metadata = metadata,super._();
  factory _AiIntegration.fromJson(Map<String, dynamic> json) => _$AiIntegrationFromJson(json);

@override@JsonKey() final  bool active;
@override final  String? apiKey;
@override@JsonKey() final  String planningModel;
@override@JsonKey() final  String textModel;
@override@JsonKey() final  String imageModel;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of AiIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AiIntegrationCopyWith<_AiIntegration> get copyWith => __$AiIntegrationCopyWithImpl<_AiIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AiIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiIntegration&&(identical(other.active, active) || other.active == active)&&(identical(other.apiKey, apiKey) || other.apiKey == apiKey)&&(identical(other.planningModel, planningModel) || other.planningModel == planningModel)&&(identical(other.textModel, textModel) || other.textModel == textModel)&&(identical(other.imageModel, imageModel) || other.imageModel == imageModel)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,active,apiKey,planningModel,textModel,imageModel,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'AiIntegration(active: $active, apiKey: $apiKey, planningModel: $planningModel, textModel: $textModel, imageModel: $imageModel, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$AiIntegrationCopyWith<$Res> implements $AiIntegrationCopyWith<$Res> {
  factory _$AiIntegrationCopyWith(_AiIntegration value, $Res Function(_AiIntegration) _then) = __$AiIntegrationCopyWithImpl;
@override @useResult
$Res call({
 bool active, String? apiKey, String planningModel, String textModel, String imageModel, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$AiIntegrationCopyWithImpl<$Res>
    implements _$AiIntegrationCopyWith<$Res> {
  __$AiIntegrationCopyWithImpl(this._self, this._then);

  final _AiIntegration _self;
  final $Res Function(_AiIntegration) _then;

/// Create a copy of AiIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = null,Object? apiKey = freezed,Object? planningModel = null,Object? textModel = null,Object? imageModel = null,Object? metadata = null,}) {
  return _then(_AiIntegration(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,apiKey: freezed == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String?,planningModel: null == planningModel ? _self.planningModel : planningModel // ignore: cast_nullable_to_non_nullable
as String,textModel: null == textModel ? _self.textModel : textModel // ignore: cast_nullable_to_non_nullable
as String,imageModel: null == imageModel ? _self.imageModel : imageModel // ignore: cast_nullable_to_non_nullable
as String,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$YalidineDeliveryIntegration {

 String get id; String get token; YalidineAgent get agent; bool get active;/// Whether to automatically send orders to Yalidine when order status becomes "sent"
 bool get autoSend; bool get forceFreeShipping; Map<String, dynamic> get metadata;
/// Create a copy of YalidineDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$YalidineDeliveryIntegrationCopyWith<YalidineDeliveryIntegration> get copyWith => _$YalidineDeliveryIntegrationCopyWithImpl<YalidineDeliveryIntegration>(this as YalidineDeliveryIntegration, _$identity);

  /// Serializes this YalidineDeliveryIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as YalidineDeliveryIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is YalidineDeliveryIntegration&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.agent, _this.agent) || other.agent == _this.agent)&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.autoSend, _this.autoSend) || other.autoSend == _this.autoSend)&&(identical(other.forceFreeShipping, _this.forceFreeShipping) || other.forceFreeShipping == _this.forceFreeShipping)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as YalidineDeliveryIntegration;
  return Object.hash(runtimeType,_this.id,_this.token,_this.agent,_this.active,_this.autoSend,_this.forceFreeShipping,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as YalidineDeliveryIntegration;
  return 'YalidineDeliveryIntegration(id: ${_this.id}, token: ${_this.token}, agent: ${_this.agent}, active: ${_this.active}, autoSend: ${_this.autoSend}, forceFreeShipping: ${_this.forceFreeShipping}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $YalidineDeliveryIntegrationCopyWith<$Res>  {
  factory $YalidineDeliveryIntegrationCopyWith(YalidineDeliveryIntegration value, $Res Function(YalidineDeliveryIntegration) _then) = _$YalidineDeliveryIntegrationCopyWithImpl;
@useResult
$Res call({
 String id, String token, YalidineAgent agent, bool active, bool autoSend, bool forceFreeShipping, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$YalidineDeliveryIntegrationCopyWithImpl<$Res>
    implements $YalidineDeliveryIntegrationCopyWith<$Res> {
  _$YalidineDeliveryIntegrationCopyWithImpl(this._self, this._then);

  final YalidineDeliveryIntegration _self;
  final $Res Function(YalidineDeliveryIntegration) _then;

/// Create a copy of YalidineDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? token = null,Object? agent = null,Object? active = null,Object? autoSend = null,Object? forceFreeShipping = null,Object? metadata = null,}) {
  return _then(YalidineDeliveryIntegration(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,agent: null == agent ? _self.agent : agent // ignore: cast_nullable_to_non_nullable
as YalidineAgent,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,autoSend: null == autoSend ? _self.autoSend : autoSend // ignore: cast_nullable_to_non_nullable
as bool,forceFreeShipping: null == forceFreeShipping ? _self.forceFreeShipping : forceFreeShipping // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [YalidineDeliveryIntegration].
extension YalidineDeliveryIntegrationPatterns on YalidineDeliveryIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _YalidineDeliveryIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _YalidineDeliveryIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _YalidineDeliveryIntegration value)  $default,){
final _that = this;
switch (_that) {
case _YalidineDeliveryIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _YalidineDeliveryIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _YalidineDeliveryIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String token,  YalidineAgent agent,  bool active,  bool autoSend,  bool forceFreeShipping,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _YalidineDeliveryIntegration() when $default != null:
return $default(_that.id,_that.token,_that.agent,_that.active,_that.autoSend,_that.forceFreeShipping,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String token,  YalidineAgent agent,  bool active,  bool autoSend,  bool forceFreeShipping,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _YalidineDeliveryIntegration():
return $default(_that.id,_that.token,_that.agent,_that.active,_that.autoSend,_that.forceFreeShipping,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String token,  YalidineAgent agent,  bool active,  bool autoSend,  bool forceFreeShipping,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _YalidineDeliveryIntegration() when $default != null:
return $default(_that.id,_that.token,_that.agent,_that.active,_that.autoSend,_that.forceFreeShipping,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _YalidineDeliveryIntegration extends YalidineDeliveryIntegration {
  const _YalidineDeliveryIntegration({required this.id, required this.token, this.agent = YalidineAgent.yalidine, this.active = true, this.autoSend = false, this.forceFreeShipping = false,  Map<String, dynamic> metadata = const {}}): _metadata = metadata,super._();
  factory _YalidineDeliveryIntegration.fromJson(Map<String, dynamic> json) => _$YalidineDeliveryIntegrationFromJson(json);

@override final  String id;
@override final  String token;
@override@JsonKey() final  YalidineAgent agent;
@override@JsonKey() final  bool active;
/// Whether to automatically send orders to Yalidine when order status becomes "sent"
@override@JsonKey() final  bool autoSend;
@override@JsonKey() final  bool forceFreeShipping;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of YalidineDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$YalidineDeliveryIntegrationCopyWith<_YalidineDeliveryIntegration> get copyWith => __$YalidineDeliveryIntegrationCopyWithImpl<_YalidineDeliveryIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$YalidineDeliveryIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _YalidineDeliveryIntegration&&(identical(other.id, id) || other.id == id)&&(identical(other.token, token) || other.token == token)&&(identical(other.agent, agent) || other.agent == agent)&&(identical(other.active, active) || other.active == active)&&(identical(other.autoSend, autoSend) || other.autoSend == autoSend)&&(identical(other.forceFreeShipping, forceFreeShipping) || other.forceFreeShipping == forceFreeShipping)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,token,agent,active,autoSend,forceFreeShipping,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'YalidineDeliveryIntegration(id: $id, token: $token, agent: $agent, active: $active, autoSend: $autoSend, forceFreeShipping: $forceFreeShipping, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$YalidineDeliveryIntegrationCopyWith<$Res> implements $YalidineDeliveryIntegrationCopyWith<$Res> {
  factory _$YalidineDeliveryIntegrationCopyWith(_YalidineDeliveryIntegration value, $Res Function(_YalidineDeliveryIntegration) _then) = __$YalidineDeliveryIntegrationCopyWithImpl;
@override @useResult
$Res call({
 String id, String token, YalidineAgent agent, bool active, bool autoSend, bool forceFreeShipping, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$YalidineDeliveryIntegrationCopyWithImpl<$Res>
    implements _$YalidineDeliveryIntegrationCopyWith<$Res> {
  __$YalidineDeliveryIntegrationCopyWithImpl(this._self, this._then);

  final _YalidineDeliveryIntegration _self;
  final $Res Function(_YalidineDeliveryIntegration) _then;

/// Create a copy of YalidineDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? token = null,Object? agent = null,Object? active = null,Object? autoSend = null,Object? forceFreeShipping = null,Object? metadata = null,}) {
  return _then(_YalidineDeliveryIntegration(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,agent: null == agent ? _self.agent : agent // ignore: cast_nullable_to_non_nullable
as YalidineAgent,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,autoSend: null == autoSend ? _self.autoSend : autoSend // ignore: cast_nullable_to_non_nullable
as bool,forceFreeShipping: null == forceFreeShipping ? _self.forceFreeShipping : forceFreeShipping // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$EcotrackDeliveryIntegration {

 String get baseUrl; String get token; bool get active;/// Carrier-specific options. Use `parcelStock: false` to hide the stock / from-stock UI
/// when this Ecotrack profile does not use the `stock` field (see backend
/// `DeliveryCapabilities.parcelStock`).
 Map<String, dynamic> get metadata;
/// Create a copy of EcotrackDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EcotrackDeliveryIntegrationCopyWith<EcotrackDeliveryIntegration> get copyWith => _$EcotrackDeliveryIntegrationCopyWithImpl<EcotrackDeliveryIntegration>(this as EcotrackDeliveryIntegration, _$identity);

  /// Serializes this EcotrackDeliveryIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EcotrackDeliveryIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EcotrackDeliveryIntegration&&(identical(other.baseUrl, _this.baseUrl) || other.baseUrl == _this.baseUrl)&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.active, _this.active) || other.active == _this.active)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EcotrackDeliveryIntegration;
  return Object.hash(runtimeType,_this.baseUrl,_this.token,_this.active,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as EcotrackDeliveryIntegration;
  return 'EcotrackDeliveryIntegration(baseUrl: ${_this.baseUrl}, token: ${_this.token}, active: ${_this.active}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $EcotrackDeliveryIntegrationCopyWith<$Res>  {
  factory $EcotrackDeliveryIntegrationCopyWith(EcotrackDeliveryIntegration value, $Res Function(EcotrackDeliveryIntegration) _then) = _$EcotrackDeliveryIntegrationCopyWithImpl;
@useResult
$Res call({
 String baseUrl, String token, bool active, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$EcotrackDeliveryIntegrationCopyWithImpl<$Res>
    implements $EcotrackDeliveryIntegrationCopyWith<$Res> {
  _$EcotrackDeliveryIntegrationCopyWithImpl(this._self, this._then);

  final EcotrackDeliveryIntegration _self;
  final $Res Function(EcotrackDeliveryIntegration) _then;

/// Create a copy of EcotrackDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? baseUrl = null,Object? token = null,Object? active = null,Object? metadata = null,}) {
  return _then(EcotrackDeliveryIntegration(
baseUrl: null == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [EcotrackDeliveryIntegration].
extension EcotrackDeliveryIntegrationPatterns on EcotrackDeliveryIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EcotrackDeliveryIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EcotrackDeliveryIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EcotrackDeliveryIntegration value)  $default,){
final _that = this;
switch (_that) {
case _EcotrackDeliveryIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EcotrackDeliveryIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _EcotrackDeliveryIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String baseUrl,  String token,  bool active,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EcotrackDeliveryIntegration() when $default != null:
return $default(_that.baseUrl,_that.token,_that.active,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String baseUrl,  String token,  bool active,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _EcotrackDeliveryIntegration():
return $default(_that.baseUrl,_that.token,_that.active,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String baseUrl,  String token,  bool active,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _EcotrackDeliveryIntegration() when $default != null:
return $default(_that.baseUrl,_that.token,_that.active,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EcotrackDeliveryIntegration extends EcotrackDeliveryIntegration {
  const _EcotrackDeliveryIntegration({required this.baseUrl, required this.token, this.active = true,  Map<String, dynamic> metadata = const {}}): _metadata = metadata,super._();
  factory _EcotrackDeliveryIntegration.fromJson(Map<String, dynamic> json) => _$EcotrackDeliveryIntegrationFromJson(json);

@override final  String baseUrl;
@override final  String token;
@override@JsonKey() final  bool active;
/// Carrier-specific options. Use `parcelStock: false` to hide the stock / from-stock UI
/// when this Ecotrack profile does not use the `stock` field (see backend
/// `DeliveryCapabilities.parcelStock`).
 final  Map<String, dynamic> _metadata;
/// Carrier-specific options. Use `parcelStock: false` to hide the stock / from-stock UI
/// when this Ecotrack profile does not use the `stock` field (see backend
/// `DeliveryCapabilities.parcelStock`).
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of EcotrackDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EcotrackDeliveryIntegrationCopyWith<_EcotrackDeliveryIntegration> get copyWith => __$EcotrackDeliveryIntegrationCopyWithImpl<_EcotrackDeliveryIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EcotrackDeliveryIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EcotrackDeliveryIntegration&&(identical(other.baseUrl, baseUrl) || other.baseUrl == baseUrl)&&(identical(other.token, token) || other.token == token)&&(identical(other.active, active) || other.active == active)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,baseUrl,token,active,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'EcotrackDeliveryIntegration(baseUrl: $baseUrl, token: $token, active: $active, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$EcotrackDeliveryIntegrationCopyWith<$Res> implements $EcotrackDeliveryIntegrationCopyWith<$Res> {
  factory _$EcotrackDeliveryIntegrationCopyWith(_EcotrackDeliveryIntegration value, $Res Function(_EcotrackDeliveryIntegration) _then) = __$EcotrackDeliveryIntegrationCopyWithImpl;
@override @useResult
$Res call({
 String baseUrl, String token, bool active, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$EcotrackDeliveryIntegrationCopyWithImpl<$Res>
    implements _$EcotrackDeliveryIntegrationCopyWith<$Res> {
  __$EcotrackDeliveryIntegrationCopyWithImpl(this._self, this._then);

  final _EcotrackDeliveryIntegration _self;
  final $Res Function(_EcotrackDeliveryIntegration) _then;

/// Create a copy of EcotrackDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? baseUrl = null,Object? token = null,Object? active = null,Object? metadata = null,}) {
  return _then(_EcotrackDeliveryIntegration(
baseUrl: null == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$EcomanagerDeliveryIntegration {

 String get baseUrl; String get token; bool get active; bool get autoSend; Map<String, dynamic> get metadata;
/// Create a copy of EcomanagerDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EcomanagerDeliveryIntegrationCopyWith<EcomanagerDeliveryIntegration> get copyWith => _$EcomanagerDeliveryIntegrationCopyWithImpl<EcomanagerDeliveryIntegration>(this as EcomanagerDeliveryIntegration, _$identity);

  /// Serializes this EcomanagerDeliveryIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EcomanagerDeliveryIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EcomanagerDeliveryIntegration&&(identical(other.baseUrl, _this.baseUrl) || other.baseUrl == _this.baseUrl)&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.autoSend, _this.autoSend) || other.autoSend == _this.autoSend)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EcomanagerDeliveryIntegration;
  return Object.hash(runtimeType,_this.baseUrl,_this.token,_this.active,_this.autoSend,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as EcomanagerDeliveryIntegration;
  return 'EcomanagerDeliveryIntegration(baseUrl: ${_this.baseUrl}, token: ${_this.token}, active: ${_this.active}, autoSend: ${_this.autoSend}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $EcomanagerDeliveryIntegrationCopyWith<$Res>  {
  factory $EcomanagerDeliveryIntegrationCopyWith(EcomanagerDeliveryIntegration value, $Res Function(EcomanagerDeliveryIntegration) _then) = _$EcomanagerDeliveryIntegrationCopyWithImpl;
@useResult
$Res call({
 String baseUrl, String token, bool active, bool autoSend, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$EcomanagerDeliveryIntegrationCopyWithImpl<$Res>
    implements $EcomanagerDeliveryIntegrationCopyWith<$Res> {
  _$EcomanagerDeliveryIntegrationCopyWithImpl(this._self, this._then);

  final EcomanagerDeliveryIntegration _self;
  final $Res Function(EcomanagerDeliveryIntegration) _then;

/// Create a copy of EcomanagerDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? baseUrl = null,Object? token = null,Object? active = null,Object? autoSend = null,Object? metadata = null,}) {
  return _then(EcomanagerDeliveryIntegration(
baseUrl: null == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,autoSend: null == autoSend ? _self.autoSend : autoSend // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [EcomanagerDeliveryIntegration].
extension EcomanagerDeliveryIntegrationPatterns on EcomanagerDeliveryIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EcomanagerDeliveryIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EcomanagerDeliveryIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EcomanagerDeliveryIntegration value)  $default,){
final _that = this;
switch (_that) {
case _EcomanagerDeliveryIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EcomanagerDeliveryIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _EcomanagerDeliveryIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String baseUrl,  String token,  bool active,  bool autoSend,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EcomanagerDeliveryIntegration() when $default != null:
return $default(_that.baseUrl,_that.token,_that.active,_that.autoSend,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String baseUrl,  String token,  bool active,  bool autoSend,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _EcomanagerDeliveryIntegration():
return $default(_that.baseUrl,_that.token,_that.active,_that.autoSend,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String baseUrl,  String token,  bool active,  bool autoSend,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _EcomanagerDeliveryIntegration() when $default != null:
return $default(_that.baseUrl,_that.token,_that.active,_that.autoSend,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EcomanagerDeliveryIntegration extends EcomanagerDeliveryIntegration {
  const _EcomanagerDeliveryIntegration({required this.baseUrl, required this.token, this.active = true, this.autoSend = true,  Map<String, dynamic> metadata = const {}}): _metadata = metadata,super._();
  factory _EcomanagerDeliveryIntegration.fromJson(Map<String, dynamic> json) => _$EcomanagerDeliveryIntegrationFromJson(json);

@override final  String baseUrl;
@override final  String token;
@override@JsonKey() final  bool active;
@override@JsonKey() final  bool autoSend;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of EcomanagerDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EcomanagerDeliveryIntegrationCopyWith<_EcomanagerDeliveryIntegration> get copyWith => __$EcomanagerDeliveryIntegrationCopyWithImpl<_EcomanagerDeliveryIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EcomanagerDeliveryIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EcomanagerDeliveryIntegration&&(identical(other.baseUrl, baseUrl) || other.baseUrl == baseUrl)&&(identical(other.token, token) || other.token == token)&&(identical(other.active, active) || other.active == active)&&(identical(other.autoSend, autoSend) || other.autoSend == autoSend)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,baseUrl,token,active,autoSend,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'EcomanagerDeliveryIntegration(baseUrl: $baseUrl, token: $token, active: $active, autoSend: $autoSend, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$EcomanagerDeliveryIntegrationCopyWith<$Res> implements $EcomanagerDeliveryIntegrationCopyWith<$Res> {
  factory _$EcomanagerDeliveryIntegrationCopyWith(_EcomanagerDeliveryIntegration value, $Res Function(_EcomanagerDeliveryIntegration) _then) = __$EcomanagerDeliveryIntegrationCopyWithImpl;
@override @useResult
$Res call({
 String baseUrl, String token, bool active, bool autoSend, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$EcomanagerDeliveryIntegrationCopyWithImpl<$Res>
    implements _$EcomanagerDeliveryIntegrationCopyWith<$Res> {
  __$EcomanagerDeliveryIntegrationCopyWithImpl(this._self, this._then);

  final _EcomanagerDeliveryIntegration _self;
  final $Res Function(_EcomanagerDeliveryIntegration) _then;

/// Create a copy of EcomanagerDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? baseUrl = null,Object? token = null,Object? active = null,Object? autoSend = null,Object? metadata = null,}) {
  return _then(_EcomanagerDeliveryIntegration(
baseUrl: null == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,autoSend: null == autoSend ? _self.autoSend : autoSend // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$ProcolisDeliveryIntegration {

 String get key; String get token; bool get active; Map<String, dynamic> get metadata;
/// Create a copy of ProcolisDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProcolisDeliveryIntegrationCopyWith<ProcolisDeliveryIntegration> get copyWith => _$ProcolisDeliveryIntegrationCopyWithImpl<ProcolisDeliveryIntegration>(this as ProcolisDeliveryIntegration, _$identity);

  /// Serializes this ProcolisDeliveryIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProcolisDeliveryIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProcolisDeliveryIntegration&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.active, _this.active) || other.active == _this.active)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProcolisDeliveryIntegration;
  return Object.hash(runtimeType,_this.key,_this.token,_this.active,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as ProcolisDeliveryIntegration;
  return 'ProcolisDeliveryIntegration(key: ${_this.key}, token: ${_this.token}, active: ${_this.active}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $ProcolisDeliveryIntegrationCopyWith<$Res>  {
  factory $ProcolisDeliveryIntegrationCopyWith(ProcolisDeliveryIntegration value, $Res Function(ProcolisDeliveryIntegration) _then) = _$ProcolisDeliveryIntegrationCopyWithImpl;
@useResult
$Res call({
 String key, String token, bool active, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$ProcolisDeliveryIntegrationCopyWithImpl<$Res>
    implements $ProcolisDeliveryIntegrationCopyWith<$Res> {
  _$ProcolisDeliveryIntegrationCopyWithImpl(this._self, this._then);

  final ProcolisDeliveryIntegration _self;
  final $Res Function(ProcolisDeliveryIntegration) _then;

/// Create a copy of ProcolisDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? token = null,Object? active = null,Object? metadata = null,}) {
  return _then(ProcolisDeliveryIntegration(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [ProcolisDeliveryIntegration].
extension ProcolisDeliveryIntegrationPatterns on ProcolisDeliveryIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProcolisDeliveryIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProcolisDeliveryIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProcolisDeliveryIntegration value)  $default,){
final _that = this;
switch (_that) {
case _ProcolisDeliveryIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProcolisDeliveryIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _ProcolisDeliveryIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String token,  bool active,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProcolisDeliveryIntegration() when $default != null:
return $default(_that.key,_that.token,_that.active,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String token,  bool active,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _ProcolisDeliveryIntegration():
return $default(_that.key,_that.token,_that.active,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String token,  bool active,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _ProcolisDeliveryIntegration() when $default != null:
return $default(_that.key,_that.token,_that.active,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProcolisDeliveryIntegration extends ProcolisDeliveryIntegration {
  const _ProcolisDeliveryIntegration({required this.key, required this.token, this.active = true,  Map<String, dynamic> metadata = const {}}): _metadata = metadata,super._();
  factory _ProcolisDeliveryIntegration.fromJson(Map<String, dynamic> json) => _$ProcolisDeliveryIntegrationFromJson(json);

@override final  String key;
@override final  String token;
@override@JsonKey() final  bool active;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of ProcolisDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProcolisDeliveryIntegrationCopyWith<_ProcolisDeliveryIntegration> get copyWith => __$ProcolisDeliveryIntegrationCopyWithImpl<_ProcolisDeliveryIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProcolisDeliveryIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProcolisDeliveryIntegration&&(identical(other.key, key) || other.key == key)&&(identical(other.token, token) || other.token == token)&&(identical(other.active, active) || other.active == active)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,key,token,active,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'ProcolisDeliveryIntegration(key: $key, token: $token, active: $active, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$ProcolisDeliveryIntegrationCopyWith<$Res> implements $ProcolisDeliveryIntegrationCopyWith<$Res> {
  factory _$ProcolisDeliveryIntegrationCopyWith(_ProcolisDeliveryIntegration value, $Res Function(_ProcolisDeliveryIntegration) _then) = __$ProcolisDeliveryIntegrationCopyWithImpl;
@override @useResult
$Res call({
 String key, String token, bool active, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$ProcolisDeliveryIntegrationCopyWithImpl<$Res>
    implements _$ProcolisDeliveryIntegrationCopyWith<$Res> {
  __$ProcolisDeliveryIntegrationCopyWithImpl(this._self, this._then);

  final _ProcolisDeliveryIntegration _self;
  final $Res Function(_ProcolisDeliveryIntegration) _then;

/// Create a copy of ProcolisDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? token = null,Object? active = null,Object? metadata = null,}) {
  return _then(_ProcolisDeliveryIntegration(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$NoestDeliveryIntegration {

 String get guid; String get token; bool get active; Map<String, dynamic> get metadata;
/// Create a copy of NoestDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoestDeliveryIntegrationCopyWith<NoestDeliveryIntegration> get copyWith => _$NoestDeliveryIntegrationCopyWithImpl<NoestDeliveryIntegration>(this as NoestDeliveryIntegration, _$identity);

  /// Serializes this NoestDeliveryIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NoestDeliveryIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoestDeliveryIntegration&&(identical(other.guid, _this.guid) || other.guid == _this.guid)&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.active, _this.active) || other.active == _this.active)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NoestDeliveryIntegration;
  return Object.hash(runtimeType,_this.guid,_this.token,_this.active,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as NoestDeliveryIntegration;
  return 'NoestDeliveryIntegration(guid: ${_this.guid}, token: ${_this.token}, active: ${_this.active}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $NoestDeliveryIntegrationCopyWith<$Res>  {
  factory $NoestDeliveryIntegrationCopyWith(NoestDeliveryIntegration value, $Res Function(NoestDeliveryIntegration) _then) = _$NoestDeliveryIntegrationCopyWithImpl;
@useResult
$Res call({
 String guid, String token, bool active, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$NoestDeliveryIntegrationCopyWithImpl<$Res>
    implements $NoestDeliveryIntegrationCopyWith<$Res> {
  _$NoestDeliveryIntegrationCopyWithImpl(this._self, this._then);

  final NoestDeliveryIntegration _self;
  final $Res Function(NoestDeliveryIntegration) _then;

/// Create a copy of NoestDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? guid = null,Object? token = null,Object? active = null,Object? metadata = null,}) {
  return _then(NoestDeliveryIntegration(
guid: null == guid ? _self.guid : guid // ignore: cast_nullable_to_non_nullable
as String,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [NoestDeliveryIntegration].
extension NoestDeliveryIntegrationPatterns on NoestDeliveryIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoestDeliveryIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoestDeliveryIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoestDeliveryIntegration value)  $default,){
final _that = this;
switch (_that) {
case _NoestDeliveryIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoestDeliveryIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _NoestDeliveryIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String guid,  String token,  bool active,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoestDeliveryIntegration() when $default != null:
return $default(_that.guid,_that.token,_that.active,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String guid,  String token,  bool active,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _NoestDeliveryIntegration():
return $default(_that.guid,_that.token,_that.active,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String guid,  String token,  bool active,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _NoestDeliveryIntegration() when $default != null:
return $default(_that.guid,_that.token,_that.active,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoestDeliveryIntegration extends NoestDeliveryIntegration {
  const _NoestDeliveryIntegration({required this.guid, required this.token, this.active = true,  Map<String, dynamic> metadata = const {}}): _metadata = metadata,super._();
  factory _NoestDeliveryIntegration.fromJson(Map<String, dynamic> json) => _$NoestDeliveryIntegrationFromJson(json);

@override final  String guid;
@override final  String token;
@override@JsonKey() final  bool active;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of NoestDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoestDeliveryIntegrationCopyWith<_NoestDeliveryIntegration> get copyWith => __$NoestDeliveryIntegrationCopyWithImpl<_NoestDeliveryIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoestDeliveryIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoestDeliveryIntegration&&(identical(other.guid, guid) || other.guid == guid)&&(identical(other.token, token) || other.token == token)&&(identical(other.active, active) || other.active == active)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,guid,token,active,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'NoestDeliveryIntegration(guid: $guid, token: $token, active: $active, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$NoestDeliveryIntegrationCopyWith<$Res> implements $NoestDeliveryIntegrationCopyWith<$Res> {
  factory _$NoestDeliveryIntegrationCopyWith(_NoestDeliveryIntegration value, $Res Function(_NoestDeliveryIntegration) _then) = __$NoestDeliveryIntegrationCopyWithImpl;
@override @useResult
$Res call({
 String guid, String token, bool active, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$NoestDeliveryIntegrationCopyWithImpl<$Res>
    implements _$NoestDeliveryIntegrationCopyWith<$Res> {
  __$NoestDeliveryIntegrationCopyWithImpl(this._self, this._then);

  final _NoestDeliveryIntegration _self;
  final $Res Function(_NoestDeliveryIntegration) _then;

/// Create a copy of NoestDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? guid = null,Object? token = null,Object? active = null,Object? metadata = null,}) {
  return _then(_NoestDeliveryIntegration(
guid: null == guid ? _self.guid : guid // ignore: cast_nullable_to_non_nullable
as String,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$OrderdzDeliveryIntegration {

 String? get url; String get token; bool get active; bool get autoSend; Map<String, dynamic> get metadata;
/// Create a copy of OrderdzDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderdzDeliveryIntegrationCopyWith<OrderdzDeliveryIntegration> get copyWith => _$OrderdzDeliveryIntegrationCopyWithImpl<OrderdzDeliveryIntegration>(this as OrderdzDeliveryIntegration, _$identity);

  /// Serializes this OrderdzDeliveryIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrderdzDeliveryIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderdzDeliveryIntegration&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.autoSend, _this.autoSend) || other.autoSend == _this.autoSend)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrderdzDeliveryIntegration;
  return Object.hash(runtimeType,_this.url,_this.token,_this.active,_this.autoSend,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as OrderdzDeliveryIntegration;
  return 'OrderdzDeliveryIntegration(url: ${_this.url}, token: ${_this.token}, active: ${_this.active}, autoSend: ${_this.autoSend}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $OrderdzDeliveryIntegrationCopyWith<$Res>  {
  factory $OrderdzDeliveryIntegrationCopyWith(OrderdzDeliveryIntegration value, $Res Function(OrderdzDeliveryIntegration) _then) = _$OrderdzDeliveryIntegrationCopyWithImpl;
@useResult
$Res call({
 String? url, String token, bool active, bool autoSend, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$OrderdzDeliveryIntegrationCopyWithImpl<$Res>
    implements $OrderdzDeliveryIntegrationCopyWith<$Res> {
  _$OrderdzDeliveryIntegrationCopyWithImpl(this._self, this._then);

  final OrderdzDeliveryIntegration _self;
  final $Res Function(OrderdzDeliveryIntegration) _then;

/// Create a copy of OrderdzDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = freezed,Object? token = null,Object? active = null,Object? autoSend = null,Object? metadata = null,}) {
  return _then(OrderdzDeliveryIntegration(
url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,autoSend: null == autoSend ? _self.autoSend : autoSend // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderdzDeliveryIntegration].
extension OrderdzDeliveryIntegrationPatterns on OrderdzDeliveryIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderdzDeliveryIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderdzDeliveryIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderdzDeliveryIntegration value)  $default,){
final _that = this;
switch (_that) {
case _OrderdzDeliveryIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderdzDeliveryIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _OrderdzDeliveryIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? url,  String token,  bool active,  bool autoSend,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderdzDeliveryIntegration() when $default != null:
return $default(_that.url,_that.token,_that.active,_that.autoSend,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? url,  String token,  bool active,  bool autoSend,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _OrderdzDeliveryIntegration():
return $default(_that.url,_that.token,_that.active,_that.autoSend,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? url,  String token,  bool active,  bool autoSend,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _OrderdzDeliveryIntegration() when $default != null:
return $default(_that.url,_that.token,_that.active,_that.autoSend,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderdzDeliveryIntegration extends OrderdzDeliveryIntegration {
  const _OrderdzDeliveryIntegration({this.url, required this.token, this.active = true, this.autoSend = false,  Map<String, dynamic> metadata = const {}}): _metadata = metadata,super._();
  factory _OrderdzDeliveryIntegration.fromJson(Map<String, dynamic> json) => _$OrderdzDeliveryIntegrationFromJson(json);

@override final  String? url;
@override final  String token;
@override@JsonKey() final  bool active;
@override@JsonKey() final  bool autoSend;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of OrderdzDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderdzDeliveryIntegrationCopyWith<_OrderdzDeliveryIntegration> get copyWith => __$OrderdzDeliveryIntegrationCopyWithImpl<_OrderdzDeliveryIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderdzDeliveryIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderdzDeliveryIntegration&&(identical(other.url, url) || other.url == url)&&(identical(other.token, token) || other.token == token)&&(identical(other.active, active) || other.active == active)&&(identical(other.autoSend, autoSend) || other.autoSend == autoSend)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,url,token,active,autoSend,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'OrderdzDeliveryIntegration(url: $url, token: $token, active: $active, autoSend: $autoSend, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$OrderdzDeliveryIntegrationCopyWith<$Res> implements $OrderdzDeliveryIntegrationCopyWith<$Res> {
  factory _$OrderdzDeliveryIntegrationCopyWith(_OrderdzDeliveryIntegration value, $Res Function(_OrderdzDeliveryIntegration) _then) = __$OrderdzDeliveryIntegrationCopyWithImpl;
@override @useResult
$Res call({
 String? url, String token, bool active, bool autoSend, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$OrderdzDeliveryIntegrationCopyWithImpl<$Res>
    implements _$OrderdzDeliveryIntegrationCopyWith<$Res> {
  __$OrderdzDeliveryIntegrationCopyWithImpl(this._self, this._then);

  final _OrderdzDeliveryIntegration _self;
  final $Res Function(_OrderdzDeliveryIntegration) _then;

/// Create a copy of OrderdzDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = freezed,Object? token = null,Object? active = null,Object? autoSend = null,Object? metadata = null,}) {
  return _then(_OrderdzDeliveryIntegration(
url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,autoSend: null == autoSend ? _self.autoSend : autoSend // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$ZimouExpressDeliveryIntegration {

 String get id; String get apiKey; bool get active; bool get silentMode; bool get autoSend; Map<String, dynamic> get metadata;
/// Create a copy of ZimouExpressDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ZimouExpressDeliveryIntegrationCopyWith<ZimouExpressDeliveryIntegration> get copyWith => _$ZimouExpressDeliveryIntegrationCopyWithImpl<ZimouExpressDeliveryIntegration>(this as ZimouExpressDeliveryIntegration, _$identity);

  /// Serializes this ZimouExpressDeliveryIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ZimouExpressDeliveryIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ZimouExpressDeliveryIntegration&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.apiKey, _this.apiKey) || other.apiKey == _this.apiKey)&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.silentMode, _this.silentMode) || other.silentMode == _this.silentMode)&&(identical(other.autoSend, _this.autoSend) || other.autoSend == _this.autoSend)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ZimouExpressDeliveryIntegration;
  return Object.hash(runtimeType,_this.id,_this.apiKey,_this.active,_this.silentMode,_this.autoSend,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as ZimouExpressDeliveryIntegration;
  return 'ZimouExpressDeliveryIntegration(id: ${_this.id}, apiKey: ${_this.apiKey}, active: ${_this.active}, silentMode: ${_this.silentMode}, autoSend: ${_this.autoSend}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $ZimouExpressDeliveryIntegrationCopyWith<$Res>  {
  factory $ZimouExpressDeliveryIntegrationCopyWith(ZimouExpressDeliveryIntegration value, $Res Function(ZimouExpressDeliveryIntegration) _then) = _$ZimouExpressDeliveryIntegrationCopyWithImpl;
@useResult
$Res call({
 String id, String apiKey, bool active, bool silentMode, bool autoSend, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$ZimouExpressDeliveryIntegrationCopyWithImpl<$Res>
    implements $ZimouExpressDeliveryIntegrationCopyWith<$Res> {
  _$ZimouExpressDeliveryIntegrationCopyWithImpl(this._self, this._then);

  final ZimouExpressDeliveryIntegration _self;
  final $Res Function(ZimouExpressDeliveryIntegration) _then;

/// Create a copy of ZimouExpressDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? apiKey = null,Object? active = null,Object? silentMode = null,Object? autoSend = null,Object? metadata = null,}) {
  return _then(ZimouExpressDeliveryIntegration(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,apiKey: null == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,silentMode: null == silentMode ? _self.silentMode : silentMode // ignore: cast_nullable_to_non_nullable
as bool,autoSend: null == autoSend ? _self.autoSend : autoSend // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [ZimouExpressDeliveryIntegration].
extension ZimouExpressDeliveryIntegrationPatterns on ZimouExpressDeliveryIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ZimouExpressDeliveryIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ZimouExpressDeliveryIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ZimouExpressDeliveryIntegration value)  $default,){
final _that = this;
switch (_that) {
case _ZimouExpressDeliveryIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ZimouExpressDeliveryIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _ZimouExpressDeliveryIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String apiKey,  bool active,  bool silentMode,  bool autoSend,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ZimouExpressDeliveryIntegration() when $default != null:
return $default(_that.id,_that.apiKey,_that.active,_that.silentMode,_that.autoSend,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String apiKey,  bool active,  bool silentMode,  bool autoSend,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _ZimouExpressDeliveryIntegration():
return $default(_that.id,_that.apiKey,_that.active,_that.silentMode,_that.autoSend,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String apiKey,  bool active,  bool silentMode,  bool autoSend,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _ZimouExpressDeliveryIntegration() when $default != null:
return $default(_that.id,_that.apiKey,_that.active,_that.silentMode,_that.autoSend,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ZimouExpressDeliveryIntegration extends ZimouExpressDeliveryIntegration {
  const _ZimouExpressDeliveryIntegration({required this.id, required this.apiKey, this.active = true, this.silentMode = false, this.autoSend = false,  Map<String, dynamic> metadata = const {}}): _metadata = metadata,super._();
  factory _ZimouExpressDeliveryIntegration.fromJson(Map<String, dynamic> json) => _$ZimouExpressDeliveryIntegrationFromJson(json);

@override final  String id;
@override final  String apiKey;
@override@JsonKey() final  bool active;
@override@JsonKey() final  bool silentMode;
@override@JsonKey() final  bool autoSend;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of ZimouExpressDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ZimouExpressDeliveryIntegrationCopyWith<_ZimouExpressDeliveryIntegration> get copyWith => __$ZimouExpressDeliveryIntegrationCopyWithImpl<_ZimouExpressDeliveryIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ZimouExpressDeliveryIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ZimouExpressDeliveryIntegration&&(identical(other.id, id) || other.id == id)&&(identical(other.apiKey, apiKey) || other.apiKey == apiKey)&&(identical(other.active, active) || other.active == active)&&(identical(other.silentMode, silentMode) || other.silentMode == silentMode)&&(identical(other.autoSend, autoSend) || other.autoSend == autoSend)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,apiKey,active,silentMode,autoSend,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'ZimouExpressDeliveryIntegration(id: $id, apiKey: $apiKey, active: $active, silentMode: $silentMode, autoSend: $autoSend, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$ZimouExpressDeliveryIntegrationCopyWith<$Res> implements $ZimouExpressDeliveryIntegrationCopyWith<$Res> {
  factory _$ZimouExpressDeliveryIntegrationCopyWith(_ZimouExpressDeliveryIntegration value, $Res Function(_ZimouExpressDeliveryIntegration) _then) = __$ZimouExpressDeliveryIntegrationCopyWithImpl;
@override @useResult
$Res call({
 String id, String apiKey, bool active, bool silentMode, bool autoSend, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$ZimouExpressDeliveryIntegrationCopyWithImpl<$Res>
    implements _$ZimouExpressDeliveryIntegrationCopyWith<$Res> {
  __$ZimouExpressDeliveryIntegrationCopyWithImpl(this._self, this._then);

  final _ZimouExpressDeliveryIntegration _self;
  final $Res Function(_ZimouExpressDeliveryIntegration) _then;

/// Create a copy of ZimouExpressDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? apiKey = null,Object? active = null,Object? silentMode = null,Object? autoSend = null,Object? metadata = null,}) {
  return _then(_ZimouExpressDeliveryIntegration(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,apiKey: null == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,silentMode: null == silentMode ? _self.silentMode : silentMode // ignore: cast_nullable_to_non_nullable
as bool,autoSend: null == autoSend ? _self.autoSend : autoSend // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$ZrexpressDeliveryIntegration {

 String get id;/// API key for ZR Express (x-api-key header)
 String get apiKey;/// Tenant UUID for ZR Express (x-tenant header)
 String get tenantId;/// Webhook signing secret for Svix webhook verification (optional)
 String? get webhookSecret; bool get active; bool get silentMode; bool get autoSend; Map<String, dynamic> get metadata;
/// Create a copy of ZrexpressDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ZrexpressDeliveryIntegrationCopyWith<ZrexpressDeliveryIntegration> get copyWith => _$ZrexpressDeliveryIntegrationCopyWithImpl<ZrexpressDeliveryIntegration>(this as ZrexpressDeliveryIntegration, _$identity);

  /// Serializes this ZrexpressDeliveryIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ZrexpressDeliveryIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ZrexpressDeliveryIntegration&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.apiKey, _this.apiKey) || other.apiKey == _this.apiKey)&&(identical(other.tenantId, _this.tenantId) || other.tenantId == _this.tenantId)&&(identical(other.webhookSecret, _this.webhookSecret) || other.webhookSecret == _this.webhookSecret)&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.silentMode, _this.silentMode) || other.silentMode == _this.silentMode)&&(identical(other.autoSend, _this.autoSend) || other.autoSend == _this.autoSend)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ZrexpressDeliveryIntegration;
  return Object.hash(runtimeType,_this.id,_this.apiKey,_this.tenantId,_this.webhookSecret,_this.active,_this.silentMode,_this.autoSend,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as ZrexpressDeliveryIntegration;
  return 'ZrexpressDeliveryIntegration(id: ${_this.id}, apiKey: ${_this.apiKey}, tenantId: ${_this.tenantId}, webhookSecret: ${_this.webhookSecret}, active: ${_this.active}, silentMode: ${_this.silentMode}, autoSend: ${_this.autoSend}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $ZrexpressDeliveryIntegrationCopyWith<$Res>  {
  factory $ZrexpressDeliveryIntegrationCopyWith(ZrexpressDeliveryIntegration value, $Res Function(ZrexpressDeliveryIntegration) _then) = _$ZrexpressDeliveryIntegrationCopyWithImpl;
@useResult
$Res call({
 String id, String apiKey, String tenantId, String? webhookSecret, bool active, bool silentMode, bool autoSend, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$ZrexpressDeliveryIntegrationCopyWithImpl<$Res>
    implements $ZrexpressDeliveryIntegrationCopyWith<$Res> {
  _$ZrexpressDeliveryIntegrationCopyWithImpl(this._self, this._then);

  final ZrexpressDeliveryIntegration _self;
  final $Res Function(ZrexpressDeliveryIntegration) _then;

/// Create a copy of ZrexpressDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? apiKey = null,Object? tenantId = null,Object? webhookSecret = freezed,Object? active = null,Object? silentMode = null,Object? autoSend = null,Object? metadata = null,}) {
  return _then(ZrexpressDeliveryIntegration(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,apiKey: null == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String,webhookSecret: freezed == webhookSecret ? _self.webhookSecret : webhookSecret // ignore: cast_nullable_to_non_nullable
as String?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,silentMode: null == silentMode ? _self.silentMode : silentMode // ignore: cast_nullable_to_non_nullable
as bool,autoSend: null == autoSend ? _self.autoSend : autoSend // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [ZrexpressDeliveryIntegration].
extension ZrexpressDeliveryIntegrationPatterns on ZrexpressDeliveryIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ZrexpressDeliveryIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ZrexpressDeliveryIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ZrexpressDeliveryIntegration value)  $default,){
final _that = this;
switch (_that) {
case _ZrexpressDeliveryIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ZrexpressDeliveryIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _ZrexpressDeliveryIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String apiKey,  String tenantId,  String? webhookSecret,  bool active,  bool silentMode,  bool autoSend,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ZrexpressDeliveryIntegration() when $default != null:
return $default(_that.id,_that.apiKey,_that.tenantId,_that.webhookSecret,_that.active,_that.silentMode,_that.autoSend,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String apiKey,  String tenantId,  String? webhookSecret,  bool active,  bool silentMode,  bool autoSend,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _ZrexpressDeliveryIntegration():
return $default(_that.id,_that.apiKey,_that.tenantId,_that.webhookSecret,_that.active,_that.silentMode,_that.autoSend,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String apiKey,  String tenantId,  String? webhookSecret,  bool active,  bool silentMode,  bool autoSend,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _ZrexpressDeliveryIntegration() when $default != null:
return $default(_that.id,_that.apiKey,_that.tenantId,_that.webhookSecret,_that.active,_that.silentMode,_that.autoSend,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ZrexpressDeliveryIntegration extends ZrexpressDeliveryIntegration {
  const _ZrexpressDeliveryIntegration({required this.id, required this.apiKey, required this.tenantId, this.webhookSecret, this.active = true, this.silentMode = false, this.autoSend = false,  Map<String, dynamic> metadata = const {}}): _metadata = metadata,super._();
  factory _ZrexpressDeliveryIntegration.fromJson(Map<String, dynamic> json) => _$ZrexpressDeliveryIntegrationFromJson(json);

@override final  String id;
/// API key for ZR Express (x-api-key header)
@override final  String apiKey;
/// Tenant UUID for ZR Express (x-tenant header)
@override final  String tenantId;
/// Webhook signing secret for Svix webhook verification (optional)
@override final  String? webhookSecret;
@override@JsonKey() final  bool active;
@override@JsonKey() final  bool silentMode;
@override@JsonKey() final  bool autoSend;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of ZrexpressDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ZrexpressDeliveryIntegrationCopyWith<_ZrexpressDeliveryIntegration> get copyWith => __$ZrexpressDeliveryIntegrationCopyWithImpl<_ZrexpressDeliveryIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ZrexpressDeliveryIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ZrexpressDeliveryIntegration&&(identical(other.id, id) || other.id == id)&&(identical(other.apiKey, apiKey) || other.apiKey == apiKey)&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.webhookSecret, webhookSecret) || other.webhookSecret == webhookSecret)&&(identical(other.active, active) || other.active == active)&&(identical(other.silentMode, silentMode) || other.silentMode == silentMode)&&(identical(other.autoSend, autoSend) || other.autoSend == autoSend)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,apiKey,tenantId,webhookSecret,active,silentMode,autoSend,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'ZrexpressDeliveryIntegration(id: $id, apiKey: $apiKey, tenantId: $tenantId, webhookSecret: $webhookSecret, active: $active, silentMode: $silentMode, autoSend: $autoSend, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$ZrexpressDeliveryIntegrationCopyWith<$Res> implements $ZrexpressDeliveryIntegrationCopyWith<$Res> {
  factory _$ZrexpressDeliveryIntegrationCopyWith(_ZrexpressDeliveryIntegration value, $Res Function(_ZrexpressDeliveryIntegration) _then) = __$ZrexpressDeliveryIntegrationCopyWithImpl;
@override @useResult
$Res call({
 String id, String apiKey, String tenantId, String? webhookSecret, bool active, bool silentMode, bool autoSend, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$ZrexpressDeliveryIntegrationCopyWithImpl<$Res>
    implements _$ZrexpressDeliveryIntegrationCopyWith<$Res> {
  __$ZrexpressDeliveryIntegrationCopyWithImpl(this._self, this._then);

  final _ZrexpressDeliveryIntegration _self;
  final $Res Function(_ZrexpressDeliveryIntegration) _then;

/// Create a copy of ZrexpressDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? apiKey = null,Object? tenantId = null,Object? webhookSecret = freezed,Object? active = null,Object? silentMode = null,Object? autoSend = null,Object? metadata = null,}) {
  return _then(_ZrexpressDeliveryIntegration(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,apiKey: null == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String,webhookSecret: freezed == webhookSecret ? _self.webhookSecret : webhookSecret // ignore: cast_nullable_to_non_nullable
as String?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,silentMode: null == silentMode ? _self.silentMode : silentMode // ignore: cast_nullable_to_non_nullable
as bool,autoSend: null == autoSend ? _self.autoSend : autoSend // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$MdmExpressDeliveryIntegration {

 String get id;/// MDM `x-api-key` when not using JWT.
 String? get apiKey;/// Optional JWT (`Authorization: Bearer`); takes precedence over [apiKey].
 String? get bearerToken;/// MDM store tracking id (e.g. `STR-…`) — `CreateOrderRequest.storeId`.
 String get mdmStoreId;/// MDM seller id (e.g. `SLR-…`) — service fees: `GET /api/sellers/{id}/service-fees`.
 String? get mdmSellerId; String? get webhookSecret; bool get active; bool get silentMode; bool get autoSend; Map<String, dynamic> get metadata;
/// Create a copy of MdmExpressDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MdmExpressDeliveryIntegrationCopyWith<MdmExpressDeliveryIntegration> get copyWith => _$MdmExpressDeliveryIntegrationCopyWithImpl<MdmExpressDeliveryIntegration>(this as MdmExpressDeliveryIntegration, _$identity);

  /// Serializes this MdmExpressDeliveryIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MdmExpressDeliveryIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MdmExpressDeliveryIntegration&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.apiKey, _this.apiKey) || other.apiKey == _this.apiKey)&&(identical(other.bearerToken, _this.bearerToken) || other.bearerToken == _this.bearerToken)&&(identical(other.mdmStoreId, _this.mdmStoreId) || other.mdmStoreId == _this.mdmStoreId)&&(identical(other.mdmSellerId, _this.mdmSellerId) || other.mdmSellerId == _this.mdmSellerId)&&(identical(other.webhookSecret, _this.webhookSecret) || other.webhookSecret == _this.webhookSecret)&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.silentMode, _this.silentMode) || other.silentMode == _this.silentMode)&&(identical(other.autoSend, _this.autoSend) || other.autoSend == _this.autoSend)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MdmExpressDeliveryIntegration;
  return Object.hash(runtimeType,_this.id,_this.apiKey,_this.bearerToken,_this.mdmStoreId,_this.mdmSellerId,_this.webhookSecret,_this.active,_this.silentMode,_this.autoSend,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as MdmExpressDeliveryIntegration;
  return 'MdmExpressDeliveryIntegration(id: ${_this.id}, apiKey: ${_this.apiKey}, bearerToken: ${_this.bearerToken}, mdmStoreId: ${_this.mdmStoreId}, mdmSellerId: ${_this.mdmSellerId}, webhookSecret: ${_this.webhookSecret}, active: ${_this.active}, silentMode: ${_this.silentMode}, autoSend: ${_this.autoSend}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $MdmExpressDeliveryIntegrationCopyWith<$Res>  {
  factory $MdmExpressDeliveryIntegrationCopyWith(MdmExpressDeliveryIntegration value, $Res Function(MdmExpressDeliveryIntegration) _then) = _$MdmExpressDeliveryIntegrationCopyWithImpl;
@useResult
$Res call({
 String id, String? apiKey, String? bearerToken, String mdmStoreId, String? mdmSellerId, String? webhookSecret, bool active, bool silentMode, bool autoSend, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$MdmExpressDeliveryIntegrationCopyWithImpl<$Res>
    implements $MdmExpressDeliveryIntegrationCopyWith<$Res> {
  _$MdmExpressDeliveryIntegrationCopyWithImpl(this._self, this._then);

  final MdmExpressDeliveryIntegration _self;
  final $Res Function(MdmExpressDeliveryIntegration) _then;

/// Create a copy of MdmExpressDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? apiKey = freezed,Object? bearerToken = freezed,Object? mdmStoreId = null,Object? mdmSellerId = freezed,Object? webhookSecret = freezed,Object? active = null,Object? silentMode = null,Object? autoSend = null,Object? metadata = null,}) {
  return _then(MdmExpressDeliveryIntegration(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,apiKey: freezed == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String?,bearerToken: freezed == bearerToken ? _self.bearerToken : bearerToken // ignore: cast_nullable_to_non_nullable
as String?,mdmStoreId: null == mdmStoreId ? _self.mdmStoreId : mdmStoreId // ignore: cast_nullable_to_non_nullable
as String,mdmSellerId: freezed == mdmSellerId ? _self.mdmSellerId : mdmSellerId // ignore: cast_nullable_to_non_nullable
as String?,webhookSecret: freezed == webhookSecret ? _self.webhookSecret : webhookSecret // ignore: cast_nullable_to_non_nullable
as String?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,silentMode: null == silentMode ? _self.silentMode : silentMode // ignore: cast_nullable_to_non_nullable
as bool,autoSend: null == autoSend ? _self.autoSend : autoSend // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [MdmExpressDeliveryIntegration].
extension MdmExpressDeliveryIntegrationPatterns on MdmExpressDeliveryIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MdmExpressDeliveryIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MdmExpressDeliveryIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MdmExpressDeliveryIntegration value)  $default,){
final _that = this;
switch (_that) {
case _MdmExpressDeliveryIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MdmExpressDeliveryIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _MdmExpressDeliveryIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? apiKey,  String? bearerToken,  String mdmStoreId,  String? mdmSellerId,  String? webhookSecret,  bool active,  bool silentMode,  bool autoSend,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MdmExpressDeliveryIntegration() when $default != null:
return $default(_that.id,_that.apiKey,_that.bearerToken,_that.mdmStoreId,_that.mdmSellerId,_that.webhookSecret,_that.active,_that.silentMode,_that.autoSend,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? apiKey,  String? bearerToken,  String mdmStoreId,  String? mdmSellerId,  String? webhookSecret,  bool active,  bool silentMode,  bool autoSend,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _MdmExpressDeliveryIntegration():
return $default(_that.id,_that.apiKey,_that.bearerToken,_that.mdmStoreId,_that.mdmSellerId,_that.webhookSecret,_that.active,_that.silentMode,_that.autoSend,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? apiKey,  String? bearerToken,  String mdmStoreId,  String? mdmSellerId,  String? webhookSecret,  bool active,  bool silentMode,  bool autoSend,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _MdmExpressDeliveryIntegration() when $default != null:
return $default(_that.id,_that.apiKey,_that.bearerToken,_that.mdmStoreId,_that.mdmSellerId,_that.webhookSecret,_that.active,_that.silentMode,_that.autoSend,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MdmExpressDeliveryIntegration extends MdmExpressDeliveryIntegration {
  const _MdmExpressDeliveryIntegration({required this.id, this.apiKey, this.bearerToken, required this.mdmStoreId, this.mdmSellerId, this.webhookSecret, this.active = true, this.silentMode = false, this.autoSend = false,  Map<String, dynamic> metadata = const {}}): _metadata = metadata,super._();
  factory _MdmExpressDeliveryIntegration.fromJson(Map<String, dynamic> json) => _$MdmExpressDeliveryIntegrationFromJson(json);

@override final  String id;
/// MDM `x-api-key` when not using JWT.
@override final  String? apiKey;
/// Optional JWT (`Authorization: Bearer`); takes precedence over [apiKey].
@override final  String? bearerToken;
/// MDM store tracking id (e.g. `STR-…`) — `CreateOrderRequest.storeId`.
@override final  String mdmStoreId;
/// MDM seller id (e.g. `SLR-…`) — service fees: `GET /api/sellers/{id}/service-fees`.
@override final  String? mdmSellerId;
@override final  String? webhookSecret;
@override@JsonKey() final  bool active;
@override@JsonKey() final  bool silentMode;
@override@JsonKey() final  bool autoSend;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of MdmExpressDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MdmExpressDeliveryIntegrationCopyWith<_MdmExpressDeliveryIntegration> get copyWith => __$MdmExpressDeliveryIntegrationCopyWithImpl<_MdmExpressDeliveryIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MdmExpressDeliveryIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MdmExpressDeliveryIntegration&&(identical(other.id, id) || other.id == id)&&(identical(other.apiKey, apiKey) || other.apiKey == apiKey)&&(identical(other.bearerToken, bearerToken) || other.bearerToken == bearerToken)&&(identical(other.mdmStoreId, mdmStoreId) || other.mdmStoreId == mdmStoreId)&&(identical(other.mdmSellerId, mdmSellerId) || other.mdmSellerId == mdmSellerId)&&(identical(other.webhookSecret, webhookSecret) || other.webhookSecret == webhookSecret)&&(identical(other.active, active) || other.active == active)&&(identical(other.silentMode, silentMode) || other.silentMode == silentMode)&&(identical(other.autoSend, autoSend) || other.autoSend == autoSend)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,apiKey,bearerToken,mdmStoreId,mdmSellerId,webhookSecret,active,silentMode,autoSend,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'MdmExpressDeliveryIntegration(id: $id, apiKey: $apiKey, bearerToken: $bearerToken, mdmStoreId: $mdmStoreId, mdmSellerId: $mdmSellerId, webhookSecret: $webhookSecret, active: $active, silentMode: $silentMode, autoSend: $autoSend, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$MdmExpressDeliveryIntegrationCopyWith<$Res> implements $MdmExpressDeliveryIntegrationCopyWith<$Res> {
  factory _$MdmExpressDeliveryIntegrationCopyWith(_MdmExpressDeliveryIntegration value, $Res Function(_MdmExpressDeliveryIntegration) _then) = __$MdmExpressDeliveryIntegrationCopyWithImpl;
@override @useResult
$Res call({
 String id, String? apiKey, String? bearerToken, String mdmStoreId, String? mdmSellerId, String? webhookSecret, bool active, bool silentMode, bool autoSend, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$MdmExpressDeliveryIntegrationCopyWithImpl<$Res>
    implements _$MdmExpressDeliveryIntegrationCopyWith<$Res> {
  __$MdmExpressDeliveryIntegrationCopyWithImpl(this._self, this._then);

  final _MdmExpressDeliveryIntegration _self;
  final $Res Function(_MdmExpressDeliveryIntegration) _then;

/// Create a copy of MdmExpressDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? apiKey = freezed,Object? bearerToken = freezed,Object? mdmStoreId = null,Object? mdmSellerId = freezed,Object? webhookSecret = freezed,Object? active = null,Object? silentMode = null,Object? autoSend = null,Object? metadata = null,}) {
  return _then(_MdmExpressDeliveryIntegration(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,apiKey: freezed == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String?,bearerToken: freezed == bearerToken ? _self.bearerToken : bearerToken // ignore: cast_nullable_to_non_nullable
as String?,mdmStoreId: null == mdmStoreId ? _self.mdmStoreId : mdmStoreId // ignore: cast_nullable_to_non_nullable
as String,mdmSellerId: freezed == mdmSellerId ? _self.mdmSellerId : mdmSellerId // ignore: cast_nullable_to_non_nullable
as String?,webhookSecret: freezed == webhookSecret ? _self.webhookSecret : webhookSecret // ignore: cast_nullable_to_non_nullable
as String?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,silentMode: null == silentMode ? _self.silentMode : silentMode // ignore: cast_nullable_to_non_nullable
as bool,autoSend: null == autoSend ? _self.autoSend : autoSend // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$FeeefDeliveryIntegration {

 String get id; bool get active; bool get autoSend;/// Near sender user id returned by provision — required for parcel ops.
 int get nearSenderUserId; String? get nearSenderUsername; String? get nearSenderEmail; FeeefDeliveryNearAccountType? get nearAccountType;/// `0` = address pickup, `1` = center pickup (Near `pickup_location_type`).
 int? get pickupLocationType; String? get pickupAddress; int? get senderCenterId;/// Optional default buralist when auto-resolve fails.
 int? get defaultBuralistId;/// Prefer Feeef-branded PDF labels (default true).
 bool get useFeeefLabel; String? get webhookSecret; Map<String, dynamic> get metadata;
/// Create a copy of FeeefDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeeefDeliveryIntegrationCopyWith<FeeefDeliveryIntegration> get copyWith => _$FeeefDeliveryIntegrationCopyWithImpl<FeeefDeliveryIntegration>(this as FeeefDeliveryIntegration, _$identity);

  /// Serializes this FeeefDeliveryIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FeeefDeliveryIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeeefDeliveryIntegration&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.autoSend, _this.autoSend) || other.autoSend == _this.autoSend)&&(identical(other.nearSenderUserId, _this.nearSenderUserId) || other.nearSenderUserId == _this.nearSenderUserId)&&(identical(other.nearSenderUsername, _this.nearSenderUsername) || other.nearSenderUsername == _this.nearSenderUsername)&&(identical(other.nearSenderEmail, _this.nearSenderEmail) || other.nearSenderEmail == _this.nearSenderEmail)&&(identical(other.nearAccountType, _this.nearAccountType) || other.nearAccountType == _this.nearAccountType)&&(identical(other.pickupLocationType, _this.pickupLocationType) || other.pickupLocationType == _this.pickupLocationType)&&(identical(other.pickupAddress, _this.pickupAddress) || other.pickupAddress == _this.pickupAddress)&&(identical(other.senderCenterId, _this.senderCenterId) || other.senderCenterId == _this.senderCenterId)&&(identical(other.defaultBuralistId, _this.defaultBuralistId) || other.defaultBuralistId == _this.defaultBuralistId)&&(identical(other.useFeeefLabel, _this.useFeeefLabel) || other.useFeeefLabel == _this.useFeeefLabel)&&(identical(other.webhookSecret, _this.webhookSecret) || other.webhookSecret == _this.webhookSecret)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FeeefDeliveryIntegration;
  return Object.hash(runtimeType,_this.id,_this.active,_this.autoSend,_this.nearSenderUserId,_this.nearSenderUsername,_this.nearSenderEmail,_this.nearAccountType,_this.pickupLocationType,_this.pickupAddress,_this.senderCenterId,_this.defaultBuralistId,_this.useFeeefLabel,_this.webhookSecret,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as FeeefDeliveryIntegration;
  return 'FeeefDeliveryIntegration(id: ${_this.id}, active: ${_this.active}, autoSend: ${_this.autoSend}, nearSenderUserId: ${_this.nearSenderUserId}, nearSenderUsername: ${_this.nearSenderUsername}, nearSenderEmail: ${_this.nearSenderEmail}, nearAccountType: ${_this.nearAccountType}, pickupLocationType: ${_this.pickupLocationType}, pickupAddress: ${_this.pickupAddress}, senderCenterId: ${_this.senderCenterId}, defaultBuralistId: ${_this.defaultBuralistId}, useFeeefLabel: ${_this.useFeeefLabel}, webhookSecret: ${_this.webhookSecret}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $FeeefDeliveryIntegrationCopyWith<$Res>  {
  factory $FeeefDeliveryIntegrationCopyWith(FeeefDeliveryIntegration value, $Res Function(FeeefDeliveryIntegration) _then) = _$FeeefDeliveryIntegrationCopyWithImpl;
@useResult
$Res call({
 String id, bool active, bool autoSend, int nearSenderUserId, String? nearSenderUsername, String? nearSenderEmail, FeeefDeliveryNearAccountType? nearAccountType, int? pickupLocationType, String? pickupAddress, int? senderCenterId, int? defaultBuralistId, bool useFeeefLabel, String? webhookSecret, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$FeeefDeliveryIntegrationCopyWithImpl<$Res>
    implements $FeeefDeliveryIntegrationCopyWith<$Res> {
  _$FeeefDeliveryIntegrationCopyWithImpl(this._self, this._then);

  final FeeefDeliveryIntegration _self;
  final $Res Function(FeeefDeliveryIntegration) _then;

/// Create a copy of FeeefDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? active = null,Object? autoSend = null,Object? nearSenderUserId = null,Object? nearSenderUsername = freezed,Object? nearSenderEmail = freezed,Object? nearAccountType = freezed,Object? pickupLocationType = freezed,Object? pickupAddress = freezed,Object? senderCenterId = freezed,Object? defaultBuralistId = freezed,Object? useFeeefLabel = null,Object? webhookSecret = freezed,Object? metadata = null,}) {
  return _then(FeeefDeliveryIntegration(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,autoSend: null == autoSend ? _self.autoSend : autoSend // ignore: cast_nullable_to_non_nullable
as bool,nearSenderUserId: null == nearSenderUserId ? _self.nearSenderUserId : nearSenderUserId // ignore: cast_nullable_to_non_nullable
as int,nearSenderUsername: freezed == nearSenderUsername ? _self.nearSenderUsername : nearSenderUsername // ignore: cast_nullable_to_non_nullable
as String?,nearSenderEmail: freezed == nearSenderEmail ? _self.nearSenderEmail : nearSenderEmail // ignore: cast_nullable_to_non_nullable
as String?,nearAccountType: freezed == nearAccountType ? _self.nearAccountType : nearAccountType // ignore: cast_nullable_to_non_nullable
as FeeefDeliveryNearAccountType?,pickupLocationType: freezed == pickupLocationType ? _self.pickupLocationType : pickupLocationType // ignore: cast_nullable_to_non_nullable
as int?,pickupAddress: freezed == pickupAddress ? _self.pickupAddress : pickupAddress // ignore: cast_nullable_to_non_nullable
as String?,senderCenterId: freezed == senderCenterId ? _self.senderCenterId : senderCenterId // ignore: cast_nullable_to_non_nullable
as int?,defaultBuralistId: freezed == defaultBuralistId ? _self.defaultBuralistId : defaultBuralistId // ignore: cast_nullable_to_non_nullable
as int?,useFeeefLabel: null == useFeeefLabel ? _self.useFeeefLabel : useFeeefLabel // ignore: cast_nullable_to_non_nullable
as bool,webhookSecret: freezed == webhookSecret ? _self.webhookSecret : webhookSecret // ignore: cast_nullable_to_non_nullable
as String?,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [FeeefDeliveryIntegration].
extension FeeefDeliveryIntegrationPatterns on FeeefDeliveryIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeeefDeliveryIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeeefDeliveryIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeeefDeliveryIntegration value)  $default,){
final _that = this;
switch (_that) {
case _FeeefDeliveryIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeeefDeliveryIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _FeeefDeliveryIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  bool active,  bool autoSend,  int nearSenderUserId,  String? nearSenderUsername,  String? nearSenderEmail,  FeeefDeliveryNearAccountType? nearAccountType,  int? pickupLocationType,  String? pickupAddress,  int? senderCenterId,  int? defaultBuralistId,  bool useFeeefLabel,  String? webhookSecret,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeeefDeliveryIntegration() when $default != null:
return $default(_that.id,_that.active,_that.autoSend,_that.nearSenderUserId,_that.nearSenderUsername,_that.nearSenderEmail,_that.nearAccountType,_that.pickupLocationType,_that.pickupAddress,_that.senderCenterId,_that.defaultBuralistId,_that.useFeeefLabel,_that.webhookSecret,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  bool active,  bool autoSend,  int nearSenderUserId,  String? nearSenderUsername,  String? nearSenderEmail,  FeeefDeliveryNearAccountType? nearAccountType,  int? pickupLocationType,  String? pickupAddress,  int? senderCenterId,  int? defaultBuralistId,  bool useFeeefLabel,  String? webhookSecret,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _FeeefDeliveryIntegration():
return $default(_that.id,_that.active,_that.autoSend,_that.nearSenderUserId,_that.nearSenderUsername,_that.nearSenderEmail,_that.nearAccountType,_that.pickupLocationType,_that.pickupAddress,_that.senderCenterId,_that.defaultBuralistId,_that.useFeeefLabel,_that.webhookSecret,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  bool active,  bool autoSend,  int nearSenderUserId,  String? nearSenderUsername,  String? nearSenderEmail,  FeeefDeliveryNearAccountType? nearAccountType,  int? pickupLocationType,  String? pickupAddress,  int? senderCenterId,  int? defaultBuralistId,  bool useFeeefLabel,  String? webhookSecret,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _FeeefDeliveryIntegration() when $default != null:
return $default(_that.id,_that.active,_that.autoSend,_that.nearSenderUserId,_that.nearSenderUsername,_that.nearSenderEmail,_that.nearAccountType,_that.pickupLocationType,_that.pickupAddress,_that.senderCenterId,_that.defaultBuralistId,_that.useFeeefLabel,_that.webhookSecret,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FeeefDeliveryIntegration extends FeeefDeliveryIntegration {
  const _FeeefDeliveryIntegration({required this.id, this.active = true, this.autoSend = false, required this.nearSenderUserId, this.nearSenderUsername, this.nearSenderEmail, this.nearAccountType, this.pickupLocationType, this.pickupAddress, this.senderCenterId, this.defaultBuralistId, this.useFeeefLabel = true, this.webhookSecret,  Map<String, dynamic> metadata = const {}}): _metadata = metadata,super._();
  factory _FeeefDeliveryIntegration.fromJson(Map<String, dynamic> json) => _$FeeefDeliveryIntegrationFromJson(json);

@override final  String id;
@override@JsonKey() final  bool active;
@override@JsonKey() final  bool autoSend;
/// Near sender user id returned by provision — required for parcel ops.
@override final  int nearSenderUserId;
@override final  String? nearSenderUsername;
@override final  String? nearSenderEmail;
@override final  FeeefDeliveryNearAccountType? nearAccountType;
/// `0` = address pickup, `1` = center pickup (Near `pickup_location_type`).
@override final  int? pickupLocationType;
@override final  String? pickupAddress;
@override final  int? senderCenterId;
/// Optional default buralist when auto-resolve fails.
@override final  int? defaultBuralistId;
/// Prefer Feeef-branded PDF labels (default true).
@override@JsonKey() final  bool useFeeefLabel;
@override final  String? webhookSecret;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of FeeefDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeeefDeliveryIntegrationCopyWith<_FeeefDeliveryIntegration> get copyWith => __$FeeefDeliveryIntegrationCopyWithImpl<_FeeefDeliveryIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FeeefDeliveryIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeeefDeliveryIntegration&&(identical(other.id, id) || other.id == id)&&(identical(other.active, active) || other.active == active)&&(identical(other.autoSend, autoSend) || other.autoSend == autoSend)&&(identical(other.nearSenderUserId, nearSenderUserId) || other.nearSenderUserId == nearSenderUserId)&&(identical(other.nearSenderUsername, nearSenderUsername) || other.nearSenderUsername == nearSenderUsername)&&(identical(other.nearSenderEmail, nearSenderEmail) || other.nearSenderEmail == nearSenderEmail)&&(identical(other.nearAccountType, nearAccountType) || other.nearAccountType == nearAccountType)&&(identical(other.pickupLocationType, pickupLocationType) || other.pickupLocationType == pickupLocationType)&&(identical(other.pickupAddress, pickupAddress) || other.pickupAddress == pickupAddress)&&(identical(other.senderCenterId, senderCenterId) || other.senderCenterId == senderCenterId)&&(identical(other.defaultBuralistId, defaultBuralistId) || other.defaultBuralistId == defaultBuralistId)&&(identical(other.useFeeefLabel, useFeeefLabel) || other.useFeeefLabel == useFeeefLabel)&&(identical(other.webhookSecret, webhookSecret) || other.webhookSecret == webhookSecret)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,active,autoSend,nearSenderUserId,nearSenderUsername,nearSenderEmail,nearAccountType,pickupLocationType,pickupAddress,senderCenterId,defaultBuralistId,useFeeefLabel,webhookSecret,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'FeeefDeliveryIntegration(id: $id, active: $active, autoSend: $autoSend, nearSenderUserId: $nearSenderUserId, nearSenderUsername: $nearSenderUsername, nearSenderEmail: $nearSenderEmail, nearAccountType: $nearAccountType, pickupLocationType: $pickupLocationType, pickupAddress: $pickupAddress, senderCenterId: $senderCenterId, defaultBuralistId: $defaultBuralistId, useFeeefLabel: $useFeeefLabel, webhookSecret: $webhookSecret, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$FeeefDeliveryIntegrationCopyWith<$Res> implements $FeeefDeliveryIntegrationCopyWith<$Res> {
  factory _$FeeefDeliveryIntegrationCopyWith(_FeeefDeliveryIntegration value, $Res Function(_FeeefDeliveryIntegration) _then) = __$FeeefDeliveryIntegrationCopyWithImpl;
@override @useResult
$Res call({
 String id, bool active, bool autoSend, int nearSenderUserId, String? nearSenderUsername, String? nearSenderEmail, FeeefDeliveryNearAccountType? nearAccountType, int? pickupLocationType, String? pickupAddress, int? senderCenterId, int? defaultBuralistId, bool useFeeefLabel, String? webhookSecret, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$FeeefDeliveryIntegrationCopyWithImpl<$Res>
    implements _$FeeefDeliveryIntegrationCopyWith<$Res> {
  __$FeeefDeliveryIntegrationCopyWithImpl(this._self, this._then);

  final _FeeefDeliveryIntegration _self;
  final $Res Function(_FeeefDeliveryIntegration) _then;

/// Create a copy of FeeefDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? active = null,Object? autoSend = null,Object? nearSenderUserId = null,Object? nearSenderUsername = freezed,Object? nearSenderEmail = freezed,Object? nearAccountType = freezed,Object? pickupLocationType = freezed,Object? pickupAddress = freezed,Object? senderCenterId = freezed,Object? defaultBuralistId = freezed,Object? useFeeefLabel = null,Object? webhookSecret = freezed,Object? metadata = null,}) {
  return _then(_FeeefDeliveryIntegration(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,autoSend: null == autoSend ? _self.autoSend : autoSend // ignore: cast_nullable_to_non_nullable
as bool,nearSenderUserId: null == nearSenderUserId ? _self.nearSenderUserId : nearSenderUserId // ignore: cast_nullable_to_non_nullable
as int,nearSenderUsername: freezed == nearSenderUsername ? _self.nearSenderUsername : nearSenderUsername // ignore: cast_nullable_to_non_nullable
as String?,nearSenderEmail: freezed == nearSenderEmail ? _self.nearSenderEmail : nearSenderEmail // ignore: cast_nullable_to_non_nullable
as String?,nearAccountType: freezed == nearAccountType ? _self.nearAccountType : nearAccountType // ignore: cast_nullable_to_non_nullable
as FeeefDeliveryNearAccountType?,pickupLocationType: freezed == pickupLocationType ? _self.pickupLocationType : pickupLocationType // ignore: cast_nullable_to_non_nullable
as int?,pickupAddress: freezed == pickupAddress ? _self.pickupAddress : pickupAddress // ignore: cast_nullable_to_non_nullable
as String?,senderCenterId: freezed == senderCenterId ? _self.senderCenterId : senderCenterId // ignore: cast_nullable_to_non_nullable
as int?,defaultBuralistId: freezed == defaultBuralistId ? _self.defaultBuralistId : defaultBuralistId // ignore: cast_nullable_to_non_nullable
as int?,useFeeefLabel: null == useFeeefLabel ? _self.useFeeefLabel : useFeeefLabel // ignore: cast_nullable_to_non_nullable
as bool,webhookSecret: freezed == webhookSecret ? _self.webhookSecret : webhookSecret // ignore: cast_nullable_to_non_nullable
as String?,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$MaystroDeliveryIntegration {

 String get token; String? get baseUrl; String? get webhookSecret; bool get active; bool get autoSend; Map<String, dynamic> get metadata;
/// Create a copy of MaystroDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MaystroDeliveryIntegrationCopyWith<MaystroDeliveryIntegration> get copyWith => _$MaystroDeliveryIntegrationCopyWithImpl<MaystroDeliveryIntegration>(this as MaystroDeliveryIntegration, _$identity);

  /// Serializes this MaystroDeliveryIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MaystroDeliveryIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MaystroDeliveryIntegration&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.baseUrl, _this.baseUrl) || other.baseUrl == _this.baseUrl)&&(identical(other.webhookSecret, _this.webhookSecret) || other.webhookSecret == _this.webhookSecret)&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.autoSend, _this.autoSend) || other.autoSend == _this.autoSend)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MaystroDeliveryIntegration;
  return Object.hash(runtimeType,_this.token,_this.baseUrl,_this.webhookSecret,_this.active,_this.autoSend,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as MaystroDeliveryIntegration;
  return 'MaystroDeliveryIntegration(token: ${_this.token}, baseUrl: ${_this.baseUrl}, webhookSecret: ${_this.webhookSecret}, active: ${_this.active}, autoSend: ${_this.autoSend}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $MaystroDeliveryIntegrationCopyWith<$Res>  {
  factory $MaystroDeliveryIntegrationCopyWith(MaystroDeliveryIntegration value, $Res Function(MaystroDeliveryIntegration) _then) = _$MaystroDeliveryIntegrationCopyWithImpl;
@useResult
$Res call({
 String token, String? baseUrl, String? webhookSecret, bool active, bool autoSend, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$MaystroDeliveryIntegrationCopyWithImpl<$Res>
    implements $MaystroDeliveryIntegrationCopyWith<$Res> {
  _$MaystroDeliveryIntegrationCopyWithImpl(this._self, this._then);

  final MaystroDeliveryIntegration _self;
  final $Res Function(MaystroDeliveryIntegration) _then;

/// Create a copy of MaystroDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? token = null,Object? baseUrl = freezed,Object? webhookSecret = freezed,Object? active = null,Object? autoSend = null,Object? metadata = null,}) {
  return _then(MaystroDeliveryIntegration(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,baseUrl: freezed == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String?,webhookSecret: freezed == webhookSecret ? _self.webhookSecret : webhookSecret // ignore: cast_nullable_to_non_nullable
as String?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,autoSend: null == autoSend ? _self.autoSend : autoSend // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [MaystroDeliveryIntegration].
extension MaystroDeliveryIntegrationPatterns on MaystroDeliveryIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MaystroDeliveryIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MaystroDeliveryIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MaystroDeliveryIntegration value)  $default,){
final _that = this;
switch (_that) {
case _MaystroDeliveryIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MaystroDeliveryIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _MaystroDeliveryIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String token,  String? baseUrl,  String? webhookSecret,  bool active,  bool autoSend,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MaystroDeliveryIntegration() when $default != null:
return $default(_that.token,_that.baseUrl,_that.webhookSecret,_that.active,_that.autoSend,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String token,  String? baseUrl,  String? webhookSecret,  bool active,  bool autoSend,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _MaystroDeliveryIntegration():
return $default(_that.token,_that.baseUrl,_that.webhookSecret,_that.active,_that.autoSend,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String token,  String? baseUrl,  String? webhookSecret,  bool active,  bool autoSend,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _MaystroDeliveryIntegration() when $default != null:
return $default(_that.token,_that.baseUrl,_that.webhookSecret,_that.active,_that.autoSend,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MaystroDeliveryIntegration extends MaystroDeliveryIntegration {
  const _MaystroDeliveryIntegration({required this.token, this.baseUrl, this.webhookSecret, this.active = true, this.autoSend = false,  Map<String, dynamic> metadata = const {}}): _metadata = metadata,super._();
  factory _MaystroDeliveryIntegration.fromJson(Map<String, dynamic> json) => _$MaystroDeliveryIntegrationFromJson(json);

@override final  String token;
@override final  String? baseUrl;
@override final  String? webhookSecret;
@override@JsonKey() final  bool active;
@override@JsonKey() final  bool autoSend;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of MaystroDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MaystroDeliveryIntegrationCopyWith<_MaystroDeliveryIntegration> get copyWith => __$MaystroDeliveryIntegrationCopyWithImpl<_MaystroDeliveryIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MaystroDeliveryIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MaystroDeliveryIntegration&&(identical(other.token, token) || other.token == token)&&(identical(other.baseUrl, baseUrl) || other.baseUrl == baseUrl)&&(identical(other.webhookSecret, webhookSecret) || other.webhookSecret == webhookSecret)&&(identical(other.active, active) || other.active == active)&&(identical(other.autoSend, autoSend) || other.autoSend == autoSend)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,token,baseUrl,webhookSecret,active,autoSend,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'MaystroDeliveryIntegration(token: $token, baseUrl: $baseUrl, webhookSecret: $webhookSecret, active: $active, autoSend: $autoSend, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$MaystroDeliveryIntegrationCopyWith<$Res> implements $MaystroDeliveryIntegrationCopyWith<$Res> {
  factory _$MaystroDeliveryIntegrationCopyWith(_MaystroDeliveryIntegration value, $Res Function(_MaystroDeliveryIntegration) _then) = __$MaystroDeliveryIntegrationCopyWithImpl;
@override @useResult
$Res call({
 String token, String? baseUrl, String? webhookSecret, bool active, bool autoSend, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$MaystroDeliveryIntegrationCopyWithImpl<$Res>
    implements _$MaystroDeliveryIntegrationCopyWith<$Res> {
  __$MaystroDeliveryIntegrationCopyWithImpl(this._self, this._then);

  final _MaystroDeliveryIntegration _self;
  final $Res Function(_MaystroDeliveryIntegration) _then;

/// Create a copy of MaystroDeliveryIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? token = null,Object? baseUrl = freezed,Object? webhookSecret = freezed,Object? active = null,Object? autoSend = null,Object? metadata = null,}) {
  return _then(_MaystroDeliveryIntegration(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,baseUrl: freezed == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String?,webhookSecret: freezed == webhookSecret ? _self.webhookSecret : webhookSecret // ignore: cast_nullable_to_non_nullable
as String?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,autoSend: null == autoSend ? _self.autoSend : autoSend // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$CodpilotIntegration {

/// Business subdomain (`mystore` → mystore.codpilot.net).
 String get subdomain; String get apiId; String get apiToken; bool get active;/// When a status dimension transitions into [PixelStatusRule.equals], auto-sync.
/// Empty list disables auto-sync. Default on connect: pending order status.
 List<PixelStatusRule> get statusRules; Map<String, dynamic> get metadata;
/// Create a copy of CodpilotIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CodpilotIntegrationCopyWith<CodpilotIntegration> get copyWith => _$CodpilotIntegrationCopyWithImpl<CodpilotIntegration>(this as CodpilotIntegration, _$identity);

  /// Serializes this CodpilotIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CodpilotIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CodpilotIntegration&&(identical(other.subdomain, _this.subdomain) || other.subdomain == _this.subdomain)&&(identical(other.apiId, _this.apiId) || other.apiId == _this.apiId)&&(identical(other.apiToken, _this.apiToken) || other.apiToken == _this.apiToken)&&(identical(other.active, _this.active) || other.active == _this.active)&&const DeepCollectionEquality().equals(other.statusRules, _this.statusRules)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CodpilotIntegration;
  return Object.hash(runtimeType,_this.subdomain,_this.apiId,_this.apiToken,_this.active,const DeepCollectionEquality().hash(_this.statusRules),const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as CodpilotIntegration;
  return 'CodpilotIntegration(subdomain: ${_this.subdomain}, apiId: ${_this.apiId}, apiToken: ${_this.apiToken}, active: ${_this.active}, statusRules: ${_this.statusRules}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $CodpilotIntegrationCopyWith<$Res>  {
  factory $CodpilotIntegrationCopyWith(CodpilotIntegration value, $Res Function(CodpilotIntegration) _then) = _$CodpilotIntegrationCopyWithImpl;
@useResult
$Res call({
 String subdomain, String apiId, String apiToken, bool active, List<PixelStatusRule> statusRules, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$CodpilotIntegrationCopyWithImpl<$Res>
    implements $CodpilotIntegrationCopyWith<$Res> {
  _$CodpilotIntegrationCopyWithImpl(this._self, this._then);

  final CodpilotIntegration _self;
  final $Res Function(CodpilotIntegration) _then;

/// Create a copy of CodpilotIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? subdomain = null,Object? apiId = null,Object? apiToken = null,Object? active = null,Object? statusRules = null,Object? metadata = null,}) {
  return _then(CodpilotIntegration(
subdomain: null == subdomain ? _self.subdomain : subdomain // ignore: cast_nullable_to_non_nullable
as String,apiId: null == apiId ? _self.apiId : apiId // ignore: cast_nullable_to_non_nullable
as String,apiToken: null == apiToken ? _self.apiToken : apiToken // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,statusRules: null == statusRules ? _self.statusRules : statusRules // ignore: cast_nullable_to_non_nullable
as List<PixelStatusRule>,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [CodpilotIntegration].
extension CodpilotIntegrationPatterns on CodpilotIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CodpilotIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CodpilotIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CodpilotIntegration value)  $default,){
final _that = this;
switch (_that) {
case _CodpilotIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CodpilotIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _CodpilotIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String subdomain,  String apiId,  String apiToken,  bool active,  List<PixelStatusRule> statusRules,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CodpilotIntegration() when $default != null:
return $default(_that.subdomain,_that.apiId,_that.apiToken,_that.active,_that.statusRules,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String subdomain,  String apiId,  String apiToken,  bool active,  List<PixelStatusRule> statusRules,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _CodpilotIntegration():
return $default(_that.subdomain,_that.apiId,_that.apiToken,_that.active,_that.statusRules,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String subdomain,  String apiId,  String apiToken,  bool active,  List<PixelStatusRule> statusRules,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _CodpilotIntegration() when $default != null:
return $default(_that.subdomain,_that.apiId,_that.apiToken,_that.active,_that.statusRules,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CodpilotIntegration extends CodpilotIntegration {
  const _CodpilotIntegration({required this.subdomain, required this.apiId, required this.apiToken, this.active = true,  List<PixelStatusRule> statusRules = const [],  Map<String, dynamic> metadata = const {}}): _statusRules = statusRules,_metadata = metadata,super._();
  factory _CodpilotIntegration.fromJson(Map<String, dynamic> json) => _$CodpilotIntegrationFromJson(json);

/// Business subdomain (`mystore` → mystore.codpilot.net).
@override final  String subdomain;
@override final  String apiId;
@override final  String apiToken;
@override@JsonKey() final  bool active;
/// When a status dimension transitions into [PixelStatusRule.equals], auto-sync.
/// Empty list disables auto-sync. Default on connect: pending order status.
 final  List<PixelStatusRule> _statusRules;
/// When a status dimension transitions into [PixelStatusRule.equals], auto-sync.
/// Empty list disables auto-sync. Default on connect: pending order status.
@override@JsonKey() List<PixelStatusRule> get statusRules {
  if (_statusRules is EqualUnmodifiableListView) return _statusRules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_statusRules);
}

 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of CodpilotIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CodpilotIntegrationCopyWith<_CodpilotIntegration> get copyWith => __$CodpilotIntegrationCopyWithImpl<_CodpilotIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CodpilotIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CodpilotIntegration&&(identical(other.subdomain, subdomain) || other.subdomain == subdomain)&&(identical(other.apiId, apiId) || other.apiId == apiId)&&(identical(other.apiToken, apiToken) || other.apiToken == apiToken)&&(identical(other.active, active) || other.active == active)&&const DeepCollectionEquality().equals(other.statusRules, _statusRules)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,subdomain,apiId,apiToken,active,const DeepCollectionEquality().hash(_statusRules),const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'CodpilotIntegration(subdomain: $subdomain, apiId: $apiId, apiToken: $apiToken, active: $active, statusRules: $statusRules, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$CodpilotIntegrationCopyWith<$Res> implements $CodpilotIntegrationCopyWith<$Res> {
  factory _$CodpilotIntegrationCopyWith(_CodpilotIntegration value, $Res Function(_CodpilotIntegration) _then) = __$CodpilotIntegrationCopyWithImpl;
@override @useResult
$Res call({
 String subdomain, String apiId, String apiToken, bool active, List<PixelStatusRule> statusRules, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$CodpilotIntegrationCopyWithImpl<$Res>
    implements _$CodpilotIntegrationCopyWith<$Res> {
  __$CodpilotIntegrationCopyWithImpl(this._self, this._then);

  final _CodpilotIntegration _self;
  final $Res Function(_CodpilotIntegration) _then;

/// Create a copy of CodpilotIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? subdomain = null,Object? apiId = null,Object? apiToken = null,Object? active = null,Object? statusRules = null,Object? metadata = null,}) {
  return _then(_CodpilotIntegration(
subdomain: null == subdomain ? _self.subdomain : subdomain // ignore: cast_nullable_to_non_nullable
as String,apiId: null == apiId ? _self.apiId : apiId // ignore: cast_nullable_to_non_nullable
as String,apiToken: null == apiToken ? _self.apiToken : apiToken // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,statusRules: null == statusRules ? _self._statusRules : statusRules // ignore: cast_nullable_to_non_nullable
as List<PixelStatusRule>,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$SecurityOption {

 bool get active;@JsonKey(includeIfNull: false) int? get ttl; SecurityTreatment get treatment;@JsonKey(includeIfNull: false, unknownEnumValue: SecurityMatch.anyProduct) SecurityMatch? get match;/// `hostingNetwork` with [SecurityTreatment.block] only: also hide the
/// store's pages from these visitors.
@JsonKey(includeIfNull: false) bool? get page;
/// Create a copy of SecurityOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SecurityOptionCopyWith<SecurityOption> get copyWith => _$SecurityOptionCopyWithImpl<SecurityOption>(this as SecurityOption, _$identity);

  /// Serializes this SecurityOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SecurityOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityOption&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.ttl, _this.ttl) || other.ttl == _this.ttl)&&(identical(other.treatment, _this.treatment) || other.treatment == _this.treatment)&&(identical(other.match, _this.match) || other.match == _this.match)&&(identical(other.page, _this.page) || other.page == _this.page));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SecurityOption;
  return Object.hash(runtimeType,_this.active,_this.ttl,_this.treatment,_this.match,_this.page);
}

@override
String toString() {
  final _this = this as SecurityOption;
  return 'SecurityOption(active: ${_this.active}, ttl: ${_this.ttl}, treatment: ${_this.treatment}, match: ${_this.match}, page: ${_this.page})';
}


}

/// @nodoc
abstract mixin class $SecurityOptionCopyWith<$Res>  {
  factory $SecurityOptionCopyWith(SecurityOption value, $Res Function(SecurityOption) _then) = _$SecurityOptionCopyWithImpl;
@useResult
$Res call({
 bool active,@JsonKey(includeIfNull: false) int? ttl, SecurityTreatment treatment,@JsonKey(includeIfNull: false, unknownEnumValue: SecurityMatch.anyProduct) SecurityMatch? match,@JsonKey(includeIfNull: false) bool? page
});




}
/// @nodoc
class _$SecurityOptionCopyWithImpl<$Res>
    implements $SecurityOptionCopyWith<$Res> {
  _$SecurityOptionCopyWithImpl(this._self, this._then);

  final SecurityOption _self;
  final $Res Function(SecurityOption) _then;

/// Create a copy of SecurityOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = null,Object? ttl = freezed,Object? treatment = null,Object? match = freezed,Object? page = freezed,}) {
  return _then(SecurityOption(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,ttl: freezed == ttl ? _self.ttl : ttl // ignore: cast_nullable_to_non_nullable
as int?,treatment: null == treatment ? _self.treatment : treatment // ignore: cast_nullable_to_non_nullable
as SecurityTreatment,match: freezed == match ? _self.match : match // ignore: cast_nullable_to_non_nullable
as SecurityMatch?,page: freezed == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [SecurityOption].
extension SecurityOptionPatterns on SecurityOption {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SecurityOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SecurityOption() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SecurityOption value)  $default,){
final _that = this;
switch (_that) {
case _SecurityOption():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SecurityOption value)?  $default,){
final _that = this;
switch (_that) {
case _SecurityOption() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool active, @JsonKey(includeIfNull: false)  int? ttl,  SecurityTreatment treatment, @JsonKey(includeIfNull: false, unknownEnumValue: SecurityMatch.anyProduct)  SecurityMatch? match, @JsonKey(includeIfNull: false)  bool? page)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SecurityOption() when $default != null:
return $default(_that.active,_that.ttl,_that.treatment,_that.match,_that.page);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool active, @JsonKey(includeIfNull: false)  int? ttl,  SecurityTreatment treatment, @JsonKey(includeIfNull: false, unknownEnumValue: SecurityMatch.anyProduct)  SecurityMatch? match, @JsonKey(includeIfNull: false)  bool? page)  $default,) {final _that = this;
switch (_that) {
case _SecurityOption():
return $default(_that.active,_that.ttl,_that.treatment,_that.match,_that.page);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool active, @JsonKey(includeIfNull: false)  int? ttl,  SecurityTreatment treatment, @JsonKey(includeIfNull: false, unknownEnumValue: SecurityMatch.anyProduct)  SecurityMatch? match, @JsonKey(includeIfNull: false)  bool? page)?  $default,) {final _that = this;
switch (_that) {
case _SecurityOption() when $default != null:
return $default(_that.active,_that.ttl,_that.treatment,_that.match,_that.page);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SecurityOption extends SecurityOption {
  const _SecurityOption({this.active = false, @JsonKey(includeIfNull: false) this.ttl, this.treatment = SecurityTreatment.block, @JsonKey(includeIfNull: false, unknownEnumValue: SecurityMatch.anyProduct) this.match, @JsonKey(includeIfNull: false) this.page}): super._();
  factory _SecurityOption.fromJson(Map<String, dynamic> json) => _$SecurityOptionFromJson(json);

@override@JsonKey() final  bool active;
@override@JsonKey(includeIfNull: false) final  int? ttl;
@override@JsonKey() final  SecurityTreatment treatment;
@override@JsonKey(includeIfNull: false, unknownEnumValue: SecurityMatch.anyProduct) final  SecurityMatch? match;
/// `hostingNetwork` with [SecurityTreatment.block] only: also hide the
/// store's pages from these visitors.
@override@JsonKey(includeIfNull: false) final  bool? page;

/// Create a copy of SecurityOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SecurityOptionCopyWith<_SecurityOption> get copyWith => __$SecurityOptionCopyWithImpl<_SecurityOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SecurityOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SecurityOption&&(identical(other.active, active) || other.active == active)&&(identical(other.ttl, ttl) || other.ttl == ttl)&&(identical(other.treatment, treatment) || other.treatment == treatment)&&(identical(other.match, match) || other.match == match)&&(identical(other.page, page) || other.page == page));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,active,ttl,treatment,match,page);
}

@override
String toString() {
    return 'SecurityOption(active: $active, ttl: $ttl, treatment: $treatment, match: $match, page: $page)';
}


}

/// @nodoc
abstract mixin class _$SecurityOptionCopyWith<$Res> implements $SecurityOptionCopyWith<$Res> {
  factory _$SecurityOptionCopyWith(_SecurityOption value, $Res Function(_SecurityOption) _then) = __$SecurityOptionCopyWithImpl;
@override @useResult
$Res call({
 bool active,@JsonKey(includeIfNull: false) int? ttl, SecurityTreatment treatment,@JsonKey(includeIfNull: false, unknownEnumValue: SecurityMatch.anyProduct) SecurityMatch? match,@JsonKey(includeIfNull: false) bool? page
});




}
/// @nodoc
class __$SecurityOptionCopyWithImpl<$Res>
    implements _$SecurityOptionCopyWith<$Res> {
  __$SecurityOptionCopyWithImpl(this._self, this._then);

  final _SecurityOption _self;
  final $Res Function(_SecurityOption) _then;

/// Create a copy of SecurityOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = null,Object? ttl = freezed,Object? treatment = null,Object? match = freezed,Object? page = freezed,}) {
  return _then(_SecurityOption(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,ttl: freezed == ttl ? _self.ttl : ttl // ignore: cast_nullable_to_non_nullable
as int?,treatment: null == treatment ? _self.treatment : treatment // ignore: cast_nullable_to_non_nullable
as SecurityTreatment,match: freezed == match ? _self.match : match // ignore: cast_nullable_to_non_nullable
as SecurityMatch?,page: freezed == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$SecurityMinTimeOption {

 bool get active; int get duration; SecurityTreatment get treatment;
/// Create a copy of SecurityMinTimeOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SecurityMinTimeOptionCopyWith<SecurityMinTimeOption> get copyWith => _$SecurityMinTimeOptionCopyWithImpl<SecurityMinTimeOption>(this as SecurityMinTimeOption, _$identity);

  /// Serializes this SecurityMinTimeOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SecurityMinTimeOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityMinTimeOption&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.treatment, _this.treatment) || other.treatment == _this.treatment));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SecurityMinTimeOption;
  return Object.hash(runtimeType,_this.active,_this.duration,_this.treatment);
}

@override
String toString() {
  final _this = this as SecurityMinTimeOption;
  return 'SecurityMinTimeOption(active: ${_this.active}, duration: ${_this.duration}, treatment: ${_this.treatment})';
}


}

/// @nodoc
abstract mixin class $SecurityMinTimeOptionCopyWith<$Res>  {
  factory $SecurityMinTimeOptionCopyWith(SecurityMinTimeOption value, $Res Function(SecurityMinTimeOption) _then) = _$SecurityMinTimeOptionCopyWithImpl;
@useResult
$Res call({
 bool active, int duration, SecurityTreatment treatment
});




}
/// @nodoc
class _$SecurityMinTimeOptionCopyWithImpl<$Res>
    implements $SecurityMinTimeOptionCopyWith<$Res> {
  _$SecurityMinTimeOptionCopyWithImpl(this._self, this._then);

  final SecurityMinTimeOption _self;
  final $Res Function(SecurityMinTimeOption) _then;

/// Create a copy of SecurityMinTimeOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = null,Object? duration = null,Object? treatment = null,}) {
  return _then(SecurityMinTimeOption(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,treatment: null == treatment ? _self.treatment : treatment // ignore: cast_nullable_to_non_nullable
as SecurityTreatment,
  ));
}

}


/// Adds pattern-matching-related methods to [SecurityMinTimeOption].
extension SecurityMinTimeOptionPatterns on SecurityMinTimeOption {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SecurityMinTimeOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SecurityMinTimeOption() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SecurityMinTimeOption value)  $default,){
final _that = this;
switch (_that) {
case _SecurityMinTimeOption():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SecurityMinTimeOption value)?  $default,){
final _that = this;
switch (_that) {
case _SecurityMinTimeOption() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool active,  int duration,  SecurityTreatment treatment)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SecurityMinTimeOption() when $default != null:
return $default(_that.active,_that.duration,_that.treatment);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool active,  int duration,  SecurityTreatment treatment)  $default,) {final _that = this;
switch (_that) {
case _SecurityMinTimeOption():
return $default(_that.active,_that.duration,_that.treatment);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool active,  int duration,  SecurityTreatment treatment)?  $default,) {final _that = this;
switch (_that) {
case _SecurityMinTimeOption() when $default != null:
return $default(_that.active,_that.duration,_that.treatment);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SecurityMinTimeOption implements SecurityMinTimeOption {
  const _SecurityMinTimeOption({this.active = false, this.duration = 10, this.treatment = SecurityTreatment.block});
  factory _SecurityMinTimeOption.fromJson(Map<String, dynamic> json) => _$SecurityMinTimeOptionFromJson(json);

@override@JsonKey() final  bool active;
@override@JsonKey() final  int duration;
@override@JsonKey() final  SecurityTreatment treatment;

/// Create a copy of SecurityMinTimeOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SecurityMinTimeOptionCopyWith<_SecurityMinTimeOption> get copyWith => __$SecurityMinTimeOptionCopyWithImpl<_SecurityMinTimeOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SecurityMinTimeOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SecurityMinTimeOption&&(identical(other.active, active) || other.active == active)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.treatment, treatment) || other.treatment == treatment));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,active,duration,treatment);
}

@override
String toString() {
    return 'SecurityMinTimeOption(active: $active, duration: $duration, treatment: $treatment)';
}


}

/// @nodoc
abstract mixin class _$SecurityMinTimeOptionCopyWith<$Res> implements $SecurityMinTimeOptionCopyWith<$Res> {
  factory _$SecurityMinTimeOptionCopyWith(_SecurityMinTimeOption value, $Res Function(_SecurityMinTimeOption) _then) = __$SecurityMinTimeOptionCopyWithImpl;
@override @useResult
$Res call({
 bool active, int duration, SecurityTreatment treatment
});




}
/// @nodoc
class __$SecurityMinTimeOptionCopyWithImpl<$Res>
    implements _$SecurityMinTimeOptionCopyWith<$Res> {
  __$SecurityMinTimeOptionCopyWithImpl(this._self, this._then);

  final _SecurityMinTimeOption _self;
  final $Res Function(_SecurityMinTimeOption) _then;

/// Create a copy of SecurityMinTimeOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = null,Object? duration = null,Object? treatment = null,}) {
  return _then(_SecurityMinTimeOption(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,treatment: null == treatment ? _self.treatment : treatment // ignore: cast_nullable_to_non_nullable
as SecurityTreatment,
  ));
}


}


/// @nodoc
mixin _$SecurityBotScoreOption {

 bool get active; SecurityTreatment get treatment; int get min;
/// Create a copy of SecurityBotScoreOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SecurityBotScoreOptionCopyWith<SecurityBotScoreOption> get copyWith => _$SecurityBotScoreOptionCopyWithImpl<SecurityBotScoreOption>(this as SecurityBotScoreOption, _$identity);

  /// Serializes this SecurityBotScoreOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SecurityBotScoreOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityBotScoreOption&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.treatment, _this.treatment) || other.treatment == _this.treatment)&&(identical(other.min, _this.min) || other.min == _this.min));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SecurityBotScoreOption;
  return Object.hash(runtimeType,_this.active,_this.treatment,_this.min);
}

@override
String toString() {
  final _this = this as SecurityBotScoreOption;
  return 'SecurityBotScoreOption(active: ${_this.active}, treatment: ${_this.treatment}, min: ${_this.min})';
}


}

/// @nodoc
abstract mixin class $SecurityBotScoreOptionCopyWith<$Res>  {
  factory $SecurityBotScoreOptionCopyWith(SecurityBotScoreOption value, $Res Function(SecurityBotScoreOption) _then) = _$SecurityBotScoreOptionCopyWithImpl;
@useResult
$Res call({
 bool active, SecurityTreatment treatment, int min
});




}
/// @nodoc
class _$SecurityBotScoreOptionCopyWithImpl<$Res>
    implements $SecurityBotScoreOptionCopyWith<$Res> {
  _$SecurityBotScoreOptionCopyWithImpl(this._self, this._then);

  final SecurityBotScoreOption _self;
  final $Res Function(SecurityBotScoreOption) _then;

/// Create a copy of SecurityBotScoreOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = null,Object? treatment = null,Object? min = null,}) {
  return _then(SecurityBotScoreOption(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,treatment: null == treatment ? _self.treatment : treatment // ignore: cast_nullable_to_non_nullable
as SecurityTreatment,min: null == min ? _self.min : min // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SecurityBotScoreOption].
extension SecurityBotScoreOptionPatterns on SecurityBotScoreOption {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SecurityBotScoreOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SecurityBotScoreOption() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SecurityBotScoreOption value)  $default,){
final _that = this;
switch (_that) {
case _SecurityBotScoreOption():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SecurityBotScoreOption value)?  $default,){
final _that = this;
switch (_that) {
case _SecurityBotScoreOption() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool active,  SecurityTreatment treatment,  int min)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SecurityBotScoreOption() when $default != null:
return $default(_that.active,_that.treatment,_that.min);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool active,  SecurityTreatment treatment,  int min)  $default,) {final _that = this;
switch (_that) {
case _SecurityBotScoreOption():
return $default(_that.active,_that.treatment,_that.min);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool active,  SecurityTreatment treatment,  int min)?  $default,) {final _that = this;
switch (_that) {
case _SecurityBotScoreOption() when $default != null:
return $default(_that.active,_that.treatment,_that.min);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SecurityBotScoreOption implements SecurityBotScoreOption {
  const _SecurityBotScoreOption({this.active = false, this.treatment = SecurityTreatment.block, this.min = 70});
  factory _SecurityBotScoreOption.fromJson(Map<String, dynamic> json) => _$SecurityBotScoreOptionFromJson(json);

@override@JsonKey() final  bool active;
@override@JsonKey() final  SecurityTreatment treatment;
@override@JsonKey() final  int min;

/// Create a copy of SecurityBotScoreOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SecurityBotScoreOptionCopyWith<_SecurityBotScoreOption> get copyWith => __$SecurityBotScoreOptionCopyWithImpl<_SecurityBotScoreOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SecurityBotScoreOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SecurityBotScoreOption&&(identical(other.active, active) || other.active == active)&&(identical(other.treatment, treatment) || other.treatment == treatment)&&(identical(other.min, min) || other.min == min));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,active,treatment,min);
}

@override
String toString() {
    return 'SecurityBotScoreOption(active: $active, treatment: $treatment, min: $min)';
}


}

/// @nodoc
abstract mixin class _$SecurityBotScoreOptionCopyWith<$Res> implements $SecurityBotScoreOptionCopyWith<$Res> {
  factory _$SecurityBotScoreOptionCopyWith(_SecurityBotScoreOption value, $Res Function(_SecurityBotScoreOption) _then) = __$SecurityBotScoreOptionCopyWithImpl;
@override @useResult
$Res call({
 bool active, SecurityTreatment treatment, int min
});




}
/// @nodoc
class __$SecurityBotScoreOptionCopyWithImpl<$Res>
    implements _$SecurityBotScoreOptionCopyWith<$Res> {
  __$SecurityBotScoreOptionCopyWithImpl(this._self, this._then);

  final _SecurityBotScoreOption _self;
  final $Res Function(_SecurityBotScoreOption) _then;

/// Create a copy of SecurityBotScoreOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = null,Object? treatment = null,Object? min = null,}) {
  return _then(_SecurityBotScoreOption(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,treatment: null == treatment ? _self.treatment : treatment // ignore: cast_nullable_to_non_nullable
as SecurityTreatment,min: null == min ? _self.min : min // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SecurityChallengeOption {

 bool get active; int get minScore;
/// Create a copy of SecurityChallengeOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SecurityChallengeOptionCopyWith<SecurityChallengeOption> get copyWith => _$SecurityChallengeOptionCopyWithImpl<SecurityChallengeOption>(this as SecurityChallengeOption, _$identity);

  /// Serializes this SecurityChallengeOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SecurityChallengeOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityChallengeOption&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.minScore, _this.minScore) || other.minScore == _this.minScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SecurityChallengeOption;
  return Object.hash(runtimeType,_this.active,_this.minScore);
}

@override
String toString() {
  final _this = this as SecurityChallengeOption;
  return 'SecurityChallengeOption(active: ${_this.active}, minScore: ${_this.minScore})';
}


}

/// @nodoc
abstract mixin class $SecurityChallengeOptionCopyWith<$Res>  {
  factory $SecurityChallengeOptionCopyWith(SecurityChallengeOption value, $Res Function(SecurityChallengeOption) _then) = _$SecurityChallengeOptionCopyWithImpl;
@useResult
$Res call({
 bool active, int minScore
});




}
/// @nodoc
class _$SecurityChallengeOptionCopyWithImpl<$Res>
    implements $SecurityChallengeOptionCopyWith<$Res> {
  _$SecurityChallengeOptionCopyWithImpl(this._self, this._then);

  final SecurityChallengeOption _self;
  final $Res Function(SecurityChallengeOption) _then;

/// Create a copy of SecurityChallengeOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = null,Object? minScore = null,}) {
  return _then(SecurityChallengeOption(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,minScore: null == minScore ? _self.minScore : minScore // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SecurityChallengeOption].
extension SecurityChallengeOptionPatterns on SecurityChallengeOption {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SecurityChallengeOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SecurityChallengeOption() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SecurityChallengeOption value)  $default,){
final _that = this;
switch (_that) {
case _SecurityChallengeOption():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SecurityChallengeOption value)?  $default,){
final _that = this;
switch (_that) {
case _SecurityChallengeOption() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool active,  int minScore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SecurityChallengeOption() when $default != null:
return $default(_that.active,_that.minScore);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool active,  int minScore)  $default,) {final _that = this;
switch (_that) {
case _SecurityChallengeOption():
return $default(_that.active,_that.minScore);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool active,  int minScore)?  $default,) {final _that = this;
switch (_that) {
case _SecurityChallengeOption() when $default != null:
return $default(_that.active,_that.minScore);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SecurityChallengeOption implements SecurityChallengeOption {
  const _SecurityChallengeOption({this.active = false, this.minScore = 40});
  factory _SecurityChallengeOption.fromJson(Map<String, dynamic> json) => _$SecurityChallengeOptionFromJson(json);

@override@JsonKey() final  bool active;
@override@JsonKey() final  int minScore;

/// Create a copy of SecurityChallengeOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SecurityChallengeOptionCopyWith<_SecurityChallengeOption> get copyWith => __$SecurityChallengeOptionCopyWithImpl<_SecurityChallengeOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SecurityChallengeOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SecurityChallengeOption&&(identical(other.active, active) || other.active == active)&&(identical(other.minScore, minScore) || other.minScore == minScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,active,minScore);
}

@override
String toString() {
    return 'SecurityChallengeOption(active: $active, minScore: $minScore)';
}


}

/// @nodoc
abstract mixin class _$SecurityChallengeOptionCopyWith<$Res> implements $SecurityChallengeOptionCopyWith<$Res> {
  factory _$SecurityChallengeOptionCopyWith(_SecurityChallengeOption value, $Res Function(_SecurityChallengeOption) _then) = __$SecurityChallengeOptionCopyWithImpl;
@override @useResult
$Res call({
 bool active, int minScore
});




}
/// @nodoc
class __$SecurityChallengeOptionCopyWithImpl<$Res>
    implements _$SecurityChallengeOptionCopyWith<$Res> {
  __$SecurityChallengeOptionCopyWithImpl(this._self, this._then);

  final _SecurityChallengeOption _self;
  final $Res Function(_SecurityChallengeOption) _then;

/// Create a copy of SecurityChallengeOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = null,Object? minScore = null,}) {
  return _then(_SecurityChallengeOption(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,minScore: null == minScore ? _self.minScore : minScore // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SecurityCountriesOption {

 bool get active; SecurityTreatment get treatment; List<String>? get allowed; List<String> get blocked;/// With [SecurityTreatment.block] only: also hide the store's pages from
/// these visitors.
@JsonKey(includeIfNull: false) bool? get page;
/// Create a copy of SecurityCountriesOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SecurityCountriesOptionCopyWith<SecurityCountriesOption> get copyWith => _$SecurityCountriesOptionCopyWithImpl<SecurityCountriesOption>(this as SecurityCountriesOption, _$identity);

  /// Serializes this SecurityCountriesOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SecurityCountriesOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityCountriesOption&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.treatment, _this.treatment) || other.treatment == _this.treatment)&&const DeepCollectionEquality().equals(other.allowed, _this.allowed)&&const DeepCollectionEquality().equals(other.blocked, _this.blocked)&&(identical(other.page, _this.page) || other.page == _this.page));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SecurityCountriesOption;
  return Object.hash(runtimeType,_this.active,_this.treatment,const DeepCollectionEquality().hash(_this.allowed),const DeepCollectionEquality().hash(_this.blocked),_this.page);
}

@override
String toString() {
  final _this = this as SecurityCountriesOption;
  return 'SecurityCountriesOption(active: ${_this.active}, treatment: ${_this.treatment}, allowed: ${_this.allowed}, blocked: ${_this.blocked}, page: ${_this.page})';
}


}

/// @nodoc
abstract mixin class $SecurityCountriesOptionCopyWith<$Res>  {
  factory $SecurityCountriesOptionCopyWith(SecurityCountriesOption value, $Res Function(SecurityCountriesOption) _then) = _$SecurityCountriesOptionCopyWithImpl;
@useResult
$Res call({
 bool active, SecurityTreatment treatment, List<String>? allowed, List<String> blocked,@JsonKey(includeIfNull: false) bool? page
});




}
/// @nodoc
class _$SecurityCountriesOptionCopyWithImpl<$Res>
    implements $SecurityCountriesOptionCopyWith<$Res> {
  _$SecurityCountriesOptionCopyWithImpl(this._self, this._then);

  final SecurityCountriesOption _self;
  final $Res Function(SecurityCountriesOption) _then;

/// Create a copy of SecurityCountriesOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = null,Object? treatment = null,Object? allowed = freezed,Object? blocked = null,Object? page = freezed,}) {
  return _then(SecurityCountriesOption(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,treatment: null == treatment ? _self.treatment : treatment // ignore: cast_nullable_to_non_nullable
as SecurityTreatment,allowed: freezed == allowed ? _self.allowed : allowed // ignore: cast_nullable_to_non_nullable
as List<String>?,blocked: null == blocked ? _self.blocked : blocked // ignore: cast_nullable_to_non_nullable
as List<String>,page: freezed == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [SecurityCountriesOption].
extension SecurityCountriesOptionPatterns on SecurityCountriesOption {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SecurityCountriesOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SecurityCountriesOption() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SecurityCountriesOption value)  $default,){
final _that = this;
switch (_that) {
case _SecurityCountriesOption():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SecurityCountriesOption value)?  $default,){
final _that = this;
switch (_that) {
case _SecurityCountriesOption() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool active,  SecurityTreatment treatment,  List<String>? allowed,  List<String> blocked, @JsonKey(includeIfNull: false)  bool? page)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SecurityCountriesOption() when $default != null:
return $default(_that.active,_that.treatment,_that.allowed,_that.blocked,_that.page);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool active,  SecurityTreatment treatment,  List<String>? allowed,  List<String> blocked, @JsonKey(includeIfNull: false)  bool? page)  $default,) {final _that = this;
switch (_that) {
case _SecurityCountriesOption():
return $default(_that.active,_that.treatment,_that.allowed,_that.blocked,_that.page);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool active,  SecurityTreatment treatment,  List<String>? allowed,  List<String> blocked, @JsonKey(includeIfNull: false)  bool? page)?  $default,) {final _that = this;
switch (_that) {
case _SecurityCountriesOption() when $default != null:
return $default(_that.active,_that.treatment,_that.allowed,_that.blocked,_that.page);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SecurityCountriesOption implements SecurityCountriesOption {
  const _SecurityCountriesOption({this.active = false, this.treatment = SecurityTreatment.block,  List<String>? allowed,  List<String> blocked = const [], @JsonKey(includeIfNull: false) this.page}): _allowed = allowed,_blocked = blocked;
  factory _SecurityCountriesOption.fromJson(Map<String, dynamic> json) => _$SecurityCountriesOptionFromJson(json);

@override@JsonKey() final  bool active;
@override@JsonKey() final  SecurityTreatment treatment;
 final  List<String>? _allowed;
@override List<String>? get allowed {
  final value = _allowed;
  if (value == null) return null;
  if (_allowed is EqualUnmodifiableListView) return _allowed;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String> _blocked;
@override@JsonKey() List<String> get blocked {
  if (_blocked is EqualUnmodifiableListView) return _blocked;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_blocked);
}

/// With [SecurityTreatment.block] only: also hide the store's pages from
/// these visitors.
@override@JsonKey(includeIfNull: false) final  bool? page;

/// Create a copy of SecurityCountriesOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SecurityCountriesOptionCopyWith<_SecurityCountriesOption> get copyWith => __$SecurityCountriesOptionCopyWithImpl<_SecurityCountriesOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SecurityCountriesOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SecurityCountriesOption&&(identical(other.active, active) || other.active == active)&&(identical(other.treatment, treatment) || other.treatment == treatment)&&const DeepCollectionEquality().equals(other.allowed, _allowed)&&const DeepCollectionEquality().equals(other.blocked, _blocked)&&(identical(other.page, page) || other.page == page));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,active,treatment,const DeepCollectionEquality().hash(_allowed),const DeepCollectionEquality().hash(_blocked),page);
}

@override
String toString() {
    return 'SecurityCountriesOption(active: $active, treatment: $treatment, allowed: $allowed, blocked: $blocked, page: $page)';
}


}

/// @nodoc
abstract mixin class _$SecurityCountriesOptionCopyWith<$Res> implements $SecurityCountriesOptionCopyWith<$Res> {
  factory _$SecurityCountriesOptionCopyWith(_SecurityCountriesOption value, $Res Function(_SecurityCountriesOption) _then) = __$SecurityCountriesOptionCopyWithImpl;
@override @useResult
$Res call({
 bool active, SecurityTreatment treatment, List<String>? allowed, List<String> blocked,@JsonKey(includeIfNull: false) bool? page
});




}
/// @nodoc
class __$SecurityCountriesOptionCopyWithImpl<$Res>
    implements _$SecurityCountriesOptionCopyWith<$Res> {
  __$SecurityCountriesOptionCopyWithImpl(this._self, this._then);

  final _SecurityCountriesOption _self;
  final $Res Function(_SecurityCountriesOption) _then;

/// Create a copy of SecurityCountriesOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = null,Object? treatment = null,Object? allowed = freezed,Object? blocked = null,Object? page = freezed,}) {
  return _then(_SecurityCountriesOption(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,treatment: null == treatment ? _self.treatment : treatment // ignore: cast_nullable_to_non_nullable
as SecurityTreatment,allowed: freezed == allowed ? _self._allowed : allowed // ignore: cast_nullable_to_non_nullable
as List<String>?,blocked: null == blocked ? _self._blocked : blocked // ignore: cast_nullable_to_non_nullable
as List<String>,page: freezed == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$SecurityCrawlersOption {

/// Search engines (Google, Bing…). Off: the store is also `noindex`.
 bool get search;/// Ad reviewers and link previews (Meta, TikTok, WhatsApp…).
 bool get ads;
/// Create a copy of SecurityCrawlersOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SecurityCrawlersOptionCopyWith<SecurityCrawlersOption> get copyWith => _$SecurityCrawlersOptionCopyWithImpl<SecurityCrawlersOption>(this as SecurityCrawlersOption, _$identity);

  /// Serializes this SecurityCrawlersOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SecurityCrawlersOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityCrawlersOption&&(identical(other.search, _this.search) || other.search == _this.search)&&(identical(other.ads, _this.ads) || other.ads == _this.ads));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SecurityCrawlersOption;
  return Object.hash(runtimeType,_this.search,_this.ads);
}

@override
String toString() {
  final _this = this as SecurityCrawlersOption;
  return 'SecurityCrawlersOption(search: ${_this.search}, ads: ${_this.ads})';
}


}

/// @nodoc
abstract mixin class $SecurityCrawlersOptionCopyWith<$Res>  {
  factory $SecurityCrawlersOptionCopyWith(SecurityCrawlersOption value, $Res Function(SecurityCrawlersOption) _then) = _$SecurityCrawlersOptionCopyWithImpl;
@useResult
$Res call({
 bool search, bool ads
});




}
/// @nodoc
class _$SecurityCrawlersOptionCopyWithImpl<$Res>
    implements $SecurityCrawlersOptionCopyWith<$Res> {
  _$SecurityCrawlersOptionCopyWithImpl(this._self, this._then);

  final SecurityCrawlersOption _self;
  final $Res Function(SecurityCrawlersOption) _then;

/// Create a copy of SecurityCrawlersOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? search = null,Object? ads = null,}) {
  return _then(SecurityCrawlersOption(
search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as bool,ads: null == ads ? _self.ads : ads // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SecurityCrawlersOption].
extension SecurityCrawlersOptionPatterns on SecurityCrawlersOption {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SecurityCrawlersOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SecurityCrawlersOption() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SecurityCrawlersOption value)  $default,){
final _that = this;
switch (_that) {
case _SecurityCrawlersOption():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SecurityCrawlersOption value)?  $default,){
final _that = this;
switch (_that) {
case _SecurityCrawlersOption() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool search,  bool ads)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SecurityCrawlersOption() when $default != null:
return $default(_that.search,_that.ads);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool search,  bool ads)  $default,) {final _that = this;
switch (_that) {
case _SecurityCrawlersOption():
return $default(_that.search,_that.ads);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool search,  bool ads)?  $default,) {final _that = this;
switch (_that) {
case _SecurityCrawlersOption() when $default != null:
return $default(_that.search,_that.ads);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SecurityCrawlersOption implements SecurityCrawlersOption {
  const _SecurityCrawlersOption({this.search = true, this.ads = true});
  factory _SecurityCrawlersOption.fromJson(Map<String, dynamic> json) => _$SecurityCrawlersOptionFromJson(json);

/// Search engines (Google, Bing…). Off: the store is also `noindex`.
@override@JsonKey() final  bool search;
/// Ad reviewers and link previews (Meta, TikTok, WhatsApp…).
@override@JsonKey() final  bool ads;

/// Create a copy of SecurityCrawlersOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SecurityCrawlersOptionCopyWith<_SecurityCrawlersOption> get copyWith => __$SecurityCrawlersOptionCopyWithImpl<_SecurityCrawlersOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SecurityCrawlersOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SecurityCrawlersOption&&(identical(other.search, search) || other.search == search)&&(identical(other.ads, ads) || other.ads == ads));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,search,ads);
}

@override
String toString() {
    return 'SecurityCrawlersOption(search: $search, ads: $ads)';
}


}

/// @nodoc
abstract mixin class _$SecurityCrawlersOptionCopyWith<$Res> implements $SecurityCrawlersOptionCopyWith<$Res> {
  factory _$SecurityCrawlersOptionCopyWith(_SecurityCrawlersOption value, $Res Function(_SecurityCrawlersOption) _then) = __$SecurityCrawlersOptionCopyWithImpl;
@override @useResult
$Res call({
 bool search, bool ads
});




}
/// @nodoc
class __$SecurityCrawlersOptionCopyWithImpl<$Res>
    implements _$SecurityCrawlersOptionCopyWith<$Res> {
  __$SecurityCrawlersOptionCopyWithImpl(this._self, this._then);

  final _SecurityCrawlersOption _self;
  final $Res Function(_SecurityCrawlersOption) _then;

/// Create a copy of SecurityCrawlersOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? search = null,Object? ads = null,}) {
  return _then(_SecurityCrawlersOption(
search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as bool,ads: null == ads ? _self.ads : ads // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$SecuritySourcesOption {

 bool get active; SecurityTreatment get treatment; List<String>? get allowed; List<String> get blocked;
/// Create a copy of SecuritySourcesOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SecuritySourcesOptionCopyWith<SecuritySourcesOption> get copyWith => _$SecuritySourcesOptionCopyWithImpl<SecuritySourcesOption>(this as SecuritySourcesOption, _$identity);

  /// Serializes this SecuritySourcesOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SecuritySourcesOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SecuritySourcesOption&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.treatment, _this.treatment) || other.treatment == _this.treatment)&&const DeepCollectionEquality().equals(other.allowed, _this.allowed)&&const DeepCollectionEquality().equals(other.blocked, _this.blocked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SecuritySourcesOption;
  return Object.hash(runtimeType,_this.active,_this.treatment,const DeepCollectionEquality().hash(_this.allowed),const DeepCollectionEquality().hash(_this.blocked));
}

@override
String toString() {
  final _this = this as SecuritySourcesOption;
  return 'SecuritySourcesOption(active: ${_this.active}, treatment: ${_this.treatment}, allowed: ${_this.allowed}, blocked: ${_this.blocked})';
}


}

/// @nodoc
abstract mixin class $SecuritySourcesOptionCopyWith<$Res>  {
  factory $SecuritySourcesOptionCopyWith(SecuritySourcesOption value, $Res Function(SecuritySourcesOption) _then) = _$SecuritySourcesOptionCopyWithImpl;
@useResult
$Res call({
 bool active, SecurityTreatment treatment, List<String>? allowed, List<String> blocked
});




}
/// @nodoc
class _$SecuritySourcesOptionCopyWithImpl<$Res>
    implements $SecuritySourcesOptionCopyWith<$Res> {
  _$SecuritySourcesOptionCopyWithImpl(this._self, this._then);

  final SecuritySourcesOption _self;
  final $Res Function(SecuritySourcesOption) _then;

/// Create a copy of SecuritySourcesOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = null,Object? treatment = null,Object? allowed = freezed,Object? blocked = null,}) {
  return _then(SecuritySourcesOption(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,treatment: null == treatment ? _self.treatment : treatment // ignore: cast_nullable_to_non_nullable
as SecurityTreatment,allowed: freezed == allowed ? _self.allowed : allowed // ignore: cast_nullable_to_non_nullable
as List<String>?,blocked: null == blocked ? _self.blocked : blocked // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [SecuritySourcesOption].
extension SecuritySourcesOptionPatterns on SecuritySourcesOption {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SecuritySourcesOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SecuritySourcesOption() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SecuritySourcesOption value)  $default,){
final _that = this;
switch (_that) {
case _SecuritySourcesOption():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SecuritySourcesOption value)?  $default,){
final _that = this;
switch (_that) {
case _SecuritySourcesOption() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool active,  SecurityTreatment treatment,  List<String>? allowed,  List<String> blocked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SecuritySourcesOption() when $default != null:
return $default(_that.active,_that.treatment,_that.allowed,_that.blocked);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool active,  SecurityTreatment treatment,  List<String>? allowed,  List<String> blocked)  $default,) {final _that = this;
switch (_that) {
case _SecuritySourcesOption():
return $default(_that.active,_that.treatment,_that.allowed,_that.blocked);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool active,  SecurityTreatment treatment,  List<String>? allowed,  List<String> blocked)?  $default,) {final _that = this;
switch (_that) {
case _SecuritySourcesOption() when $default != null:
return $default(_that.active,_that.treatment,_that.allowed,_that.blocked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SecuritySourcesOption implements SecuritySourcesOption {
  const _SecuritySourcesOption({this.active = false, this.treatment = SecurityTreatment.block,  List<String>? allowed,  List<String> blocked = const []}): _allowed = allowed,_blocked = blocked;
  factory _SecuritySourcesOption.fromJson(Map<String, dynamic> json) => _$SecuritySourcesOptionFromJson(json);

@override@JsonKey() final  bool active;
@override@JsonKey() final  SecurityTreatment treatment;
 final  List<String>? _allowed;
@override List<String>? get allowed {
  final value = _allowed;
  if (value == null) return null;
  if (_allowed is EqualUnmodifiableListView) return _allowed;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String> _blocked;
@override@JsonKey() List<String> get blocked {
  if (_blocked is EqualUnmodifiableListView) return _blocked;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_blocked);
}


/// Create a copy of SecuritySourcesOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SecuritySourcesOptionCopyWith<_SecuritySourcesOption> get copyWith => __$SecuritySourcesOptionCopyWithImpl<_SecuritySourcesOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SecuritySourcesOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SecuritySourcesOption&&(identical(other.active, active) || other.active == active)&&(identical(other.treatment, treatment) || other.treatment == treatment)&&const DeepCollectionEquality().equals(other.allowed, _allowed)&&const DeepCollectionEquality().equals(other.blocked, _blocked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,active,treatment,const DeepCollectionEquality().hash(_allowed),const DeepCollectionEquality().hash(_blocked));
}

@override
String toString() {
    return 'SecuritySourcesOption(active: $active, treatment: $treatment, allowed: $allowed, blocked: $blocked)';
}


}

/// @nodoc
abstract mixin class _$SecuritySourcesOptionCopyWith<$Res> implements $SecuritySourcesOptionCopyWith<$Res> {
  factory _$SecuritySourcesOptionCopyWith(_SecuritySourcesOption value, $Res Function(_SecuritySourcesOption) _then) = __$SecuritySourcesOptionCopyWithImpl;
@override @useResult
$Res call({
 bool active, SecurityTreatment treatment, List<String>? allowed, List<String> blocked
});




}
/// @nodoc
class __$SecuritySourcesOptionCopyWithImpl<$Res>
    implements _$SecuritySourcesOptionCopyWith<$Res> {
  __$SecuritySourcesOptionCopyWithImpl(this._self, this._then);

  final _SecuritySourcesOption _self;
  final $Res Function(_SecuritySourcesOption) _then;

/// Create a copy of SecuritySourcesOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = null,Object? treatment = null,Object? allowed = freezed,Object? blocked = null,}) {
  return _then(_SecuritySourcesOption(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,treatment: null == treatment ? _self.treatment : treatment // ignore: cast_nullable_to_non_nullable
as SecurityTreatment,allowed: freezed == allowed ? _self._allowed : allowed // ignore: cast_nullable_to_non_nullable
as List<String>?,blocked: null == blocked ? _self._blocked : blocked // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$SecurityGeoListOption {

@JsonKey(name: SecurityGeoJsonKeys.active, fromJson: securityLenientBool) bool get active;@JsonKey(name: SecurityGeoJsonKeys.treatment, fromJson: securityTreatmentFromJson) SecurityTreatment get treatment;/// Region codes allowed; empty = allow all (written as null).
@JsonKey(name: SecurityGeoJsonKeys.allowed, fromJson: securityRegionListFromJson, toJson: securityAllowedListToJson) List<String> get allowed;/// Region codes blocked; wins over [allowed].
@JsonKey(name: SecurityGeoJsonKeys.blocked, fromJson: securityRegionListFromJson) List<String> get blocked;
/// Create a copy of SecurityGeoListOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SecurityGeoListOptionCopyWith<SecurityGeoListOption> get copyWith => _$SecurityGeoListOptionCopyWithImpl<SecurityGeoListOption>(this as SecurityGeoListOption, _$identity);

  /// Serializes this SecurityGeoListOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SecurityGeoListOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityGeoListOption&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.treatment, _this.treatment) || other.treatment == _this.treatment)&&const DeepCollectionEquality().equals(other.allowed, _this.allowed)&&const DeepCollectionEquality().equals(other.blocked, _this.blocked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SecurityGeoListOption;
  return Object.hash(runtimeType,_this.active,_this.treatment,const DeepCollectionEquality().hash(_this.allowed),const DeepCollectionEquality().hash(_this.blocked));
}

@override
String toString() {
  final _this = this as SecurityGeoListOption;
  return 'SecurityGeoListOption(active: ${_this.active}, treatment: ${_this.treatment}, allowed: ${_this.allowed}, blocked: ${_this.blocked})';
}


}

/// @nodoc
abstract mixin class $SecurityGeoListOptionCopyWith<$Res>  {
  factory $SecurityGeoListOptionCopyWith(SecurityGeoListOption value, $Res Function(SecurityGeoListOption) _then) = _$SecurityGeoListOptionCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: SecurityGeoJsonKeys.active, fromJson: securityLenientBool) bool active,@JsonKey(name: SecurityGeoJsonKeys.treatment, fromJson: securityTreatmentFromJson) SecurityTreatment treatment,@JsonKey(name: SecurityGeoJsonKeys.allowed, fromJson: securityRegionListFromJson, toJson: securityAllowedListToJson) List<String> allowed,@JsonKey(name: SecurityGeoJsonKeys.blocked, fromJson: securityRegionListFromJson) List<String> blocked
});




}
/// @nodoc
class _$SecurityGeoListOptionCopyWithImpl<$Res>
    implements $SecurityGeoListOptionCopyWith<$Res> {
  _$SecurityGeoListOptionCopyWithImpl(this._self, this._then);

  final SecurityGeoListOption _self;
  final $Res Function(SecurityGeoListOption) _then;

/// Create a copy of SecurityGeoListOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = null,Object? treatment = null,Object? allowed = null,Object? blocked = null,}) {
  return _then(SecurityGeoListOption(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,treatment: null == treatment ? _self.treatment : treatment // ignore: cast_nullable_to_non_nullable
as SecurityTreatment,allowed: null == allowed ? _self.allowed : allowed // ignore: cast_nullable_to_non_nullable
as List<String>,blocked: null == blocked ? _self.blocked : blocked // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [SecurityGeoListOption].
extension SecurityGeoListOptionPatterns on SecurityGeoListOption {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SecurityGeoListOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SecurityGeoListOption() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SecurityGeoListOption value)  $default,){
final _that = this;
switch (_that) {
case _SecurityGeoListOption():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SecurityGeoListOption value)?  $default,){
final _that = this;
switch (_that) {
case _SecurityGeoListOption() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: SecurityGeoJsonKeys.active, fromJson: securityLenientBool)  bool active, @JsonKey(name: SecurityGeoJsonKeys.treatment, fromJson: securityTreatmentFromJson)  SecurityTreatment treatment, @JsonKey(name: SecurityGeoJsonKeys.allowed, fromJson: securityRegionListFromJson, toJson: securityAllowedListToJson)  List<String> allowed, @JsonKey(name: SecurityGeoJsonKeys.blocked, fromJson: securityRegionListFromJson)  List<String> blocked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SecurityGeoListOption() when $default != null:
return $default(_that.active,_that.treatment,_that.allowed,_that.blocked);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: SecurityGeoJsonKeys.active, fromJson: securityLenientBool)  bool active, @JsonKey(name: SecurityGeoJsonKeys.treatment, fromJson: securityTreatmentFromJson)  SecurityTreatment treatment, @JsonKey(name: SecurityGeoJsonKeys.allowed, fromJson: securityRegionListFromJson, toJson: securityAllowedListToJson)  List<String> allowed, @JsonKey(name: SecurityGeoJsonKeys.blocked, fromJson: securityRegionListFromJson)  List<String> blocked)  $default,) {final _that = this;
switch (_that) {
case _SecurityGeoListOption():
return $default(_that.active,_that.treatment,_that.allowed,_that.blocked);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: SecurityGeoJsonKeys.active, fromJson: securityLenientBool)  bool active, @JsonKey(name: SecurityGeoJsonKeys.treatment, fromJson: securityTreatmentFromJson)  SecurityTreatment treatment, @JsonKey(name: SecurityGeoJsonKeys.allowed, fromJson: securityRegionListFromJson, toJson: securityAllowedListToJson)  List<String> allowed, @JsonKey(name: SecurityGeoJsonKeys.blocked, fromJson: securityRegionListFromJson)  List<String> blocked)?  $default,) {final _that = this;
switch (_that) {
case _SecurityGeoListOption() when $default != null:
return $default(_that.active,_that.treatment,_that.allowed,_that.blocked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SecurityGeoListOption extends SecurityGeoListOption {
  const _SecurityGeoListOption({@JsonKey(name: SecurityGeoJsonKeys.active, fromJson: securityLenientBool) this.active = false, @JsonKey(name: SecurityGeoJsonKeys.treatment, fromJson: securityTreatmentFromJson) this.treatment = SecurityTreatment.block, @JsonKey(name: SecurityGeoJsonKeys.allowed, fromJson: securityRegionListFromJson, toJson: securityAllowedListToJson)  List<String> allowed = const <String>[], @JsonKey(name: SecurityGeoJsonKeys.blocked, fromJson: securityRegionListFromJson)  List<String> blocked = const <String>[]}): _allowed = allowed,_blocked = blocked,super._();
  factory _SecurityGeoListOption.fromJson(Map<String, dynamic> json) => _$SecurityGeoListOptionFromJson(json);

@override@JsonKey(name: SecurityGeoJsonKeys.active, fromJson: securityLenientBool) final  bool active;
@override@JsonKey(name: SecurityGeoJsonKeys.treatment, fromJson: securityTreatmentFromJson) final  SecurityTreatment treatment;
/// Region codes allowed; empty = allow all (written as null).
 final  List<String> _allowed;
/// Region codes allowed; empty = allow all (written as null).
@override@JsonKey(name: SecurityGeoJsonKeys.allowed, fromJson: securityRegionListFromJson, toJson: securityAllowedListToJson) List<String> get allowed {
  if (_allowed is EqualUnmodifiableListView) return _allowed;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allowed);
}

/// Region codes blocked; wins over [allowed].
 final  List<String> _blocked;
/// Region codes blocked; wins over [allowed].
@override@JsonKey(name: SecurityGeoJsonKeys.blocked, fromJson: securityRegionListFromJson) List<String> get blocked {
  if (_blocked is EqualUnmodifiableListView) return _blocked;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_blocked);
}


/// Create a copy of SecurityGeoListOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SecurityGeoListOptionCopyWith<_SecurityGeoListOption> get copyWith => __$SecurityGeoListOptionCopyWithImpl<_SecurityGeoListOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SecurityGeoListOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SecurityGeoListOption&&(identical(other.active, active) || other.active == active)&&(identical(other.treatment, treatment) || other.treatment == treatment)&&const DeepCollectionEquality().equals(other.allowed, _allowed)&&const DeepCollectionEquality().equals(other.blocked, _blocked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,active,treatment,const DeepCollectionEquality().hash(_allowed),const DeepCollectionEquality().hash(_blocked));
}

@override
String toString() {
    return 'SecurityGeoListOption(active: $active, treatment: $treatment, allowed: $allowed, blocked: $blocked)';
}


}

/// @nodoc
abstract mixin class _$SecurityGeoListOptionCopyWith<$Res> implements $SecurityGeoListOptionCopyWith<$Res> {
  factory _$SecurityGeoListOptionCopyWith(_SecurityGeoListOption value, $Res Function(_SecurityGeoListOption) _then) = __$SecurityGeoListOptionCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: SecurityGeoJsonKeys.active, fromJson: securityLenientBool) bool active,@JsonKey(name: SecurityGeoJsonKeys.treatment, fromJson: securityTreatmentFromJson) SecurityTreatment treatment,@JsonKey(name: SecurityGeoJsonKeys.allowed, fromJson: securityRegionListFromJson, toJson: securityAllowedListToJson) List<String> allowed,@JsonKey(name: SecurityGeoJsonKeys.blocked, fromJson: securityRegionListFromJson) List<String> blocked
});




}
/// @nodoc
class __$SecurityGeoListOptionCopyWithImpl<$Res>
    implements _$SecurityGeoListOptionCopyWith<$Res> {
  __$SecurityGeoListOptionCopyWithImpl(this._self, this._then);

  final _SecurityGeoListOption _self;
  final $Res Function(_SecurityGeoListOption) _then;

/// Create a copy of SecurityGeoListOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = null,Object? treatment = null,Object? allowed = null,Object? blocked = null,}) {
  return _then(_SecurityGeoListOption(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,treatment: null == treatment ? _self.treatment : treatment // ignore: cast_nullable_to_non_nullable
as SecurityTreatment,allowed: null == allowed ? _self._allowed : allowed // ignore: cast_nullable_to_non_nullable
as List<String>,blocked: null == blocked ? _self._blocked : blocked // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$SecurityCityRef {

@JsonKey(name: SecurityGeoJsonKeys.cityName, fromJson: _cityNameFromJson) String get name;@JsonKey(name: SecurityGeoJsonKeys.cityId, fromJson: securityStringOrNull, includeIfNull: false) String? get id;
/// Create a copy of SecurityCityRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SecurityCityRefCopyWith<SecurityCityRef> get copyWith => _$SecurityCityRefCopyWithImpl<SecurityCityRef>(this as SecurityCityRef, _$identity);

  /// Serializes this SecurityCityRef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SecurityCityRef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityCityRef&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.id, _this.id) || other.id == _this.id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SecurityCityRef;
  return Object.hash(runtimeType,_this.name,_this.id);
}

@override
String toString() {
  final _this = this as SecurityCityRef;
  return 'SecurityCityRef(name: ${_this.name}, id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $SecurityCityRefCopyWith<$Res>  {
  factory $SecurityCityRefCopyWith(SecurityCityRef value, $Res Function(SecurityCityRef) _then) = _$SecurityCityRefCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: SecurityGeoJsonKeys.cityName, fromJson: _cityNameFromJson) String name,@JsonKey(name: SecurityGeoJsonKeys.cityId, fromJson: securityStringOrNull, includeIfNull: false) String? id
});




}
/// @nodoc
class _$SecurityCityRefCopyWithImpl<$Res>
    implements $SecurityCityRefCopyWith<$Res> {
  _$SecurityCityRefCopyWithImpl(this._self, this._then);

  final SecurityCityRef _self;
  final $Res Function(SecurityCityRef) _then;

/// Create a copy of SecurityCityRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? id = freezed,}) {
  return _then(SecurityCityRef(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SecurityCityRef].
extension SecurityCityRefPatterns on SecurityCityRef {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SecurityCityRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SecurityCityRef() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SecurityCityRef value)  $default,){
final _that = this;
switch (_that) {
case _SecurityCityRef():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SecurityCityRef value)?  $default,){
final _that = this;
switch (_that) {
case _SecurityCityRef() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: SecurityGeoJsonKeys.cityName, fromJson: _cityNameFromJson)  String name, @JsonKey(name: SecurityGeoJsonKeys.cityId, fromJson: securityStringOrNull, includeIfNull: false)  String? id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SecurityCityRef() when $default != null:
return $default(_that.name,_that.id);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: SecurityGeoJsonKeys.cityName, fromJson: _cityNameFromJson)  String name, @JsonKey(name: SecurityGeoJsonKeys.cityId, fromJson: securityStringOrNull, includeIfNull: false)  String? id)  $default,) {final _that = this;
switch (_that) {
case _SecurityCityRef():
return $default(_that.name,_that.id);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: SecurityGeoJsonKeys.cityName, fromJson: _cityNameFromJson)  String name, @JsonKey(name: SecurityGeoJsonKeys.cityId, fromJson: securityStringOrNull, includeIfNull: false)  String? id)?  $default,) {final _that = this;
switch (_that) {
case _SecurityCityRef() when $default != null:
return $default(_that.name,_that.id);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SecurityCityRef extends SecurityCityRef {
  const _SecurityCityRef({@JsonKey(name: SecurityGeoJsonKeys.cityName, fromJson: _cityNameFromJson) this.name = '', @JsonKey(name: SecurityGeoJsonKeys.cityId, fromJson: securityStringOrNull, includeIfNull: false) this.id}): super._();
  factory _SecurityCityRef.fromJson(Map<String, dynamic> json) => _$SecurityCityRefFromJson(json);

@override@JsonKey(name: SecurityGeoJsonKeys.cityName, fromJson: _cityNameFromJson) final  String name;
@override@JsonKey(name: SecurityGeoJsonKeys.cityId, fromJson: securityStringOrNull, includeIfNull: false) final  String? id;

/// Create a copy of SecurityCityRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SecurityCityRefCopyWith<_SecurityCityRef> get copyWith => __$SecurityCityRefCopyWithImpl<_SecurityCityRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SecurityCityRefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SecurityCityRef&&(identical(other.name, name) || other.name == name)&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,id);
}

@override
String toString() {
    return 'SecurityCityRef(name: $name, id: $id)';
}


}

/// @nodoc
abstract mixin class _$SecurityCityRefCopyWith<$Res> implements $SecurityCityRefCopyWith<$Res> {
  factory _$SecurityCityRefCopyWith(_SecurityCityRef value, $Res Function(_SecurityCityRef) _then) = __$SecurityCityRefCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: SecurityGeoJsonKeys.cityName, fromJson: _cityNameFromJson) String name,@JsonKey(name: SecurityGeoJsonKeys.cityId, fromJson: securityStringOrNull, includeIfNull: false) String? id
});




}
/// @nodoc
class __$SecurityCityRefCopyWithImpl<$Res>
    implements _$SecurityCityRefCopyWith<$Res> {
  __$SecurityCityRefCopyWithImpl(this._self, this._then);

  final _SecurityCityRef _self;
  final $Res Function(_SecurityCityRef) _then;

/// Create a copy of SecurityCityRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? id = freezed,}) {
  return _then(_SecurityCityRef(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SecurityCityListOption {

@JsonKey(name: SecurityGeoJsonKeys.active, fromJson: securityLenientBool) bool get active;@JsonKey(name: SecurityGeoJsonKeys.treatment, fromJson: securityTreatmentFromJson) SecurityTreatment get treatment;@JsonKey(name: SecurityGeoJsonKeys.allowed, fromJson: securityCityListFromJson, toJson: _cityAllowedToJson) List<SecurityCityRef> get allowed;@JsonKey(name: SecurityGeoJsonKeys.blocked, fromJson: securityCityListFromJson, toJson: _cityListToJson) List<SecurityCityRef> get blocked;
/// Create a copy of SecurityCityListOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SecurityCityListOptionCopyWith<SecurityCityListOption> get copyWith => _$SecurityCityListOptionCopyWithImpl<SecurityCityListOption>(this as SecurityCityListOption, _$identity);

  /// Serializes this SecurityCityListOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SecurityCityListOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityCityListOption&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.treatment, _this.treatment) || other.treatment == _this.treatment)&&const DeepCollectionEquality().equals(other.allowed, _this.allowed)&&const DeepCollectionEquality().equals(other.blocked, _this.blocked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SecurityCityListOption;
  return Object.hash(runtimeType,_this.active,_this.treatment,const DeepCollectionEquality().hash(_this.allowed),const DeepCollectionEquality().hash(_this.blocked));
}

@override
String toString() {
  final _this = this as SecurityCityListOption;
  return 'SecurityCityListOption(active: ${_this.active}, treatment: ${_this.treatment}, allowed: ${_this.allowed}, blocked: ${_this.blocked})';
}


}

/// @nodoc
abstract mixin class $SecurityCityListOptionCopyWith<$Res>  {
  factory $SecurityCityListOptionCopyWith(SecurityCityListOption value, $Res Function(SecurityCityListOption) _then) = _$SecurityCityListOptionCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: SecurityGeoJsonKeys.active, fromJson: securityLenientBool) bool active,@JsonKey(name: SecurityGeoJsonKeys.treatment, fromJson: securityTreatmentFromJson) SecurityTreatment treatment,@JsonKey(name: SecurityGeoJsonKeys.allowed, fromJson: securityCityListFromJson, toJson: _cityAllowedToJson) List<SecurityCityRef> allowed,@JsonKey(name: SecurityGeoJsonKeys.blocked, fromJson: securityCityListFromJson, toJson: _cityListToJson) List<SecurityCityRef> blocked
});




}
/// @nodoc
class _$SecurityCityListOptionCopyWithImpl<$Res>
    implements $SecurityCityListOptionCopyWith<$Res> {
  _$SecurityCityListOptionCopyWithImpl(this._self, this._then);

  final SecurityCityListOption _self;
  final $Res Function(SecurityCityListOption) _then;

/// Create a copy of SecurityCityListOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = null,Object? treatment = null,Object? allowed = null,Object? blocked = null,}) {
  return _then(SecurityCityListOption(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,treatment: null == treatment ? _self.treatment : treatment // ignore: cast_nullable_to_non_nullable
as SecurityTreatment,allowed: null == allowed ? _self.allowed : allowed // ignore: cast_nullable_to_non_nullable
as List<SecurityCityRef>,blocked: null == blocked ? _self.blocked : blocked // ignore: cast_nullable_to_non_nullable
as List<SecurityCityRef>,
  ));
}

}


/// Adds pattern-matching-related methods to [SecurityCityListOption].
extension SecurityCityListOptionPatterns on SecurityCityListOption {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SecurityCityListOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SecurityCityListOption() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SecurityCityListOption value)  $default,){
final _that = this;
switch (_that) {
case _SecurityCityListOption():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SecurityCityListOption value)?  $default,){
final _that = this;
switch (_that) {
case _SecurityCityListOption() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: SecurityGeoJsonKeys.active, fromJson: securityLenientBool)  bool active, @JsonKey(name: SecurityGeoJsonKeys.treatment, fromJson: securityTreatmentFromJson)  SecurityTreatment treatment, @JsonKey(name: SecurityGeoJsonKeys.allowed, fromJson: securityCityListFromJson, toJson: _cityAllowedToJson)  List<SecurityCityRef> allowed, @JsonKey(name: SecurityGeoJsonKeys.blocked, fromJson: securityCityListFromJson, toJson: _cityListToJson)  List<SecurityCityRef> blocked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SecurityCityListOption() when $default != null:
return $default(_that.active,_that.treatment,_that.allowed,_that.blocked);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: SecurityGeoJsonKeys.active, fromJson: securityLenientBool)  bool active, @JsonKey(name: SecurityGeoJsonKeys.treatment, fromJson: securityTreatmentFromJson)  SecurityTreatment treatment, @JsonKey(name: SecurityGeoJsonKeys.allowed, fromJson: securityCityListFromJson, toJson: _cityAllowedToJson)  List<SecurityCityRef> allowed, @JsonKey(name: SecurityGeoJsonKeys.blocked, fromJson: securityCityListFromJson, toJson: _cityListToJson)  List<SecurityCityRef> blocked)  $default,) {final _that = this;
switch (_that) {
case _SecurityCityListOption():
return $default(_that.active,_that.treatment,_that.allowed,_that.blocked);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: SecurityGeoJsonKeys.active, fromJson: securityLenientBool)  bool active, @JsonKey(name: SecurityGeoJsonKeys.treatment, fromJson: securityTreatmentFromJson)  SecurityTreatment treatment, @JsonKey(name: SecurityGeoJsonKeys.allowed, fromJson: securityCityListFromJson, toJson: _cityAllowedToJson)  List<SecurityCityRef> allowed, @JsonKey(name: SecurityGeoJsonKeys.blocked, fromJson: securityCityListFromJson, toJson: _cityListToJson)  List<SecurityCityRef> blocked)?  $default,) {final _that = this;
switch (_that) {
case _SecurityCityListOption() when $default != null:
return $default(_that.active,_that.treatment,_that.allowed,_that.blocked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SecurityCityListOption extends SecurityCityListOption {
  const _SecurityCityListOption({@JsonKey(name: SecurityGeoJsonKeys.active, fromJson: securityLenientBool) this.active = false, @JsonKey(name: SecurityGeoJsonKeys.treatment, fromJson: securityTreatmentFromJson) this.treatment = SecurityTreatment.block, @JsonKey(name: SecurityGeoJsonKeys.allowed, fromJson: securityCityListFromJson, toJson: _cityAllowedToJson)  List<SecurityCityRef> allowed = const <SecurityCityRef>[], @JsonKey(name: SecurityGeoJsonKeys.blocked, fromJson: securityCityListFromJson, toJson: _cityListToJson)  List<SecurityCityRef> blocked = const <SecurityCityRef>[]}): _allowed = allowed,_blocked = blocked,super._();
  factory _SecurityCityListOption.fromJson(Map<String, dynamic> json) => _$SecurityCityListOptionFromJson(json);

@override@JsonKey(name: SecurityGeoJsonKeys.active, fromJson: securityLenientBool) final  bool active;
@override@JsonKey(name: SecurityGeoJsonKeys.treatment, fromJson: securityTreatmentFromJson) final  SecurityTreatment treatment;
 final  List<SecurityCityRef> _allowed;
@override@JsonKey(name: SecurityGeoJsonKeys.allowed, fromJson: securityCityListFromJson, toJson: _cityAllowedToJson) List<SecurityCityRef> get allowed {
  if (_allowed is EqualUnmodifiableListView) return _allowed;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allowed);
}

 final  List<SecurityCityRef> _blocked;
@override@JsonKey(name: SecurityGeoJsonKeys.blocked, fromJson: securityCityListFromJson, toJson: _cityListToJson) List<SecurityCityRef> get blocked {
  if (_blocked is EqualUnmodifiableListView) return _blocked;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_blocked);
}


/// Create a copy of SecurityCityListOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SecurityCityListOptionCopyWith<_SecurityCityListOption> get copyWith => __$SecurityCityListOptionCopyWithImpl<_SecurityCityListOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SecurityCityListOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SecurityCityListOption&&(identical(other.active, active) || other.active == active)&&(identical(other.treatment, treatment) || other.treatment == treatment)&&const DeepCollectionEquality().equals(other.allowed, _allowed)&&const DeepCollectionEquality().equals(other.blocked, _blocked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,active,treatment,const DeepCollectionEquality().hash(_allowed),const DeepCollectionEquality().hash(_blocked));
}

@override
String toString() {
    return 'SecurityCityListOption(active: $active, treatment: $treatment, allowed: $allowed, blocked: $blocked)';
}


}

/// @nodoc
abstract mixin class _$SecurityCityListOptionCopyWith<$Res> implements $SecurityCityListOptionCopyWith<$Res> {
  factory _$SecurityCityListOptionCopyWith(_SecurityCityListOption value, $Res Function(_SecurityCityListOption) _then) = __$SecurityCityListOptionCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: SecurityGeoJsonKeys.active, fromJson: securityLenientBool) bool active,@JsonKey(name: SecurityGeoJsonKeys.treatment, fromJson: securityTreatmentFromJson) SecurityTreatment treatment,@JsonKey(name: SecurityGeoJsonKeys.allowed, fromJson: securityCityListFromJson, toJson: _cityAllowedToJson) List<SecurityCityRef> allowed,@JsonKey(name: SecurityGeoJsonKeys.blocked, fromJson: securityCityListFromJson, toJson: _cityListToJson) List<SecurityCityRef> blocked
});




}
/// @nodoc
class __$SecurityCityListOptionCopyWithImpl<$Res>
    implements _$SecurityCityListOptionCopyWith<$Res> {
  __$SecurityCityListOptionCopyWithImpl(this._self, this._then);

  final _SecurityCityListOption _self;
  final $Res Function(_SecurityCityListOption) _then;

/// Create a copy of SecurityCityListOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = null,Object? treatment = null,Object? allowed = null,Object? blocked = null,}) {
  return _then(_SecurityCityListOption(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,treatment: null == treatment ? _self.treatment : treatment // ignore: cast_nullable_to_non_nullable
as SecurityTreatment,allowed: null == allowed ? _self._allowed : allowed // ignore: cast_nullable_to_non_nullable
as List<SecurityCityRef>,blocked: null == blocked ? _self._blocked : blocked // ignore: cast_nullable_to_non_nullable
as List<SecurityCityRef>,
  ));
}


}


/// @nodoc
mixin _$SecurityOptions {

 SecurityOption? get phone; SecurityOption? get fingerprint; SecurityOption? get ip; SecurityMinTimeOption? get minTimeInPage; SecurityOption? get unverified;@JsonKey(includeIfNull: false) SecurityOption? get bots;@JsonKey(includeIfNull: false) SecurityBotScoreOption? get botScore;@JsonKey(includeIfNull: false) SecurityOption? get hostingNetwork;@JsonKey(includeIfNull: false) SecurityOption? get visit;@JsonKey(includeIfNull: false) SecurityChallengeOption? get challenge; SecurityOption? get history; SecurityCountriesOption? get countries; SecuritySourcesOption? get sources;/// Let through while a rule hides the store's pages; null = all of them.
@JsonKey(includeIfNull: false) SecurityCrawlersOption? get crawlers;/// Visitor wilaya rule (ISO 3166-2 codes). Omitted from JSON when null;
/// a non-object value parses as null.
@JsonKey(name: SecurityGeoJsonKeys.regions, fromJson: securityGeoListOptionFromJson, includeIfNull: false) SecurityGeoListOption? get regions;/// Visitor city rule (`{name, id?}` entries). Omitted from JSON when null.
@JsonKey(name: SecurityGeoJsonKeys.cities, fromJson: securityCityListOptionFromJson, includeIfNull: false) SecurityCityListOption? get cities;
/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SecurityOptionsCopyWith<SecurityOptions> get copyWith => _$SecurityOptionsCopyWithImpl<SecurityOptions>(this as SecurityOptions, _$identity);

  /// Serializes this SecurityOptions to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SecurityOptions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityOptions&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.fingerprint, _this.fingerprint) || other.fingerprint == _this.fingerprint)&&(identical(other.ip, _this.ip) || other.ip == _this.ip)&&(identical(other.minTimeInPage, _this.minTimeInPage) || other.minTimeInPage == _this.minTimeInPage)&&(identical(other.unverified, _this.unverified) || other.unverified == _this.unverified)&&(identical(other.bots, _this.bots) || other.bots == _this.bots)&&(identical(other.botScore, _this.botScore) || other.botScore == _this.botScore)&&(identical(other.hostingNetwork, _this.hostingNetwork) || other.hostingNetwork == _this.hostingNetwork)&&(identical(other.visit, _this.visit) || other.visit == _this.visit)&&(identical(other.challenge, _this.challenge) || other.challenge == _this.challenge)&&(identical(other.history, _this.history) || other.history == _this.history)&&(identical(other.countries, _this.countries) || other.countries == _this.countries)&&(identical(other.sources, _this.sources) || other.sources == _this.sources)&&(identical(other.crawlers, _this.crawlers) || other.crawlers == _this.crawlers)&&(identical(other.regions, _this.regions) || other.regions == _this.regions)&&(identical(other.cities, _this.cities) || other.cities == _this.cities));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SecurityOptions;
  return Object.hash(runtimeType,_this.phone,_this.fingerprint,_this.ip,_this.minTimeInPage,_this.unverified,_this.bots,_this.botScore,_this.hostingNetwork,_this.visit,_this.challenge,_this.history,_this.countries,_this.sources,_this.crawlers,_this.regions,_this.cities);
}

@override
String toString() {
  final _this = this as SecurityOptions;
  return 'SecurityOptions(phone: ${_this.phone}, fingerprint: ${_this.fingerprint}, ip: ${_this.ip}, minTimeInPage: ${_this.minTimeInPage}, unverified: ${_this.unverified}, bots: ${_this.bots}, botScore: ${_this.botScore}, hostingNetwork: ${_this.hostingNetwork}, visit: ${_this.visit}, challenge: ${_this.challenge}, history: ${_this.history}, countries: ${_this.countries}, sources: ${_this.sources}, crawlers: ${_this.crawlers}, regions: ${_this.regions}, cities: ${_this.cities})';
}


}

/// @nodoc
abstract mixin class $SecurityOptionsCopyWith<$Res>  {
  factory $SecurityOptionsCopyWith(SecurityOptions value, $Res Function(SecurityOptions) _then) = _$SecurityOptionsCopyWithImpl;
@useResult
$Res call({
 SecurityOption? phone, SecurityOption? fingerprint, SecurityOption? ip, SecurityMinTimeOption? minTimeInPage, SecurityOption? unverified,@JsonKey(includeIfNull: false) SecurityOption? bots,@JsonKey(includeIfNull: false) SecurityBotScoreOption? botScore,@JsonKey(includeIfNull: false) SecurityOption? hostingNetwork,@JsonKey(includeIfNull: false) SecurityOption? visit,@JsonKey(includeIfNull: false) SecurityChallengeOption? challenge, SecurityOption? history, SecurityCountriesOption? countries, SecuritySourcesOption? sources,@JsonKey(includeIfNull: false) SecurityCrawlersOption? crawlers,@JsonKey(name: SecurityGeoJsonKeys.regions, fromJson: securityGeoListOptionFromJson, includeIfNull: false) SecurityGeoListOption? regions,@JsonKey(name: SecurityGeoJsonKeys.cities, fromJson: securityCityListOptionFromJson, includeIfNull: false) SecurityCityListOption? cities
});


$SecurityOptionCopyWith<$Res>? get phone;$SecurityOptionCopyWith<$Res>? get fingerprint;$SecurityOptionCopyWith<$Res>? get ip;$SecurityMinTimeOptionCopyWith<$Res>? get minTimeInPage;$SecurityOptionCopyWith<$Res>? get unverified;$SecurityOptionCopyWith<$Res>? get bots;$SecurityBotScoreOptionCopyWith<$Res>? get botScore;$SecurityOptionCopyWith<$Res>? get hostingNetwork;$SecurityOptionCopyWith<$Res>? get visit;$SecurityChallengeOptionCopyWith<$Res>? get challenge;$SecurityOptionCopyWith<$Res>? get history;$SecurityCountriesOptionCopyWith<$Res>? get countries;$SecuritySourcesOptionCopyWith<$Res>? get sources;$SecurityCrawlersOptionCopyWith<$Res>? get crawlers;$SecurityGeoListOptionCopyWith<$Res>? get regions;$SecurityCityListOptionCopyWith<$Res>? get cities;

}
/// @nodoc
class _$SecurityOptionsCopyWithImpl<$Res>
    implements $SecurityOptionsCopyWith<$Res> {
  _$SecurityOptionsCopyWithImpl(this._self, this._then);

  final SecurityOptions _self;
  final $Res Function(SecurityOptions) _then;

/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phone = freezed,Object? fingerprint = freezed,Object? ip = freezed,Object? minTimeInPage = freezed,Object? unverified = freezed,Object? bots = freezed,Object? botScore = freezed,Object? hostingNetwork = freezed,Object? visit = freezed,Object? challenge = freezed,Object? history = freezed,Object? countries = freezed,Object? sources = freezed,Object? crawlers = freezed,Object? regions = freezed,Object? cities = freezed,}) {
  return _then(SecurityOptions(
phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as SecurityOption?,fingerprint: freezed == fingerprint ? _self.fingerprint : fingerprint // ignore: cast_nullable_to_non_nullable
as SecurityOption?,ip: freezed == ip ? _self.ip : ip // ignore: cast_nullable_to_non_nullable
as SecurityOption?,minTimeInPage: freezed == minTimeInPage ? _self.minTimeInPage : minTimeInPage // ignore: cast_nullable_to_non_nullable
as SecurityMinTimeOption?,unverified: freezed == unverified ? _self.unverified : unverified // ignore: cast_nullable_to_non_nullable
as SecurityOption?,bots: freezed == bots ? _self.bots : bots // ignore: cast_nullable_to_non_nullable
as SecurityOption?,botScore: freezed == botScore ? _self.botScore : botScore // ignore: cast_nullable_to_non_nullable
as SecurityBotScoreOption?,hostingNetwork: freezed == hostingNetwork ? _self.hostingNetwork : hostingNetwork // ignore: cast_nullable_to_non_nullable
as SecurityOption?,visit: freezed == visit ? _self.visit : visit // ignore: cast_nullable_to_non_nullable
as SecurityOption?,challenge: freezed == challenge ? _self.challenge : challenge // ignore: cast_nullable_to_non_nullable
as SecurityChallengeOption?,history: freezed == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as SecurityOption?,countries: freezed == countries ? _self.countries : countries // ignore: cast_nullable_to_non_nullable
as SecurityCountriesOption?,sources: freezed == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as SecuritySourcesOption?,crawlers: freezed == crawlers ? _self.crawlers : crawlers // ignore: cast_nullable_to_non_nullable
as SecurityCrawlersOption?,regions: freezed == regions ? _self.regions : regions // ignore: cast_nullable_to_non_nullable
as SecurityGeoListOption?,cities: freezed == cities ? _self.cities : cities // ignore: cast_nullable_to_non_nullable
as SecurityCityListOption?,
  ));
}
/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityOptionCopyWith<$Res>? get phone {
    if (_self.phone == null) {
    return null;
  }

  return $SecurityOptionCopyWith<$Res>(_self.phone!, (value) {
    return _then(_self.copyWith(phone: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityOptionCopyWith<$Res>? get fingerprint {
    if (_self.fingerprint == null) {
    return null;
  }

  return $SecurityOptionCopyWith<$Res>(_self.fingerprint!, (value) {
    return _then(_self.copyWith(fingerprint: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityOptionCopyWith<$Res>? get ip {
    if (_self.ip == null) {
    return null;
  }

  return $SecurityOptionCopyWith<$Res>(_self.ip!, (value) {
    return _then(_self.copyWith(ip: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityMinTimeOptionCopyWith<$Res>? get minTimeInPage {
    if (_self.minTimeInPage == null) {
    return null;
  }

  return $SecurityMinTimeOptionCopyWith<$Res>(_self.minTimeInPage!, (value) {
    return _then(_self.copyWith(minTimeInPage: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityOptionCopyWith<$Res>? get unverified {
    if (_self.unverified == null) {
    return null;
  }

  return $SecurityOptionCopyWith<$Res>(_self.unverified!, (value) {
    return _then(_self.copyWith(unverified: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityOptionCopyWith<$Res>? get bots {
    if (_self.bots == null) {
    return null;
  }

  return $SecurityOptionCopyWith<$Res>(_self.bots!, (value) {
    return _then(_self.copyWith(bots: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityBotScoreOptionCopyWith<$Res>? get botScore {
    if (_self.botScore == null) {
    return null;
  }

  return $SecurityBotScoreOptionCopyWith<$Res>(_self.botScore!, (value) {
    return _then(_self.copyWith(botScore: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityOptionCopyWith<$Res>? get hostingNetwork {
    if (_self.hostingNetwork == null) {
    return null;
  }

  return $SecurityOptionCopyWith<$Res>(_self.hostingNetwork!, (value) {
    return _then(_self.copyWith(hostingNetwork: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityOptionCopyWith<$Res>? get visit {
    if (_self.visit == null) {
    return null;
  }

  return $SecurityOptionCopyWith<$Res>(_self.visit!, (value) {
    return _then(_self.copyWith(visit: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityChallengeOptionCopyWith<$Res>? get challenge {
    if (_self.challenge == null) {
    return null;
  }

  return $SecurityChallengeOptionCopyWith<$Res>(_self.challenge!, (value) {
    return _then(_self.copyWith(challenge: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityOptionCopyWith<$Res>? get history {
    if (_self.history == null) {
    return null;
  }

  return $SecurityOptionCopyWith<$Res>(_self.history!, (value) {
    return _then(_self.copyWith(history: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityCountriesOptionCopyWith<$Res>? get countries {
    if (_self.countries == null) {
    return null;
  }

  return $SecurityCountriesOptionCopyWith<$Res>(_self.countries!, (value) {
    return _then(_self.copyWith(countries: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecuritySourcesOptionCopyWith<$Res>? get sources {
    if (_self.sources == null) {
    return null;
  }

  return $SecuritySourcesOptionCopyWith<$Res>(_self.sources!, (value) {
    return _then(_self.copyWith(sources: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityCrawlersOptionCopyWith<$Res>? get crawlers {
    if (_self.crawlers == null) {
    return null;
  }

  return $SecurityCrawlersOptionCopyWith<$Res>(_self.crawlers!, (value) {
    return _then(_self.copyWith(crawlers: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityGeoListOptionCopyWith<$Res>? get regions {
    if (_self.regions == null) {
    return null;
  }

  return $SecurityGeoListOptionCopyWith<$Res>(_self.regions!, (value) {
    return _then(_self.copyWith(regions: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityCityListOptionCopyWith<$Res>? get cities {
    if (_self.cities == null) {
    return null;
  }

  return $SecurityCityListOptionCopyWith<$Res>(_self.cities!, (value) {
    return _then(_self.copyWith(cities: value));
  });
}
}


/// Adds pattern-matching-related methods to [SecurityOptions].
extension SecurityOptionsPatterns on SecurityOptions {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SecurityOptions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SecurityOptions() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SecurityOptions value)  $default,){
final _that = this;
switch (_that) {
case _SecurityOptions():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SecurityOptions value)?  $default,){
final _that = this;
switch (_that) {
case _SecurityOptions() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SecurityOption? phone,  SecurityOption? fingerprint,  SecurityOption? ip,  SecurityMinTimeOption? minTimeInPage,  SecurityOption? unverified, @JsonKey(includeIfNull: false)  SecurityOption? bots, @JsonKey(includeIfNull: false)  SecurityBotScoreOption? botScore, @JsonKey(includeIfNull: false)  SecurityOption? hostingNetwork, @JsonKey(includeIfNull: false)  SecurityOption? visit, @JsonKey(includeIfNull: false)  SecurityChallengeOption? challenge,  SecurityOption? history,  SecurityCountriesOption? countries,  SecuritySourcesOption? sources, @JsonKey(includeIfNull: false)  SecurityCrawlersOption? crawlers, @JsonKey(name: SecurityGeoJsonKeys.regions, fromJson: securityGeoListOptionFromJson, includeIfNull: false)  SecurityGeoListOption? regions, @JsonKey(name: SecurityGeoJsonKeys.cities, fromJson: securityCityListOptionFromJson, includeIfNull: false)  SecurityCityListOption? cities)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SecurityOptions() when $default != null:
return $default(_that.phone,_that.fingerprint,_that.ip,_that.minTimeInPage,_that.unverified,_that.bots,_that.botScore,_that.hostingNetwork,_that.visit,_that.challenge,_that.history,_that.countries,_that.sources,_that.crawlers,_that.regions,_that.cities);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SecurityOption? phone,  SecurityOption? fingerprint,  SecurityOption? ip,  SecurityMinTimeOption? minTimeInPage,  SecurityOption? unverified, @JsonKey(includeIfNull: false)  SecurityOption? bots, @JsonKey(includeIfNull: false)  SecurityBotScoreOption? botScore, @JsonKey(includeIfNull: false)  SecurityOption? hostingNetwork, @JsonKey(includeIfNull: false)  SecurityOption? visit, @JsonKey(includeIfNull: false)  SecurityChallengeOption? challenge,  SecurityOption? history,  SecurityCountriesOption? countries,  SecuritySourcesOption? sources, @JsonKey(includeIfNull: false)  SecurityCrawlersOption? crawlers, @JsonKey(name: SecurityGeoJsonKeys.regions, fromJson: securityGeoListOptionFromJson, includeIfNull: false)  SecurityGeoListOption? regions, @JsonKey(name: SecurityGeoJsonKeys.cities, fromJson: securityCityListOptionFromJson, includeIfNull: false)  SecurityCityListOption? cities)  $default,) {final _that = this;
switch (_that) {
case _SecurityOptions():
return $default(_that.phone,_that.fingerprint,_that.ip,_that.minTimeInPage,_that.unverified,_that.bots,_that.botScore,_that.hostingNetwork,_that.visit,_that.challenge,_that.history,_that.countries,_that.sources,_that.crawlers,_that.regions,_that.cities);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SecurityOption? phone,  SecurityOption? fingerprint,  SecurityOption? ip,  SecurityMinTimeOption? minTimeInPage,  SecurityOption? unverified, @JsonKey(includeIfNull: false)  SecurityOption? bots, @JsonKey(includeIfNull: false)  SecurityBotScoreOption? botScore, @JsonKey(includeIfNull: false)  SecurityOption? hostingNetwork, @JsonKey(includeIfNull: false)  SecurityOption? visit, @JsonKey(includeIfNull: false)  SecurityChallengeOption? challenge,  SecurityOption? history,  SecurityCountriesOption? countries,  SecuritySourcesOption? sources, @JsonKey(includeIfNull: false)  SecurityCrawlersOption? crawlers, @JsonKey(name: SecurityGeoJsonKeys.regions, fromJson: securityGeoListOptionFromJson, includeIfNull: false)  SecurityGeoListOption? regions, @JsonKey(name: SecurityGeoJsonKeys.cities, fromJson: securityCityListOptionFromJson, includeIfNull: false)  SecurityCityListOption? cities)?  $default,) {final _that = this;
switch (_that) {
case _SecurityOptions() when $default != null:
return $default(_that.phone,_that.fingerprint,_that.ip,_that.minTimeInPage,_that.unverified,_that.bots,_that.botScore,_that.hostingNetwork,_that.visit,_that.challenge,_that.history,_that.countries,_that.sources,_that.crawlers,_that.regions,_that.cities);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SecurityOptions extends SecurityOptions {
  const _SecurityOptions({this.phone, this.fingerprint, this.ip, this.minTimeInPage, this.unverified, @JsonKey(includeIfNull: false) this.bots, @JsonKey(includeIfNull: false) this.botScore, @JsonKey(includeIfNull: false) this.hostingNetwork, @JsonKey(includeIfNull: false) this.visit, @JsonKey(includeIfNull: false) this.challenge, this.history, this.countries, this.sources, @JsonKey(includeIfNull: false) this.crawlers, @JsonKey(name: SecurityGeoJsonKeys.regions, fromJson: securityGeoListOptionFromJson, includeIfNull: false) this.regions, @JsonKey(name: SecurityGeoJsonKeys.cities, fromJson: securityCityListOptionFromJson, includeIfNull: false) this.cities}): super._();
  factory _SecurityOptions.fromJson(Map<String, dynamic> json) => _$SecurityOptionsFromJson(json);

@override final  SecurityOption? phone;
@override final  SecurityOption? fingerprint;
@override final  SecurityOption? ip;
@override final  SecurityMinTimeOption? minTimeInPage;
@override final  SecurityOption? unverified;
@override@JsonKey(includeIfNull: false) final  SecurityOption? bots;
@override@JsonKey(includeIfNull: false) final  SecurityBotScoreOption? botScore;
@override@JsonKey(includeIfNull: false) final  SecurityOption? hostingNetwork;
@override@JsonKey(includeIfNull: false) final  SecurityOption? visit;
@override@JsonKey(includeIfNull: false) final  SecurityChallengeOption? challenge;
@override final  SecurityOption? history;
@override final  SecurityCountriesOption? countries;
@override final  SecuritySourcesOption? sources;
/// Let through while a rule hides the store's pages; null = all of them.
@override@JsonKey(includeIfNull: false) final  SecurityCrawlersOption? crawlers;
/// Visitor wilaya rule (ISO 3166-2 codes). Omitted from JSON when null;
/// a non-object value parses as null.
@override@JsonKey(name: SecurityGeoJsonKeys.regions, fromJson: securityGeoListOptionFromJson, includeIfNull: false) final  SecurityGeoListOption? regions;
/// Visitor city rule (`{name, id?}` entries). Omitted from JSON when null.
@override@JsonKey(name: SecurityGeoJsonKeys.cities, fromJson: securityCityListOptionFromJson, includeIfNull: false) final  SecurityCityListOption? cities;

/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SecurityOptionsCopyWith<_SecurityOptions> get copyWith => __$SecurityOptionsCopyWithImpl<_SecurityOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SecurityOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SecurityOptions&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.fingerprint, fingerprint) || other.fingerprint == fingerprint)&&(identical(other.ip, ip) || other.ip == ip)&&(identical(other.minTimeInPage, minTimeInPage) || other.minTimeInPage == minTimeInPage)&&(identical(other.unverified, unverified) || other.unverified == unverified)&&(identical(other.bots, bots) || other.bots == bots)&&(identical(other.botScore, botScore) || other.botScore == botScore)&&(identical(other.hostingNetwork, hostingNetwork) || other.hostingNetwork == hostingNetwork)&&(identical(other.visit, visit) || other.visit == visit)&&(identical(other.challenge, challenge) || other.challenge == challenge)&&(identical(other.history, history) || other.history == history)&&(identical(other.countries, countries) || other.countries == countries)&&(identical(other.sources, sources) || other.sources == sources)&&(identical(other.crawlers, crawlers) || other.crawlers == crawlers)&&(identical(other.regions, regions) || other.regions == regions)&&(identical(other.cities, cities) || other.cities == cities));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,phone,fingerprint,ip,minTimeInPage,unverified,bots,botScore,hostingNetwork,visit,challenge,history,countries,sources,crawlers,regions,cities);
}

@override
String toString() {
    return 'SecurityOptions(phone: $phone, fingerprint: $fingerprint, ip: $ip, minTimeInPage: $minTimeInPage, unverified: $unverified, bots: $bots, botScore: $botScore, hostingNetwork: $hostingNetwork, visit: $visit, challenge: $challenge, history: $history, countries: $countries, sources: $sources, crawlers: $crawlers, regions: $regions, cities: $cities)';
}


}

/// @nodoc
abstract mixin class _$SecurityOptionsCopyWith<$Res> implements $SecurityOptionsCopyWith<$Res> {
  factory _$SecurityOptionsCopyWith(_SecurityOptions value, $Res Function(_SecurityOptions) _then) = __$SecurityOptionsCopyWithImpl;
@override @useResult
$Res call({
 SecurityOption? phone, SecurityOption? fingerprint, SecurityOption? ip, SecurityMinTimeOption? minTimeInPage, SecurityOption? unverified,@JsonKey(includeIfNull: false) SecurityOption? bots,@JsonKey(includeIfNull: false) SecurityBotScoreOption? botScore,@JsonKey(includeIfNull: false) SecurityOption? hostingNetwork,@JsonKey(includeIfNull: false) SecurityOption? visit,@JsonKey(includeIfNull: false) SecurityChallengeOption? challenge, SecurityOption? history, SecurityCountriesOption? countries, SecuritySourcesOption? sources,@JsonKey(includeIfNull: false) SecurityCrawlersOption? crawlers,@JsonKey(name: SecurityGeoJsonKeys.regions, fromJson: securityGeoListOptionFromJson, includeIfNull: false) SecurityGeoListOption? regions,@JsonKey(name: SecurityGeoJsonKeys.cities, fromJson: securityCityListOptionFromJson, includeIfNull: false) SecurityCityListOption? cities
});


@override $SecurityOptionCopyWith<$Res>? get phone;@override $SecurityOptionCopyWith<$Res>? get fingerprint;@override $SecurityOptionCopyWith<$Res>? get ip;@override $SecurityMinTimeOptionCopyWith<$Res>? get minTimeInPage;@override $SecurityOptionCopyWith<$Res>? get unverified;@override $SecurityOptionCopyWith<$Res>? get bots;@override $SecurityBotScoreOptionCopyWith<$Res>? get botScore;@override $SecurityOptionCopyWith<$Res>? get hostingNetwork;@override $SecurityOptionCopyWith<$Res>? get visit;@override $SecurityChallengeOptionCopyWith<$Res>? get challenge;@override $SecurityOptionCopyWith<$Res>? get history;@override $SecurityCountriesOptionCopyWith<$Res>? get countries;@override $SecuritySourcesOptionCopyWith<$Res>? get sources;@override $SecurityCrawlersOptionCopyWith<$Res>? get crawlers;@override $SecurityGeoListOptionCopyWith<$Res>? get regions;@override $SecurityCityListOptionCopyWith<$Res>? get cities;

}
/// @nodoc
class __$SecurityOptionsCopyWithImpl<$Res>
    implements _$SecurityOptionsCopyWith<$Res> {
  __$SecurityOptionsCopyWithImpl(this._self, this._then);

  final _SecurityOptions _self;
  final $Res Function(_SecurityOptions) _then;

/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phone = freezed,Object? fingerprint = freezed,Object? ip = freezed,Object? minTimeInPage = freezed,Object? unverified = freezed,Object? bots = freezed,Object? botScore = freezed,Object? hostingNetwork = freezed,Object? visit = freezed,Object? challenge = freezed,Object? history = freezed,Object? countries = freezed,Object? sources = freezed,Object? crawlers = freezed,Object? regions = freezed,Object? cities = freezed,}) {
  return _then(_SecurityOptions(
phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as SecurityOption?,fingerprint: freezed == fingerprint ? _self.fingerprint : fingerprint // ignore: cast_nullable_to_non_nullable
as SecurityOption?,ip: freezed == ip ? _self.ip : ip // ignore: cast_nullable_to_non_nullable
as SecurityOption?,minTimeInPage: freezed == minTimeInPage ? _self.minTimeInPage : minTimeInPage // ignore: cast_nullable_to_non_nullable
as SecurityMinTimeOption?,unverified: freezed == unverified ? _self.unverified : unverified // ignore: cast_nullable_to_non_nullable
as SecurityOption?,bots: freezed == bots ? _self.bots : bots // ignore: cast_nullable_to_non_nullable
as SecurityOption?,botScore: freezed == botScore ? _self.botScore : botScore // ignore: cast_nullable_to_non_nullable
as SecurityBotScoreOption?,hostingNetwork: freezed == hostingNetwork ? _self.hostingNetwork : hostingNetwork // ignore: cast_nullable_to_non_nullable
as SecurityOption?,visit: freezed == visit ? _self.visit : visit // ignore: cast_nullable_to_non_nullable
as SecurityOption?,challenge: freezed == challenge ? _self.challenge : challenge // ignore: cast_nullable_to_non_nullable
as SecurityChallengeOption?,history: freezed == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as SecurityOption?,countries: freezed == countries ? _self.countries : countries // ignore: cast_nullable_to_non_nullable
as SecurityCountriesOption?,sources: freezed == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as SecuritySourcesOption?,crawlers: freezed == crawlers ? _self.crawlers : crawlers // ignore: cast_nullable_to_non_nullable
as SecurityCrawlersOption?,regions: freezed == regions ? _self.regions : regions // ignore: cast_nullable_to_non_nullable
as SecurityGeoListOption?,cities: freezed == cities ? _self.cities : cities // ignore: cast_nullable_to_non_nullable
as SecurityCityListOption?,
  ));
}

/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityOptionCopyWith<$Res>? get phone {
    if (_self.phone == null) {
    return null;
  }

  return $SecurityOptionCopyWith<$Res>(_self.phone!, (value) {
    return _then(_self.copyWith(phone: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityOptionCopyWith<$Res>? get fingerprint {
    if (_self.fingerprint == null) {
    return null;
  }

  return $SecurityOptionCopyWith<$Res>(_self.fingerprint!, (value) {
    return _then(_self.copyWith(fingerprint: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityOptionCopyWith<$Res>? get ip {
    if (_self.ip == null) {
    return null;
  }

  return $SecurityOptionCopyWith<$Res>(_self.ip!, (value) {
    return _then(_self.copyWith(ip: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityMinTimeOptionCopyWith<$Res>? get minTimeInPage {
    if (_self.minTimeInPage == null) {
    return null;
  }

  return $SecurityMinTimeOptionCopyWith<$Res>(_self.minTimeInPage!, (value) {
    return _then(_self.copyWith(minTimeInPage: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityOptionCopyWith<$Res>? get unverified {
    if (_self.unverified == null) {
    return null;
  }

  return $SecurityOptionCopyWith<$Res>(_self.unverified!, (value) {
    return _then(_self.copyWith(unverified: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityOptionCopyWith<$Res>? get bots {
    if (_self.bots == null) {
    return null;
  }

  return $SecurityOptionCopyWith<$Res>(_self.bots!, (value) {
    return _then(_self.copyWith(bots: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityBotScoreOptionCopyWith<$Res>? get botScore {
    if (_self.botScore == null) {
    return null;
  }

  return $SecurityBotScoreOptionCopyWith<$Res>(_self.botScore!, (value) {
    return _then(_self.copyWith(botScore: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityOptionCopyWith<$Res>? get hostingNetwork {
    if (_self.hostingNetwork == null) {
    return null;
  }

  return $SecurityOptionCopyWith<$Res>(_self.hostingNetwork!, (value) {
    return _then(_self.copyWith(hostingNetwork: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityOptionCopyWith<$Res>? get visit {
    if (_self.visit == null) {
    return null;
  }

  return $SecurityOptionCopyWith<$Res>(_self.visit!, (value) {
    return _then(_self.copyWith(visit: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityChallengeOptionCopyWith<$Res>? get challenge {
    if (_self.challenge == null) {
    return null;
  }

  return $SecurityChallengeOptionCopyWith<$Res>(_self.challenge!, (value) {
    return _then(_self.copyWith(challenge: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityOptionCopyWith<$Res>? get history {
    if (_self.history == null) {
    return null;
  }

  return $SecurityOptionCopyWith<$Res>(_self.history!, (value) {
    return _then(_self.copyWith(history: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityCountriesOptionCopyWith<$Res>? get countries {
    if (_self.countries == null) {
    return null;
  }

  return $SecurityCountriesOptionCopyWith<$Res>(_self.countries!, (value) {
    return _then(_self.copyWith(countries: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecuritySourcesOptionCopyWith<$Res>? get sources {
    if (_self.sources == null) {
    return null;
  }

  return $SecuritySourcesOptionCopyWith<$Res>(_self.sources!, (value) {
    return _then(_self.copyWith(sources: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityCrawlersOptionCopyWith<$Res>? get crawlers {
    if (_self.crawlers == null) {
    return null;
  }

  return $SecurityCrawlersOptionCopyWith<$Res>(_self.crawlers!, (value) {
    return _then(_self.copyWith(crawlers: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityGeoListOptionCopyWith<$Res>? get regions {
    if (_self.regions == null) {
    return null;
  }

  return $SecurityGeoListOptionCopyWith<$Res>(_self.regions!, (value) {
    return _then(_self.copyWith(regions: value));
  });
}/// Create a copy of SecurityOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityCityListOptionCopyWith<$Res>? get cities {
    if (_self.cities == null) {
    return null;
  }

  return $SecurityCityListOptionCopyWith<$Res>(_self.cities!, (value) {
    return _then(_self.copyWith(cities: value));
  });
}
}


/// @nodoc
mixin _$SecurityIntegration {

 bool get active; SecurityOptions? get options; Map<String, dynamic> get metadata;/// Read-only visitor-location status from the backend (`'live' | 'off'`;
/// missing / unknown = [SecurityGeoStatus.off]). Never written back:
/// excluded from [toJson] so store updates cannot send it. PROVISIONAL
/// until the backend sends the final shape.
@JsonKey(name: SecurityGeoJsonKeys.geoStatus, fromJson: securityGeoStatusFromJson, includeToJson: false) SecurityGeoStatus get geoStatus;
/// Create a copy of SecurityIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SecurityIntegrationCopyWith<SecurityIntegration> get copyWith => _$SecurityIntegrationCopyWithImpl<SecurityIntegration>(this as SecurityIntegration, _$identity);

  /// Serializes this SecurityIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SecurityIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityIntegration&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.options, _this.options) || other.options == _this.options)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata)&&(identical(other.geoStatus, _this.geoStatus) || other.geoStatus == _this.geoStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SecurityIntegration;
  return Object.hash(runtimeType,_this.active,_this.options,const DeepCollectionEquality().hash(_this.metadata),_this.geoStatus);
}

@override
String toString() {
  final _this = this as SecurityIntegration;
  return 'SecurityIntegration(active: ${_this.active}, options: ${_this.options}, metadata: ${_this.metadata}, geoStatus: ${_this.geoStatus})';
}


}

/// @nodoc
abstract mixin class $SecurityIntegrationCopyWith<$Res>  {
  factory $SecurityIntegrationCopyWith(SecurityIntegration value, $Res Function(SecurityIntegration) _then) = _$SecurityIntegrationCopyWithImpl;
@useResult
$Res call({
 bool active, SecurityOptions? options, Map<String, dynamic> metadata,@JsonKey(name: SecurityGeoJsonKeys.geoStatus, fromJson: securityGeoStatusFromJson, includeToJson: false) SecurityGeoStatus geoStatus
});


$SecurityOptionsCopyWith<$Res>? get options;

}
/// @nodoc
class _$SecurityIntegrationCopyWithImpl<$Res>
    implements $SecurityIntegrationCopyWith<$Res> {
  _$SecurityIntegrationCopyWithImpl(this._self, this._then);

  final SecurityIntegration _self;
  final $Res Function(SecurityIntegration) _then;

/// Create a copy of SecurityIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = null,Object? options = freezed,Object? metadata = null,Object? geoStatus = null,}) {
  return _then(SecurityIntegration(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,options: freezed == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as SecurityOptions?,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,geoStatus: null == geoStatus ? _self.geoStatus : geoStatus // ignore: cast_nullable_to_non_nullable
as SecurityGeoStatus,
  ));
}
/// Create a copy of SecurityIntegration
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityOptionsCopyWith<$Res>? get options {
    if (_self.options == null) {
    return null;
  }

  return $SecurityOptionsCopyWith<$Res>(_self.options!, (value) {
    return _then(_self.copyWith(options: value));
  });
}
}


/// Adds pattern-matching-related methods to [SecurityIntegration].
extension SecurityIntegrationPatterns on SecurityIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SecurityIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SecurityIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SecurityIntegration value)  $default,){
final _that = this;
switch (_that) {
case _SecurityIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SecurityIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _SecurityIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool active,  SecurityOptions? options,  Map<String, dynamic> metadata, @JsonKey(name: SecurityGeoJsonKeys.geoStatus, fromJson: securityGeoStatusFromJson, includeToJson: false)  SecurityGeoStatus geoStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SecurityIntegration() when $default != null:
return $default(_that.active,_that.options,_that.metadata,_that.geoStatus);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool active,  SecurityOptions? options,  Map<String, dynamic> metadata, @JsonKey(name: SecurityGeoJsonKeys.geoStatus, fromJson: securityGeoStatusFromJson, includeToJson: false)  SecurityGeoStatus geoStatus)  $default,) {final _that = this;
switch (_that) {
case _SecurityIntegration():
return $default(_that.active,_that.options,_that.metadata,_that.geoStatus);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool active,  SecurityOptions? options,  Map<String, dynamic> metadata, @JsonKey(name: SecurityGeoJsonKeys.geoStatus, fromJson: securityGeoStatusFromJson, includeToJson: false)  SecurityGeoStatus geoStatus)?  $default,) {final _that = this;
switch (_that) {
case _SecurityIntegration() when $default != null:
return $default(_that.active,_that.options,_that.metadata,_that.geoStatus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SecurityIntegration extends SecurityIntegration {
  const _SecurityIntegration({this.active = false, this.options,  Map<String, dynamic> metadata = const {}, @JsonKey(name: SecurityGeoJsonKeys.geoStatus, fromJson: securityGeoStatusFromJson, includeToJson: false) this.geoStatus = SecurityGeoStatus.off}): _metadata = metadata,super._();
  factory _SecurityIntegration.fromJson(Map<String, dynamic> json) => _$SecurityIntegrationFromJson(json);

@override@JsonKey() final  bool active;
@override final  SecurityOptions? options;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}

/// Read-only visitor-location status from the backend (`'live' | 'off'`;
/// missing / unknown = [SecurityGeoStatus.off]). Never written back:
/// excluded from [toJson] so store updates cannot send it. PROVISIONAL
/// until the backend sends the final shape.
@override@JsonKey(name: SecurityGeoJsonKeys.geoStatus, fromJson: securityGeoStatusFromJson, includeToJson: false) final  SecurityGeoStatus geoStatus;

/// Create a copy of SecurityIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SecurityIntegrationCopyWith<_SecurityIntegration> get copyWith => __$SecurityIntegrationCopyWithImpl<_SecurityIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SecurityIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SecurityIntegration&&(identical(other.active, active) || other.active == active)&&(identical(other.options, options) || other.options == options)&&const DeepCollectionEquality().equals(other.metadata, _metadata)&&(identical(other.geoStatus, geoStatus) || other.geoStatus == geoStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,active,options,const DeepCollectionEquality().hash(_metadata),geoStatus);
}

@override
String toString() {
    return 'SecurityIntegration(active: $active, options: $options, metadata: $metadata, geoStatus: $geoStatus)';
}


}

/// @nodoc
abstract mixin class _$SecurityIntegrationCopyWith<$Res> implements $SecurityIntegrationCopyWith<$Res> {
  factory _$SecurityIntegrationCopyWith(_SecurityIntegration value, $Res Function(_SecurityIntegration) _then) = __$SecurityIntegrationCopyWithImpl;
@override @useResult
$Res call({
 bool active, SecurityOptions? options, Map<String, dynamic> metadata,@JsonKey(name: SecurityGeoJsonKeys.geoStatus, fromJson: securityGeoStatusFromJson, includeToJson: false) SecurityGeoStatus geoStatus
});


@override $SecurityOptionsCopyWith<$Res>? get options;

}
/// @nodoc
class __$SecurityIntegrationCopyWithImpl<$Res>
    implements _$SecurityIntegrationCopyWith<$Res> {
  __$SecurityIntegrationCopyWithImpl(this._self, this._then);

  final _SecurityIntegration _self;
  final $Res Function(_SecurityIntegration) _then;

/// Create a copy of SecurityIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = null,Object? options = freezed,Object? metadata = null,Object? geoStatus = null,}) {
  return _then(_SecurityIntegration(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,options: freezed == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as SecurityOptions?,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,geoStatus: null == geoStatus ? _self.geoStatus : geoStatus // ignore: cast_nullable_to_non_nullable
as SecurityGeoStatus,
  ));
}

/// Create a copy of SecurityIntegration
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SecurityOptionsCopyWith<$Res>? get options {
    if (_self.options == null) {
    return null;
  }

  return $SecurityOptionsCopyWith<$Res>(_self.options!, (value) {
    return _then(_self.copyWith(options: value));
  });
}
}


/// @nodoc
mixin _$StoreInventoryIntegration {

 bool get active; Map<String, dynamic> get metadata;
/// Create a copy of StoreInventoryIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoreInventoryIntegrationCopyWith<StoreInventoryIntegration> get copyWith => _$StoreInventoryIntegrationCopyWithImpl<StoreInventoryIntegration>(this as StoreInventoryIntegration, _$identity);

  /// Serializes this StoreInventoryIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StoreInventoryIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoreInventoryIntegration&&(identical(other.active, _this.active) || other.active == _this.active)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StoreInventoryIntegration;
  return Object.hash(runtimeType,_this.active,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as StoreInventoryIntegration;
  return 'StoreInventoryIntegration(active: ${_this.active}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $StoreInventoryIntegrationCopyWith<$Res>  {
  factory $StoreInventoryIntegrationCopyWith(StoreInventoryIntegration value, $Res Function(StoreInventoryIntegration) _then) = _$StoreInventoryIntegrationCopyWithImpl;
@useResult
$Res call({
 bool active, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$StoreInventoryIntegrationCopyWithImpl<$Res>
    implements $StoreInventoryIntegrationCopyWith<$Res> {
  _$StoreInventoryIntegrationCopyWithImpl(this._self, this._then);

  final StoreInventoryIntegration _self;
  final $Res Function(StoreInventoryIntegration) _then;

/// Create a copy of StoreInventoryIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = null,Object? metadata = null,}) {
  return _then(StoreInventoryIntegration(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [StoreInventoryIntegration].
extension StoreInventoryIntegrationPatterns on StoreInventoryIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoreInventoryIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoreInventoryIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoreInventoryIntegration value)  $default,){
final _that = this;
switch (_that) {
case _StoreInventoryIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoreInventoryIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _StoreInventoryIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool active,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoreInventoryIntegration() when $default != null:
return $default(_that.active,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool active,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _StoreInventoryIntegration():
return $default(_that.active,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool active,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _StoreInventoryIntegration() when $default != null:
return $default(_that.active,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StoreInventoryIntegration extends StoreInventoryIntegration {
  const _StoreInventoryIntegration({this.active = false,  Map<String, dynamic> metadata = const {}}): _metadata = metadata,super._();
  factory _StoreInventoryIntegration.fromJson(Map<String, dynamic> json) => _$StoreInventoryIntegrationFromJson(json);

@override@JsonKey() final  bool active;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of StoreInventoryIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoreInventoryIntegrationCopyWith<_StoreInventoryIntegration> get copyWith => __$StoreInventoryIntegrationCopyWithImpl<_StoreInventoryIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoreInventoryIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoreInventoryIntegration&&(identical(other.active, active) || other.active == active)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,active,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'StoreInventoryIntegration(active: $active, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$StoreInventoryIntegrationCopyWith<$Res> implements $StoreInventoryIntegrationCopyWith<$Res> {
  factory _$StoreInventoryIntegrationCopyWith(_StoreInventoryIntegration value, $Res Function(_StoreInventoryIntegration) _then) = __$StoreInventoryIntegrationCopyWithImpl;
@override @useResult
$Res call({
 bool active, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$StoreInventoryIntegrationCopyWithImpl<$Res>
    implements _$StoreInventoryIntegrationCopyWith<$Res> {
  __$StoreInventoryIntegrationCopyWithImpl(this._self, this._then);

  final _StoreInventoryIntegration _self;
  final $Res Function(_StoreInventoryIntegration) _then;

/// Create a copy of StoreInventoryIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = null,Object? metadata = null,}) {
  return _then(_StoreInventoryIntegration(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$StoreFinanceIntegration {

 bool get active; Map<String, dynamic> get metadata;
/// Create a copy of StoreFinanceIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoreFinanceIntegrationCopyWith<StoreFinanceIntegration> get copyWith => _$StoreFinanceIntegrationCopyWithImpl<StoreFinanceIntegration>(this as StoreFinanceIntegration, _$identity);

  /// Serializes this StoreFinanceIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StoreFinanceIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoreFinanceIntegration&&(identical(other.active, _this.active) || other.active == _this.active)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StoreFinanceIntegration;
  return Object.hash(runtimeType,_this.active,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as StoreFinanceIntegration;
  return 'StoreFinanceIntegration(active: ${_this.active}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $StoreFinanceIntegrationCopyWith<$Res>  {
  factory $StoreFinanceIntegrationCopyWith(StoreFinanceIntegration value, $Res Function(StoreFinanceIntegration) _then) = _$StoreFinanceIntegrationCopyWithImpl;
@useResult
$Res call({
 bool active, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$StoreFinanceIntegrationCopyWithImpl<$Res>
    implements $StoreFinanceIntegrationCopyWith<$Res> {
  _$StoreFinanceIntegrationCopyWithImpl(this._self, this._then);

  final StoreFinanceIntegration _self;
  final $Res Function(StoreFinanceIntegration) _then;

/// Create a copy of StoreFinanceIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = null,Object? metadata = null,}) {
  return _then(StoreFinanceIntegration(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [StoreFinanceIntegration].
extension StoreFinanceIntegrationPatterns on StoreFinanceIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoreFinanceIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoreFinanceIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoreFinanceIntegration value)  $default,){
final _that = this;
switch (_that) {
case _StoreFinanceIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoreFinanceIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _StoreFinanceIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool active,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoreFinanceIntegration() when $default != null:
return $default(_that.active,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool active,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _StoreFinanceIntegration():
return $default(_that.active,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool active,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _StoreFinanceIntegration() when $default != null:
return $default(_that.active,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StoreFinanceIntegration extends StoreFinanceIntegration {
  const _StoreFinanceIntegration({this.active = false,  Map<String, dynamic> metadata = const {}}): _metadata = metadata,super._();
  factory _StoreFinanceIntegration.fromJson(Map<String, dynamic> json) => _$StoreFinanceIntegrationFromJson(json);

@override@JsonKey() final  bool active;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of StoreFinanceIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoreFinanceIntegrationCopyWith<_StoreFinanceIntegration> get copyWith => __$StoreFinanceIntegrationCopyWithImpl<_StoreFinanceIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoreFinanceIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoreFinanceIntegration&&(identical(other.active, active) || other.active == active)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,active,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'StoreFinanceIntegration(active: $active, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$StoreFinanceIntegrationCopyWith<$Res> implements $StoreFinanceIntegrationCopyWith<$Res> {
  factory _$StoreFinanceIntegrationCopyWith(_StoreFinanceIntegration value, $Res Function(_StoreFinanceIntegration) _then) = __$StoreFinanceIntegrationCopyWithImpl;
@override @useResult
$Res call({
 bool active, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$StoreFinanceIntegrationCopyWithImpl<$Res>
    implements _$StoreFinanceIntegrationCopyWith<$Res> {
  __$StoreFinanceIntegrationCopyWithImpl(this._self, this._then);

  final _StoreFinanceIntegration _self;
  final $Res Function(_StoreFinanceIntegration) _then;

/// Create a copy of StoreFinanceIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = null,Object? metadata = null,}) {
  return _then(_StoreFinanceIntegration(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$StorePosIntegration {

 bool get active; Map<String, dynamic> get metadata;
/// Create a copy of StorePosIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorePosIntegrationCopyWith<StorePosIntegration> get copyWith => _$StorePosIntegrationCopyWithImpl<StorePosIntegration>(this as StorePosIntegration, _$identity);

  /// Serializes this StorePosIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorePosIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorePosIntegration&&(identical(other.active, _this.active) || other.active == _this.active)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorePosIntegration;
  return Object.hash(runtimeType,_this.active,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as StorePosIntegration;
  return 'StorePosIntegration(active: ${_this.active}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $StorePosIntegrationCopyWith<$Res>  {
  factory $StorePosIntegrationCopyWith(StorePosIntegration value, $Res Function(StorePosIntegration) _then) = _$StorePosIntegrationCopyWithImpl;
@useResult
$Res call({
 bool active, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$StorePosIntegrationCopyWithImpl<$Res>
    implements $StorePosIntegrationCopyWith<$Res> {
  _$StorePosIntegrationCopyWithImpl(this._self, this._then);

  final StorePosIntegration _self;
  final $Res Function(StorePosIntegration) _then;

/// Create a copy of StorePosIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = null,Object? metadata = null,}) {
  return _then(StorePosIntegration(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [StorePosIntegration].
extension StorePosIntegrationPatterns on StorePosIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorePosIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorePosIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorePosIntegration value)  $default,){
final _that = this;
switch (_that) {
case _StorePosIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorePosIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _StorePosIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool active,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorePosIntegration() when $default != null:
return $default(_that.active,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool active,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _StorePosIntegration():
return $default(_that.active,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool active,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _StorePosIntegration() when $default != null:
return $default(_that.active,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorePosIntegration extends StorePosIntegration {
  const _StorePosIntegration({this.active = false,  Map<String, dynamic> metadata = const {}}): _metadata = metadata,super._();
  factory _StorePosIntegration.fromJson(Map<String, dynamic> json) => _$StorePosIntegrationFromJson(json);

@override@JsonKey() final  bool active;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of StorePosIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorePosIntegrationCopyWith<_StorePosIntegration> get copyWith => __$StorePosIntegrationCopyWithImpl<_StorePosIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorePosIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorePosIntegration&&(identical(other.active, active) || other.active == active)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,active,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'StorePosIntegration(active: $active, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$StorePosIntegrationCopyWith<$Res> implements $StorePosIntegrationCopyWith<$Res> {
  factory _$StorePosIntegrationCopyWith(_StorePosIntegration value, $Res Function(_StorePosIntegration) _then) = __$StorePosIntegrationCopyWithImpl;
@override @useResult
$Res call({
 bool active, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$StorePosIntegrationCopyWithImpl<$Res>
    implements _$StorePosIntegrationCopyWith<$Res> {
  __$StorePosIntegrationCopyWithImpl(this._self, this._then);

  final _StorePosIntegration _self;
  final $Res Function(_StorePosIntegration) _then;

/// Create a copy of StorePosIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = null,Object? metadata = null,}) {
  return _then(_StorePosIntegration(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$GoogleSheetsColumn {

 String? get field; String get name; bool get enabled; dynamic get defaultValue;
/// Create a copy of GoogleSheetsColumn
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoogleSheetsColumnCopyWith<GoogleSheetsColumn> get copyWith => _$GoogleSheetsColumnCopyWithImpl<GoogleSheetsColumn>(this as GoogleSheetsColumn, _$identity);

  /// Serializes this GoogleSheetsColumn to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GoogleSheetsColumn;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoogleSheetsColumn&&(identical(other.field, _this.field) || other.field == _this.field)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&const DeepCollectionEquality().equals(other.defaultValue, _this.defaultValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GoogleSheetsColumn;
  return Object.hash(runtimeType,_this.field,_this.name,_this.enabled,const DeepCollectionEquality().hash(_this.defaultValue));
}

@override
String toString() {
  final _this = this as GoogleSheetsColumn;
  return 'GoogleSheetsColumn(field: ${_this.field}, name: ${_this.name}, enabled: ${_this.enabled}, defaultValue: ${_this.defaultValue})';
}


}

/// @nodoc
abstract mixin class $GoogleSheetsColumnCopyWith<$Res>  {
  factory $GoogleSheetsColumnCopyWith(GoogleSheetsColumn value, $Res Function(GoogleSheetsColumn) _then) = _$GoogleSheetsColumnCopyWithImpl;
@useResult
$Res call({
 String? field, String name, bool enabled, dynamic defaultValue
});




}
/// @nodoc
class _$GoogleSheetsColumnCopyWithImpl<$Res>
    implements $GoogleSheetsColumnCopyWith<$Res> {
  _$GoogleSheetsColumnCopyWithImpl(this._self, this._then);

  final GoogleSheetsColumn _self;
  final $Res Function(GoogleSheetsColumn) _then;

/// Create a copy of GoogleSheetsColumn
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? field = freezed,Object? name = null,Object? enabled = null,Object? defaultValue = freezed,}) {
  return _then(GoogleSheetsColumn(
field: freezed == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,defaultValue: freezed == defaultValue ? _self.defaultValue : defaultValue // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}

}


/// Adds pattern-matching-related methods to [GoogleSheetsColumn].
extension GoogleSheetsColumnPatterns on GoogleSheetsColumn {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GoogleSheetsColumn value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GoogleSheetsColumn() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GoogleSheetsColumn value)  $default,){
final _that = this;
switch (_that) {
case _GoogleSheetsColumn():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GoogleSheetsColumn value)?  $default,){
final _that = this;
switch (_that) {
case _GoogleSheetsColumn() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? field,  String name,  bool enabled,  dynamic defaultValue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GoogleSheetsColumn() when $default != null:
return $default(_that.field,_that.name,_that.enabled,_that.defaultValue);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? field,  String name,  bool enabled,  dynamic defaultValue)  $default,) {final _that = this;
switch (_that) {
case _GoogleSheetsColumn():
return $default(_that.field,_that.name,_that.enabled,_that.defaultValue);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? field,  String name,  bool enabled,  dynamic defaultValue)?  $default,) {final _that = this;
switch (_that) {
case _GoogleSheetsColumn() when $default != null:
return $default(_that.field,_that.name,_that.enabled,_that.defaultValue);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GoogleSheetsColumn implements GoogleSheetsColumn {
  const _GoogleSheetsColumn({required this.field, required this.name, required this.enabled, this.defaultValue});
  factory _GoogleSheetsColumn.fromJson(Map<String, dynamic> json) => _$GoogleSheetsColumnFromJson(json);

@override final  String? field;
@override final  String name;
@override final  bool enabled;
@override final  dynamic defaultValue;

/// Create a copy of GoogleSheetsColumn
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GoogleSheetsColumnCopyWith<_GoogleSheetsColumn> get copyWith => __$GoogleSheetsColumnCopyWithImpl<_GoogleSheetsColumn>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GoogleSheetsColumnToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GoogleSheetsColumn&&(identical(other.field, field) || other.field == field)&&(identical(other.name, name) || other.name == name)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&const DeepCollectionEquality().equals(other.defaultValue, defaultValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,field,name,enabled,const DeepCollectionEquality().hash(defaultValue));
}

@override
String toString() {
    return 'GoogleSheetsColumn(field: $field, name: $name, enabled: $enabled, defaultValue: $defaultValue)';
}


}

/// @nodoc
abstract mixin class _$GoogleSheetsColumnCopyWith<$Res> implements $GoogleSheetsColumnCopyWith<$Res> {
  factory _$GoogleSheetsColumnCopyWith(_GoogleSheetsColumn value, $Res Function(_GoogleSheetsColumn) _then) = __$GoogleSheetsColumnCopyWithImpl;
@override @useResult
$Res call({
 String? field, String name, bool enabled, dynamic defaultValue
});




}
/// @nodoc
class __$GoogleSheetsColumnCopyWithImpl<$Res>
    implements _$GoogleSheetsColumnCopyWith<$Res> {
  __$GoogleSheetsColumnCopyWithImpl(this._self, this._then);

  final _GoogleSheetsColumn _self;
  final $Res Function(_GoogleSheetsColumn) _then;

/// Create a copy of GoogleSheetsColumn
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? field = freezed,Object? name = null,Object? enabled = null,Object? defaultValue = freezed,}) {
  return _then(_GoogleSheetsColumn(
field: freezed == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,defaultValue: freezed == defaultValue ? _self.defaultValue : defaultValue // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}


/// @nodoc
mixin _$GoogleSheetsIntegration {

 String? get id; String? get name; bool get active; Map<String, dynamic>? get oauth2; List<GoogleSheetsColumn>? get columns; Map<String, dynamic> get metadata;/// When true, draft (abandoned-cart) orders are written to a dedicated
/// tab ([draftSheetName]) instead of the main tab ([name]). Once the
/// order leaves the draft status (e.g. becomes pending), its row is
/// removed from the draft tab and inserted into the main tab.
/// Disabled by default.
 bool get draftSheetEnabled;/// Tab title used for draft orders when [draftSheetEnabled] is true.
/// Falls back to [defaultDraftSheetName] when null/empty.
 String? get draftSheetName;
/// Create a copy of GoogleSheetsIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoogleSheetsIntegrationCopyWith<GoogleSheetsIntegration> get copyWith => _$GoogleSheetsIntegrationCopyWithImpl<GoogleSheetsIntegration>(this as GoogleSheetsIntegration, _$identity);

  /// Serializes this GoogleSheetsIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GoogleSheetsIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoogleSheetsIntegration&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.active, _this.active) || other.active == _this.active)&&const DeepCollectionEquality().equals(other.oauth2, _this.oauth2)&&const DeepCollectionEquality().equals(other.columns, _this.columns)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata)&&(identical(other.draftSheetEnabled, _this.draftSheetEnabled) || other.draftSheetEnabled == _this.draftSheetEnabled)&&(identical(other.draftSheetName, _this.draftSheetName) || other.draftSheetName == _this.draftSheetName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GoogleSheetsIntegration;
  return Object.hash(runtimeType,_this.id,_this.name,_this.active,const DeepCollectionEquality().hash(_this.oauth2),const DeepCollectionEquality().hash(_this.columns),const DeepCollectionEquality().hash(_this.metadata),_this.draftSheetEnabled,_this.draftSheetName);
}

@override
String toString() {
  final _this = this as GoogleSheetsIntegration;
  return 'GoogleSheetsIntegration(id: ${_this.id}, name: ${_this.name}, active: ${_this.active}, oauth2: ${_this.oauth2}, columns: ${_this.columns}, metadata: ${_this.metadata}, draftSheetEnabled: ${_this.draftSheetEnabled}, draftSheetName: ${_this.draftSheetName})';
}


}

/// @nodoc
abstract mixin class $GoogleSheetsIntegrationCopyWith<$Res>  {
  factory $GoogleSheetsIntegrationCopyWith(GoogleSheetsIntegration value, $Res Function(GoogleSheetsIntegration) _then) = _$GoogleSheetsIntegrationCopyWithImpl;
@useResult
$Res call({
 String? id, String? name, bool active, Map<String, dynamic>? oauth2, List<GoogleSheetsColumn>? columns, Map<String, dynamic> metadata, bool draftSheetEnabled, String? draftSheetName
});




}
/// @nodoc
class _$GoogleSheetsIntegrationCopyWithImpl<$Res>
    implements $GoogleSheetsIntegrationCopyWith<$Res> {
  _$GoogleSheetsIntegrationCopyWithImpl(this._self, this._then);

  final GoogleSheetsIntegration _self;
  final $Res Function(GoogleSheetsIntegration) _then;

/// Create a copy of GoogleSheetsIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? active = null,Object? oauth2 = freezed,Object? columns = freezed,Object? metadata = null,Object? draftSheetEnabled = null,Object? draftSheetName = freezed,}) {
  return _then(GoogleSheetsIntegration(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,oauth2: freezed == oauth2 ? _self.oauth2 : oauth2 // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,columns: freezed == columns ? _self.columns : columns // ignore: cast_nullable_to_non_nullable
as List<GoogleSheetsColumn>?,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,draftSheetEnabled: null == draftSheetEnabled ? _self.draftSheetEnabled : draftSheetEnabled // ignore: cast_nullable_to_non_nullable
as bool,draftSheetName: freezed == draftSheetName ? _self.draftSheetName : draftSheetName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [GoogleSheetsIntegration].
extension GoogleSheetsIntegrationPatterns on GoogleSheetsIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GoogleSheetsIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GoogleSheetsIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GoogleSheetsIntegration value)  $default,){
final _that = this;
switch (_that) {
case _GoogleSheetsIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GoogleSheetsIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _GoogleSheetsIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? name,  bool active,  Map<String, dynamic>? oauth2,  List<GoogleSheetsColumn>? columns,  Map<String, dynamic> metadata,  bool draftSheetEnabled,  String? draftSheetName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GoogleSheetsIntegration() when $default != null:
return $default(_that.id,_that.name,_that.active,_that.oauth2,_that.columns,_that.metadata,_that.draftSheetEnabled,_that.draftSheetName);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? name,  bool active,  Map<String, dynamic>? oauth2,  List<GoogleSheetsColumn>? columns,  Map<String, dynamic> metadata,  bool draftSheetEnabled,  String? draftSheetName)  $default,) {final _that = this;
switch (_that) {
case _GoogleSheetsIntegration():
return $default(_that.id,_that.name,_that.active,_that.oauth2,_that.columns,_that.metadata,_that.draftSheetEnabled,_that.draftSheetName);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? name,  bool active,  Map<String, dynamic>? oauth2,  List<GoogleSheetsColumn>? columns,  Map<String, dynamic> metadata,  bool draftSheetEnabled,  String? draftSheetName)?  $default,) {final _that = this;
switch (_that) {
case _GoogleSheetsIntegration() when $default != null:
return $default(_that.id,_that.name,_that.active,_that.oauth2,_that.columns,_that.metadata,_that.draftSheetEnabled,_that.draftSheetName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GoogleSheetsIntegration implements GoogleSheetsIntegration {
  const _GoogleSheetsIntegration({this.id, this.name, this.active = true,  Map<String, dynamic>? oauth2,  List<GoogleSheetsColumn>? columns = defaultOrderColumns,  Map<String, dynamic> metadata = const {}, this.draftSheetEnabled = false, this.draftSheetName}): _oauth2 = oauth2,_columns = columns,_metadata = metadata;
  factory _GoogleSheetsIntegration.fromJson(Map<String, dynamic> json) => _$GoogleSheetsIntegrationFromJson(json);

@override final  String? id;
@override final  String? name;
@override@JsonKey() final  bool active;
 final  Map<String, dynamic>? _oauth2;
@override Map<String, dynamic>? get oauth2 {
  final value = _oauth2;
  if (value == null) return null;
  if (_oauth2 is EqualUnmodifiableMapView) return _oauth2;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  List<GoogleSheetsColumn>? _columns;
@override@JsonKey() List<GoogleSheetsColumn>? get columns {
  final value = _columns;
  if (value == null) return null;
  if (_columns is EqualUnmodifiableListView) return _columns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}

/// When true, draft (abandoned-cart) orders are written to a dedicated
/// tab ([draftSheetName]) instead of the main tab ([name]). Once the
/// order leaves the draft status (e.g. becomes pending), its row is
/// removed from the draft tab and inserted into the main tab.
/// Disabled by default.
@override@JsonKey() final  bool draftSheetEnabled;
/// Tab title used for draft orders when [draftSheetEnabled] is true.
/// Falls back to [defaultDraftSheetName] when null/empty.
@override final  String? draftSheetName;

/// Create a copy of GoogleSheetsIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GoogleSheetsIntegrationCopyWith<_GoogleSheetsIntegration> get copyWith => __$GoogleSheetsIntegrationCopyWithImpl<_GoogleSheetsIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GoogleSheetsIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GoogleSheetsIntegration&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.active, active) || other.active == active)&&const DeepCollectionEquality().equals(other.oauth2, _oauth2)&&const DeepCollectionEquality().equals(other.columns, _columns)&&const DeepCollectionEquality().equals(other.metadata, _metadata)&&(identical(other.draftSheetEnabled, draftSheetEnabled) || other.draftSheetEnabled == draftSheetEnabled)&&(identical(other.draftSheetName, draftSheetName) || other.draftSheetName == draftSheetName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,active,const DeepCollectionEquality().hash(_oauth2),const DeepCollectionEquality().hash(_columns),const DeepCollectionEquality().hash(_metadata),draftSheetEnabled,draftSheetName);
}

@override
String toString() {
    return 'GoogleSheetsIntegration(id: $id, name: $name, active: $active, oauth2: $oauth2, columns: $columns, metadata: $metadata, draftSheetEnabled: $draftSheetEnabled, draftSheetName: $draftSheetName)';
}


}

/// @nodoc
abstract mixin class _$GoogleSheetsIntegrationCopyWith<$Res> implements $GoogleSheetsIntegrationCopyWith<$Res> {
  factory _$GoogleSheetsIntegrationCopyWith(_GoogleSheetsIntegration value, $Res Function(_GoogleSheetsIntegration) _then) = __$GoogleSheetsIntegrationCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? name, bool active, Map<String, dynamic>? oauth2, List<GoogleSheetsColumn>? columns, Map<String, dynamic> metadata, bool draftSheetEnabled, String? draftSheetName
});




}
/// @nodoc
class __$GoogleSheetsIntegrationCopyWithImpl<$Res>
    implements _$GoogleSheetsIntegrationCopyWith<$Res> {
  __$GoogleSheetsIntegrationCopyWithImpl(this._self, this._then);

  final _GoogleSheetsIntegration _self;
  final $Res Function(_GoogleSheetsIntegration) _then;

/// Create a copy of GoogleSheetsIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? active = null,Object? oauth2 = freezed,Object? columns = freezed,Object? metadata = null,Object? draftSheetEnabled = null,Object? draftSheetName = freezed,}) {
  return _then(_GoogleSheetsIntegration(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,oauth2: freezed == oauth2 ? _self._oauth2 : oauth2 // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,columns: freezed == columns ? _self._columns : columns // ignore: cast_nullable_to_non_nullable
as List<GoogleSheetsColumn>?,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,draftSheetEnabled: null == draftSheetEnabled ? _self.draftSheetEnabled : draftSheetEnabled // ignore: cast_nullable_to_non_nullable
as bool,draftSheetName: freezed == draftSheetName ? _self.draftSheetName : draftSheetName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WebhookConfig {

 String get id; String get name; String get url; List<WebhookEvent> get events; String? get secret; bool get active; Map<String, String> get headers; Map<String, dynamic> get metadata;
/// Create a copy of WebhookConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WebhookConfigCopyWith<WebhookConfig> get copyWith => _$WebhookConfigCopyWithImpl<WebhookConfig>(this as WebhookConfig, _$identity);

  /// Serializes this WebhookConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WebhookConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WebhookConfig&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.url, _this.url) || other.url == _this.url)&&const DeepCollectionEquality().equals(other.events, _this.events)&&(identical(other.secret, _this.secret) || other.secret == _this.secret)&&(identical(other.active, _this.active) || other.active == _this.active)&&const DeepCollectionEquality().equals(other.headers, _this.headers)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WebhookConfig;
  return Object.hash(runtimeType,_this.id,_this.name,_this.url,const DeepCollectionEquality().hash(_this.events),_this.secret,_this.active,const DeepCollectionEquality().hash(_this.headers),const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as WebhookConfig;
  return 'WebhookConfig(id: ${_this.id}, name: ${_this.name}, url: ${_this.url}, events: ${_this.events}, secret: ${_this.secret}, active: ${_this.active}, headers: ${_this.headers}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $WebhookConfigCopyWith<$Res>  {
  factory $WebhookConfigCopyWith(WebhookConfig value, $Res Function(WebhookConfig) _then) = _$WebhookConfigCopyWithImpl;
@useResult
$Res call({
 String id, String name, String url, List<WebhookEvent> events, String? secret, bool active, Map<String, String> headers, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$WebhookConfigCopyWithImpl<$Res>
    implements $WebhookConfigCopyWith<$Res> {
  _$WebhookConfigCopyWithImpl(this._self, this._then);

  final WebhookConfig _self;
  final $Res Function(WebhookConfig) _then;

/// Create a copy of WebhookConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? url = null,Object? events = null,Object? secret = freezed,Object? active = null,Object? headers = null,Object? metadata = null,}) {
  return _then(WebhookConfig(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,events: null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as List<WebhookEvent>,secret: freezed == secret ? _self.secret : secret // ignore: cast_nullable_to_non_nullable
as String?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,headers: null == headers ? _self.headers : headers // ignore: cast_nullable_to_non_nullable
as Map<String, String>,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [WebhookConfig].
extension WebhookConfigPatterns on WebhookConfig {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WebhookConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WebhookConfig() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WebhookConfig value)  $default,){
final _that = this;
switch (_that) {
case _WebhookConfig():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WebhookConfig value)?  $default,){
final _that = this;
switch (_that) {
case _WebhookConfig() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String url,  List<WebhookEvent> events,  String? secret,  bool active,  Map<String, String> headers,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WebhookConfig() when $default != null:
return $default(_that.id,_that.name,_that.url,_that.events,_that.secret,_that.active,_that.headers,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String url,  List<WebhookEvent> events,  String? secret,  bool active,  Map<String, String> headers,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _WebhookConfig():
return $default(_that.id,_that.name,_that.url,_that.events,_that.secret,_that.active,_that.headers,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String url,  List<WebhookEvent> events,  String? secret,  bool active,  Map<String, String> headers,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _WebhookConfig() when $default != null:
return $default(_that.id,_that.name,_that.url,_that.events,_that.secret,_that.active,_that.headers,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WebhookConfig implements WebhookConfig {
  const _WebhookConfig({required this.id, required this.name, required this.url,  List<WebhookEvent> events = const [], this.secret, this.active = true,  Map<String, String> headers = const {},  Map<String, dynamic> metadata = const {}}): _events = events,_headers = headers,_metadata = metadata;
  factory _WebhookConfig.fromJson(Map<String, dynamic> json) => _$WebhookConfigFromJson(json);

@override final  String id;
@override final  String name;
@override final  String url;
 final  List<WebhookEvent> _events;
@override@JsonKey() List<WebhookEvent> get events {
  if (_events is EqualUnmodifiableListView) return _events;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_events);
}

@override final  String? secret;
@override@JsonKey() final  bool active;
 final  Map<String, String> _headers;
@override@JsonKey() Map<String, String> get headers {
  if (_headers is EqualUnmodifiableMapView) return _headers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_headers);
}

 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of WebhookConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WebhookConfigCopyWith<_WebhookConfig> get copyWith => __$WebhookConfigCopyWithImpl<_WebhookConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WebhookConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WebhookConfig&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.url, url) || other.url == url)&&const DeepCollectionEquality().equals(other.events, _events)&&(identical(other.secret, secret) || other.secret == secret)&&(identical(other.active, active) || other.active == active)&&const DeepCollectionEquality().equals(other.headers, _headers)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,url,const DeepCollectionEquality().hash(_events),secret,active,const DeepCollectionEquality().hash(_headers),const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'WebhookConfig(id: $id, name: $name, url: $url, events: $events, secret: $secret, active: $active, headers: $headers, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$WebhookConfigCopyWith<$Res> implements $WebhookConfigCopyWith<$Res> {
  factory _$WebhookConfigCopyWith(_WebhookConfig value, $Res Function(_WebhookConfig) _then) = __$WebhookConfigCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String url, List<WebhookEvent> events, String? secret, bool active, Map<String, String> headers, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$WebhookConfigCopyWithImpl<$Res>
    implements _$WebhookConfigCopyWith<$Res> {
  __$WebhookConfigCopyWithImpl(this._self, this._then);

  final _WebhookConfig _self;
  final $Res Function(_WebhookConfig) _then;

/// Create a copy of WebhookConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? url = null,Object? events = null,Object? secret = freezed,Object? active = null,Object? headers = null,Object? metadata = null,}) {
  return _then(_WebhookConfig(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,events: null == events ? _self._events : events // ignore: cast_nullable_to_non_nullable
as List<WebhookEvent>,secret: freezed == secret ? _self.secret : secret // ignore: cast_nullable_to_non_nullable
as String?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,headers: null == headers ? _self._headers : headers // ignore: cast_nullable_to_non_nullable
as Map<String, String>,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$WebhooksIntegration {

 List<WebhookConfig> get webhooks; bool get active; Map<String, dynamic> get metadata;
/// Create a copy of WebhooksIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WebhooksIntegrationCopyWith<WebhooksIntegration> get copyWith => _$WebhooksIntegrationCopyWithImpl<WebhooksIntegration>(this as WebhooksIntegration, _$identity);

  /// Serializes this WebhooksIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WebhooksIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WebhooksIntegration&&const DeepCollectionEquality().equals(other.webhooks, _this.webhooks)&&(identical(other.active, _this.active) || other.active == _this.active)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WebhooksIntegration;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.webhooks),_this.active,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as WebhooksIntegration;
  return 'WebhooksIntegration(webhooks: ${_this.webhooks}, active: ${_this.active}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $WebhooksIntegrationCopyWith<$Res>  {
  factory $WebhooksIntegrationCopyWith(WebhooksIntegration value, $Res Function(WebhooksIntegration) _then) = _$WebhooksIntegrationCopyWithImpl;
@useResult
$Res call({
 List<WebhookConfig> webhooks, bool active, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$WebhooksIntegrationCopyWithImpl<$Res>
    implements $WebhooksIntegrationCopyWith<$Res> {
  _$WebhooksIntegrationCopyWithImpl(this._self, this._then);

  final WebhooksIntegration _self;
  final $Res Function(WebhooksIntegration) _then;

/// Create a copy of WebhooksIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? webhooks = null,Object? active = null,Object? metadata = null,}) {
  return _then(WebhooksIntegration(
webhooks: null == webhooks ? _self.webhooks : webhooks // ignore: cast_nullable_to_non_nullable
as List<WebhookConfig>,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [WebhooksIntegration].
extension WebhooksIntegrationPatterns on WebhooksIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WebhooksIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WebhooksIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WebhooksIntegration value)  $default,){
final _that = this;
switch (_that) {
case _WebhooksIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WebhooksIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _WebhooksIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WebhookConfig> webhooks,  bool active,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WebhooksIntegration() when $default != null:
return $default(_that.webhooks,_that.active,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WebhookConfig> webhooks,  bool active,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _WebhooksIntegration():
return $default(_that.webhooks,_that.active,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WebhookConfig> webhooks,  bool active,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _WebhooksIntegration() when $default != null:
return $default(_that.webhooks,_that.active,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WebhooksIntegration implements WebhooksIntegration {
  const _WebhooksIntegration({ List<WebhookConfig> webhooks = const [], this.active = true,  Map<String, dynamic> metadata = const {}}): _webhooks = webhooks,_metadata = metadata;
  factory _WebhooksIntegration.fromJson(Map<String, dynamic> json) => _$WebhooksIntegrationFromJson(json);

 final  List<WebhookConfig> _webhooks;
@override@JsonKey() List<WebhookConfig> get webhooks {
  if (_webhooks is EqualUnmodifiableListView) return _webhooks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_webhooks);
}

@override@JsonKey() final  bool active;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of WebhooksIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WebhooksIntegrationCopyWith<_WebhooksIntegration> get copyWith => __$WebhooksIntegrationCopyWithImpl<_WebhooksIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WebhooksIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WebhooksIntegration&&const DeepCollectionEquality().equals(other.webhooks, _webhooks)&&(identical(other.active, active) || other.active == active)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_webhooks),active,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'WebhooksIntegration(webhooks: $webhooks, active: $active, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$WebhooksIntegrationCopyWith<$Res> implements $WebhooksIntegrationCopyWith<$Res> {
  factory _$WebhooksIntegrationCopyWith(_WebhooksIntegration value, $Res Function(_WebhooksIntegration) _then) = __$WebhooksIntegrationCopyWithImpl;
@override @useResult
$Res call({
 List<WebhookConfig> webhooks, bool active, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$WebhooksIntegrationCopyWithImpl<$Res>
    implements _$WebhooksIntegrationCopyWith<$Res> {
  __$WebhooksIntegrationCopyWithImpl(this._self, this._then);

  final _WebhooksIntegration _self;
  final $Res Function(_WebhooksIntegration) _then;

/// Create a copy of WebhooksIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? webhooks = null,Object? active = null,Object? metadata = null,}) {
  return _then(_WebhooksIntegration(
webhooks: null == webhooks ? _self._webhooks : webhooks // ignore: cast_nullable_to_non_nullable
as List<WebhookConfig>,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$CustomFieldOption {

 String get value; String get label;
/// Create a copy of CustomFieldOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomFieldOptionCopyWith<CustomFieldOption> get copyWith => _$CustomFieldOptionCopyWithImpl<CustomFieldOption>(this as CustomFieldOption, _$identity);

  /// Serializes this CustomFieldOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CustomFieldOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomFieldOption&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.label, _this.label) || other.label == _this.label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CustomFieldOption;
  return Object.hash(runtimeType,_this.value,_this.label);
}

@override
String toString() {
  final _this = this as CustomFieldOption;
  return 'CustomFieldOption(value: ${_this.value}, label: ${_this.label})';
}


}

/// @nodoc
abstract mixin class $CustomFieldOptionCopyWith<$Res>  {
  factory $CustomFieldOptionCopyWith(CustomFieldOption value, $Res Function(CustomFieldOption) _then) = _$CustomFieldOptionCopyWithImpl;
@useResult
$Res call({
 String value, String label
});




}
/// @nodoc
class _$CustomFieldOptionCopyWithImpl<$Res>
    implements $CustomFieldOptionCopyWith<$Res> {
  _$CustomFieldOptionCopyWithImpl(this._self, this._then);

  final CustomFieldOption _self;
  final $Res Function(CustomFieldOption) _then;

/// Create a copy of CustomFieldOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = null,Object? label = null,}) {
  return _then(CustomFieldOption(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomFieldOption].
extension CustomFieldOptionPatterns on CustomFieldOption {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomFieldOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomFieldOption() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomFieldOption value)  $default,){
final _that = this;
switch (_that) {
case _CustomFieldOption():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomFieldOption value)?  $default,){
final _that = this;
switch (_that) {
case _CustomFieldOption() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String value,  String label)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomFieldOption() when $default != null:
return $default(_that.value,_that.label);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String value,  String label)  $default,) {final _that = this;
switch (_that) {
case _CustomFieldOption():
return $default(_that.value,_that.label);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String value,  String label)?  $default,) {final _that = this;
switch (_that) {
case _CustomFieldOption() when $default != null:
return $default(_that.value,_that.label);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CustomFieldOption implements CustomFieldOption {
  const _CustomFieldOption({required this.value, required this.label});
  factory _CustomFieldOption.fromJson(Map<String, dynamic> json) => _$CustomFieldOptionFromJson(json);

@override final  String value;
@override final  String label;

/// Create a copy of CustomFieldOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomFieldOptionCopyWith<_CustomFieldOption> get copyWith => __$CustomFieldOptionCopyWithImpl<_CustomFieldOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomFieldOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomFieldOption&&(identical(other.value, value) || other.value == value)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,value,label);
}

@override
String toString() {
    return 'CustomFieldOption(value: $value, label: $label)';
}


}

/// @nodoc
abstract mixin class _$CustomFieldOptionCopyWith<$Res> implements $CustomFieldOptionCopyWith<$Res> {
  factory _$CustomFieldOptionCopyWith(_CustomFieldOption value, $Res Function(_CustomFieldOption) _then) = __$CustomFieldOptionCopyWithImpl;
@override @useResult
$Res call({
 String value, String label
});




}
/// @nodoc
class __$CustomFieldOptionCopyWithImpl<$Res>
    implements _$CustomFieldOptionCopyWith<$Res> {
  __$CustomFieldOptionCopyWithImpl(this._self, this._then);

  final _CustomFieldOption _self;
  final $Res Function(_CustomFieldOption) _then;

/// Create a copy of CustomFieldOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = null,Object? label = null,}) {
  return _then(_CustomFieldOption(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CustomFieldCondition {

 String get source; String? get fieldId; String get operator; dynamic get value; List<String>? get values;
/// Create a copy of CustomFieldCondition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomFieldConditionCopyWith<CustomFieldCondition> get copyWith => _$CustomFieldConditionCopyWithImpl<CustomFieldCondition>(this as CustomFieldCondition, _$identity);

  /// Serializes this CustomFieldCondition to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CustomFieldCondition;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomFieldCondition&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.fieldId, _this.fieldId) || other.fieldId == _this.fieldId)&&(identical(other.operator, _this.operator) || other.operator == _this.operator)&&const DeepCollectionEquality().equals(other.value, _this.value)&&const DeepCollectionEquality().equals(other.values, _this.values));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CustomFieldCondition;
  return Object.hash(runtimeType,_this.source,_this.fieldId,_this.operator,const DeepCollectionEquality().hash(_this.value),const DeepCollectionEquality().hash(_this.values));
}

@override
String toString() {
  final _this = this as CustomFieldCondition;
  return 'CustomFieldCondition(source: ${_this.source}, fieldId: ${_this.fieldId}, operator: ${_this.operator}, value: ${_this.value}, values: ${_this.values})';
}


}

/// @nodoc
abstract mixin class $CustomFieldConditionCopyWith<$Res>  {
  factory $CustomFieldConditionCopyWith(CustomFieldCondition value, $Res Function(CustomFieldCondition) _then) = _$CustomFieldConditionCopyWithImpl;
@useResult
$Res call({
 String source, String? fieldId, String operator, dynamic value, List<String>? values
});




}
/// @nodoc
class _$CustomFieldConditionCopyWithImpl<$Res>
    implements $CustomFieldConditionCopyWith<$Res> {
  _$CustomFieldConditionCopyWithImpl(this._self, this._then);

  final CustomFieldCondition _self;
  final $Res Function(CustomFieldCondition) _then;

/// Create a copy of CustomFieldCondition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = null,Object? fieldId = freezed,Object? operator = null,Object? value = freezed,Object? values = freezed,}) {
  return _then(CustomFieldCondition(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,fieldId: freezed == fieldId ? _self.fieldId : fieldId // ignore: cast_nullable_to_non_nullable
as String?,operator: null == operator ? _self.operator : operator // ignore: cast_nullable_to_non_nullable
as String,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as dynamic,values: freezed == values ? _self.values : values // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomFieldCondition].
extension CustomFieldConditionPatterns on CustomFieldCondition {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomFieldCondition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomFieldCondition() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomFieldCondition value)  $default,){
final _that = this;
switch (_that) {
case _CustomFieldCondition():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomFieldCondition value)?  $default,){
final _that = this;
switch (_that) {
case _CustomFieldCondition() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String source,  String? fieldId,  String operator,  dynamic value,  List<String>? values)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomFieldCondition() when $default != null:
return $default(_that.source,_that.fieldId,_that.operator,_that.value,_that.values);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String source,  String? fieldId,  String operator,  dynamic value,  List<String>? values)  $default,) {final _that = this;
switch (_that) {
case _CustomFieldCondition():
return $default(_that.source,_that.fieldId,_that.operator,_that.value,_that.values);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String source,  String? fieldId,  String operator,  dynamic value,  List<String>? values)?  $default,) {final _that = this;
switch (_that) {
case _CustomFieldCondition() when $default != null:
return $default(_that.source,_that.fieldId,_that.operator,_that.value,_that.values);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CustomFieldCondition implements CustomFieldCondition {
  const _CustomFieldCondition({this.source = 'field', this.fieldId, this.operator = 'filled', this.value,  List<String>? values}): _values = values;
  factory _CustomFieldCondition.fromJson(Map<String, dynamic> json) => _$CustomFieldConditionFromJson(json);

@override@JsonKey() final  String source;
@override final  String? fieldId;
@override@JsonKey() final  String operator;
@override final  dynamic value;
 final  List<String>? _values;
@override List<String>? get values {
  final value = _values;
  if (value == null) return null;
  if (_values is EqualUnmodifiableListView) return _values;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of CustomFieldCondition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomFieldConditionCopyWith<_CustomFieldCondition> get copyWith => __$CustomFieldConditionCopyWithImpl<_CustomFieldCondition>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomFieldConditionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomFieldCondition&&(identical(other.source, source) || other.source == source)&&(identical(other.fieldId, fieldId) || other.fieldId == fieldId)&&(identical(other.operator, operator) || other.operator == operator)&&const DeepCollectionEquality().equals(other.value, value)&&const DeepCollectionEquality().equals(other.values, _values));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,source,fieldId,operator,const DeepCollectionEquality().hash(value),const DeepCollectionEquality().hash(_values));
}

@override
String toString() {
    return 'CustomFieldCondition(source: $source, fieldId: $fieldId, operator: $operator, value: $value, values: $values)';
}


}

/// @nodoc
abstract mixin class _$CustomFieldConditionCopyWith<$Res> implements $CustomFieldConditionCopyWith<$Res> {
  factory _$CustomFieldConditionCopyWith(_CustomFieldCondition value, $Res Function(_CustomFieldCondition) _then) = __$CustomFieldConditionCopyWithImpl;
@override @useResult
$Res call({
 String source, String? fieldId, String operator, dynamic value, List<String>? values
});




}
/// @nodoc
class __$CustomFieldConditionCopyWithImpl<$Res>
    implements _$CustomFieldConditionCopyWith<$Res> {
  __$CustomFieldConditionCopyWithImpl(this._self, this._then);

  final _CustomFieldCondition _self;
  final $Res Function(_CustomFieldCondition) _then;

/// Create a copy of CustomFieldCondition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = null,Object? fieldId = freezed,Object? operator = null,Object? value = freezed,Object? values = freezed,}) {
  return _then(_CustomFieldCondition(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,fieldId: freezed == fieldId ? _self.fieldId : fieldId // ignore: cast_nullable_to_non_nullable
as String?,operator: null == operator ? _self.operator : operator // ignore: cast_nullable_to_non_nullable
as String,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as dynamic,values: freezed == values ? _self._values : values // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}


}


/// @nodoc
mixin _$CustomFieldVisibility {

 String get match; List<CustomFieldCondition> get conditions;
/// Create a copy of CustomFieldVisibility
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomFieldVisibilityCopyWith<CustomFieldVisibility> get copyWith => _$CustomFieldVisibilityCopyWithImpl<CustomFieldVisibility>(this as CustomFieldVisibility, _$identity);

  /// Serializes this CustomFieldVisibility to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CustomFieldVisibility;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomFieldVisibility&&(identical(other.match, _this.match) || other.match == _this.match)&&const DeepCollectionEquality().equals(other.conditions, _this.conditions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CustomFieldVisibility;
  return Object.hash(runtimeType,_this.match,const DeepCollectionEquality().hash(_this.conditions));
}

@override
String toString() {
  final _this = this as CustomFieldVisibility;
  return 'CustomFieldVisibility(match: ${_this.match}, conditions: ${_this.conditions})';
}


}

/// @nodoc
abstract mixin class $CustomFieldVisibilityCopyWith<$Res>  {
  factory $CustomFieldVisibilityCopyWith(CustomFieldVisibility value, $Res Function(CustomFieldVisibility) _then) = _$CustomFieldVisibilityCopyWithImpl;
@useResult
$Res call({
 String match, List<CustomFieldCondition> conditions
});




}
/// @nodoc
class _$CustomFieldVisibilityCopyWithImpl<$Res>
    implements $CustomFieldVisibilityCopyWith<$Res> {
  _$CustomFieldVisibilityCopyWithImpl(this._self, this._then);

  final CustomFieldVisibility _self;
  final $Res Function(CustomFieldVisibility) _then;

/// Create a copy of CustomFieldVisibility
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? match = null,Object? conditions = null,}) {
  return _then(CustomFieldVisibility(
match: null == match ? _self.match : match // ignore: cast_nullable_to_non_nullable
as String,conditions: null == conditions ? _self.conditions : conditions // ignore: cast_nullable_to_non_nullable
as List<CustomFieldCondition>,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomFieldVisibility].
extension CustomFieldVisibilityPatterns on CustomFieldVisibility {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomFieldVisibility value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomFieldVisibility() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomFieldVisibility value)  $default,){
final _that = this;
switch (_that) {
case _CustomFieldVisibility():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomFieldVisibility value)?  $default,){
final _that = this;
switch (_that) {
case _CustomFieldVisibility() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String match,  List<CustomFieldCondition> conditions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomFieldVisibility() when $default != null:
return $default(_that.match,_that.conditions);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String match,  List<CustomFieldCondition> conditions)  $default,) {final _that = this;
switch (_that) {
case _CustomFieldVisibility():
return $default(_that.match,_that.conditions);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String match,  List<CustomFieldCondition> conditions)?  $default,) {final _that = this;
switch (_that) {
case _CustomFieldVisibility() when $default != null:
return $default(_that.match,_that.conditions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CustomFieldVisibility implements CustomFieldVisibility {
  const _CustomFieldVisibility({this.match = 'all',  List<CustomFieldCondition> conditions = const []}): _conditions = conditions;
  factory _CustomFieldVisibility.fromJson(Map<String, dynamic> json) => _$CustomFieldVisibilityFromJson(json);

@override@JsonKey() final  String match;
 final  List<CustomFieldCondition> _conditions;
@override@JsonKey() List<CustomFieldCondition> get conditions {
  if (_conditions is EqualUnmodifiableListView) return _conditions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_conditions);
}


/// Create a copy of CustomFieldVisibility
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomFieldVisibilityCopyWith<_CustomFieldVisibility> get copyWith => __$CustomFieldVisibilityCopyWithImpl<_CustomFieldVisibility>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomFieldVisibilityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomFieldVisibility&&(identical(other.match, match) || other.match == match)&&const DeepCollectionEquality().equals(other.conditions, _conditions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,match,const DeepCollectionEquality().hash(_conditions));
}

@override
String toString() {
    return 'CustomFieldVisibility(match: $match, conditions: $conditions)';
}


}

/// @nodoc
abstract mixin class _$CustomFieldVisibilityCopyWith<$Res> implements $CustomFieldVisibilityCopyWith<$Res> {
  factory _$CustomFieldVisibilityCopyWith(_CustomFieldVisibility value, $Res Function(_CustomFieldVisibility) _then) = __$CustomFieldVisibilityCopyWithImpl;
@override @useResult
$Res call({
 String match, List<CustomFieldCondition> conditions
});




}
/// @nodoc
class __$CustomFieldVisibilityCopyWithImpl<$Res>
    implements _$CustomFieldVisibilityCopyWith<$Res> {
  __$CustomFieldVisibilityCopyWithImpl(this._self, this._then);

  final _CustomFieldVisibility _self;
  final $Res Function(_CustomFieldVisibility) _then;

/// Create a copy of CustomFieldVisibility
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? match = null,Object? conditions = null,}) {
  return _then(_CustomFieldVisibility(
match: null == match ? _self.match : match // ignore: cast_nullable_to_non_nullable
as String,conditions: null == conditions ? _self._conditions : conditions // ignore: cast_nullable_to_non_nullable
as List<CustomFieldCondition>,
  ));
}


}


/// @nodoc
mixin _$CustomField {

/// Unique identifier for the field (`[A-Za-z0-9_-]{1,64}`)
 String get id;/// Display label for the field
 String get label;/// Field type (text, phone, email, etc.)
@JsonKey(unknownEnumValue: CustomFieldType.text) CustomFieldType get type;/// Whether the field is required (only while visible)
 bool get required;/// Whether the field supports multiple values (array)
 bool get multiple;/// Minimum number of values (for array fields)
 int? get minCount;/// Maximum number of values (for array fields)
 int? get maxCount;/// Placeholder text
 String? get placeholder;/// Help text/description
 String? get helpText;/// Text length bounds (text, textarea, phone, email)
 int? get minLength; int? get maxLength;/// Regex pattern for validation (text / phone only, safe patterns only)
 String? get regexPattern;/// Number bounds (number)
 double? get min; double? get max;/// Only whole numbers (number)
 bool get integer;/// Choices (select)
 List<CustomFieldOption>? get options;/// Allowed upload kinds (file): image, pdf, document, spreadsheet, archive, text
 List<String>? get accept;/// Conditional display rule
 CustomFieldVisibility? get visibility;/// Default value
 dynamic get defaultValue;/// Field order/position
 int get order;/// Whether the field is active/enabled
 bool get active;/// Additional metadata
 Map<String, dynamic> get metadata;
/// Create a copy of CustomField
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomFieldCopyWith<CustomField> get copyWith => _$CustomFieldCopyWithImpl<CustomField>(this as CustomField, _$identity);

  /// Serializes this CustomField to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CustomField;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomField&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.required, _this.required) || other.required == _this.required)&&(identical(other.multiple, _this.multiple) || other.multiple == _this.multiple)&&(identical(other.minCount, _this.minCount) || other.minCount == _this.minCount)&&(identical(other.maxCount, _this.maxCount) || other.maxCount == _this.maxCount)&&(identical(other.placeholder, _this.placeholder) || other.placeholder == _this.placeholder)&&(identical(other.helpText, _this.helpText) || other.helpText == _this.helpText)&&(identical(other.minLength, _this.minLength) || other.minLength == _this.minLength)&&(identical(other.maxLength, _this.maxLength) || other.maxLength == _this.maxLength)&&(identical(other.regexPattern, _this.regexPattern) || other.regexPattern == _this.regexPattern)&&(identical(other.min, _this.min) || other.min == _this.min)&&(identical(other.max, _this.max) || other.max == _this.max)&&(identical(other.integer, _this.integer) || other.integer == _this.integer)&&const DeepCollectionEquality().equals(other.options, _this.options)&&const DeepCollectionEquality().equals(other.accept, _this.accept)&&(identical(other.visibility, _this.visibility) || other.visibility == _this.visibility)&&const DeepCollectionEquality().equals(other.defaultValue, _this.defaultValue)&&(identical(other.order, _this.order) || other.order == _this.order)&&(identical(other.active, _this.active) || other.active == _this.active)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CustomField;
  return Object.hashAll([runtimeType,_this.id,_this.label,_this.type,_this.required,_this.multiple,_this.minCount,_this.maxCount,_this.placeholder,_this.helpText,_this.minLength,_this.maxLength,_this.regexPattern,_this.min,_this.max,_this.integer,const DeepCollectionEquality().hash(_this.options),const DeepCollectionEquality().hash(_this.accept),_this.visibility,const DeepCollectionEquality().hash(_this.defaultValue),_this.order,_this.active,const DeepCollectionEquality().hash(_this.metadata)]);
}

@override
String toString() {
  final _this = this as CustomField;
  return 'CustomField(id: ${_this.id}, label: ${_this.label}, type: ${_this.type}, required: ${_this.required}, multiple: ${_this.multiple}, minCount: ${_this.minCount}, maxCount: ${_this.maxCount}, placeholder: ${_this.placeholder}, helpText: ${_this.helpText}, minLength: ${_this.minLength}, maxLength: ${_this.maxLength}, regexPattern: ${_this.regexPattern}, min: ${_this.min}, max: ${_this.max}, integer: ${_this.integer}, options: ${_this.options}, accept: ${_this.accept}, visibility: ${_this.visibility}, defaultValue: ${_this.defaultValue}, order: ${_this.order}, active: ${_this.active}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $CustomFieldCopyWith<$Res>  {
  factory $CustomFieldCopyWith(CustomField value, $Res Function(CustomField) _then) = _$CustomFieldCopyWithImpl;
@useResult
$Res call({
 String id, String label,@JsonKey(unknownEnumValue: CustomFieldType.text) CustomFieldType type, bool required, bool multiple, int? minCount, int? maxCount, String? placeholder, String? helpText, int? minLength, int? maxLength, String? regexPattern, double? min, double? max, bool integer, List<CustomFieldOption>? options, List<String>? accept, CustomFieldVisibility? visibility, dynamic defaultValue, int order, bool active, Map<String, dynamic> metadata
});


$CustomFieldVisibilityCopyWith<$Res>? get visibility;

}
/// @nodoc
class _$CustomFieldCopyWithImpl<$Res>
    implements $CustomFieldCopyWith<$Res> {
  _$CustomFieldCopyWithImpl(this._self, this._then);

  final CustomField _self;
  final $Res Function(CustomField) _then;

/// Create a copy of CustomField
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,Object? type = null,Object? required = null,Object? multiple = null,Object? minCount = freezed,Object? maxCount = freezed,Object? placeholder = freezed,Object? helpText = freezed,Object? minLength = freezed,Object? maxLength = freezed,Object? regexPattern = freezed,Object? min = freezed,Object? max = freezed,Object? integer = null,Object? options = freezed,Object? accept = freezed,Object? visibility = freezed,Object? defaultValue = freezed,Object? order = null,Object? active = null,Object? metadata = null,}) {
  return _then(CustomField(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CustomFieldType,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,multiple: null == multiple ? _self.multiple : multiple // ignore: cast_nullable_to_non_nullable
as bool,minCount: freezed == minCount ? _self.minCount : minCount // ignore: cast_nullable_to_non_nullable
as int?,maxCount: freezed == maxCount ? _self.maxCount : maxCount // ignore: cast_nullable_to_non_nullable
as int?,placeholder: freezed == placeholder ? _self.placeholder : placeholder // ignore: cast_nullable_to_non_nullable
as String?,helpText: freezed == helpText ? _self.helpText : helpText // ignore: cast_nullable_to_non_nullable
as String?,minLength: freezed == minLength ? _self.minLength : minLength // ignore: cast_nullable_to_non_nullable
as int?,maxLength: freezed == maxLength ? _self.maxLength : maxLength // ignore: cast_nullable_to_non_nullable
as int?,regexPattern: freezed == regexPattern ? _self.regexPattern : regexPattern // ignore: cast_nullable_to_non_nullable
as String?,min: freezed == min ? _self.min : min // ignore: cast_nullable_to_non_nullable
as double?,max: freezed == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as double?,integer: null == integer ? _self.integer : integer // ignore: cast_nullable_to_non_nullable
as bool,options: freezed == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<CustomFieldOption>?,accept: freezed == accept ? _self.accept : accept // ignore: cast_nullable_to_non_nullable
as List<String>?,visibility: freezed == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as CustomFieldVisibility?,defaultValue: freezed == defaultValue ? _self.defaultValue : defaultValue // ignore: cast_nullable_to_non_nullable
as dynamic,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}
/// Create a copy of CustomField
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomFieldVisibilityCopyWith<$Res>? get visibility {
    if (_self.visibility == null) {
    return null;
  }

  return $CustomFieldVisibilityCopyWith<$Res>(_self.visibility!, (value) {
    return _then(_self.copyWith(visibility: value));
  });
}
}


/// Adds pattern-matching-related methods to [CustomField].
extension CustomFieldPatterns on CustomField {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomField value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomField() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomField value)  $default,){
final _that = this;
switch (_that) {
case _CustomField():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomField value)?  $default,){
final _that = this;
switch (_that) {
case _CustomField() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String label, @JsonKey(unknownEnumValue: CustomFieldType.text)  CustomFieldType type,  bool required,  bool multiple,  int? minCount,  int? maxCount,  String? placeholder,  String? helpText,  int? minLength,  int? maxLength,  String? regexPattern,  double? min,  double? max,  bool integer,  List<CustomFieldOption>? options,  List<String>? accept,  CustomFieldVisibility? visibility,  dynamic defaultValue,  int order,  bool active,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomField() when $default != null:
return $default(_that.id,_that.label,_that.type,_that.required,_that.multiple,_that.minCount,_that.maxCount,_that.placeholder,_that.helpText,_that.minLength,_that.maxLength,_that.regexPattern,_that.min,_that.max,_that.integer,_that.options,_that.accept,_that.visibility,_that.defaultValue,_that.order,_that.active,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String label, @JsonKey(unknownEnumValue: CustomFieldType.text)  CustomFieldType type,  bool required,  bool multiple,  int? minCount,  int? maxCount,  String? placeholder,  String? helpText,  int? minLength,  int? maxLength,  String? regexPattern,  double? min,  double? max,  bool integer,  List<CustomFieldOption>? options,  List<String>? accept,  CustomFieldVisibility? visibility,  dynamic defaultValue,  int order,  bool active,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _CustomField():
return $default(_that.id,_that.label,_that.type,_that.required,_that.multiple,_that.minCount,_that.maxCount,_that.placeholder,_that.helpText,_that.minLength,_that.maxLength,_that.regexPattern,_that.min,_that.max,_that.integer,_that.options,_that.accept,_that.visibility,_that.defaultValue,_that.order,_that.active,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String label, @JsonKey(unknownEnumValue: CustomFieldType.text)  CustomFieldType type,  bool required,  bool multiple,  int? minCount,  int? maxCount,  String? placeholder,  String? helpText,  int? minLength,  int? maxLength,  String? regexPattern,  double? min,  double? max,  bool integer,  List<CustomFieldOption>? options,  List<String>? accept,  CustomFieldVisibility? visibility,  dynamic defaultValue,  int order,  bool active,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _CustomField() when $default != null:
return $default(_that.id,_that.label,_that.type,_that.required,_that.multiple,_that.minCount,_that.maxCount,_that.placeholder,_that.helpText,_that.minLength,_that.maxLength,_that.regexPattern,_that.min,_that.max,_that.integer,_that.options,_that.accept,_that.visibility,_that.defaultValue,_that.order,_that.active,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CustomField extends CustomField {
  const _CustomField({required this.id, required this.label, @JsonKey(unknownEnumValue: CustomFieldType.text) required this.type, this.required = false, this.multiple = false, this.minCount, this.maxCount, this.placeholder, this.helpText, this.minLength, this.maxLength, this.regexPattern, this.min, this.max, this.integer = false,  List<CustomFieldOption>? options,  List<String>? accept, this.visibility, this.defaultValue, this.order = 0, this.active = true,  Map<String, dynamic> metadata = const {}}): _options = options,_accept = accept,_metadata = metadata,super._();
  factory _CustomField.fromJson(Map<String, dynamic> json) => _$CustomFieldFromJson(json);

/// Unique identifier for the field (`[A-Za-z0-9_-]{1,64}`)
@override final  String id;
/// Display label for the field
@override final  String label;
/// Field type (text, phone, email, etc.)
@override@JsonKey(unknownEnumValue: CustomFieldType.text) final  CustomFieldType type;
/// Whether the field is required (only while visible)
@override@JsonKey() final  bool required;
/// Whether the field supports multiple values (array)
@override@JsonKey() final  bool multiple;
/// Minimum number of values (for array fields)
@override final  int? minCount;
/// Maximum number of values (for array fields)
@override final  int? maxCount;
/// Placeholder text
@override final  String? placeholder;
/// Help text/description
@override final  String? helpText;
/// Text length bounds (text, textarea, phone, email)
@override final  int? minLength;
@override final  int? maxLength;
/// Regex pattern for validation (text / phone only, safe patterns only)
@override final  String? regexPattern;
/// Number bounds (number)
@override final  double? min;
@override final  double? max;
/// Only whole numbers (number)
@override@JsonKey() final  bool integer;
/// Choices (select)
 final  List<CustomFieldOption>? _options;
/// Choices (select)
@override List<CustomFieldOption>? get options {
  final value = _options;
  if (value == null) return null;
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// Allowed upload kinds (file): image, pdf, document, spreadsheet, archive, text
 final  List<String>? _accept;
/// Allowed upload kinds (file): image, pdf, document, spreadsheet, archive, text
@override List<String>? get accept {
  final value = _accept;
  if (value == null) return null;
  if (_accept is EqualUnmodifiableListView) return _accept;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// Conditional display rule
@override final  CustomFieldVisibility? visibility;
/// Default value
@override final  dynamic defaultValue;
/// Field order/position
@override@JsonKey() final  int order;
/// Whether the field is active/enabled
@override@JsonKey() final  bool active;
/// Additional metadata
 final  Map<String, dynamic> _metadata;
/// Additional metadata
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of CustomField
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomFieldCopyWith<_CustomField> get copyWith => __$CustomFieldCopyWithImpl<_CustomField>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomFieldToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomField&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.type, type) || other.type == type)&&(identical(other.required, required) || other.required == required)&&(identical(other.multiple, multiple) || other.multiple == multiple)&&(identical(other.minCount, minCount) || other.minCount == minCount)&&(identical(other.maxCount, maxCount) || other.maxCount == maxCount)&&(identical(other.placeholder, placeholder) || other.placeholder == placeholder)&&(identical(other.helpText, helpText) || other.helpText == helpText)&&(identical(other.minLength, minLength) || other.minLength == minLength)&&(identical(other.maxLength, maxLength) || other.maxLength == maxLength)&&(identical(other.regexPattern, regexPattern) || other.regexPattern == regexPattern)&&(identical(other.min, min) || other.min == min)&&(identical(other.max, max) || other.max == max)&&(identical(other.integer, integer) || other.integer == integer)&&const DeepCollectionEquality().equals(other.options, _options)&&const DeepCollectionEquality().equals(other.accept, _accept)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&const DeepCollectionEquality().equals(other.defaultValue, defaultValue)&&(identical(other.order, order) || other.order == order)&&(identical(other.active, active) || other.active == active)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,label,type,required,multiple,minCount,maxCount,placeholder,helpText,minLength,maxLength,regexPattern,min,max,integer,const DeepCollectionEquality().hash(_options),const DeepCollectionEquality().hash(_accept),visibility,const DeepCollectionEquality().hash(defaultValue),order,active,const DeepCollectionEquality().hash(_metadata)]);
}

@override
String toString() {
    return 'CustomField(id: $id, label: $label, type: $type, required: $required, multiple: $multiple, minCount: $minCount, maxCount: $maxCount, placeholder: $placeholder, helpText: $helpText, minLength: $minLength, maxLength: $maxLength, regexPattern: $regexPattern, min: $min, max: $max, integer: $integer, options: $options, accept: $accept, visibility: $visibility, defaultValue: $defaultValue, order: $order, active: $active, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$CustomFieldCopyWith<$Res> implements $CustomFieldCopyWith<$Res> {
  factory _$CustomFieldCopyWith(_CustomField value, $Res Function(_CustomField) _then) = __$CustomFieldCopyWithImpl;
@override @useResult
$Res call({
 String id, String label,@JsonKey(unknownEnumValue: CustomFieldType.text) CustomFieldType type, bool required, bool multiple, int? minCount, int? maxCount, String? placeholder, String? helpText, int? minLength, int? maxLength, String? regexPattern, double? min, double? max, bool integer, List<CustomFieldOption>? options, List<String>? accept, CustomFieldVisibility? visibility, dynamic defaultValue, int order, bool active, Map<String, dynamic> metadata
});


@override $CustomFieldVisibilityCopyWith<$Res>? get visibility;

}
/// @nodoc
class __$CustomFieldCopyWithImpl<$Res>
    implements _$CustomFieldCopyWith<$Res> {
  __$CustomFieldCopyWithImpl(this._self, this._then);

  final _CustomField _self;
  final $Res Function(_CustomField) _then;

/// Create a copy of CustomField
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? type = null,Object? required = null,Object? multiple = null,Object? minCount = freezed,Object? maxCount = freezed,Object? placeholder = freezed,Object? helpText = freezed,Object? minLength = freezed,Object? maxLength = freezed,Object? regexPattern = freezed,Object? min = freezed,Object? max = freezed,Object? integer = null,Object? options = freezed,Object? accept = freezed,Object? visibility = freezed,Object? defaultValue = freezed,Object? order = null,Object? active = null,Object? metadata = null,}) {
  return _then(_CustomField(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CustomFieldType,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,multiple: null == multiple ? _self.multiple : multiple // ignore: cast_nullable_to_non_nullable
as bool,minCount: freezed == minCount ? _self.minCount : minCount // ignore: cast_nullable_to_non_nullable
as int?,maxCount: freezed == maxCount ? _self.maxCount : maxCount // ignore: cast_nullable_to_non_nullable
as int?,placeholder: freezed == placeholder ? _self.placeholder : placeholder // ignore: cast_nullable_to_non_nullable
as String?,helpText: freezed == helpText ? _self.helpText : helpText // ignore: cast_nullable_to_non_nullable
as String?,minLength: freezed == minLength ? _self.minLength : minLength // ignore: cast_nullable_to_non_nullable
as int?,maxLength: freezed == maxLength ? _self.maxLength : maxLength // ignore: cast_nullable_to_non_nullable
as int?,regexPattern: freezed == regexPattern ? _self.regexPattern : regexPattern // ignore: cast_nullable_to_non_nullable
as String?,min: freezed == min ? _self.min : min // ignore: cast_nullable_to_non_nullable
as double?,max: freezed == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as double?,integer: null == integer ? _self.integer : integer // ignore: cast_nullable_to_non_nullable
as bool,options: freezed == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<CustomFieldOption>?,accept: freezed == accept ? _self._accept : accept // ignore: cast_nullable_to_non_nullable
as List<String>?,visibility: freezed == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as CustomFieldVisibility?,defaultValue: freezed == defaultValue ? _self.defaultValue : defaultValue // ignore: cast_nullable_to_non_nullable
as dynamic,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

/// Create a copy of CustomField
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomFieldVisibilityCopyWith<$Res>? get visibility {
    if (_self.visibility == null) {
    return null;
  }

  return $CustomFieldVisibilityCopyWith<$Res>(_self.visibility!, (value) {
    return _then(_self.copyWith(visibility: value));
  });
}
}


/// @nodoc
mixin _$CustomFieldsIntegration {

/// List of custom field definitions
 List<CustomField> get fields;/// Whether the integration is active
 bool get active;/// Additional metadata
 Map<String, dynamic> get metadata;
/// Create a copy of CustomFieldsIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomFieldsIntegrationCopyWith<CustomFieldsIntegration> get copyWith => _$CustomFieldsIntegrationCopyWithImpl<CustomFieldsIntegration>(this as CustomFieldsIntegration, _$identity);

  /// Serializes this CustomFieldsIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CustomFieldsIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomFieldsIntegration&&const DeepCollectionEquality().equals(other.fields, _this.fields)&&(identical(other.active, _this.active) || other.active == _this.active)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CustomFieldsIntegration;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.fields),_this.active,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as CustomFieldsIntegration;
  return 'CustomFieldsIntegration(fields: ${_this.fields}, active: ${_this.active}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $CustomFieldsIntegrationCopyWith<$Res>  {
  factory $CustomFieldsIntegrationCopyWith(CustomFieldsIntegration value, $Res Function(CustomFieldsIntegration) _then) = _$CustomFieldsIntegrationCopyWithImpl;
@useResult
$Res call({
 List<CustomField> fields, bool active, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$CustomFieldsIntegrationCopyWithImpl<$Res>
    implements $CustomFieldsIntegrationCopyWith<$Res> {
  _$CustomFieldsIntegrationCopyWithImpl(this._self, this._then);

  final CustomFieldsIntegration _self;
  final $Res Function(CustomFieldsIntegration) _then;

/// Create a copy of CustomFieldsIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fields = null,Object? active = null,Object? metadata = null,}) {
  return _then(CustomFieldsIntegration(
fields: null == fields ? _self.fields : fields // ignore: cast_nullable_to_non_nullable
as List<CustomField>,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomFieldsIntegration].
extension CustomFieldsIntegrationPatterns on CustomFieldsIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomFieldsIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomFieldsIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomFieldsIntegration value)  $default,){
final _that = this;
switch (_that) {
case _CustomFieldsIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomFieldsIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _CustomFieldsIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CustomField> fields,  bool active,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomFieldsIntegration() when $default != null:
return $default(_that.fields,_that.active,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CustomField> fields,  bool active,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _CustomFieldsIntegration():
return $default(_that.fields,_that.active,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CustomField> fields,  bool active,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _CustomFieldsIntegration() when $default != null:
return $default(_that.fields,_that.active,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CustomFieldsIntegration extends CustomFieldsIntegration {
  const _CustomFieldsIntegration({ List<CustomField> fields = const [], this.active = true,  Map<String, dynamic> metadata = const {}}): _fields = fields,_metadata = metadata,super._();
  factory _CustomFieldsIntegration.fromJson(Map<String, dynamic> json) => _$CustomFieldsIntegrationFromJson(json);

/// List of custom field definitions
 final  List<CustomField> _fields;
/// List of custom field definitions
@override@JsonKey() List<CustomField> get fields {
  if (_fields is EqualUnmodifiableListView) return _fields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fields);
}

/// Whether the integration is active
@override@JsonKey() final  bool active;
/// Additional metadata
 final  Map<String, dynamic> _metadata;
/// Additional metadata
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of CustomFieldsIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomFieldsIntegrationCopyWith<_CustomFieldsIntegration> get copyWith => __$CustomFieldsIntegrationCopyWithImpl<_CustomFieldsIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomFieldsIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomFieldsIntegration&&const DeepCollectionEquality().equals(other.fields, _fields)&&(identical(other.active, active) || other.active == active)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_fields),active,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'CustomFieldsIntegration(fields: $fields, active: $active, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$CustomFieldsIntegrationCopyWith<$Res> implements $CustomFieldsIntegrationCopyWith<$Res> {
  factory _$CustomFieldsIntegrationCopyWith(_CustomFieldsIntegration value, $Res Function(_CustomFieldsIntegration) _then) = __$CustomFieldsIntegrationCopyWithImpl;
@override @useResult
$Res call({
 List<CustomField> fields, bool active, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$CustomFieldsIntegrationCopyWithImpl<$Res>
    implements _$CustomFieldsIntegrationCopyWith<$Res> {
  __$CustomFieldsIntegrationCopyWithImpl(this._self, this._then);

  final _CustomFieldsIntegration _self;
  final $Res Function(_CustomFieldsIntegration) _then;

/// Create a copy of CustomFieldsIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fields = null,Object? active = null,Object? metadata = null,}) {
  return _then(_CustomFieldsIntegration(
fields: null == fields ? _self._fields : fields // ignore: cast_nullable_to_non_nullable
as List<CustomField>,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$PaymentMethodConfig {

 String get id; String get name; bool get active; Map<String, dynamic> get metadata;
/// Create a copy of PaymentMethodConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentMethodConfigCopyWith<PaymentMethodConfig> get copyWith => _$PaymentMethodConfigCopyWithImpl<PaymentMethodConfig>(this as PaymentMethodConfig, _$identity);

  /// Serializes this PaymentMethodConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PaymentMethodConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentMethodConfig&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.active, _this.active) || other.active == _this.active)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PaymentMethodConfig;
  return Object.hash(runtimeType,_this.id,_this.name,_this.active,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as PaymentMethodConfig;
  return 'PaymentMethodConfig(id: ${_this.id}, name: ${_this.name}, active: ${_this.active}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $PaymentMethodConfigCopyWith<$Res>  {
  factory $PaymentMethodConfigCopyWith(PaymentMethodConfig value, $Res Function(PaymentMethodConfig) _then) = _$PaymentMethodConfigCopyWithImpl;
@useResult
$Res call({
 String id, String name, bool active, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$PaymentMethodConfigCopyWithImpl<$Res>
    implements $PaymentMethodConfigCopyWith<$Res> {
  _$PaymentMethodConfigCopyWithImpl(this._self, this._then);

  final PaymentMethodConfig _self;
  final $Res Function(PaymentMethodConfig) _then;

/// Create a copy of PaymentMethodConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? active = null,Object? metadata = null,}) {
  return _then(PaymentMethodConfig(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentMethodConfig].
extension PaymentMethodConfigPatterns on PaymentMethodConfig {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentMethodConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentMethodConfig() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentMethodConfig value)  $default,){
final _that = this;
switch (_that) {
case _PaymentMethodConfig():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentMethodConfig value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentMethodConfig() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  bool active,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentMethodConfig() when $default != null:
return $default(_that.id,_that.name,_that.active,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  bool active,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _PaymentMethodConfig():
return $default(_that.id,_that.name,_that.active,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  bool active,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _PaymentMethodConfig() when $default != null:
return $default(_that.id,_that.name,_that.active,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaymentMethodConfig extends PaymentMethodConfig {
  const _PaymentMethodConfig({required this.id, required this.name, this.active = true,  Map<String, dynamic> metadata = const {}}): _metadata = metadata,super._();
  factory _PaymentMethodConfig.fromJson(Map<String, dynamic> json) => _$PaymentMethodConfigFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey() final  bool active;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of PaymentMethodConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentMethodConfigCopyWith<_PaymentMethodConfig> get copyWith => __$PaymentMethodConfigCopyWithImpl<_PaymentMethodConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentMethodConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentMethodConfig&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.active, active) || other.active == active)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,active,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'PaymentMethodConfig(id: $id, name: $name, active: $active, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$PaymentMethodConfigCopyWith<$Res> implements $PaymentMethodConfigCopyWith<$Res> {
  factory _$PaymentMethodConfigCopyWith(_PaymentMethodConfig value, $Res Function(_PaymentMethodConfig) _then) = __$PaymentMethodConfigCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, bool active, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$PaymentMethodConfigCopyWithImpl<$Res>
    implements _$PaymentMethodConfigCopyWith<$Res> {
  __$PaymentMethodConfigCopyWithImpl(this._self, this._then);

  final _PaymentMethodConfig _self;
  final $Res Function(_PaymentMethodConfig) _then;

/// Create a copy of PaymentMethodConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? active = null,Object? metadata = null,}) {
  return _then(_PaymentMethodConfig(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$PaymentIntegration {

 bool get active; List<PaymentMethodConfig> get methods; String? get defaultMethod; Map<String, dynamic> get metadata;
/// Create a copy of PaymentIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentIntegrationCopyWith<PaymentIntegration> get copyWith => _$PaymentIntegrationCopyWithImpl<PaymentIntegration>(this as PaymentIntegration, _$identity);

  /// Serializes this PaymentIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PaymentIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentIntegration&&(identical(other.active, _this.active) || other.active == _this.active)&&const DeepCollectionEquality().equals(other.methods, _this.methods)&&(identical(other.defaultMethod, _this.defaultMethod) || other.defaultMethod == _this.defaultMethod)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PaymentIntegration;
  return Object.hash(runtimeType,_this.active,const DeepCollectionEquality().hash(_this.methods),_this.defaultMethod,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as PaymentIntegration;
  return 'PaymentIntegration(active: ${_this.active}, methods: ${_this.methods}, defaultMethod: ${_this.defaultMethod}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $PaymentIntegrationCopyWith<$Res>  {
  factory $PaymentIntegrationCopyWith(PaymentIntegration value, $Res Function(PaymentIntegration) _then) = _$PaymentIntegrationCopyWithImpl;
@useResult
$Res call({
 bool active, List<PaymentMethodConfig> methods, String? defaultMethod, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$PaymentIntegrationCopyWithImpl<$Res>
    implements $PaymentIntegrationCopyWith<$Res> {
  _$PaymentIntegrationCopyWithImpl(this._self, this._then);

  final PaymentIntegration _self;
  final $Res Function(PaymentIntegration) _then;

/// Create a copy of PaymentIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = null,Object? methods = null,Object? defaultMethod = freezed,Object? metadata = null,}) {
  return _then(PaymentIntegration(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,methods: null == methods ? _self.methods : methods // ignore: cast_nullable_to_non_nullable
as List<PaymentMethodConfig>,defaultMethod: freezed == defaultMethod ? _self.defaultMethod : defaultMethod // ignore: cast_nullable_to_non_nullable
as String?,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentIntegration].
extension PaymentIntegrationPatterns on PaymentIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentIntegration value)  $default,){
final _that = this;
switch (_that) {
case _PaymentIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool active,  List<PaymentMethodConfig> methods,  String? defaultMethod,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentIntegration() when $default != null:
return $default(_that.active,_that.methods,_that.defaultMethod,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool active,  List<PaymentMethodConfig> methods,  String? defaultMethod,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _PaymentIntegration():
return $default(_that.active,_that.methods,_that.defaultMethod,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool active,  List<PaymentMethodConfig> methods,  String? defaultMethod,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _PaymentIntegration() when $default != null:
return $default(_that.active,_that.methods,_that.defaultMethod,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaymentIntegration extends PaymentIntegration {
  const _PaymentIntegration({this.active = true,  List<PaymentMethodConfig> methods = const [], this.defaultMethod,  Map<String, dynamic> metadata = const {}}): _methods = methods,_metadata = metadata,super._();
  factory _PaymentIntegration.fromJson(Map<String, dynamic> json) => _$PaymentIntegrationFromJson(json);

@override@JsonKey() final  bool active;
 final  List<PaymentMethodConfig> _methods;
@override@JsonKey() List<PaymentMethodConfig> get methods {
  if (_methods is EqualUnmodifiableListView) return _methods;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_methods);
}

@override final  String? defaultMethod;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of PaymentIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentIntegrationCopyWith<_PaymentIntegration> get copyWith => __$PaymentIntegrationCopyWithImpl<_PaymentIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentIntegration&&(identical(other.active, active) || other.active == active)&&const DeepCollectionEquality().equals(other.methods, _methods)&&(identical(other.defaultMethod, defaultMethod) || other.defaultMethod == defaultMethod)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,active,const DeepCollectionEquality().hash(_methods),defaultMethod,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'PaymentIntegration(active: $active, methods: $methods, defaultMethod: $defaultMethod, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$PaymentIntegrationCopyWith<$Res> implements $PaymentIntegrationCopyWith<$Res> {
  factory _$PaymentIntegrationCopyWith(_PaymentIntegration value, $Res Function(_PaymentIntegration) _then) = __$PaymentIntegrationCopyWithImpl;
@override @useResult
$Res call({
 bool active, List<PaymentMethodConfig> methods, String? defaultMethod, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$PaymentIntegrationCopyWithImpl<$Res>
    implements _$PaymentIntegrationCopyWith<$Res> {
  __$PaymentIntegrationCopyWithImpl(this._self, this._then);

  final _PaymentIntegration _self;
  final $Res Function(_PaymentIntegration) _then;

/// Create a copy of PaymentIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = null,Object? methods = null,Object? defaultMethod = freezed,Object? metadata = null,}) {
  return _then(_PaymentIntegration(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,methods: null == methods ? _self._methods : methods // ignore: cast_nullable_to_non_nullable
as List<PaymentMethodConfig>,defaultMethod: freezed == defaultMethod ? _self.defaultMethod : defaultMethod // ignore: cast_nullable_to_non_nullable
as String?,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$DispatcherIntegration {

 bool get active; OrdersDispatchStrategy? get strategy; Map<String, dynamic> get metadata;
/// Create a copy of DispatcherIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DispatcherIntegrationCopyWith<DispatcherIntegration> get copyWith => _$DispatcherIntegrationCopyWithImpl<DispatcherIntegration>(this as DispatcherIntegration, _$identity);

  /// Serializes this DispatcherIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DispatcherIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DispatcherIntegration&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.strategy, _this.strategy) || other.strategy == _this.strategy)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DispatcherIntegration;
  return Object.hash(runtimeType,_this.active,_this.strategy,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as DispatcherIntegration;
  return 'DispatcherIntegration(active: ${_this.active}, strategy: ${_this.strategy}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $DispatcherIntegrationCopyWith<$Res>  {
  factory $DispatcherIntegrationCopyWith(DispatcherIntegration value, $Res Function(DispatcherIntegration) _then) = _$DispatcherIntegrationCopyWithImpl;
@useResult
$Res call({
 bool active, OrdersDispatchStrategy? strategy, Map<String, dynamic> metadata
});


$OrdersDispatchStrategyCopyWith<$Res>? get strategy;

}
/// @nodoc
class _$DispatcherIntegrationCopyWithImpl<$Res>
    implements $DispatcherIntegrationCopyWith<$Res> {
  _$DispatcherIntegrationCopyWithImpl(this._self, this._then);

  final DispatcherIntegration _self;
  final $Res Function(DispatcherIntegration) _then;

/// Create a copy of DispatcherIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = null,Object? strategy = freezed,Object? metadata = null,}) {
  return _then(DispatcherIntegration(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,strategy: freezed == strategy ? _self.strategy : strategy // ignore: cast_nullable_to_non_nullable
as OrdersDispatchStrategy?,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}
/// Create a copy of DispatcherIntegration
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrdersDispatchStrategyCopyWith<$Res>? get strategy {
    if (_self.strategy == null) {
    return null;
  }

  return $OrdersDispatchStrategyCopyWith<$Res>(_self.strategy!, (value) {
    return _then(_self.copyWith(strategy: value));
  });
}
}


/// Adds pattern-matching-related methods to [DispatcherIntegration].
extension DispatcherIntegrationPatterns on DispatcherIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DispatcherIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DispatcherIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DispatcherIntegration value)  $default,){
final _that = this;
switch (_that) {
case _DispatcherIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DispatcherIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _DispatcherIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool active,  OrdersDispatchStrategy? strategy,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DispatcherIntegration() when $default != null:
return $default(_that.active,_that.strategy,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool active,  OrdersDispatchStrategy? strategy,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _DispatcherIntegration():
return $default(_that.active,_that.strategy,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool active,  OrdersDispatchStrategy? strategy,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _DispatcherIntegration() when $default != null:
return $default(_that.active,_that.strategy,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DispatcherIntegration extends DispatcherIntegration {
  const _DispatcherIntegration({this.active = true, this.strategy,  Map<String, dynamic> metadata = const {}}): _metadata = metadata,super._();
  factory _DispatcherIntegration.fromJson(Map<String, dynamic> json) => _$DispatcherIntegrationFromJson(json);

@override@JsonKey() final  bool active;
@override final  OrdersDispatchStrategy? strategy;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of DispatcherIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DispatcherIntegrationCopyWith<_DispatcherIntegration> get copyWith => __$DispatcherIntegrationCopyWithImpl<_DispatcherIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DispatcherIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DispatcherIntegration&&(identical(other.active, active) || other.active == active)&&(identical(other.strategy, strategy) || other.strategy == strategy)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,active,strategy,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'DispatcherIntegration(active: $active, strategy: $strategy, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$DispatcherIntegrationCopyWith<$Res> implements $DispatcherIntegrationCopyWith<$Res> {
  factory _$DispatcherIntegrationCopyWith(_DispatcherIntegration value, $Res Function(_DispatcherIntegration) _then) = __$DispatcherIntegrationCopyWithImpl;
@override @useResult
$Res call({
 bool active, OrdersDispatchStrategy? strategy, Map<String, dynamic> metadata
});


@override $OrdersDispatchStrategyCopyWith<$Res>? get strategy;

}
/// @nodoc
class __$DispatcherIntegrationCopyWithImpl<$Res>
    implements _$DispatcherIntegrationCopyWith<$Res> {
  __$DispatcherIntegrationCopyWithImpl(this._self, this._then);

  final _DispatcherIntegration _self;
  final $Res Function(_DispatcherIntegration) _then;

/// Create a copy of DispatcherIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = null,Object? strategy = freezed,Object? metadata = null,}) {
  return _then(_DispatcherIntegration(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,strategy: freezed == strategy ? _self.strategy : strategy // ignore: cast_nullable_to_non_nullable
as OrdersDispatchStrategy?,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

/// Create a copy of DispatcherIntegration
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrdersDispatchStrategyCopyWith<$Res>? get strategy {
    if (_self.strategy == null) {
    return null;
  }

  return $OrdersDispatchStrategyCopyWith<$Res>(_self.strategy!, (value) {
    return _then(_self.copyWith(strategy: value));
  });
}
}


/// @nodoc
mixin _$ConnectorAuth {

 String get authType; String? get accessToken; String? get refreshToken; List<String> get scopes; String? get expiresAt; String? get apiKey; String? get baseUrl; Map<String, dynamic> get metadata;
/// Create a copy of ConnectorAuth
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectorAuthCopyWith<ConnectorAuth> get copyWith => _$ConnectorAuthCopyWithImpl<ConnectorAuth>(this as ConnectorAuth, _$identity);

  /// Serializes this ConnectorAuth to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ConnectorAuth;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectorAuth&&(identical(other.authType, _this.authType) || other.authType == _this.authType)&&(identical(other.accessToken, _this.accessToken) || other.accessToken == _this.accessToken)&&(identical(other.refreshToken, _this.refreshToken) || other.refreshToken == _this.refreshToken)&&const DeepCollectionEquality().equals(other.scopes, _this.scopes)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.apiKey, _this.apiKey) || other.apiKey == _this.apiKey)&&(identical(other.baseUrl, _this.baseUrl) || other.baseUrl == _this.baseUrl)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ConnectorAuth;
  return Object.hash(runtimeType,_this.authType,_this.accessToken,_this.refreshToken,const DeepCollectionEquality().hash(_this.scopes),_this.expiresAt,_this.apiKey,_this.baseUrl,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as ConnectorAuth;
  return 'ConnectorAuth(authType: ${_this.authType}, accessToken: ${_this.accessToken}, refreshToken: ${_this.refreshToken}, scopes: ${_this.scopes}, expiresAt: ${_this.expiresAt}, apiKey: ${_this.apiKey}, baseUrl: ${_this.baseUrl}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $ConnectorAuthCopyWith<$Res>  {
  factory $ConnectorAuthCopyWith(ConnectorAuth value, $Res Function(ConnectorAuth) _then) = _$ConnectorAuthCopyWithImpl;
@useResult
$Res call({
 String authType, String? accessToken, String? refreshToken, List<String> scopes, String? expiresAt, String? apiKey, String? baseUrl, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$ConnectorAuthCopyWithImpl<$Res>
    implements $ConnectorAuthCopyWith<$Res> {
  _$ConnectorAuthCopyWithImpl(this._self, this._then);

  final ConnectorAuth _self;
  final $Res Function(ConnectorAuth) _then;

/// Create a copy of ConnectorAuth
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? authType = null,Object? accessToken = freezed,Object? refreshToken = freezed,Object? scopes = null,Object? expiresAt = freezed,Object? apiKey = freezed,Object? baseUrl = freezed,Object? metadata = null,}) {
  return _then(ConnectorAuth(
authType: null == authType ? _self.authType : authType // ignore: cast_nullable_to_non_nullable
as String,accessToken: freezed == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String?,refreshToken: freezed == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String?,scopes: null == scopes ? _self.scopes : scopes // ignore: cast_nullable_to_non_nullable
as List<String>,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as String?,apiKey: freezed == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String?,baseUrl: freezed == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String?,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [ConnectorAuth].
extension ConnectorAuthPatterns on ConnectorAuth {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConnectorAuth value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConnectorAuth() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConnectorAuth value)  $default,){
final _that = this;
switch (_that) {
case _ConnectorAuth():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConnectorAuth value)?  $default,){
final _that = this;
switch (_that) {
case _ConnectorAuth() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String authType,  String? accessToken,  String? refreshToken,  List<String> scopes,  String? expiresAt,  String? apiKey,  String? baseUrl,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConnectorAuth() when $default != null:
return $default(_that.authType,_that.accessToken,_that.refreshToken,_that.scopes,_that.expiresAt,_that.apiKey,_that.baseUrl,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String authType,  String? accessToken,  String? refreshToken,  List<String> scopes,  String? expiresAt,  String? apiKey,  String? baseUrl,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _ConnectorAuth():
return $default(_that.authType,_that.accessToken,_that.refreshToken,_that.scopes,_that.expiresAt,_that.apiKey,_that.baseUrl,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String authType,  String? accessToken,  String? refreshToken,  List<String> scopes,  String? expiresAt,  String? apiKey,  String? baseUrl,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _ConnectorAuth() when $default != null:
return $default(_that.authType,_that.accessToken,_that.refreshToken,_that.scopes,_that.expiresAt,_that.apiKey,_that.baseUrl,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConnectorAuth implements ConnectorAuth {
  const _ConnectorAuth({this.authType = 'public', this.accessToken, this.refreshToken,  List<String> scopes = const [], this.expiresAt, this.apiKey, this.baseUrl,  Map<String, dynamic> metadata = const {}}): _scopes = scopes,_metadata = metadata;
  factory _ConnectorAuth.fromJson(Map<String, dynamic> json) => _$ConnectorAuthFromJson(json);

@override@JsonKey() final  String authType;
@override final  String? accessToken;
@override final  String? refreshToken;
 final  List<String> _scopes;
@override@JsonKey() List<String> get scopes {
  if (_scopes is EqualUnmodifiableListView) return _scopes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_scopes);
}

@override final  String? expiresAt;
@override final  String? apiKey;
@override final  String? baseUrl;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of ConnectorAuth
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConnectorAuthCopyWith<_ConnectorAuth> get copyWith => __$ConnectorAuthCopyWithImpl<_ConnectorAuth>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConnectorAuthToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConnectorAuth&&(identical(other.authType, authType) || other.authType == authType)&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken)&&const DeepCollectionEquality().equals(other.scopes, _scopes)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.apiKey, apiKey) || other.apiKey == apiKey)&&(identical(other.baseUrl, baseUrl) || other.baseUrl == baseUrl)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,authType,accessToken,refreshToken,const DeepCollectionEquality().hash(_scopes),expiresAt,apiKey,baseUrl,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'ConnectorAuth(authType: $authType, accessToken: $accessToken, refreshToken: $refreshToken, scopes: $scopes, expiresAt: $expiresAt, apiKey: $apiKey, baseUrl: $baseUrl, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$ConnectorAuthCopyWith<$Res> implements $ConnectorAuthCopyWith<$Res> {
  factory _$ConnectorAuthCopyWith(_ConnectorAuth value, $Res Function(_ConnectorAuth) _then) = __$ConnectorAuthCopyWithImpl;
@override @useResult
$Res call({
 String authType, String? accessToken, String? refreshToken, List<String> scopes, String? expiresAt, String? apiKey, String? baseUrl, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$ConnectorAuthCopyWithImpl<$Res>
    implements _$ConnectorAuthCopyWith<$Res> {
  __$ConnectorAuthCopyWithImpl(this._self, this._then);

  final _ConnectorAuth _self;
  final $Res Function(_ConnectorAuth) _then;

/// Create a copy of ConnectorAuth
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? authType = null,Object? accessToken = freezed,Object? refreshToken = freezed,Object? scopes = null,Object? expiresAt = freezed,Object? apiKey = freezed,Object? baseUrl = freezed,Object? metadata = null,}) {
  return _then(_ConnectorAuth(
authType: null == authType ? _self.authType : authType // ignore: cast_nullable_to_non_nullable
as String,accessToken: freezed == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String?,refreshToken: freezed == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String?,scopes: null == scopes ? _self._scopes : scopes // ignore: cast_nullable_to_non_nullable
as List<String>,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as String?,apiKey: freezed == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String?,baseUrl: freezed == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String?,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$ConnectorConfig {

 String get id; String get type; bool get active; String? get name; String get status; String? get externalId; Map<String, dynamic> get fieldMapping; Map<String, dynamic> get syncState; ConnectorAuth? get auth; String? get createdAt; Map<String, dynamic> get metadata;
/// Create a copy of ConnectorConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectorConfigCopyWith<ConnectorConfig> get copyWith => _$ConnectorConfigCopyWithImpl<ConnectorConfig>(this as ConnectorConfig, _$identity);

  /// Serializes this ConnectorConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ConnectorConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectorConfig&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.externalId, _this.externalId) || other.externalId == _this.externalId)&&const DeepCollectionEquality().equals(other.fieldMapping, _this.fieldMapping)&&const DeepCollectionEquality().equals(other.syncState, _this.syncState)&&(identical(other.auth, _this.auth) || other.auth == _this.auth)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ConnectorConfig;
  return Object.hash(runtimeType,_this.id,_this.type,_this.active,_this.name,_this.status,_this.externalId,const DeepCollectionEquality().hash(_this.fieldMapping),const DeepCollectionEquality().hash(_this.syncState),_this.auth,_this.createdAt,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as ConnectorConfig;
  return 'ConnectorConfig(id: ${_this.id}, type: ${_this.type}, active: ${_this.active}, name: ${_this.name}, status: ${_this.status}, externalId: ${_this.externalId}, fieldMapping: ${_this.fieldMapping}, syncState: ${_this.syncState}, auth: ${_this.auth}, createdAt: ${_this.createdAt}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $ConnectorConfigCopyWith<$Res>  {
  factory $ConnectorConfigCopyWith(ConnectorConfig value, $Res Function(ConnectorConfig) _then) = _$ConnectorConfigCopyWithImpl;
@useResult
$Res call({
 String id, String type, bool active, String? name, String status, String? externalId, Map<String, dynamic> fieldMapping, Map<String, dynamic> syncState, ConnectorAuth? auth, String? createdAt, Map<String, dynamic> metadata
});


$ConnectorAuthCopyWith<$Res>? get auth;

}
/// @nodoc
class _$ConnectorConfigCopyWithImpl<$Res>
    implements $ConnectorConfigCopyWith<$Res> {
  _$ConnectorConfigCopyWithImpl(this._self, this._then);

  final ConnectorConfig _self;
  final $Res Function(ConnectorConfig) _then;

/// Create a copy of ConnectorConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? active = null,Object? name = freezed,Object? status = null,Object? externalId = freezed,Object? fieldMapping = null,Object? syncState = null,Object? auth = freezed,Object? createdAt = freezed,Object? metadata = null,}) {
  return _then(ConnectorConfig(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,fieldMapping: null == fieldMapping ? _self.fieldMapping : fieldMapping // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,syncState: null == syncState ? _self.syncState : syncState // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,auth: freezed == auth ? _self.auth : auth // ignore: cast_nullable_to_non_nullable
as ConnectorAuth?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}
/// Create a copy of ConnectorConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConnectorAuthCopyWith<$Res>? get auth {
    if (_self.auth == null) {
    return null;
  }

  return $ConnectorAuthCopyWith<$Res>(_self.auth!, (value) {
    return _then(_self.copyWith(auth: value));
  });
}
}


/// Adds pattern-matching-related methods to [ConnectorConfig].
extension ConnectorConfigPatterns on ConnectorConfig {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConnectorConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConnectorConfig() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConnectorConfig value)  $default,){
final _that = this;
switch (_that) {
case _ConnectorConfig():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConnectorConfig value)?  $default,){
final _that = this;
switch (_that) {
case _ConnectorConfig() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String type,  bool active,  String? name,  String status,  String? externalId,  Map<String, dynamic> fieldMapping,  Map<String, dynamic> syncState,  ConnectorAuth? auth,  String? createdAt,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConnectorConfig() when $default != null:
return $default(_that.id,_that.type,_that.active,_that.name,_that.status,_that.externalId,_that.fieldMapping,_that.syncState,_that.auth,_that.createdAt,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String type,  bool active,  String? name,  String status,  String? externalId,  Map<String, dynamic> fieldMapping,  Map<String, dynamic> syncState,  ConnectorAuth? auth,  String? createdAt,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _ConnectorConfig():
return $default(_that.id,_that.type,_that.active,_that.name,_that.status,_that.externalId,_that.fieldMapping,_that.syncState,_that.auth,_that.createdAt,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String type,  bool active,  String? name,  String status,  String? externalId,  Map<String, dynamic> fieldMapping,  Map<String, dynamic> syncState,  ConnectorAuth? auth,  String? createdAt,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _ConnectorConfig() when $default != null:
return $default(_that.id,_that.type,_that.active,_that.name,_that.status,_that.externalId,_that.fieldMapping,_that.syncState,_that.auth,_that.createdAt,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConnectorConfig implements ConnectorConfig {
  const _ConnectorConfig({required this.id, required this.type, this.active = true, this.name, this.status = 'connected', this.externalId,  Map<String, dynamic> fieldMapping = const {},  Map<String, dynamic> syncState = const {}, this.auth, this.createdAt,  Map<String, dynamic> metadata = const {}}): _fieldMapping = fieldMapping,_syncState = syncState,_metadata = metadata;
  factory _ConnectorConfig.fromJson(Map<String, dynamic> json) => _$ConnectorConfigFromJson(json);

@override final  String id;
@override final  String type;
@override@JsonKey() final  bool active;
@override final  String? name;
@override@JsonKey() final  String status;
@override final  String? externalId;
 final  Map<String, dynamic> _fieldMapping;
@override@JsonKey() Map<String, dynamic> get fieldMapping {
  if (_fieldMapping is EqualUnmodifiableMapView) return _fieldMapping;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_fieldMapping);
}

 final  Map<String, dynamic> _syncState;
@override@JsonKey() Map<String, dynamic> get syncState {
  if (_syncState is EqualUnmodifiableMapView) return _syncState;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_syncState);
}

@override final  ConnectorAuth? auth;
@override final  String? createdAt;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of ConnectorConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConnectorConfigCopyWith<_ConnectorConfig> get copyWith => __$ConnectorConfigCopyWithImpl<_ConnectorConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConnectorConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConnectorConfig&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.active, active) || other.active == active)&&(identical(other.name, name) || other.name == name)&&(identical(other.status, status) || other.status == status)&&(identical(other.externalId, externalId) || other.externalId == externalId)&&const DeepCollectionEquality().equals(other.fieldMapping, _fieldMapping)&&const DeepCollectionEquality().equals(other.syncState, _syncState)&&(identical(other.auth, auth) || other.auth == auth)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,type,active,name,status,externalId,const DeepCollectionEquality().hash(_fieldMapping),const DeepCollectionEquality().hash(_syncState),auth,createdAt,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'ConnectorConfig(id: $id, type: $type, active: $active, name: $name, status: $status, externalId: $externalId, fieldMapping: $fieldMapping, syncState: $syncState, auth: $auth, createdAt: $createdAt, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$ConnectorConfigCopyWith<$Res> implements $ConnectorConfigCopyWith<$Res> {
  factory _$ConnectorConfigCopyWith(_ConnectorConfig value, $Res Function(_ConnectorConfig) _then) = __$ConnectorConfigCopyWithImpl;
@override @useResult
$Res call({
 String id, String type, bool active, String? name, String status, String? externalId, Map<String, dynamic> fieldMapping, Map<String, dynamic> syncState, ConnectorAuth? auth, String? createdAt, Map<String, dynamic> metadata
});


@override $ConnectorAuthCopyWith<$Res>? get auth;

}
/// @nodoc
class __$ConnectorConfigCopyWithImpl<$Res>
    implements _$ConnectorConfigCopyWith<$Res> {
  __$ConnectorConfigCopyWithImpl(this._self, this._then);

  final _ConnectorConfig _self;
  final $Res Function(_ConnectorConfig) _then;

/// Create a copy of ConnectorConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? active = null,Object? name = freezed,Object? status = null,Object? externalId = freezed,Object? fieldMapping = null,Object? syncState = null,Object? auth = freezed,Object? createdAt = freezed,Object? metadata = null,}) {
  return _then(_ConnectorConfig(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,fieldMapping: null == fieldMapping ? _self._fieldMapping : fieldMapping // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,syncState: null == syncState ? _self._syncState : syncState // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,auth: freezed == auth ? _self.auth : auth // ignore: cast_nullable_to_non_nullable
as ConnectorAuth?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

/// Create a copy of ConnectorConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConnectorAuthCopyWith<$Res>? get auth {
    if (_self.auth == null) {
    return null;
  }

  return $ConnectorAuthCopyWith<$Res>(_self.auth!, (value) {
    return _then(_self.copyWith(auth: value));
  });
}
}


/// @nodoc
mixin _$ConnectorsIntegration {

 bool get active; List<ConnectorConfig> get connectors; Map<String, dynamic> get metadata;
/// Create a copy of ConnectorsIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectorsIntegrationCopyWith<ConnectorsIntegration> get copyWith => _$ConnectorsIntegrationCopyWithImpl<ConnectorsIntegration>(this as ConnectorsIntegration, _$identity);

  /// Serializes this ConnectorsIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ConnectorsIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectorsIntegration&&(identical(other.active, _this.active) || other.active == _this.active)&&const DeepCollectionEquality().equals(other.connectors, _this.connectors)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ConnectorsIntegration;
  return Object.hash(runtimeType,_this.active,const DeepCollectionEquality().hash(_this.connectors),const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as ConnectorsIntegration;
  return 'ConnectorsIntegration(active: ${_this.active}, connectors: ${_this.connectors}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $ConnectorsIntegrationCopyWith<$Res>  {
  factory $ConnectorsIntegrationCopyWith(ConnectorsIntegration value, $Res Function(ConnectorsIntegration) _then) = _$ConnectorsIntegrationCopyWithImpl;
@useResult
$Res call({
 bool active, List<ConnectorConfig> connectors, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$ConnectorsIntegrationCopyWithImpl<$Res>
    implements $ConnectorsIntegrationCopyWith<$Res> {
  _$ConnectorsIntegrationCopyWithImpl(this._self, this._then);

  final ConnectorsIntegration _self;
  final $Res Function(ConnectorsIntegration) _then;

/// Create a copy of ConnectorsIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = null,Object? connectors = null,Object? metadata = null,}) {
  return _then(ConnectorsIntegration(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,connectors: null == connectors ? _self.connectors : connectors // ignore: cast_nullable_to_non_nullable
as List<ConnectorConfig>,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [ConnectorsIntegration].
extension ConnectorsIntegrationPatterns on ConnectorsIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConnectorsIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConnectorsIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConnectorsIntegration value)  $default,){
final _that = this;
switch (_that) {
case _ConnectorsIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConnectorsIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _ConnectorsIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool active,  List<ConnectorConfig> connectors,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConnectorsIntegration() when $default != null:
return $default(_that.active,_that.connectors,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool active,  List<ConnectorConfig> connectors,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _ConnectorsIntegration():
return $default(_that.active,_that.connectors,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool active,  List<ConnectorConfig> connectors,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _ConnectorsIntegration() when $default != null:
return $default(_that.active,_that.connectors,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConnectorsIntegration implements ConnectorsIntegration {
  const _ConnectorsIntegration({this.active = true,  List<ConnectorConfig> connectors = const [],  Map<String, dynamic> metadata = const {}}): _connectors = connectors,_metadata = metadata;
  factory _ConnectorsIntegration.fromJson(Map<String, dynamic> json) => _$ConnectorsIntegrationFromJson(json);

@override@JsonKey() final  bool active;
 final  List<ConnectorConfig> _connectors;
@override@JsonKey() List<ConnectorConfig> get connectors {
  if (_connectors is EqualUnmodifiableListView) return _connectors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_connectors);
}

 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of ConnectorsIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConnectorsIntegrationCopyWith<_ConnectorsIntegration> get copyWith => __$ConnectorsIntegrationCopyWithImpl<_ConnectorsIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConnectorsIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConnectorsIntegration&&(identical(other.active, active) || other.active == active)&&const DeepCollectionEquality().equals(other.connectors, _connectors)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,active,const DeepCollectionEquality().hash(_connectors),const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'ConnectorsIntegration(active: $active, connectors: $connectors, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$ConnectorsIntegrationCopyWith<$Res> implements $ConnectorsIntegrationCopyWith<$Res> {
  factory _$ConnectorsIntegrationCopyWith(_ConnectorsIntegration value, $Res Function(_ConnectorsIntegration) _then) = __$ConnectorsIntegrationCopyWithImpl;
@override @useResult
$Res call({
 bool active, List<ConnectorConfig> connectors, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$ConnectorsIntegrationCopyWithImpl<$Res>
    implements _$ConnectorsIntegrationCopyWith<$Res> {
  __$ConnectorsIntegrationCopyWithImpl(this._self, this._then);

  final _ConnectorsIntegration _self;
  final $Res Function(_ConnectorsIntegration) _then;

/// Create a copy of ConnectorsIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = null,Object? connectors = null,Object? metadata = null,}) {
  return _then(_ConnectorsIntegration(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,connectors: null == connectors ? _self._connectors : connectors // ignore: cast_nullable_to_non_nullable
as List<ConnectorConfig>,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$StorePagesIntegration {

 bool get active; Map<String, dynamic>? get metadata;
/// Create a copy of StorePagesIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorePagesIntegrationCopyWith<StorePagesIntegration> get copyWith => _$StorePagesIntegrationCopyWithImpl<StorePagesIntegration>(this as StorePagesIntegration, _$identity);

  /// Serializes this StorePagesIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StorePagesIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StorePagesIntegration&&(identical(other.active, _this.active) || other.active == _this.active)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StorePagesIntegration;
  return Object.hash(runtimeType,_this.active,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as StorePagesIntegration;
  return 'StorePagesIntegration(active: ${_this.active}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $StorePagesIntegrationCopyWith<$Res>  {
  factory $StorePagesIntegrationCopyWith(StorePagesIntegration value, $Res Function(StorePagesIntegration) _then) = _$StorePagesIntegrationCopyWithImpl;
@useResult
$Res call({
 bool active, Map<String, dynamic>? metadata
});




}
/// @nodoc
class _$StorePagesIntegrationCopyWithImpl<$Res>
    implements $StorePagesIntegrationCopyWith<$Res> {
  _$StorePagesIntegrationCopyWithImpl(this._self, this._then);

  final StorePagesIntegration _self;
  final $Res Function(StorePagesIntegration) _then;

/// Create a copy of StorePagesIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = null,Object? metadata = freezed,}) {
  return _then(StorePagesIntegration(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [StorePagesIntegration].
extension StorePagesIntegrationPatterns on StorePagesIntegration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StorePagesIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StorePagesIntegration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StorePagesIntegration value)  $default,){
final _that = this;
switch (_that) {
case _StorePagesIntegration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StorePagesIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _StorePagesIntegration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool active,  Map<String, dynamic>? metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StorePagesIntegration() when $default != null:
return $default(_that.active,_that.metadata);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool active,  Map<String, dynamic>? metadata)  $default,) {final _that = this;
switch (_that) {
case _StorePagesIntegration():
return $default(_that.active,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool active,  Map<String, dynamic>? metadata)?  $default,) {final _that = this;
switch (_that) {
case _StorePagesIntegration() when $default != null:
return $default(_that.active,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StorePagesIntegration extends StorePagesIntegration {
  const _StorePagesIntegration({this.active = false,  Map<String, dynamic>? metadata}): _metadata = metadata,super._();
  factory _StorePagesIntegration.fromJson(Map<String, dynamic> json) => _$StorePagesIntegrationFromJson(json);

@override@JsonKey() final  bool active;
 final  Map<String, dynamic>? _metadata;
@override Map<String, dynamic>? get metadata {
  final value = _metadata;
  if (value == null) return null;
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of StorePagesIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StorePagesIntegrationCopyWith<_StorePagesIntegration> get copyWith => __$StorePagesIntegrationCopyWithImpl<_StorePagesIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StorePagesIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StorePagesIntegration&&(identical(other.active, active) || other.active == active)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,active,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'StorePagesIntegration(active: $active, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$StorePagesIntegrationCopyWith<$Res> implements $StorePagesIntegrationCopyWith<$Res> {
  factory _$StorePagesIntegrationCopyWith(_StorePagesIntegration value, $Res Function(_StorePagesIntegration) _then) = __$StorePagesIntegrationCopyWithImpl;
@override @useResult
$Res call({
 bool active, Map<String, dynamic>? metadata
});




}
/// @nodoc
class __$StorePagesIntegrationCopyWithImpl<$Res>
    implements _$StorePagesIntegrationCopyWith<$Res> {
  __$StorePagesIntegrationCopyWithImpl(this._self, this._then);

  final _StorePagesIntegration _self;
  final $Res Function(_StorePagesIntegration) _then;

/// Create a copy of StorePagesIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = null,Object? metadata = freezed,}) {
  return _then(_StorePagesIntegration(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,metadata: freezed == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}

// dart format on
