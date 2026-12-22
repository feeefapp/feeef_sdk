/// WhatsApp, Telegram & SMS (Feeef Cloud Messaging) for one store: the accounts it may send
/// from ([MessagingAccount]), connecting its own, its templates and test sends (backend
/// `messaging_controller.ts`, `stores/:storeId/messaging/*`, scope `store.integrations`).
///
/// Settings themselves are a normal integration (`store.integrations.messaging`,
/// [MessagingIntegration]) written through `stores/:id/integrations/messaging`.
///
/// Errors: 503 `{code: 'messaging_disabled'}` when the platform switch is off, 502
/// `{code, message, details?}` for Cloud failures, 422 `{field}` for a missing or bad field.
/// [MessagingError.of] reads any of them from a [DioException].
library;

import 'dart:math';

import 'package:dio/dio.dart';

import '../realtime/realtime.dart';
import 'accounts.dart';
import 'files_repository.dart';
import 'inbox_repository.dart';
import 'templates.dart';

/// Where linking an account by QR code stands (`GET .../accounts/:id/pairing`): a WhatsApp
/// number ([AccountKind.whatsappQr]) or a Telegram user ([AccountKind.telegramUser]).
class AccountPairing {
  const AccountPairing({
    required this.state,
    this.status,
    this.qr,
    this.qrExpiresAt,
    this.code,
    this.phone,
    this.name,
    this.passwordHint,
    this.codeVia,
  });

  /// `pairing` (waiting for a scan), `code_needed` (`telegram_user` linked by phone number: ask
  /// for the login code, then `submitCode`), `password_needed` (`telegram_user` with two-step
  /// verification: ask for the password, then `submitPassword`), `connected` or `logged_out`.
  final String state;

  /// The account's status (`connecting`, `connected`, `disconnected`).
  final String? status;

  /// Raw QR payload to render as a QR code (`2@…` for WhatsApp, `tg://login?token=…` for
  /// Telegram); it rotates (WhatsApp about every 20 s, Telegram about 30 s): poll every 2 s.
  final String? qr;
  final DateTime? qrExpiresAt;

  /// WhatsApp with a phone number: the 8-character code to type on the phone instead of scanning.
  final String? code;

  /// The linked number (digits for WhatsApp, `+phone` or `@username` for Telegram) once connected.
  final String? phone;
  final String? name;

  /// `telegram_user`, while [state] is `password_needed`: the hint of the cloud password.
  final String? passwordHint;

  /// `telegram_user`, while [state] is `code_needed`: where Telegram sent the login code
  /// (`app`, `sms` or `call`).
  final String? codeVia;

  bool get isConnected => state == 'connected';
  bool get isLoggedOut => state == 'logged_out';
  bool get needsCode => state == 'code_needed';
  bool get needsPassword => state == 'password_needed';

  factory AccountPairing.fromJson(Map<String, dynamic> json) => AccountPairing(
    state: json['state'] as String? ?? 'pairing',
    status: json['status'] as String?,
    qr: json['qr'] as String?,
    qrExpiresAt: DateTime.tryParse(json['qr_expires_at'] as String? ?? ''),
    code: json['code'] as String?,
    phone: json['phone'] as String?,
    name: json['name'] as String?,
    passwordHint: json['password_hint'] as String?,
    codeVia: json['code_via'] as String?,
  );
}

/// What [MessagingRepository.connect] answers: the new [account] and, for a QR-linked account
/// ([AccountKind.whatsappQr], [AccountKind.telegramUser]), its first [pairing] (poll `pairing` every 2
/// seconds while it is shown; the QR rotates).
class ConnectedAccount {
  const ConnectedAccount({required this.account, this.pairing});
  final MessagingAccount account;
  final AccountPairing? pairing;
}

/// A message Cloud accepted (`queued`, `sent`, …).
class MessagingTestResult {
  const MessagingTestResult({required this.id, required this.status});

  final String id;
  final String status;

  factory MessagingTestResult.fromJson(Map<String, dynamic> json) =>
      MessagingTestResult(
        id: json['id'].toString(),
        status: json['status'] as String? ?? 'queued',
      );
}

/// One entry of an order's message ledger (`order.claims.messageSends[key]`, keys
/// `confirmation` and `rule:<ruleId>`).
class OrderMessageSend {
  const OrderMessageSend({
    required this.key,
    this.at,
    required this.status,
    this.message,
    this.error,
  });

  final String key;
  final DateTime? at;

  /// `queued`, `sent`, `delivered`, `read`, `failed` or `unknown`.
  final String status;

  /// Cloud's message id.
  final String? message;
  final String? error;

  /// Every entry of [claims]' `messageSends`, oldest first.
  static List<OrderMessageSend> fromClaims(Map<String, dynamic>? claims) {
    final raw = claims?['messageSends'];
    if (raw is! Map) return const [];
    final out = <OrderMessageSend>[
      for (final e in raw.entries)
        if (e.value is Map)
          OrderMessageSend(
            key: e.key.toString(),
            at: DateTime.tryParse((e.value as Map)['at']?.toString() ?? ''),
            status: (e.value as Map)['status']?.toString() ?? 'unknown',
            message: (e.value as Map)['message']?.toString(),
            error: switch ((e.value as Map)['error']) {
              final String s => s,
              final Map m => m['message']?.toString(),
              _ => null,
            },
          ),
    ];
    out.sort((a, b) => (a.at ?? DateTime(0)).compareTo(b.at ?? DateTime(0)));
    return out;
  }
}

/// A refusal of the messaging API, read from a [DioException].
class MessagingError {
  const MessagingError({
    this.status,
    this.code,
    this.message,
    this.field,
    this.details = const {},
  });

  /// HTTP status (null when the request never got an answer).
  final int? status;
  final String? code;
  final String? message;

  /// The field a 422 points at (`phoneNumberId`, `to`, `template`, …).
  final String? field;

  /// The refusal's `details` (Cloud's, passed through).
  final Map<String, dynamic> details;

  /// The platform switch is off (503 `messaging_disabled`).
  bool get disabled => status == 503 && code == 'messaging_disabled';

  /// Feeef Cloud failed or refused feeef (502): worth a retry.
  bool get cloudFailed => status == 502;

  /// Meta refused a template at submission (`messaging_template_rejected`).
  bool get templateRejected => code == 'messaging_template_rejected';

  /// The name is taken in this language, or Meta still holds a deleted one (up to 4 weeks).
  bool get templateExists => code == 'messaging_template_exists';

  /// The store's daily spend limit stopped a send (402; `details`: `day`, `daily_cap_micros`,
  /// `spent_micros`, `estimated_micros`).
  bool get spendCapReached => code == 'messaging_spend_cap_reached';

  /// The balance cannot pay for the send (402 `insufficient_balance`).
  bool get insufficientBalance => code == 'insufficient_balance';

  /// Meta's own words for a refused template, to show the merchant.
  String? get providerMessage => details['provider_message']?.toString();

  /// `validation_failed` field errors by path (`body`, `header.text`, `buttons.2.text`,
  /// `examples.customer_name`, `authentication.code_expiration_minutes`…), first message kept.
  Map<String, String> get fieldErrors {
    final fields = details['fields'];
    if (fields is! List) return const {};
    final out = <String, String>{};
    for (final f in fields) {
      if (f is! Map) continue;
      final path = f['path']?.toString() ?? '';
      out.putIfAbsent(path, () => f['message']?.toString() ?? '');
    }
    return out;
  }

  static MessagingError of(Object error) {
    if (error is! DioException) return MessagingError(message: '$error');
    final data = error.response?.data;
    final map = data is Map ? data : const {};
    final details = map['details'];
    return MessagingError(
      status: error.response?.statusCode,
      code: map['code']?.toString(),
      message: map['message']?.toString() ?? error.message,
      field: map['field']?.toString(),
      details: details is Map ? Map<String, dynamic>.from(details) : const {},
    );
  }
}

/// `ff.messaging`: the merchant side of WhatsApp & SMS for one store.
class MessagingRepository {
  MessagingRepository({required this.client})
    : conversations = ConversationsRepository(client),
      notes = NotesRepository(client),
      contacts = ContactsRepository(client),
      messages = InboxMessagesRepository(client),
      batch = MessagingBatchRepository(client),
      files = MessagingFilesRepository(client),
      spend = MessagingSpendRepository(client);

  final Dio client;

  /// The team inbox: threads (`inbox.read` / `inbox.reply` / `inbox.assign`).
  final ConversationsRepository conversations;

  /// Internal notes on threads.
  final NotesRepository notes;

  /// The store's contacts (`contacts.read`).
  final ContactsRepository contacts;

  /// Message history across threads, e.g. one order's by `ref: ['order:<id>']`.
  final InboxMessagesRepository messages;

  /// Pictures, videos, voice notes and files of the threads.
  final MessagingFilesRepository files;

  /// Batch sends (`inbox.bulk`).
  final MessagingBatchRepository batch;

  /// Prices, spend and the daily cap (`messaging.spend.read`; the cap is the owner's).
  final MessagingSpendRepository spend;

  /// Live hints for the store's inbox (`{type, id, revision, updatedAt}`, never text): refetch
  /// the named thread.
  Stream<InboxLiveEvent> live(Realtime realtime, String storeId) =>
      inboxLiveEvents(realtime, storeId);

  String _base(String storeId) =>
      '/stores/${Uri.encodeComponent(storeId)}/messaging';

  Map<String, dynamic> _map(Response<dynamic> res) =>
      Map<String, dynamic>.from(res.data as Map);

  /// Accounts the store may use (its own and the shared ones Feeef runs, by
  /// [MessagingAccount.owner]) and the kinds it can still add ([MessagingAccounts.connect]).
  Future<MessagingAccounts> accounts(
    String storeId, {
    CancelToken? cancelToken,
  }) async {
    final res = await client.get(
      '${_base(storeId)}/accounts',
      cancelToken: cancelToken,
    );
    return MessagingAccounts.fromJson(_map(res));
  }

  /// Connects an account: `connect(CreateAccount.telegramBot(botToken: …))`, one constructor per
  /// kind. Does not put it in any list: save the settings (`confirmation.accounts`,
  /// `updates.accounts`) afterwards. A QR number answers with its first
  /// [ConnectedAccount.pairing]; [deleteAccount] the pending account if the merchant gives up.
  Future<ConnectedAccount> connect(
    String storeId,
    CreateAccount account, {
    CancelToken? cancelToken,
  }) async {
    final res = await client.post(
      '${_base(storeId)}/accounts',
      data: account.toJson(),
      cancelToken: cancelToken,
    );
    final body = _map(res);
    return ConnectedAccount(
      account: MessagingAccount.fromJson(
        Map<String, dynamic>.from(body['data'] as Map),
      ),
      pairing: body['pairing'] is Map
          ? AccountPairing.fromJson(
              Map<String, dynamic>.from(body['pairing'] as Map),
            )
          : null,
    );
  }

  /// Starts "Connect with Facebook" (WhatsApp Embedded Signup): a page URL, valid 20 minutes, to
  /// open in a browser. The merchant signs in with Facebook there and picks or creates the
  /// WhatsApp account and number; the page connects it. Reload [accounts] when the user comes back.
  Future<Uri> whatsappSignup(String storeId, {CancelToken? cancelToken}) async {
    final res = await client.post(
      '${_base(storeId)}/accounts/whatsapp-signup',
      cancelToken: cancelToken,
    );
    final data = Map<String, dynamic>.from(_map(res)['data'] as Map);
    return Uri.parse(data['url'] as String);
  }

  /// Pairing state of a QR-linked number. With [phone] (country code, digits) it returns the
  /// [AccountPairing.code] to type on the phone instead of a QR; on a `telegram_user` Telegram
  /// sends a login code to the number instead (state `code_needed`, then [submitCode]), and every
  /// call with [phone] sends a new one. On a `disconnected` number it
  /// restarts pairing (scan again).
  Future<AccountPairing> pairing(
    String storeId,
    String accountId, {
    String? phone,
    CancelToken? cancelToken,
  }) async {
    final digits = phone?.replaceAll(RegExp(r'[^0-9]'), '');
    final res = await client.get(
      '${_base(storeId)}/accounts/${Uri.encodeComponent(accountId)}/pairing',
      queryParameters: {
        if (digits != null && digits.isNotEmpty) 'phone': digits,
      },
      cancelToken: cancelToken,
    );
    return AccountPairing.fromJson(
      Map<String, dynamic>.from(_map(res)['data'] as Map),
    );
  }

  /// Telegram login by phone number: sends the login [code] Telegram sent, once the pairing
  /// [AccountPairing.state] is `code_needed` (`telegram_user` only). Answers the pairing
  /// (connected, or `password_needed`). A wrong code is a 422 on `code` and the login stays open;
  /// an expired one is `messaging_connect_session_expired` (ask again with [pairing] and `phone`).
  /// The code is never stored or logged.
  Future<AccountPairing> submitCode(
    String storeId,
    String accountId,
    String code, {
    CancelToken? cancelToken,
  }) async {
    final res = await client.post(
      '${_base(storeId)}/accounts/${Uri.encodeComponent(accountId)}/code',
      data: {'code': code},
      cancelToken: cancelToken,
    );
    return AccountPairing.fromJson(
      Map<String, dynamic>.from(_map(res)['data'] as Map),
    );
  }

  /// Telegram two-step verification: sends the account's cloud [password] once the pairing
  /// [AccountPairing.state] is `password_needed` (`telegram_user` only). Answers the pairing
  /// (connected, or still `password_needed` after a wrong password, which Cloud answers as a 422
  /// on `password`). The password is never stored or logged.
  Future<AccountPairing> submitPassword(
    String storeId,
    String accountId,
    String password, {
    CancelToken? cancelToken,
  }) async {
    final res = await client.post(
      '${_base(storeId)}/accounts/${Uri.encodeComponent(accountId)}/password',
      data: {'password': password},
      cancelToken: cancelToken,
    );
    return AccountPairing.fromJson(
      Map<String, dynamic>.from(_map(res)['data'] as Map),
    );
  }

  /// Removes one of the store's own accounts; the backend takes it out of every list of the
  /// store's settings (confirmation and status updates).
  Future<void> deleteAccount(
    String storeId,
    String accountId, {
    CancelToken? cancelToken,
  }) async {
    await client.delete(
      '${_base(storeId)}/accounts/${Uri.encodeComponent(accountId)}',
      cancelToken: cancelToken,
    );
  }

  /// Reads a WhatsApp Business account's templates from Meta again (new approvals show up
  /// after this).
  Future<Map<String, dynamic>> syncTemplates(
    String storeId,
    String accountId, {
    CancelToken? cancelToken,
  }) async {
    final res = await client.post(
      '${_base(storeId)}/accounts/${Uri.encodeComponent(accountId)}/sync-templates',
      data: const <String, dynamic>{},
      cancelToken: cancelToken,
    );
    final data = _map(res)['data'];
    return data is Map ? Map<String, dynamic>.from(data) : const {};
  }

  /// The platform's own API as this account, for what the common schema lacks
  /// ([MessagingCapabilities.native]): a Bot API method (`getChat`), or [method] `GET`/`POST` with
  /// a Graph API [path] on WhatsApp Business. Messages go through [conversations].
  Future<dynamic> call(
    String storeId,
    String accountId, {
    required String method,
    String? path,
    Map<String, dynamic>? payload,
    CancelToken? cancelToken,
  }) async {
    final res = await client.post(
      '${_base(storeId)}/accounts/${Uri.encodeComponent(accountId)}/call',
      data: {'method': method, 'path': ?path, 'payload': ?payload},
      cancelToken: cancelToken,
    );
    final data = _map(res)['data'];
    return data is Map ? data['result'] : null;
  }

  /// Templates of every kind, one page ([TemplatePage.nextCursor] for the next). Give [account]
  /// or [conversation] and each template says whether it can be sent there
  /// ([MessagingTemplate.usable], [MessagingTemplate.reason]); they filter nothing.
  Future<TemplatePage> templates(
    String storeId, {
    TemplateKind? kind,
    TemplateStatus? status,
    String? account,
    String? conversation,
    int? limit,
    String? cursor,
    CancelToken? cancelToken,
  }) async {
    final res = await client.get(
      '${_base(storeId)}/templates',
      queryParameters: {
        'kind': ?kind?.name,
        'status': ?status?.value,
        'account': ?account,
        'conversation': ?conversation,
        'limit': ?limit,
        'cursor': ?cursor,
      },
      cancelToken: cancelToken,
    );
    return TemplatePage.fromJson(_map(res));
  }

  Future<MessagingTemplate> template(
    String storeId,
    String templateId, {
    CancelToken? cancelToken,
  }) async {
    final res = await client.get(
      '${_base(storeId)}/templates/${Uri.encodeComponent(templateId)}',
      cancelToken: cancelToken,
    );
    return MessagingTemplate.fromJson(_map(res));
  }

  /// Cloud's variable catalog. With [order] (an order id of the store) it also carries that
  /// order's [MessagingVariables.values], so a screen previews or fills a template without
  /// mapping order fields itself. [locale] (`ar`, `fr` or `en`) is the language of the labels.
  Future<MessagingVariables> variables(
    String storeId, {
    String? order,
    String? locale,
    CancelToken? cancelToken,
  }) async {
    final res = await client.get(
      '${_base(storeId)}/variables',
      queryParameters: {'order': ?order, 'locale': ?locale},
      cancelToken: cancelToken,
    );
    return MessagingVariables.fromJson(_map(res));
  }

  /// Ready-made templates in [locale] (`ar`, `fr` or `en`; others get English), with the
  /// store's name written in.
  Future<List<MessagingTemplatePreset>> templatePresets(
    String storeId, {
    required String locale,
    CancelToken? cancelToken,
  }) async {
    final res = await client.get(
      '${_base(storeId)}/template-presets',
      queryParameters: {'locale': locale},
      cancelToken: cancelToken,
    );
    return [
      for (final row in (_map(res)['data'] as List? ?? const []))
        MessagingTemplatePreset.fromJson(Map<String, dynamic>.from(row as Map)),
    ];
  }

  /// Creates a template: `createTemplate(storeId, CreateTemplate.message(name: …, text: …))`.
  /// A WhatsApp one is a draft until [submitTemplate]. Pass the same [idempotencyKey] when
  /// retrying one creation. Refusals: 400 `validation_failed` ([MessagingError.fieldErrors]),
  /// 409 `messaging_template_exists`.
  Future<MessagingTemplate> createTemplate(
    String storeId,
    CreateTemplate template, {
    String? idempotencyKey,
    CancelToken? cancelToken,
  }) async {
    final res = await client.post(
      '${_base(storeId)}/templates',
      data: template.toJson(),
      options: _key(idempotencyKey),
      cancelToken: cancelToken,
    );
    return MessagingTemplate.fromJson(_map(res));
  }

  /// Sends a WhatsApp draft to Meta for review (usually minutes, up to 24 hours): status
  /// `in_review`. Refusals: 409 `messaging_template_exists`, 422 `messaging_template_rejected`
  /// ([MessagingError.providerMessage]).
  Future<MessagingTemplate> submitTemplate(
    String storeId,
    String templateId, {
    String? idempotencyKey,
    CancelToken? cancelToken,
  }) async {
    final res = await client.post(
      '${_base(storeId)}/templates/${Uri.encodeComponent(templateId)}/submit',
      options: _key(idempotencyKey),
      cancelToken: cancelToken,
    );
    return MessagingTemplate.fromJson(_map(res));
  }

  /// Edits a template: [name] and [texts] of free text, or the whole [content] of a WhatsApp
  /// one (its name and language can't change; a draft stays a draft, one with Meta goes back to
  /// review, and an approved one can be edited once a day).
  Future<MessagingTemplate> updateTemplate(
    String storeId,
    String templateId, {
    String? name,
    List<String>? texts,
    MessagingTemplateDraft? content,
    String? idempotencyKey,
    CancelToken? cancelToken,
  }) async {
    final res = await client.patch(
      '${_base(storeId)}/templates/${Uri.encodeComponent(templateId)}',
      data: {
        ...?content?.toJson()
          ?..remove('name')
          ..remove('locale'),
        'name': ?name,
        if (texts != null)
          'parts': [for (final t in texts) TemplatePart(t).toJson()],
      },
      options: _key(idempotencyKey),
      cancelToken: cancelToken,
    );
    return MessagingTemplate.fromJson(_map(res));
  }

  /// Deletes [templateId] (on Meta first when it was submitted; Meta keeps the name blocked for
  /// up to 4 weeks).
  Future<void> deleteTemplate(
    String storeId,
    String templateId, {
    CancelToken? cancelToken,
  }) async {
    await client.delete(
      '${_base(storeId)}/templates/${Uri.encodeComponent(templateId)}',
      cancelToken: cancelToken,
    );
  }

  Options _key(String? idempotencyKey) => Options(
    headers: {'Idempotency-Key': idempotencyKey ?? newIdempotencyKey()},
  );

  static final _random = Random.secure();

  /// A fresh key for one submission.
  static String newIdempotencyKey() {
    final bytes = List<int>.generate(16, (_) => _random.nextInt(256));
    return 'ff-tpl-${bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join()}';
  }

  /// Sends [template] (an id) to [to] (usually the merchant's own phone), filled with [order]'s
  /// values or, without one, the catalog's examples.
  Future<MessagingTestResult> sendTest(
    String storeId, {
    required String to,
    required String template,
    String? order,
    CancelToken? cancelToken,
  }) async {
    final res = await client.post(
      '${_base(storeId)}/test',
      data: {'to': to.trim(), 'template': template, 'order': ?order},
      cancelToken: cancelToken,
    );
    return MessagingTestResult.fromJson(
      Map<String, dynamic>.from(_map(res)['data'] as Map),
    );
  }
}
