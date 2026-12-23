/// The store's team inbox (Feeef Cloud Messaging threads) as the feeef API serves it:
/// `stores/:storeId/messaging/{conversations,notes,contacts,messages}` (backend
/// `inbox_controller.ts`). Permissions: `inbox.read` reads, `inbox.reply` answers and writes
/// notes, `inbox.assign` assigns and edits contacts, `inbox.bulk` batch-sends, `contacts.read`
/// lists contacts. The server sets `actor` / `author` (the signed-in user); never send them.
///
/// Errors: 403 (no permission), 404 (not a thread of this store, or not yours), 409
/// `revision_conflict`, 422 `{field}`, 503 `messaging_disabled`. [MessagingError.of] reads them.
library;

import 'dart:collection';

import 'dart:async';

import 'package:dio/dio.dart';

import '../realtime/realtime.dart';
import 'accounts.dart';

typedef Json = Map<String, dynamic>;

Json _json(Object? v) =>
    v is Map ? Map<String, dynamic>.from(v) : <String, dynamic>{};
List<String> _strings(Object? v) => [
  for (final e in (v as List? ?? const [])) '$e',
];
DateTime? _date(Object? v) => DateTime.tryParse('${v ?? ''}');

/// `open`, `pending` or `resolved`.
abstract final class ConversationStatus {
  static const open = 'open';
  static const pending = 'pending';
  static const resolved = 'resolved';
}

/// Why a conversation cannot take everything (`CanSend.reason`).
abstract final class CanSendReason {
  /// WhatsApp's 24-hour window is closed: only an approved template can go.
  static const windowClosed = 'window_closed';

  /// A Telegram bot cannot write first: the customer must message the bot.
  static const customerFirst = 'customer_first';

  /// The account is logged out or disconnected: nothing can go until it is reconnected.
  static const disconnected = 'disconnected';
}

/// What the composer of a conversation can offer right now (Cloud computes it).
class CanSend {
  const CanSend({
    required this.freeText,
    this.until,
    this.content = const [],
    this.reason,
  });

  /// Free text (and every non-template content) can go now.
  final bool freeText;

  /// When free text stops (the WhatsApp window's end); null without a window.
  final DateTime? until;

  /// Content kinds that can go now (`text`, `image`, `voice`, `document`, …).
  final List<String> content;

  /// A [CanSendReason] value, or null when everything the account carries can go.
  final String? reason;

  bool get windowClosed => reason == CanSendReason.windowClosed;
  bool get customerFirst => reason == CanSendReason.customerFirst;
  bool get disconnected => reason == CanSendReason.disconnected;

  /// Whether [kind] (`image`, `voice`, …) can go now.
  bool carries(String kind) => content.contains(kind);

  factory CanSend.fromJson(Json json) => CanSend(
    freeText: json['free_text'] == true,
    until: _date(json['until']),
    content: _strings(json['content']),
    reason: json['reason'] as String?,
  );
}

/// The newest message of a thread (preview only).
class ConversationLastMessage {
  const ConversationLastMessage({
    required this.id,
    this.direction,
    this.preview,
    this.at,
  });

  final String id;
  final String? direction;
  final String? preview;
  final DateTime? at;

  factory ConversationLastMessage.fromJson(Json json) =>
      ConversationLastMessage(
        id: '${json['id']}',
        direction: json['direction'] as String?,
        preview: json['preview'] as String?,
        at: _date(json['at']),
      );
}

/// An order of this store a thread is about.
class EmbeddedOrder {
  const EmbeddedOrder({
    required this.id,
    this.customerName,
    this.customerPhone,
    this.total,
    required this.room,
    this.statusId,
    this.trackingCode,
  });

  final String id;
  final String? customerName;
  final String? customerPhone;
  final num? total;
  final String room;
  final String? statusId;
  final String? trackingCode;

  factory EmbeddedOrder.fromJson(Json json) => EmbeddedOrder(
    id: '${json['id']}',
    customerName: json['customerName'] as String?,
    customerPhone: json['customerPhone'] as String?,
    total: json['total'] is num
        ? json['total'] as num
        : num.tryParse('${json['total']}'),
    room: '${json['room'] ?? ''}',
    statusId: json['statusId'] as String?,
    trackingCode: json['trackingCode'] as String?,
  );
}

/// `counts()`: the groups as a read-only map (key -> count) plus the [total].
class ConversationCounts extends UnmodifiableMapBase<String?, int> {
  ConversationCounts(this._groups, {required this.total});

  final Map<String?, int> _groups;

  /// Every conversation that matched, whatever the grouping (a label group counts a thread once
  /// per label; the total counts it once).
  final int total;

  @override
  int? operator [](Object? key) => _groups[key];

  @override
  Iterable<String?> get keys => _groups.keys;
}

/// A conversation: one per (account, contact). A person reached on two accounts has two.
class InboxConversation {
  const InboxConversation({
    required this.id,
    required this.contact,
    this.contactName,
    this.contactPhone,
    this.telegramUsername,
    required this.status,
    this.assignee,
    this.labels = const [],
    this.refs = const [],
    required this.account,
    this.windowExpiresAt,
    this.canSend = const CanSend(freeText: false),
    this.capabilities,
    this.lastMessage,
    this.lastInboundAt,
    this.unreadInbound = 0,
    this.metadata = const {},
    required this.revision,
    this.createdAt,
    this.updatedAt,
    this.orders = const {},
  });

  final String id;
  final String contact;
  final String? contactName;
  final String? contactPhone;

  /// The Telegram `@username` (without the `@`), once the person wrote to a bot.
  final String? telegramUsername;

  /// A [ConversationStatus] value.
  final String status;

  /// `user:<id>` or null.
  final String? assignee;
  final List<String> labels;

  /// `order:<id>` / `product:<id>`.
  final List<String> refs;

  /// The account every message of this thread goes through.
  final AccountRef account;

  /// `whatsapp`, `telegram` or `sms` (the account's channel).
  String get channel => account.channel;

  /// When the WhatsApp 24-hour window closes (or closed); null on accounts without a window.
  final DateTime? windowExpiresAt;

  /// What the composer can offer now.
  final CanSend canSend;

  /// What its account carries (files, reactions, replies); only on [ConversationsRepository.get].
  final MessagingCapabilities? capabilities;
  final ConversationLastMessage? lastMessage;
  final DateTime? lastInboundAt;
  final int unreadInbound;
  final Json metadata;

  /// Bumps on inbox writes; send it back with a patch to avoid overwriting a newer change.
  final int revision;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  /// Orders of this store the refs name, by order id.
  final Map<String, EmbeddedOrder> orders;

  /// This conversation with another unread count, or the capabilities a list row or a patch
  /// answer leaves out.
  InboxConversation copyWith({int? unreadInbound, MessagingCapabilities? capabilities}) =>
      InboxConversation(
        id: id,
        contact: contact,
        contactName: contactName,
        contactPhone: contactPhone,
        telegramUsername: telegramUsername,
        status: status,
        assignee: assignee,
        labels: labels,
        refs: refs,
        account: account,
        windowExpiresAt: windowExpiresAt,
        canSend: canSend,
        capabilities: capabilities ?? this.capabilities,
        lastMessage: lastMessage,
        lastInboundAt: lastInboundAt,
        unreadInbound: unreadInbound ?? this.unreadInbound,
        metadata: metadata,
        revision: revision,
        createdAt: createdAt,
        updatedAt: updatedAt,
        orders: orders,
      );

  /// The user id of [assignee] (`user:7` -> `7`).
  String? get assigneeUserId =>
      assignee?.startsWith('user:') == true ? assignee!.substring(5) : null;

  factory InboxConversation.fromJson(
    Json json, {
    Map<String, EmbeddedOrder> orders = const {},
  }) {
    final profile = _json(json['contact_profile']);
    final embedded = _json(_json(json['embedded'])['orders']);
    return InboxConversation(
      id: '${json['id']}',
      contact: '${json['contact'] ?? ''}',
      contactName: profile['name'] as String?,
      contactPhone: profile['phone'] as String?,
      telegramUsername: profile['telegram_username'] as String?,
      status: '${json['status'] ?? ConversationStatus.open}',
      assignee: json['assignee'] as String?,
      labels: _strings(json['labels']),
      refs: _strings(json['refs']),
      account: AccountRef.fromJson(_json(json['account'])),
      windowExpiresAt: _date(json['window_expires_at']),
      canSend: CanSend.fromJson(_json(json['can_send'])),
      capabilities: json['capabilities'] is Map
          ? MessagingCapabilities.fromJson(_json(json['capabilities']))
          : null,
      lastMessage: json['last_message'] is Map
          ? ConversationLastMessage.fromJson(_json(json['last_message']))
          : null,
      lastInboundAt: _date(json['last_inbound_at']),
      unreadInbound: (json['unread_inbound'] as num?)?.toInt() ?? 0,
      metadata: _json(json['metadata']),
      revision: (json['revision'] as num?)?.toInt() ?? 0,
      createdAt: _date(json['created_at']),
      updatedAt: _date(json['updated_at']),
      orders: {
        ...orders,
        for (final e in embedded.entries)
          e.key: EmbeddedOrder.fromJson(_json(e.value)),
      },
    );
  }
}

/// A page of a list; [embedded] holds this store's records the rows refer to.
class InboxPage<T> {
  const InboxPage({required this.data, this.nextCursor});

  final List<T> data;
  final String? nextCursor;

  bool get hasMore => nextCursor != null;
}

/// A reaction on a message: at most one per side.
class MessageReaction {
  const MessageReaction({required this.emoji, required this.ours, this.actor});

  final String emoji;

  /// The store's (true) or the customer's.
  final bool ours;

  /// Who of the team reacted last (`user:<id>`).
  final String? actor;

  factory MessageReaction.fromJson(Json json) => MessageReaction(
    emoji: '${json['emoji'] ?? ''}',
    ours: json['by'] == 'business',
    actor: json['actor'] as String?,
  );
}

/// The message a reply answers, short enough to draw above it.
class MessageQuote {
  const MessageQuote({required this.id, required this.direction, this.actor, this.content});

  final String id;

  /// `inbound` or `outbound`.
  final String direction;
  final String? actor;
  final Json? content;

  factory MessageQuote.fromJson(Json json) => MessageQuote(
    id: '${json['id']}',
    direction: '${json['direction'] ?? ''}',
    actor: json['actor'] as String?,
    content: json['content'] is Map ? _json(json['content']) : null,
  );
}

/// A message deleted for everyone: it stays in the thread with no content.
class MessageDeletion {
  const MessageDeletion({this.everyone = true, this.at, this.by});

  final bool everyone;
  final DateTime? at;

  /// Who deleted it: `user:<id>` of the team, or `contact`.
  final String? by;

  factory MessageDeletion.fromJson(Json json) => MessageDeletion(
    everyone: json['for'] == 'everyone',
    at: _date(json['at']),
    by: json['by'] as String?,
  );
}

/// Whether the contact is there now.
class ContactPresence {
  const ContactPresence({this.state = 'unknown', this.lastSeenAt});

  /// `online`, `offline`, `typing` or `unknown` (the account or the contact does not say).
  final String state;
  final DateTime? lastSeenAt;

  bool get online => state == 'online' || typing;
  bool get typing => state == 'typing';

  factory ContactPresence.fromJson(Json json) => ContactPresence(
    state: json['state'] as String? ?? 'unknown',
    lastSeenAt: _date(json['last_seen_at']),
  );
}

/// One message of a thread (either direction).
class InboxMessage {
  const InboxMessage({
    required this.id,
    required this.direction,
    this.conversation,
    this.refs = const [],
    required this.status,
    this.content,
    this.replyTo,
    this.quote,
    this.reactions = const [],
    this.actor,
    this.createdAt,
    this.readAt,
    this.deleted,
    this.raw = const {},
  });

  final String id;

  /// `inbound` or `outbound`.
  final String direction;
  final String? conversation;
  final List<String> refs;
  final String status;

  /// Cloud's content (`{type: 'text', text}`, `{type: 'reply', kind, id, title}`, …).
  final Json? content;
  final String? replyTo;

  /// The message [replyTo] names, whether or not its page is loaded.
  final MessageQuote? quote;
  final List<MessageReaction> reactions;

  /// Who sent an outbound message (`user:<id>`, `system`, …).
  final String? actor;
  final DateTime? createdAt;
  final DateTime? readAt;

  /// Set once it was deleted for everyone; [content] is then null.
  final MessageDeletion? deleted;
  final Json raw;

  /// The reaction of [ours] (the store) or of the customer.
  MessageReaction? reactionOf({required bool ours}) =>
      reactions.where((r) => r.ours == ours).firstOrNull;

  /// This message with the store's reaction set to [emoji] (empty = none), before the server
  /// answers.
  InboxMessage withReaction(String emoji, {String? actor}) => InboxMessage(
    id: id,
    direction: direction,
    conversation: conversation,
    refs: refs,
    status: status,
    content: content,
    replyTo: replyTo,
    quote: quote,
    reactions: [
      for (final r in reactions)
        if (!r.ours) r,
      if (emoji.isNotEmpty) MessageReaction(emoji: emoji, ours: true, actor: actor),
    ],
    actor: this.actor,
    createdAt: createdAt,
    readAt: readAt,
    deleted: deleted,
    raw: raw,
  );

  factory InboxMessage.fromJson(Json json) => InboxMessage(
    id: '${json['id']}',
    direction: '${json['direction'] ?? ''}',
    conversation: json['conversation'] as String?,
    refs: _strings(json['refs']),
    status: '${json['status'] ?? ''}',
    content: json['content'] is Map ? _json(json['content']) : null,
    replyTo: json['reply_to'] as String?,
    quote: json['quote'] is Map ? MessageQuote.fromJson(_json(json['quote'])) : null,
    reactions: [
      for (final r in (json['reactions'] as List? ?? const []))
        MessageReaction.fromJson(_json(r)),
    ],
    actor: json['actor'] as String?,
    createdAt: _date(json['created_at']),
    readAt: _date(json['read_at']),
    deleted: json['deleted'] is Map
        ? MessageDeletion.fromJson(_json(json['deleted']))
        : null,
    raw: json,
  );
}

/// An internal note on a thread (never sent to the contact).
class InboxNote {
  const InboxNote({
    required this.id,
    required this.conversation,
    required this.author,
    required this.body,
    this.mentions = const [],
    required this.revision,
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String conversation;

  /// `user:<id>`: set by the server.
  final String author;
  final String body;
  final List<String> mentions;
  final int revision;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  factory InboxNote.fromJson(Json json) => InboxNote(
    id: '${json['id']}',
    conversation: '${json['conversation'] ?? ''}',
    author: '${json['author'] ?? ''}',
    body: '${json['body'] ?? ''}',
    mentions: _strings(json['mentions']),
    revision: (json['revision'] as num?)?.toInt() ?? 0,
    createdAt: _date(json['created_at']),
    updatedAt: _date(json['updated_at']),
  );
}

/// A contact of the store.
class InboxContact {
  const InboxContact({
    required this.id,
    this.phone,
    this.name,
    this.locale,
    this.country,
    this.telegramUsername,
    this.consent = const {},
    this.refs = const [],
    this.lastInboundAt,
  });

  final String id;
  final String? phone;
  final String? name;
  final String? locale;
  final String? country;

  /// The Telegram handle once the person wrote to a bot (a Telegram-only contact has no phone).
  final String? telegramUsername;
  final Json consent;
  final List<String> refs;
  final DateTime? lastInboundAt;

  factory InboxContact.fromJson(Json json) => InboxContact(
    id: '${json['id']}',
    phone: json['phone'] as String?,
    name: json['name'] as String?,
    locale: json['locale'] as String?,
    country: json['country'] as String?,
    telegramUsername: _telegramUsername(json),
    consent: _json(json['consent']),
    refs: _strings(json['refs']),
    lastInboundAt: _date(json['last_inbound_at']),
  );

  /// Cloud answers `telegram: {chat_id, username}`; older rows may nest it under `channels`.
  static String? _telegramUsername(Json json) {
    for (final holder in [
      json['telegram'],
      (json['channels'] as Map?)?['telegram'],
    ]) {
      if (holder is Map && holder['username'] is String) {
        final name = (holder['username'] as String).trim();
        if (name.isNotEmpty) return name;
      }
    }
    return json['telegram_username'] as String?;
  }
}

/// A change hint from the live channel. Never carries message text: refetch the thread.
class InboxLiveEvent {
  const InboxLiveEvent({
    required this.type,
    required this.id,
    this.revision,
    this.updatedAt,
  });

  /// `conversation.updated`, `conversation.assigned`, `message.received`, `note.created`, …
  final String type;

  /// The conversation id.
  final String id;
  final int? revision;
  final DateTime? updatedAt;

  /// Null when [json] is not a well-formed hint.
  static InboxLiveEvent? tryParse(Object? json) {
    if (json is! Map) return null;
    final type = json['type'];
    final id = json['id'];
    if (type is! String || id is! String) return null;
    return InboxLiveEvent(
      type: type,
      id: id,
      revision: (json['revision'] as num?)?.toInt(),
      updatedAt: _date(json['updatedAt']),
    );
  }
}

String _base(String storeId) =>
    '/stores/${Uri.encodeComponent(storeId)}/messaging';

Options? _key(String? idempotencyKey) => idempotencyKey == null
    ? null
    : Options(headers: {'Idempotency-Key': idempotencyKey});

/// Query values: lists become comma lists, empty values are left out.
Json _query(Map<String, Object?> params) {
  final out = <String, dynamic>{};
  params.forEach((key, value) {
    if (value == null || value == '') return;
    out[key] = value is Iterable ? value.join(',') : value;
  });
  return out;
}

Json _body(Response<dynamic> res) => _json(res.data);

InboxPage<T> _page<T>(
  Response<dynamic> res,
  T Function(Json row, Json embeddedOrders) parse,
) {
  final body = _body(res);
  final embedded = _json(_json(body['embedded'])['orders']);
  return InboxPage(
    data: [
      for (final row in (body['data'] as List? ?? const []))
        parse(_json(row), embedded),
    ],
    nextCursor: body['next_cursor'] as String?,
  );
}

/// `ff.messaging.conversations`.
class ConversationsRepository {
  ConversationsRepository(this.client);

  final Dio client;

  /// Newest first. A confermer without access to every thread always gets their own.
  Future<InboxPage<InboxConversation>> list(
    String storeId, {
    int? limit,
    String? cursor,
    List<String>? status,
    String? assignee,
    bool? unassigned,
    List<String>? label,
    List<String>? ref,
    String? channel,
    String? contact,
    bool? unread,
    bool? windowOpen,
    String? q,
    CancelToken? cancelToken,
  }) async {
    final res = await client.get(
      '${_base(storeId)}/conversations',
      queryParameters: _query({
        'limit': limit,
        'cursor': cursor,
        'status': status,
        'assignee': assignee,
        'unassigned': unassigned,
        'label': label,
        'ref': ref,
        'channel': channel,
        'contact': contact,
        'unread': unread,
        'window_open': windowOpen,
        'q': q,
      }),
      cancelToken: cancelToken,
    );
    return _page(res, (row, orders) {
      final embedded = {
        for (final e in orders.entries)
          e.key: EmbeddedOrder.fromJson(_json(e.value)),
      };
      return InboxConversation.fromJson(row, orders: embedded);
    });
  }

  /// Counts grouped by `status`, `assignee`, `label` or `channel`: key -> count (a null key is
  /// "none", like unassigned). [ConversationCounts.total] is every conversation matching the
  /// filters, whatever the grouping.
  Future<ConversationCounts> counts(
    String storeId,
    String groupBy, {
    List<String>? status,
    String? assignee,
    bool? unassigned,
    bool? unread,
  }) async {
    final res = await client.get(
      '${_base(storeId)}/conversations/counts',
      queryParameters: _query({
        'group_by': groupBy,
        'status': status,
        'assignee': assignee,
        'unassigned': unassigned,
        'unread': unread,
      }),
    );
    final body = _body(res);
    final groups = {
      for (final row in (body['data'] as List? ?? const []))
        _json(row)['key'] as String?:
            (_json(row)['count'] as num?)?.toInt() ?? 0,
    };
    return ConversationCounts(
      groups,
      total:
          (body['total'] as num?)?.toInt() ??
          groups.values.fold<int>(0, (a, b) => a + b),
    );
  }

  Future<InboxConversation> get(String storeId, String id) async {
    final res = await client.get(
      '${_base(storeId)}/conversations/${Uri.encodeComponent(id)}',
    );
    return InboxConversation.fromJson(_body(res));
  }

  /// Status, labels, metadata (`inbox.reply`) and [assignee] (`inbox.assign`: a current member's
  /// `user:<id>`; pass [unassign] to clear). A stale [revision] answers 409 `revision_conflict`.
  Future<InboxConversation> update(
    String storeId,
    String id, {
    String? status,
    String? assignee,
    bool unassign = false,
    List<String>? labels,
    List<String>? labelsAdd,
    List<String>? labelsRemove,
    Json? metadata,
    int? revision,
  }) async {
    final res = await client.patch(
      '${_base(storeId)}/conversations/${Uri.encodeComponent(id)}',
      data: {
        'status': ?status,
        if (unassign) 'assignee': null else 'assignee': ?assignee,
        'labels': ?labels,
        'labels_add': ?labelsAdd,
        'labels_remove': ?labelsRemove,
        'metadata': ?metadata,
        'revision': ?revision,
      },
    );
    return InboxConversation.fromJson(_body(res));
  }

  /// Adds `order:<id>` / `product:<id>` refs of this store.
  Future<InboxConversation> addRefs(
    String storeId,
    String id,
    List<String> refs, {
    String? idempotencyKey,
  }) async {
    final res = await client.post(
      '${_base(storeId)}/conversations/${Uri.encodeComponent(id)}/refs',
      data: {'refs': refs},
      options: _key(idempotencyKey),
    );
    return InboxConversation.fromJson(_body(res));
  }

  Future<InboxConversation> removeRef(
    String storeId,
    String id,
    String ref,
  ) async {
    final res = await client.delete(
      '${_base(storeId)}/conversations/${Uri.encodeComponent(id)}/refs/${Uri.encodeComponent(ref)}',
    );
    return InboxConversation.fromJson(_body(res));
  }

  /// Both directions, newest first.
  Future<InboxPage<InboxMessage>> messages(
    String storeId,
    String id, {
    int? limit,
    String? cursor,
  }) async {
    final res = await client.get(
      '${_base(storeId)}/conversations/${Uri.encodeComponent(id)}/messages',
      queryParameters: _query({'limit': limit, 'cursor': cursor}),
    );
    return _page(res, (row, _) => InboxMessage.fromJson(row));
  }

  /// Messages, notes and activity in one list, newest first; rows are raw JSON with an `object`.
  Future<InboxPage<Json>> timeline(
    String storeId,
    String id, {
    List<String>? include,
    int? limit,
    String? cursor,
  }) async {
    final res = await client.get(
      '${_base(storeId)}/conversations/${Uri.encodeComponent(id)}/timeline',
      queryParameters: _query({
        'include': include,
        'limit': limit,
        'cursor': cursor,
      }),
    );
    return _page(res, (row, _) => row);
  }

  /// What happened to the thread (status, assignee, labels, refs, notes), newest first.
  Future<InboxPage<Json>> activity(
    String storeId,
    String id, {
    List<String>? kind,
    int? limit,
    String? cursor,
  }) async {
    final res = await client.get(
      '${_base(storeId)}/conversations/${Uri.encodeComponent(id)}/activity',
      queryParameters: _query({'kind': kind, 'limit': limit, 'cursor': cursor}),
    );
    return _page(res, (row, _) => row);
  }

  /// Replies in the thread as the signed-in user, through the thread's own account. [content] is Cloud's message content
  /// (`{'type': 'text', 'body': '…'}`, a template, media…). Retry with the same [idempotencyKey]. Answers with every
  /// message it created, in order: one, or one per part of a saved-messages template. [platform] adds
  /// options of one platform's own API, by account kind (`{'telegram_bot': {'disable_notification': true}}`).
  Future<List<InboxMessage>> send(
    String storeId,
    String id, {
    required Json content,
    String? replyTo,
    List<String>? refs,
    String? purpose,
    Json? platform,
    String? idempotencyKey,
  }) async {
    final res = await client.post(
      '${_base(storeId)}/conversations/${Uri.encodeComponent(id)}/messages',
      data: {
        'content': content,
        'reply_to': ?replyTo,
        'refs': ?refs,
        'purpose': ?purpose,
        'platform': ?platform,
      },
      options: _key(idempotencyKey),
    );
    final body = _body(res);
    if (body['object'] != 'messaging.message_batch')
      return [InboxMessage.fromJson(body)];
    return [
      for (final r in (body['results'] as List? ?? const []).cast<Map>())
        if (r['message'] is Map)
          InboxMessage.fromJson((r['message'] as Map).cast<String, dynamic>()),
    ];
  }

  /// The store's reaction on a message: one emoji its account takes
  /// ([MessagingCapabilities.reactions]), or an empty string to remove it.
  Future<InboxMessage> react(
    String storeId,
    String id,
    String messageId,
    String emoji, {
    String? idempotencyKey,
  }) async {
    final res = await client.post(
      '${_base(storeId)}/conversations/${Uri.encodeComponent(id)}/messages/${Uri.encodeComponent(messageId)}/reactions',
      data: {'emoji': emoji},
      options: _key(idempotencyKey),
    );
    return InboxMessage.fromJson(_body(res));
  }

  /// Removes a message from the store's inbox only, or with [everyone] deletes it for the
  /// contact too ([MessagingCapabilities.delete] says when; 4xx when it cannot). The answer
  /// of a delete for everyone is the tombstone ([InboxMessage.deleted]).
  Future<InboxMessage> deleteMessage(
    String storeId,
    String id,
    String messageId, {
    bool everyone = false,
  }) async {
    final res = await client.delete(
      '${_base(storeId)}/conversations/${Uri.encodeComponent(id)}/messages/${Uri.encodeComponent(messageId)}',
      queryParameters: {'for': everyone ? 'everyone' : 'me'},
    );
    return InboxMessage.fromJson(_body(res));
  }

  /// Whether the contact is online, on accounts with [MessagingCapabilities.presence]. Cheap:
  /// ask only while the thread is open.
  Future<ContactPresence> presence(String storeId, String id) async {
    final res = await client.get(
      '${_base(storeId)}/conversations/${Uri.encodeComponent(id)}/presence',
    );
    return ContactPresence.fromJson(_body(res));
  }

  /// The thread [phone] already has on [account] (an account id), or null when there is none
  /// yet (or it is another confermer's). The number may be written nationally; the store's
  /// country applies.
  Future<InboxConversation?> lookup(
    String storeId, {
    required String account,
    required String phone,
  }) async {
    try {
      final res = await client.get(
        '${_base(storeId)}/conversations/lookup',
        queryParameters: {'account': account, 'phone': phone},
      );
      return InboxConversation.fromJson(_body(res));
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return null;
      rethrow;
    }
  }

  /// The first message to [to] from [account] (`inbox.reply`): opens the thread, or continues the
  /// one the number already has; the account decides the channel. The answer's
  /// [InboxMessage.conversation] is the thread to open. A confermer's new thread is assigned to
  /// them; a number held by someone else answers 403 `thread_not_yours`.
  Future<InboxMessage> start(
    String storeId, {
    required String account,
    required String to,
    required Json content,
    String? contactName,
    List<String>? refs,
    String? idempotencyKey,
  }) async {
    final res = await client.post(
      '${_base(storeId)}/messages',
      data: {
        'account': account,
        'to': to,
        'content': content,
        'contact_name': ?contactName,
        'refs': ?refs,
      },
      options: _key(idempotencyKey),
    );
    return InboxMessage.fromJson(_body(res));
  }

  /// Marks the inbound messages read: all, or up to [upTo] (`mmsg_…`).
  Future<void> markRead(String storeId, String id, {String? upTo}) async {
    await client.post(
      '${_base(storeId)}/conversations/${Uri.encodeComponent(id)}/read',
      data: {'up_to': ?upTo},
    );
  }

  /// Typing indicator on the thread's account.
  Future<void> typing(String storeId, String id) async {
    await client.post(
      '${_base(storeId)}/conversations/${Uri.encodeComponent(id)}/typing',
      data: <String, dynamic>{},
    );
  }
}

/// `ff.messaging.notes`: internal notes. The author is the signed-in user.
class NotesRepository {
  NotesRepository(this.client);

  final Dio client;

  String _path(String storeId, String conversationId) =>
      '${_base(storeId)}/conversations/${Uri.encodeComponent(conversationId)}/notes';

  Future<InboxPage<InboxNote>> list(
    String storeId,
    String conversationId, {
    int? limit,
    String? cursor,
  }) async {
    final res = await client.get(
      _path(storeId, conversationId),
      queryParameters: _query({'limit': limit, 'cursor': cursor}),
    );
    return _page(res, (row, _) => InboxNote.fromJson(row));
  }

  /// [mentions] are `user:<id>` of members of this store.
  Future<InboxNote> create(
    String storeId,
    String conversationId, {
    required String body,
    List<String>? mentions,
    String? idempotencyKey,
  }) async {
    final res = await client.post(
      _path(storeId, conversationId),
      data: {'body': body, 'mentions': ?mentions},
      options: _key(idempotencyKey),
    );
    return InboxNote.fromJson(_body(res));
  }

  /// Its author, or someone who may assign threads.
  Future<InboxNote> update(
    String storeId,
    String conversationId,
    String noteId, {
    String? body,
    List<String>? mentions,
    int? revision,
  }) async {
    final res = await client.patch(
      '${_path(storeId, conversationId)}/${Uri.encodeComponent(noteId)}',
      data: {'body': ?body, 'mentions': ?mentions, 'revision': ?revision},
    );
    return InboxNote.fromJson(_body(res));
  }

  Future<void> delete(
    String storeId,
    String conversationId,
    String noteId,
  ) async {
    await client.delete(
      '${_path(storeId, conversationId)}/${Uri.encodeComponent(noteId)}',
    );
  }
}

/// `ff.messaging.contacts` (`contacts.read`; changes need `inbox.assign`).
class ContactsRepository {
  ContactsRepository(this.client);

  final Dio client;

  String _path(String storeId) => '${_base(storeId)}/contacts';

  Future<InboxPage<InboxContact>> list(
    String storeId, {
    int? limit,
    String? cursor,
    String? phone,
    List<String>? ref,
    String? q,
  }) async {
    final res = await client.get(
      _path(storeId),
      queryParameters: _query({
        'limit': limit,
        'cursor': cursor,
        'phone': phone,
        'ref': ref,
        'q': q,
      }),
    );
    return _page(res, (row, _) => InboxContact.fromJson(row));
  }

  Future<InboxContact> get(String storeId, String id) async {
    final res = await client.get(
      '${_path(storeId)}/${Uri.encodeComponent(id)}',
    );
    return InboxContact.fromJson(_body(res));
  }

  /// The same person on two accounts: [id] goes into [into] (`inbox.assign`). Their
  /// conversations, refs and consent move to [into]; the answer is the surviving contact.
  Future<InboxContact> merge(
    String storeId,
    String id, {
    required String into,
    String? idempotencyKey,
  }) async {
    final res = await client.post(
      '${_path(storeId)}/${Uri.encodeComponent(id)}/merge',
      data: {'into': into},
      options: _key(idempotencyKey),
    );
    return InboxContact.fromJson(_body(res));
  }

  Future<InboxContact> update(
    String storeId,
    String id, {
    String? name,
    String? locale,
  }) async {
    final res = await client.patch(
      '${_path(storeId)}/${Uri.encodeComponent(id)}',
      data: {'name': ?name, 'locale': ?locale},
    );
    return InboxContact.fromJson(_body(res));
  }

  /// [purpose] `marketing` or `transactional`, [channel] `whatsapp`, `telegram` or `sms`,
  /// [state] `opted_in` or `opted_out`. Recorded as the team's (source `feeef_inbox`).
  Future<InboxContact> setConsent(
    String storeId,
    String id, {
    required String purpose,
    required String channel,
    required String state,
    String? idempotencyKey,
  }) async {
    final res = await client.post(
      '${_path(storeId)}/${Uri.encodeComponent(id)}/consent',
      data: {'purpose': purpose, 'channel': channel, 'state': state},
      options: _key(idempotencyKey),
    );
    return InboxContact.fromJson(_body(res));
  }

  Future<InboxContact> addRefs(
    String storeId,
    String id,
    List<String> refs, {
    String? idempotencyKey,
  }) async {
    final res = await client.post(
      '${_path(storeId)}/${Uri.encodeComponent(id)}/refs',
      data: {'refs': refs},
      options: _key(idempotencyKey),
    );
    return InboxContact.fromJson(_body(res));
  }

  Future<InboxContact> removeRef(String storeId, String id, String ref) async {
    final res = await client.delete(
      '${_path(storeId)}/${Uri.encodeComponent(id)}/refs/${Uri.encodeComponent(ref)}',
    );
    return InboxContact.fromJson(_body(res));
  }
}

/// `ff.messaging.messages`: history across threads (an order's is `ref: ['order:<id>']`).
class InboxMessagesRepository {
  InboxMessagesRepository(this.client);

  final Dio client;

  Future<InboxPage<InboxMessage>> list(
    String storeId, {
    int? limit,
    String? cursor,
    String? conversation,
    String? contact,
    String? direction,
    List<String>? ref,
  }) async {
    final res = await client.get(
      '${_base(storeId)}/messages',
      queryParameters: _query({
        'limit': limit,
        'cursor': cursor,
        'conversation': conversation,
        'contact': contact,
        'direction': direction,
        'ref': ref,
      }),
    );
    return _page(res, (row, _) => InboxMessage.fromJson(row));
  }

  /// Preflight (`inbox.reply`): would this send be accepted, on which account, at what price.
  /// Sends nothing. Same body as [ConversationsRepository.start] (`account`, `to`, `content`) or
  /// one with [items] (up to 100, with [defaults]) like a batch.
  Future<MessageCheck> check(
    String storeId, {
    String? account,
    String? to,
    String? contact,
    Json? content,
    List<Json>? items,
    Json? defaults,
  }) async {
    final res = await client.post(
      '${_base(storeId)}/messages/check',
      data: items != null
          ? {'items': items, 'defaults': ?defaults}
          : {
              'account': ?account,
              'to': ?to,
              'contact': ?contact,
              'content': ?content,
            },
    );
    return MessageCheck.fromJson(_body(res));
  }
}

/// Why a send would not go (`MessageCheckResult.reason`): `window_closed`, `content_unsupported`,
/// `customer_first`, `not_reachable`, `opted_out`, `consent_required`, `platform_marketing`,
/// `no_account`.
class MessageCheckResult {
  const MessageCheckResult({
    required this.index,
    required this.ok,
    this.channel,
    this.account,
    this.reason,
    this.reasons = const {},
    this.estimateMicros,
    this.error,
  });

  /// Item index (0 for a single send).
  final int index;
  final bool ok;

  /// The channel it would go on.
  final String? channel;

  /// The account (`snd_…`) it would go through; with a refusal, the one you chose.
  final String? account;

  /// The first channel's refusal, or null when [ok].
  final String? reason;

  /// Every channel asked for -> why it was skipped.
  final Map<String, String> reasons;

  /// The most it can cost, micro-USD string; null when it has no price.
  final String? estimateMicros;

  /// Cloud's error envelope when the request itself is invalid.
  final Json? error;

  factory MessageCheckResult.fromJson(Json json) => MessageCheckResult(
    index: (json['index'] as num?)?.toInt() ?? 0,
    ok: json['ok'] == true,
    channel: json['channel'] as String?,
    account: json['account'] as String?,
    reason: json['reason'] as String?,
    reasons: {
      for (final r in (json['reasons'] as List? ?? const []))
        '${_json(r)['channel']}': '${_json(r)['reason']}',
    },
    estimateMicros: _json(json['estimate'])['micros'] as String?,
    error: json['error'] is Map ? _json(json['error']) : null,
  );
}

/// The preflight answer: every item would be accepted, and one result per item.
class MessageCheck {
  const MessageCheck({required this.ok, required this.results});

  final bool ok;
  final List<MessageCheckResult> results;

  /// The first item's result (the only one of a single send).
  MessageCheckResult? get first => results.isEmpty ? null : results.first;

  factory MessageCheck.fromJson(Json json) => MessageCheck(
    ok: json['ok'] == true,
    results: [
      for (final r in (json['results'] as List? ?? const []))
        MessageCheckResult.fromJson(_json(r)),
    ],
  );
}

/// `ff.messaging.batch`: up to 100 sends at once (`inbox.bulk`); each item is accepted or
/// refused on its own (`results[i].error`).
class MessagingBatchRepository {
  MessagingBatchRepository(this.client);

  final Dio client;

  Future<List<Json>> send(
    String storeId, {
    required List<Json> items,
    Json? defaults,
    String? idempotencyKey,
  }) async {
    final res = await client.post(
      '${_base(storeId)}/messages/batch',
      data: {'items': items, 'defaults': ?defaults},
      options: _key(idempotencyKey),
    );
    return [
      for (final r in (_body(res)['results'] as List? ?? const [])) _json(r),
    ];
  }
}

/// `ff.messaging.spend`: what messaging costs the store. Amounts are micro-USD strings
/// (`"5000000"` is \$5). Reading needs `messaging.spend.read` (owner, editor, viewer); the cap
/// is the owner's to set. A send past the cap fails with 402 (`MessagingError.spendCapReached`).
class MessagingSpendRepository {
  MessagingSpendRepository(this.client);

  final Dio client;

  /// Prices in force for a recipient [country] (default: the store's); empty while free.
  Future<List<Json>> prices(String storeId, {String? country}) async {
    final res = await client.get(
      '${_base(storeId)}/prices',
      queryParameters: _query({'country': country}),
    );
    return [
      for (final r in (_body(res)['data'] as List? ?? const [])) _json(r),
    ];
  }

  /// The cap, today and the last [days] (1 to 92, default 30), and charges by item.
  Future<Json> get(String storeId, {int? days}) async {
    final res = await client.get(
      '${_base(storeId)}/spend',
      queryParameters: _query({'days': days}),
    );
    return _body(res);
  }

  /// Sets the daily cap, or removes it with a null [dailyCapMicros].
  Future<Json> setCap(
    String storeId, {
    required String? dailyCapMicros,
    bool verificationsBypassCap = false,
  }) async {
    final res = await client.put(
      '${_base(storeId)}/spend/cap',
      data: {
        'daily_cap_micros': dailyCapMicros,
        'verifications_bypass_cap': verificationsBypassCap,
      },
    );
    return _body(res);
  }
}

/// Channel of the store's inbox hints.
String inboxChannel(String storeId) => 'stores/$storeId/inbox';

/// Hints for [storeId]'s inbox over an open [Realtime]. Each event names the thread that
/// changed: refetch it. Events are lost while the stream is down, so refetch the list on
/// [Realtime.onResync] too.
Stream<InboxLiveEvent> inboxLiveEvents(Realtime realtime, String storeId) {
  final channel = inboxChannel(storeId);
  late final StreamController<InboxLiveEvent> controller;
  controller = StreamController<InboxLiveEvent>(
    onListen: () async {
      final subscription = await realtime.subscribe(channel);
      subscription.onMessage((message) {
        final event = InboxLiveEvent.tryParse(
          message is Map ? message['data'] : null,
        );
        if (event != null && !controller.isClosed) controller.add(event);
      });
    },
    onCancel: () => realtime.unsubscribe(channel),
  );
  return controller.stream;
}
