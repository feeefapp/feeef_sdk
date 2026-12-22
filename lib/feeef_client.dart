import 'package:feeef/packages/packages_api.dart';

import 'dart:developer' as developer;
import 'dart:typed_data';

import 'package:cuid2/cuid2.dart';
import 'package:dio/dio.dart';

import 'package:feeef/ai/ai_repository.dart';
import 'package:feeef/ai/workflow_intents.dart';
import 'package:feeef/core/public_sign_in.dart';
import 'package:feeef/core/request_cancel.dart';
import 'package:feeef/ai/brand_studios_repository.dart';
import 'package:feeef/ai/post_studios_repository.dart';
import 'package:feeef/ai/ui_studios_repository.dart';
import 'package:feeef/core/feeef_config.dart';
import 'package:feeef/core/feeef_storage.dart';
import 'package:feeef/core/feeef_upload_file.dart';
import 'package:feeef/core/platforms.dart';
import 'package:feeef/categories/category_repository.dart';
import 'package:feeef/cities/city_repository.dart';
import 'package:feeef/config_repository.dart';
import 'package:feeef/countries/country_repository.dart';
import 'package:feeef/geo/geo_api.dart';
import 'package:feeef/currencies/currency_repository.dart';
import 'package:feeef/files/services/actions.dart';
import 'package:feeef/files/services/analytics.dart';
import 'package:feeef/files/services/file_service.dart';
import 'package:feeef/feedbacks/feedback_repository.dart';
import 'package:feeef/notifications/notifications_repository.dart';
import 'package:feeef/inventory/inventory_repository.dart';
import 'package:feeef/lab/lab.dart';
import 'package:feeef/finance/finance_repository.dart';
import 'package:feeef/integrations/connectors_integration_api.dart';
import 'package:feeef/integrations/meta_ads_integration_api.dart';
import 'package:feeef/apps/app_repository.dart';
import 'package:feeef/oauth/oauth_repository.dart';
import 'package:feeef/image_prompt_templates/image_prompt_template_repository.dart';
import 'package:feeef/orders/order_repository.dart';
import 'package:feeef/orders/orders_v1_api.dart';
import 'package:feeef/cloud_delivery/cloud_delivery_api.dart';
import 'package:feeef/cloud_wallet/cloud_wallet_repository.dart';
import 'package:feeef/stores/store_cloud_payments_repository.dart';
import 'package:feeef/stores/store_deposits.dart';
import 'package:feeef/products/product_repository.dart';
import 'package:feeef/realtime/realtime.dart';
import 'package:feeef/reviews/reviews_repository.dart';
import 'package:feeef/metrics/metrics_repository.dart';
import 'package:feeef/team/team_repository.dart';
import 'package:feeef/messaging/messaging_repository.dart';
import 'package:feeef/states/state_repository.dart';
import 'package:feeef/promos/promo_repository.dart';
import 'package:feeef/stores/store_repository.dart';
import 'package:feeef/transfers/transfer_repository.dart';
import 'package:feeef/users/user_repository.dart';
import 'package:transmit_client/transmit.dart';

/// Aggregates SDK services (e.g. storage). Used by [Feeef] or standalone.
class Services {
  late final Dio client;
  late final StorageService storage;
  Services({required this.client}) {
    storage = StorageService(client: client);
  }
}

/// Handles file uploads to the Feeef storage API.
///
/// Use when you need to upload a file or raw bytes to storage and get back a URL.
/// Supports optional [folder], progress callback, and [cancelToken].
/// [file] is a [FeeefUploadFile] (app provides it; e.g. from file_picker in Flutter).
class StorageService {
  final Dio client;
  StorageService({required this.client});

  Future<String> upload({
    required FeeefUploadFile file,
    String? folder,
    void Function(int sent, int total)? onProgress,
    CancelToken? cancelToken,
  }) async {
    if (Feeef.debugMode) {
      final fullUrl = '${client.options.baseUrl}/services/storage/upload';
      developer.log(
        'StorageService.upload: file.size=${file.size}, bytes.length=${file.bytes?.length ?? 0}, name=${file.name}',
      );
      developer.log('StorageService.upload: POST $fullUrl');
    }
    final dynamic filePart = file.bytes == null
        ? await MultipartFile.fromFile(file.path!)
        : MultipartFile.fromBytes(
            file.bytes!,
            filename: file.name,
            contentType: file.name.toLowerCase().endsWith('.wav')
                ? DioMediaType.parse('audio/wav')
                : null,
          );
    final formData = FormData.fromMap({
      'file': filePart,
      if (folder != null) 'folder': folder,
    });
    final response = await client.post(
      '/services/storage/upload',
      data: formData,
      onSendProgress: onProgress,
      cancelToken: cancelToken,
    );
    return response.data['url'];
  }

  Future<String> uploadBytes({
    required Uint8List bytes,
    required String filename,
    String? folder,
    void Function(int sent, int total)? onProgress,
    CancelToken? cancelToken,
  }) async {
    final formData = FormData.fromMap({
      'file': MultipartFile.fromBytes(bytes, filename: filename),
      if (folder != null) 'folder': folder,
    });
    final response = await client.post(
      '/services/storage/upload',
      data: formData,
      onSendProgress: onProgress,
      cancelToken: cancelToken,
    );
    return response.data['url'];
  }
}

/// Single entrypoint that wires all repositories and services.
///
/// Use [Feeef.instance] and call [init] with [baseUrl], [storage], and optional [FeeefConfig]
/// before using [users], [stores], [products], [orders], etc. After init, all
/// repositories are ready; [realtime] is used for live updates.
class Feeef {
  /// Set by [init] from [FeeefConfig.debugMode]. Used for logging.
  static bool debugMode = false;

  late final Dio client;
  late final UserRepository users;
  late final StoreRepository stores;
  late final ProductRepository products;
  late final ImagePromptTemplateRepository imagePromptTemplates;

  /// Templates, components and pages (template system v3).
  late final PackagesApi packages;

  /// Customer product reviews, the review page and merchant moderation.
  late final ReviewsRepository reviews;

  /// WhatsApp & SMS order messages: senders, templates and test sends of a store.
  late final MessagingRepository messaging;
  late final OrderRepository orders;
  late final OrdersV1Api ordersV1;
  late final CloudDeliveryApi cloudDelivery;
  late final FeedbackRepository feedbacks;

  /// The signed-in user's notification inbox (Lab jobs, AI custom notifications).
  late final NotificationsRepository notifications;
  late final CategoryRepository categories;
  late final Realtime realtime;
  late final FileService files;
  late final Actions actions;
  late final ImageGenerationsRepository imageGenerations;
  late final BrandStudiosRepository brandStudios;

  late final PostStudiosRepository postStudios;
  late final UiStudiosRepository uiStudios;
  late final ImageGenerationsRepository ai;
  late final Analytics analytics;

  /// Analytics v2: overview, live counts and the metrics query API.
  late final MetricsRepository metrics;

  /// Team pay: staff, pay plans, balances, payouts, statements.
  late final TeamRepository team;

  /// Feeef Cloud wallet: balance, top-ups, manager review of manual top-ups.
  late final CloudWalletRepository cloudWallet;

  /// Store online payments through the merchant's Feeef Cloud project.
  late final StoreCloudPaymentsRepository storeCloudPayments;

  /// Receipts buyers send for their orders.
  late final StoreDepositsRepository storeDeposits;
  late final TransferRepository transfers;
  late final ConfigRepository configs;
  late final AppRepository apps;
  late final OAuthRepository oauth;
  late final PromoRepository promos;
  late final InventoryRepository inventory;
  late final FinanceRepository finance;
  late final ConnectorsIntegrationApi connectors;

  /// Meta integration — ads reads, KPIs, and ad↔product links.
  late final MetaAdsIntegrationApi metaAds;

  /// Feeef Lab (chat, voice, image/poster, automations, ads, media, billing) at `/lab/*`.
  late final LabApi lab;

  late final CurrencyRepository currencies;
  late final CountryRepository countries;
  late final StateRepository states;
  late final CityRepository cities;
  late final GeoApi geo;

  late final StorageService storage;

  static final Feeef _instance = Feeef._();
  static Feeef get instance => _instance;
  Feeef._() {
    // Without timeouts a stalled mobile connection hangs a request forever (the stores page
    // stayed on its loading state and retries were skipped). Calls that legitimately run longer
    // set their own receiveTimeout.
    client = Dio(
      BaseOptions(
        baseUrl: 'http://localhost:3333/api/v1',
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 90),
      ),
    );
    // Decode JSON off the UI isolate on VM targets (Dio 5+). Skipped on web:
    // BackgroundTransformer spawns a real isolate and fails with
    // IsolateSpawnException in Flutter web / dart2js.
    if (!Platforms.isWeb) {
      client.transformer = BackgroundTransformer();
    }
    client.options.headers['Accept'] = 'application/json';
    // Not on the web: a non-safelisted header makes the browser send a CORS preflight (one more
    // round trip) before every call, the startup GET /configs included.
    if (!Platforms.isWeb) {
      client.options.headers['X-Requested-With'] = 'XMLHttpRequest';
    }

    client.interceptors.add(ZoneCancelInterceptor());
    client.interceptors.add(PublicSignInInterceptor());

    actions = Actions(client: client);
    imageGenerations = ImageGenerationsRepository(client: client);
    brandStudios = BrandStudiosRepository(client: client);
    postStudios = PostStudiosRepository(client: client);
    uiStudios = UiStudiosRepository(client: client);
    ai = imageGenerations;
    analytics = Analytics(client: client);
    metrics = MetricsRepository(client: client);
    team = TeamRepository(client: client);
    stores = StoreRepository(client: client);
    orders = OrderRepository(client: client);
    ordersV1 = OrdersV1Api(client: client);
    cloudDelivery = CloudDeliveryApi(client: client);
    products = ProductRepository(client: client);
    imagePromptTemplates = ImagePromptTemplateRepository(client: client);
    packages = PackagesApi(client);
    reviews = ReviewsRepository(client: client);
    messaging = MessagingRepository(client: client);
    feedbacks = FeedbackRepository(client: client);
    notifications = NotificationsRepository(client: client);
    categories = CategoryRepository(client: client);
    cloudWallet = CloudWalletRepository(client: client);
    storeCloudPayments = StoreCloudPaymentsRepository(client: client);
    storeDeposits = StoreDepositsRepository(client: client);
    transfers = TransferRepository(client: client);
    configs = ConfigRepository(client: client);
    apps = AppRepository(client: client);
    oauth = OAuthRepository(client: client);
    promos = PromoRepository(client: client);
    inventory = InventoryRepository(client: client);
    finance = FinanceRepository(client: client);
    connectors = ConnectorsIntegrationApi(client: client);
    metaAds = MetaAdsIntegrationApi(client: client);
    lab = LabApi(client);
    files = FileService(client: client);

    currencies = CurrencyRepository(client: client);
    countries = CountryRepository(client: client);
    states = StateRepository(client: client);
    cities = CityRepository(client: client);
    geo = GeoApi(client: client);

    storage = StorageService(client: client);
  }

  bool _initialized = false;

  /// Initializes the SDK with API base URL and optional config (for realtime URL and env flags).
  ///
  /// When [config] is provided, Transmit/realtime use [config.baseUrl] and [config.isProduction].
  /// [getPushToken] is optional: if provided, it is used during sign-in/sign-up to send a push
  /// token (e.g. FCM) to the backend. The SDK does not depend on Firebase; the app supplies
  /// this callback when it uses push notifications (e.g. `() => FirebaseMessaging.instance.getToken()`).
  /// [storage] is required for auth persistence (token, user). The SDK does not depend on
  /// Flutter or shared_preferences; the app provides an implementation (e.g. wrapping SharedPreferences).
  /// Call once before using any repository. Throws if already initialized.
  Future<void> init({
    required String baseUrl,
    required FeeefStorage storage,
    FeeefConfig? config,
    Future<String?> Function()? getPushToken,
  }) async {
    if (_initialized) throw "Already initialized";
    _initialized = true;
    Feeef.debugMode = config?.debugMode ?? false;
    client.options.baseUrl = baseUrl;
    client.options.headers['Accept'] = 'application/json';
    // Not on the web: a non-safelisted header makes the browser send a CORS preflight (one more
    // round trip) before every call, the startup GET /configs included.
    if (!Platforms.isWeb) {
      client.options.headers['X-Requested-With'] = 'XMLHttpRequest';
    }

    if (Feeef.debugMode) {
      _installPerfTraceInterceptor(client);
    }

    final transmitBaseUrl = config != null
        ? config.baseUrl
        : (baseUrl.endsWith('/api/v1')
              ? baseUrl.substring(0, baseUrl.length - 7)
              : 'https://api.feeef.org');
    final useDevRealtime = config != null
        ? (!config.isProduction && config.debugMode)
        : false;
    final uid = cuid();
    final transmit = Transmit(
      TransmitOptions(
        uidGenerator: () => uid,
        baseUrl: useDevRealtime ? "http://127.0.0.1:3333" : transmitBaseUrl,
        httpClientFactory: (baseUrl, uid) =>
            TransmitHttpClient(baseUrl: baseUrl, uid: uid, dio: client),
        maxReconnectAttempts: 20,
        reconnectInitialDelay: Duration(seconds: 1),
        reconnectMaxDelay: Duration(seconds: 10),
        reconnectBackoffMultiplier: 2.0,
        reconnectJitterFactor: 0.1,
        heartbeatTimeout: Duration(seconds: 30),
        onReconnectAttempt: (attempt) {
          developer.log('Reconnect attempt $attempt');
        },
        onReconnectFailed: () {
          developer.log('Reconnect failed');
        },
        onSubscribeFailed: (response) {
          developer.log('Subscribe failed: ${response.statusCode} ${response}');
        },
        onSubscription: (subscription) {
          developer.log('Subscription created: ${subscription}');
        },
        onUnsubscription: (subscription) {
          developer.log('Subscription deleted: ${subscription}');
        },
        onDisconnected: () {
          developer.log('Disconnected');
        },
        onReconnecting: () {
          developer.log('Reconnecting');
        },
        onReconnected: () {
          developer.log('Reconnected');
        },
      ),
    );
    transmit.onMessage((channel, payload) {
      developer.log('-- Received message on $channel');
    });
    realtime = Realtime(transmit: transmit);
    users = UserRepository(
      client: client,
      realtime: realtime,
      storage: storage,
      getPushToken: getPushToken,
    );

    await users.init();
    client.interceptors.add(
      CloudAiWorkflowIntents(
        storage: storage,
        accountId: () => users.auth?.user.id,
      ),
    );
    realtime.init();
    // The update gate compares this payload to the app build number.
    // Painting before it arrives treats the version as missing and asks for
    // an update that the server did not require.
    await configs.init();
  }
}

/// Tags each API call with `X-Client-Trace-Id` and logs round-trip latency in debug builds.
void _installPerfTraceInterceptor(Dio client) {
  client.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        options.headers['X-Client-Trace-Id'] = cuid();
        options.extra['_perfStartMs'] = DateTime.now().millisecondsSinceEpoch;
        handler.next(options);
      },
      onResponse: (response, handler) {
        _logPerfResponse(response.requestOptions, response.statusCode);
        handler.next(response);
      },
      onError: (error, handler) {
        _logPerfResponse(error.requestOptions, error.response?.statusCode);
        handler.next(error);
      },
    ),
  );
}

void _logPerfResponse(RequestOptions options, int? statusCode) {
  final startMs = options.extra['_perfStartMs'] as int?;
  if (startMs == null) return;
  final elapsed = DateTime.now().millisecondsSinceEpoch - startMs;
  developer.log(
    '[Perf] ${options.method} ${options.uri} → ${statusCode ?? '—'} ${elapsed}ms',
    name: 'feeef.perf',
  );
}
