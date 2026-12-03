import 'package:dio/dio.dart';

import 'package:feeef/core/app_config.dart';
import 'package:feeef/core/feature_rules_parser.dart';
import 'package:feeef/core/platforms.dart';
import 'package:feeef/core/storefront.dart';

export 'package:feeef/core/app_config.dart'
    show AIModel, AIModelsConfig, AIModelPricing;
export 'package:feeef/core/models_catalog.dart';

class ConfigRepository {
  final Dio client;
  AppConfig? _cachedConfig;

  ConfigRepository({required this.client});

  /// The splash waits on `/configs`: at most 20 s, or less when the client is set tighter.
  Duration get _startupLimit {
    const limit = Duration(seconds: 20);
    final general = client.options.receiveTimeout;
    return (general == null || general == Duration.zero || general > limit)
        ? limit
        : general;
  }

  Future<AppConfig> fetch() async {
    if (_cachedConfig != null) {
      return _cachedConfig!;
    }

    try {
      // The splash waits on this call: a stalled network must fail fast, not hold it for the
      // client's general 90 s receive limit.
      final response = await client.get(
        '/configs',
        options: Options(receiveTimeout: _startupLimit),
      );
      _cachedConfig = AppConfig.fromJson(response.data);
      final domain = _cachedConfig!.storefrontDomain;
      if (domain != null && domain.isNotEmpty) storefrontDomain = domain;
      return _cachedConfig!;
    } on DioException {
      // If cached, return it; else rethrow
      if (_cachedConfig != null) {
        return _cachedConfig!;
      }
      rethrow;
    }
  }

  Future<void> init() async {
    await fetch();
  }

  AppConfig? get config => _cachedConfig;

  UpdateConfig? get update => _cachedConfig?.update;

  List<PopupConfig>? get popups => _cachedConfig?.popups;

  Map<String, FeatureConfig>? get features => _cachedConfig?.features;

  PaymentConfig? get payments => _cachedConfig?.payments;

  StorePaymentMethodsConfig? get storePaymentMethods =>
      _cachedConfig?.storePaymentMethods;

  AIModelsConfig? get aiModels => _cachedConfig?.aiModels;

  /// Returns whether the feature is active and passes the platform filter (rules).
  ///
  /// Rules use PetitParser: variables [android], [ios], [web], [macos] (1 on
  /// that platform, 0 otherwise), operators `!` (NOT), `+` (OR), `*` (AND).
  /// Empty rules mean no filter (always pass). Parse errors fail closed.
  bool isFeatureActive(String featureKey) {
    final feature = features?[featureKey];
    if (feature == null) return false;
    if (!feature.active) return false;
    final rules = feature.rules.trim();
    if (rules.isEmpty) return true;
    return evaluateFeatureRules(
      rules,
      android: Platforms.isAndroid,
      ios: Platforms.isIOS,
      web: Platforms.isWeb,
      macos: Platforms.isMacOS,
    );
  }
}
