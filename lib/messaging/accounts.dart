/// Messaging accounts: one model for every way a store talks to customers (WhatsApp Business,
/// WhatsApp by QR code, Telegram bot, Telegram user, SMS), as the feeef API serves them under
/// `stores/:storeId/messaging/accounts` (backend `messaging_controller.ts`; contract
/// `docs/messaging/accounts-model.md`).
///
/// An account has one discriminator, its [AccountKind]. Where a screen needs a split, filter by
/// [MessagingAccount.owner] or [MessagingAccount.kind]; there are no `isQr` / own / platform
/// shortcuts.
library;

typedef _Json = Map<String, dynamic>;

_Json _map(Object? v) =>
    v is Map ? Map<String, dynamic>.from(v) : <String, dynamic>{};

DateTime? _time(Object? v) => DateTime.tryParse('${v ?? ''}');

/// What an account is. `channel` is derived from it.
enum AccountKind {
  /// WhatsApp Cloud API (Meta), connected with Facebook or with pasted credentials.
  whatsappBusiness('whatsapp_business', 'whatsapp'),

  /// A WhatsApp number linked by scanning a code or typing a pairing code (unofficial).
  whatsappQr('whatsapp_qr', 'whatsapp'),

  /// A Telegram bot (a bot can't write first: the customer messages it).
  telegramBot('telegram_bot', 'telegram'),

  /// SMS through the store's Twilio credentials.
  sms('sms', 'sms'),

  /// A person's own Telegram account, linked by scanning a `tg://login?token=…` code (Telegram's
  /// "Link Desktop Device"; unofficial user client). It can write first. Read
  /// [MessagingAccount.capacity] for how many new chats it may still start.
  telegramUser('telegram_user', 'telegram'),

  /// Feeef's own Telegram gateway (verification codes); platform only.
  telegramGateway('telegram_gateway', 'telegram');

  const AccountKind(this.value, this.channel);

  /// The wire value.
  final String value;

  /// `whatsapp`, `telegram` or `sms`.
  final String channel;

  /// The kind for a wire value, or null when this client does not know it.
  static AccountKind? tryParse(Object? value) {
    for (final kind in values) {
      if (kind.value == value) return kind;
    }
    return null;
  }

  static AccountKind parse(Object? value) =>
      tryParse(value) ??
      (throw FormatException('Unknown account kind: $value'));
}

/// Whose account it is: the store's own (`project`) or a shared one Feeef runs (`platform`).
enum AccountOwner {
  project,
  platform;

  static AccountOwner parse(Object? value) =>
      value == 'platform' ? platform : project;
}

/// Where an account stands. Read [MessagingAccount.fix] for what the user must do.
enum AccountStatus {
  connecting,
  connected,
  restricted,
  disconnected,
  disabled;

  /// Unknown values read as [disabled] (nothing can be sent), a missing one as [connected].
  static AccountStatus parse(Object? value) {
    if (value == null) return connected;
    for (final status in values) {
      if (status.name == value) return status;
    }
    return disabled;
  }
}

/// What the user must do to bring an account back: scan the code again (a logged-out QR
/// number) or reconnect it (a revoked Meta token).
enum AccountFix {
  rescan,
  reconnect;

  static AccountFix? tryParse(Object? value) {
    for (final fix in values) {
      if (fix.name == value) return fix;
    }
    return null;
  }
}

/// How much an account can still start right now (`telegram_user`; null for other kinds and
/// while not connected).
class AccountCapacity {
  const AccountCapacity({
    required this.level,
    this.newChatsLeft,
    this.resetsAt,
    this.waitUntil,
  });

  /// `ok`, `low` (a quarter or less left), `empty` (nothing until [waitUntil] or [resetsAt]) or
  /// `blocked` (the provider restricted the account).
  final String level;

  /// New chats the account may still start in the current 24 hours.
  final int? newChatsLeft;

  /// When the next slot frees up.
  final DateTime? resetsAt;

  /// Nothing can be sent before this moment (a flood wait, or the end of a restriction).
  final DateTime? waitUntil;

  bool get isOk => level == 'ok';
  bool get isLow => level == 'low';
  bool get isEmpty => level == 'empty';
  bool get isBlocked => level == 'blocked';

  factory AccountCapacity.fromJson(Map<String, dynamic> json) =>
      AccountCapacity(
        level: json['level'] as String? ?? 'ok',
        newChatsLeft: (json['new_chats_left'] as num?)?.toInt(),
        resetsAt: _time(json['resets_at']),
        waitUntil: _time(json['wait_until']),
      );
}

/// The files of one kind an account takes.
class MediaRule {
  const MediaRule({required this.maxBytes, this.types = const []});

  /// The largest, in bytes.
  final int maxBytes;

  /// MIME types it takes; empty = any.
  final List<String> types;

  bool takes(String mimeType, int size) =>
      size <= maxBytes && (types.isEmpty || types.contains(mimeType));

  factory MediaRule.fromJson(Map<String, dynamic> json) => MediaRule(
    maxBytes: (json['max_bytes'] as num?)?.toInt() ?? 0,
    types: [for (final t in (json['types'] as List? ?? const [])) '$t'],
  );
}

/// What an account can delete for the contact too.
class DeleteCapability {
  const DeleteCapability({this.everyone = false, this.hours, this.inbound = false});

  final bool everyone;

  /// How long after sending it stays possible; null without a limit.
  final int? hours;

  /// Whether the contact's messages can be deleted too.
  final bool inbound;

  factory DeleteCapability.fromJson(Map<String, dynamic> json) =>
      DeleteCapability(
        everyone: json['everyone'] == true,
        hours: (json['hours'] as num?)?.toInt(),
        inbound: json['inbound'] == true,
      );
}

/// What an account can do, as Cloud publishes it per kind (never hard-code "WhatsApp needs a
/// template": read this).
class MessagingCapabilities {
  const MessagingCapabilities({
    required this.start,
    this.windowHours,
    this.content = const [],
    this.voice = false,
    this.interactive = false,
    this.media = const {},
    this.reactions,
    this.replies = false,
    this.native = false,
    this.pacing = false,
    this.templates = 'none',
    this.delete,
    this.presence = false,
  });

  /// How a chat with a new person starts: `free`, `template` (only an approved template) or
  /// `customer_first` (the customer must write first).
  final String start;

  /// Hours free text stays possible after the customer's last message; null without a window.
  final int? windowHours;

  /// Content kinds the account carries (`text`, `image`, `voice`, `document`, …).
  final List<String> content;
  final bool voice;
  final bool interactive;

  /// The files it takes, per media kind (`image`, `video`, `audio`, `voice`, `document`…).
  final Map<String, MediaRule> media;

  /// The emojis it takes as a reaction: null = no reactions, empty = any emoji.
  final List<String>? reactions;

  /// Whether a message can quote another (`reply_to`).
  final bool replies;

  /// Whether it takes `native` content and `MessagingRepository.call`.
  final bool native;

  /// The account paces new chats (a gap between first messages and a daily cap).
  final bool pacing;

  /// `required_outside_window`, `optional` or `none`.
  final String templates;

  /// What it can delete for everyone; null = only from the store's own inbox.
  final DeleteCapability? delete;

  /// Whether it can tell if the contact is online (`ConversationsRepository.presence`).
  final bool presence;

  bool get customerFirst => start == 'customer_first';
  bool get templateFirst => start == 'template';

  factory MessagingCapabilities.fromJson(Map<String, dynamic> json) =>
      MessagingCapabilities(
        start: json['start'] as String? ?? 'free',
        windowHours: (json['window_hours'] as num?)?.toInt(),
        content: [for (final c in (json['content'] as List? ?? const [])) '$c'],
        voice: json['voice'] == true,
        interactive: json['interactive'] == true,
        media: {
          for (final e in _map(json['media']).entries)
            e.key: MediaRule.fromJson(_map(e.value)),
        },
        reactions: json['reactions'] is Map
            ? [
                for (final e in (_map(json['reactions'])['emojis'] as List? ?? const [])) '$e',
              ]
            : null,
        replies: json['replies'] == true,
        native: json['native'] == true,
        pacing: json['pacing'] == true,
        templates: json['templates'] as String? ?? 'none',
        delete: json['delete'] is Map
            ? DeleteCapability.fromJson(_map(json['delete']))
            : null,
        presence: json['presence'] == true,
      );
}

/// The account a thing belongs to, in the one shape every view uses (a conversation, a
/// preflight, a message).
class AccountRef {
  const AccountRef({
    required this.id,
    required this.kind,
    required this.name,
    this.address,
  });

  /// `snd_…` (the first accounts) or `acc_…`; opaque.
  final String id;
  final AccountKind kind;
  final String name;

  /// The number, the bot's `@username` or the SMS origin.
  final String? address;

  /// `whatsapp`, `telegram` or `sms`.
  String get channel => kind.channel;

  factory AccountRef.fromJson(Map<String, dynamic> json) => AccountRef(
    id: '${json['id'] ?? ''}',
    kind: AccountKind.parse(json['kind']),
    name: '${json['name'] ?? ''}',
    address: json['address'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'kind': kind.value,
    'name': name,
    'address': address,
  };
}

/// An account of a store: its own, or a shared one Feeef runs that it may use.
class MessagingAccount {
  const MessagingAccount({
    required this.id,
    required this.kind,
    required this.owner,
    required this.name,
    this.address,
    required this.status,
    this.fix,
    this.capabilities,
    this.capacity,
    this.connection = const {},
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final AccountKind kind;
  final AccountOwner owner;
  final String name;

  /// The phone number, bot handle or SMS origin; null while connecting.
  final String? address;
  final AccountStatus status;

  /// What the user must do, or null.
  final AccountFix? fix;
  final MessagingCapabilities? capabilities;

  /// How much it can still start now (`telegram_user` only), or null.
  final AccountCapacity? capacity;

  /// Public, kind-specific details (wire snake_case keys): `whatsapp_business` has `via`,
  /// `phone_number_id`, `waba_id`, `quality`, `templates_synced_at`, `webhook_url`; `telegram_bot`
  /// has `username`, `link`; `telegram_user` has `user_id`, `username`, `restricted_reason`; `sms` has `from`. Never secrets.
  final Map<String, dynamic> connection;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  /// `whatsapp`, `telegram` or `sms`.
  String get channel => kind.channel;

  AccountRef get ref =>
      AccountRef(id: id, kind: kind, name: name, address: address);

  factory MessagingAccount.fromJson(Map<String, dynamic> json) =>
      MessagingAccount(
        id: json['id'] as String,
        kind: AccountKind.parse(json['kind']),
        owner: AccountOwner.parse(json['owner']),
        name: json['name'] as String? ?? '',
        address: json['address'] as String?,
        status: AccountStatus.parse(json['status']),
        fix: AccountFix.tryParse(json['fix']),
        capabilities: json['capabilities'] is Map
            ? MessagingCapabilities.fromJson(_map(json['capabilities']))
            : null,
        capacity: json['capacity'] is Map
            ? AccountCapacity.fromJson(_map(json['capacity']))
            : null,
        connection: _map(json['connection']),
        createdAt: _time(json['created_at']),
        updatedAt: _time(json['updated_at']),
      );
}

/// How a WhatsApp Business account is connected.
enum ConnectVia {
  /// "Connect with Facebook" (Embedded Signup).
  facebook,

  /// Pasted credentials.
  token;

  static ConnectVia? tryParse(Object? value) {
    for (final via in values) {
      if (via.name == value) return via;
    }
    return null;
  }
}

/// A kind of account the store can add now (Cloud lists what it supports; the feeef backend
/// narrows it by what this feeef runs).
class ConnectOption {
  const ConnectOption({required this.kind, this.via = const []});

  final AccountKind kind;

  /// Only for [AccountKind.whatsappBusiness]: the ways to connect it.
  final List<ConnectVia> via;

  factory ConnectOption.fromJson(Map<String, dynamic> json) => ConnectOption(
    kind: AccountKind.parse(json['kind']),
    via: [
      for (final v in (json['via'] as List? ?? const []))
        ?ConnectVia.tryParse(v),
    ],
  );
}

/// `GET stores/:id/messaging/accounts`: every account the store may use, and the kinds it can
/// still add.
class MessagingAccounts {
  const MessagingAccounts({required this.data, this.connect = const []});

  final List<MessagingAccount> data;
  final List<ConnectOption> connect;

  /// Whether [kind] can be added (optionally [via]).
  bool canConnect(AccountKind kind, {ConnectVia? via}) {
    for (final option in connect) {
      if (option.kind != kind) continue;
      return via == null || option.via.contains(via);
    }
    return false;
  }

  factory MessagingAccounts.fromJson(Map<String, dynamic> json) {
    // A kind this client does not know yet is skipped, never a crash of the whole list.
    return MessagingAccounts(
      data: [
        for (final row in (json['data'] as List? ?? const []))
          if (AccountKind.tryParse(_map(row)['kind']) != null)
            MessagingAccount.fromJson(_map(row)),
      ],
      connect: [
        for (final row in (json['connect'] as List? ?? const []))
          if (AccountKind.tryParse(_map(row)['kind']) != null)
            ConnectOption.fromJson(_map(row)),
      ],
    );
  }
}

/// A new account, one constructor per kind. Send it with `MessagingRepository.connect`.
sealed class CreateAccount {
  const CreateAccount({this.name});

  /// A name for the account (optional; Cloud picks one otherwise).
  final String? name;

  AccountKind get kind;

  /// A WhatsApp number linked by scanning a QR code (or typing a pairing code); no credentials.
  /// The answer carries the first pairing state; poll `whatsappPairing` while it is shown.
  const factory CreateAccount.whatsappQr({String? name}) = _CreateWhatsAppQr;

  /// A WhatsApp Business number from Meta's one-time Embedded Signup [code].
  const factory CreateAccount.whatsappBusinessFacebook({
    required String code,
    String? name,
  }) = _CreateWhatsAppBusinessFacebook;

  /// A WhatsApp Business number from pasted Meta credentials.
  const factory CreateAccount.whatsappBusinessToken({
    required String phoneNumberId,
    required String wabaId,
    required String accessToken,
    required String appSecret,
    String? name,
  }) = _CreateWhatsAppBusinessToken;

  /// A person's own Telegram account linked by scanning a QR code; no credentials. The answer
  /// carries the first pairing; poll `pairing` while it is shown, and send the 2FA password
  /// with `submitPassword` when the state is `password_needed`.
  const factory CreateAccount.telegramUser({String? name}) =
      _CreateTelegramUser;

  /// A Telegram bot ([botToken] from @BotFather).
  const factory CreateAccount.telegramBot({
    required String botToken,
    String? name,
  }) = _CreateTelegramBot;

  /// SMS through the store's Twilio credentials.
  const factory CreateAccount.sms({
    required String accountSid,
    required String authToken,
    required String from,
    String? name,
  }) = _CreateSms;

  /// The request body (wire snake_case), trimmed, tagged by `kind`.
  Map<String, dynamic> toJson() {
    final trimmed = name?.trim();
    return {
      'kind': kind.value,
      ..._fields(),
      if (trimmed != null && trimmed.isNotEmpty) 'name': trimmed,
    };
  }

  Map<String, dynamic> _fields();
}

final class _CreateWhatsAppQr extends CreateAccount {
  const _CreateWhatsAppQr({super.name});
  @override
  AccountKind get kind => AccountKind.whatsappQr;
  @override
  Map<String, dynamic> _fields() => {};
}

final class _CreateWhatsAppBusinessFacebook extends CreateAccount {
  const _CreateWhatsAppBusinessFacebook({required this.code, super.name});
  final String code;
  @override
  AccountKind get kind => AccountKind.whatsappBusiness;
  @override
  Map<String, dynamic> _fields() => {'via': 'facebook', 'code': code.trim()};
}

final class _CreateWhatsAppBusinessToken extends CreateAccount {
  const _CreateWhatsAppBusinessToken({
    required this.phoneNumberId,
    required this.wabaId,
    required this.accessToken,
    required this.appSecret,
    super.name,
  });
  final String phoneNumberId;
  final String wabaId;
  final String accessToken;
  final String appSecret;
  @override
  AccountKind get kind => AccountKind.whatsappBusiness;
  @override
  Map<String, dynamic> _fields() => {
    'via': 'token',
    'phone_number_id': phoneNumberId.trim(),
    'waba_id': wabaId.trim(),
    'access_token': accessToken.trim(),
    'app_secret': appSecret.trim(),
  };
}

final class _CreateTelegramBot extends CreateAccount {
  const _CreateTelegramBot({required this.botToken, super.name});
  final String botToken;
  @override
  AccountKind get kind => AccountKind.telegramBot;
  @override
  Map<String, dynamic> _fields() => {'bot_token': botToken.trim()};
}

final class _CreateTelegramUser extends CreateAccount {
  const _CreateTelegramUser({super.name});
  @override
  AccountKind get kind => AccountKind.telegramUser;
  @override
  Map<String, dynamic> _fields() => {};
}

final class _CreateSms extends CreateAccount {
  const _CreateSms({
    required this.accountSid,
    required this.authToken,
    required this.from,
    super.name,
  });
  final String accountSid;
  final String authToken;
  final String from;
  @override
  AccountKind get kind => AccountKind.sms;
  @override
  Map<String, dynamic> _fields() => {
    'account_sid': accountSid.trim(),
    'auth_token': authToken.trim(),
    'from': from.trim(),
  };
}
