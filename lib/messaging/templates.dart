/// Messaging templates: one flat list per store of WhatsApp templates (reviewed by Meta), free
/// texts and sequences, as the feeef API serves them under `stores/:storeId/messaging/templates`
/// (a pass-through of Feeef Cloud's JSON; contract `docs/messaging/templates-model.md`).
///
/// Templates name their variables from Cloud's catalog (`{{customer_name}}`, see
/// [MessagingVariables]); a send gives the values by key or names an order and the backend fills
/// them ([TemplateContent]).
library;

typedef _Json = Map<String, dynamic>;

_Json _map(Object? v) =>
    v is Map ? Map<String, dynamic>.from(v) : <String, dynamic>{};

/// What a template is.
enum TemplateKind {
  /// Submitted to Meta; bound to the WhatsApp Business account it lives on. Elsewhere it goes
  /// out as its text once approved.
  whatsapp,

  /// One free text.
  message,

  /// 1 to 10 texts sent one after another with one call.
  sequence;

  static TemplateKind parse(Object? value) => values.firstWhere(
    (kind) => kind.name == value,
    orElse: () => throw FormatException('Unknown template kind: $value'),
  );
}

/// Meta's review state of a `whatsapp` template (null for free text).
enum TemplateStatus {
  draft('draft'),
  inReview('in_review'),
  approved('approved'),
  rejected('rejected'),
  paused('paused');

  const TemplateStatus(this.value);

  /// The wire value.
  final String value;

  static TemplateStatus? tryParse(Object? value) {
    for (final status in values) {
      if (status.value == value) return status;
    }
    return null;
  }
}

/// Why a template can't be sent on the account or conversation asked about
/// ([MessagingTemplate.reason]); computed by Cloud, never hard-code the rules.
enum TemplateReason {
  notApproved('not_approved'),
  otherAccount('other_account'),
  needsFreeText('needs_free_text'),
  windowClosed('window_closed'),
  customerFirst('customer_first'),
  disconnected('disconnected');

  const TemplateReason(this.value);

  /// The wire value.
  final String value;

  static TemplateReason? tryParse(Object? value) {
    for (final reason in values) {
      if (reason.value == value) return reason;
    }
    return null;
  }
}

/// A text of a template with `{{variable}}` slots. Only `text` exists today.
class TemplatePart {
  const TemplatePart(this.text);

  final String text;

  factory TemplatePart.fromJson(Map<String, dynamic> json) =>
      TemplatePart(json['text'] as String? ?? '');

  Map<String, dynamic> toJson() => {'type': 'text', 'text': text};
}

/// A variable a template uses: the [key] a send fills and an example of its value. A `whatsapp`
/// template also says where it goes at Meta ([slot]: `1`, `header_1`, `button_0`).
class TemplateVariable {
  const TemplateVariable({required this.key, this.slot, this.example});

  final String key;
  final String? slot;
  final String? example;

  factory TemplateVariable.fromJson(Map<String, dynamic> json) =>
      TemplateVariable(
        key: json['key'].toString(),
        slot: json['slot'] as String?,
        example: json['example'] as String?,
      );
}

/// A quick-reply button of a `whatsapp` template: [id] is `q` + its position among ALL the
/// template's buttons (what `confirmButton` / `cancelButton` store).
class TemplateQuickReply {
  const TemplateQuickReply({required this.id, required this.title});

  final String id;
  final String title;
}

/// A template of the store.
class MessagingTemplate {
  const MessagingTemplate({
    required this.id,
    required this.kind,
    required this.name,
    this.owner = 'project',
    this.parts = const [],
    this.variables = const [],
    this.accountId,
    this.locale,
    this.category,
    this.status,
    this.rejectionReason,
    this.providerComponents,
    this.usable,
    this.reason,
    this.updatedAt,
  });

  /// `mtp_…`
  final String id;
  final TemplateKind kind;

  /// `project` (the store's own) or `platform` (shared).
  final String owner;
  final String name;

  /// The texts; a `whatsapp` template has one, its body.
  final List<TemplatePart> parts;
  final List<TemplateVariable> variables;

  /// `whatsapp` only: the Business account it is reviewed on.
  final String? accountId;
  final String? locale;

  /// `whatsapp` only: `utility`, `marketing` or `authentication` ([MessagingTemplateCategory]).
  final String? category;

  /// `whatsapp` only.
  final TemplateStatus? status;

  /// Meta's reason when [status] is [TemplateStatus.rejected].
  final String? rejectionReason;

  /// Meta's components, read-only ([quickReplies], [MessagingTemplateDraft.fromTemplate]).
  final List<Map<String, dynamic>>? providerComponents;

  /// Only when listed with `account` or `conversation`: can it be sent there, and why not.
  final bool? usable;
  final TemplateReason? reason;
  final DateTime? updatedAt;

  /// The first text (a `whatsapp` template's body).
  String get body => parts.isEmpty ? '' : parts.first.text;

  bool get isApproved => status == TemplateStatus.approved;

  /// The quick-reply buttons, with the ids a tap comes back with.
  List<TemplateQuickReply> get quickReplies {
    final buttons = [
      for (final c in providerComponents ?? const <Map<String, dynamic>>[])
        if ('${c['type']}'.toLowerCase() == 'buttons')
          ...(c['buttons'] as List? ?? const []),
    ];
    return [
      for (var i = 0; i < buttons.length; i++)
        if ('${_map(buttons[i])['type']}'.toLowerCase() == 'quick_reply')
          TemplateQuickReply(
            id: 'q$i',
            title: _map(buttons[i])['text'] as String? ?? '',
          ),
    ];
  }

  factory MessagingTemplate.fromJson(Map<String, dynamic> json) =>
      MessagingTemplate(
        id: json['id'].toString(),
        kind: TemplateKind.parse(json['kind']),
        owner: json['scope'] as String? ?? 'project',
        name: json['name'] as String,
        parts: [
          for (final p in (json['parts'] as List? ?? const []))
            TemplatePart.fromJson(_map(p)),
        ],
        variables: [
          for (final v in (json['variables'] as List? ?? const []))
            TemplateVariable.fromJson(_map(v)),
        ],
        accountId: json['account_id'] as String?,
        locale: json['locale'] as String?,
        category: json['category'] as String?,
        status: TemplateStatus.tryParse(json['status']),
        rejectionReason: json['rejection_reason'] as String?,
        providerComponents: json['provider_components'] is List
            ? [for (final c in json['provider_components'] as List) _map(c)]
            : null,
        usable: json['usable'] as bool?,
        reason: TemplateReason.tryParse(json['reason']),
        updatedAt: DateTime.tryParse('${json['updated_at'] ?? ''}'),
      );
}

/// A page of templates; [nextCursor] is null on the last one.
class TemplatePage {
  const TemplatePage({required this.data, this.nextCursor});

  final List<MessagingTemplate> data;
  final String? nextCursor;

  bool get hasMore => nextCursor != null;

  factory TemplatePage.fromJson(Map<String, dynamic> json) => TemplatePage(
    data: [
      for (final row in (json['data'] as List? ?? const []))
        MessagingTemplate.fromJson(_map(row)),
    ],
    nextCursor: json['next_cursor'] as String?,
  );
}

/// A variable of Cloud's catalog (same for every store).
class MessagingVariable {
  const MessagingVariable({
    required this.key,
    required this.label,
    required this.example,
  });

  /// `customer_name`, `phone`, `state`, `city`, `address`, `products`, `total`, `order_number`,
  /// `tracking`.
  final String key;
  final String label;
  final String example;

  factory MessagingVariable.fromJson(Map<String, dynamic> json) =>
      MessagingVariable(
        key: json['key'] as String,
        label: json['label'] as String? ?? '',
        example: json['example'] as String? ?? '',
      );
}

/// `GET messaging/variables`: the catalog and, when asked for an order, that order's [values] by
/// key (empty where feeef has no value).
class MessagingVariables {
  const MessagingVariables({required this.data, this.values});

  final List<MessagingVariable> data;
  final Map<String, String>? values;

  factory MessagingVariables.fromJson(Map<String, dynamic> json) =>
      MessagingVariables(
        data: [
          for (final v in (json['data'] as List? ?? const []))
            MessagingVariable.fromJson(_map(v)),
        ],
        values: json['values'] is Map
            ? {
                for (final e in (json['values'] as Map).entries)
                  e.key.toString(): e.value.toString(),
              }
            : null,
      );
}

/// A template send for a message `content` (`InboxRepository.send`, a start or a batch). Give
/// [variables] by key, or an [order] (an order id of the store) and the backend fills every
/// catalog variable from it ([variables] still win where given).
class TemplateContent {
  const TemplateContent({
    required this.template,
    this.variables = const {},
    this.order,
    this.headerMedia,
  });

  /// `mtp_…`
  final String template;
  final Map<String, String> variables;
  final String? order;
  final String? headerMedia;

  Map<String, dynamic> toJson() => {
    'type': 'template',
    'template': template,
    if (variables.isNotEmpty) 'variables': variables,
    'order': ?order,
    'header_media': ?headerMedia,
  };
}

/// A new template, one constructor per kind. Send it with `MessagingRepository.createTemplate`.
sealed class CreateTemplate {
  const CreateTemplate();

  /// A WhatsApp template on one of the store's own Business [account]: a draft until
  /// `submitTemplate` sends it to Meta.
  const factory CreateTemplate.whatsapp({
    required String account,
    required MessagingTemplateDraft draft,
  }) = _CreateWhatsappTemplate;

  /// One free text.
  factory CreateTemplate.message({
    required String name,
    required String text,
  }) => _CreateText(TemplateKind.message, name, [text]);

  /// 1 to 10 texts sent one after another.
  factory CreateTemplate.sequence({
    required String name,
    required List<String> texts,
  }) => _CreateText(TemplateKind.sequence, name, texts);

  /// The request body (wire snake_case), tagged by `kind`.
  Map<String, dynamic> toJson();
}

final class _CreateWhatsappTemplate extends CreateTemplate {
  const _CreateWhatsappTemplate({required this.account, required this.draft});
  final String account;
  final MessagingTemplateDraft draft;

  @override
  Map<String, dynamic> toJson() => {
    'kind': 'whatsapp',
    'account': account,
    ...draft.toJson(),
  };
}

final class _CreateText extends CreateTemplate {
  const _CreateText(this.kind, this.name, this.texts);
  final TemplateKind kind;
  final String name;
  final List<String> texts;

  @override
  Map<String, dynamic> toJson() => {
    'kind': kind.name,
    'name': name,
    'parts': [for (final text in texts) TemplatePart(text).toJson()],
  };
}

/// Meta's categories: order updates (`utility`), promotions (`marketing`) and one-time codes
/// (`authentication`).
abstract final class MessagingTemplateCategory {
  static const utility = 'utility';
  static const marketing = 'marketing';
  static const authentication = 'authentication';
  static const values = [utility, marketing, authentication];
}

/// A button of a template being written: `quick_reply`, `url`, `phone_number` or `copy_code`.
class MessagingTemplateButtonDraft {
  const MessagingTemplateButtonDraft({
    required this.type,
    this.text,
    this.url,
    this.phoneNumber,
    this.example,
  });

  static const quickReply = 'quick_reply';
  static const urlType = 'url';
  static const phone = 'phone_number';
  static const copyCode = 'copy_code';

  final String type;

  /// Label, at most 25 characters (none for `copy_code`).
  final String? text;

  /// `url`: an https link, optionally ending with `{{1}}`.
  final String? url;

  /// `phone_number`: international form (`+213…`).
  final String? phoneNumber;

  /// `url` with `{{1}}`: the end of the link as an example; `copy_code`: a sample code (≤ 15).
  final String? example;

  MessagingTemplateButtonDraft copyWith({
    String? type,
    String? text,
    String? url,
    String? phoneNumber,
    String? example,
  }) => MessagingTemplateButtonDraft(
    type: type ?? this.type,
    text: text ?? this.text,
    url: url ?? this.url,
    phoneNumber: phoneNumber ?? this.phoneNumber,
    example: example ?? this.example,
  );

  factory MessagingTemplateButtonDraft.fromJson(Map<String, dynamic> json) =>
      MessagingTemplateButtonDraft(
        type: json['type'] as String? ?? quickReply,
        text: json['text'] as String?,
        url: json['url'] as String?,
        phoneNumber: json['phone_number'] as String?,
        example: json['example'] as String?,
      );

  Map<String, dynamic> toJson() => {
    'type': type,
    if (type != copyCode && text != null) 'text': text,
    if (type == urlType && url != null) 'url': url,
    if (type == phone && phoneNumber != null) 'phone_number': phoneNumber,
    if ((type == urlType || type == copyCode) &&
        (example ?? '').trim().isNotEmpty)
      'example': example,
  };
}

/// The code button of a verification template: `copy_code`, `one_tap` or `zero_tap`.
class MessagingOtpButton {
  const MessagingOtpButton({
    this.type = 'copy_code',
    this.text,
    this.autofillText,
    this.supportedApps = const [],
    this.zeroTapTermsAccepted,
  });

  final String type;
  final String? text;
  final String? autofillText;

  /// Android apps (`package_name`, `signature_hash`) for one-tap / zero-tap.
  final List<({String packageName, String signatureHash})> supportedApps;
  final bool? zeroTapTermsAccepted;

  factory MessagingOtpButton.fromJson(Map<String, dynamic> json) =>
      MessagingOtpButton(
        type: json['type'] as String? ?? 'copy_code',
        text: json['text'] as String?,
        autofillText: json['autofill_text'] as String?,
        supportedApps: [
          for (final a in (json['supported_apps'] as List? ?? const []))
            if (a is Map)
              (
                packageName: a['package_name']?.toString() ?? '',
                signatureHash: a['signature_hash']?.toString() ?? '',
              ),
        ],
        zeroTapTermsAccepted: json['zero_tap_terms_accepted'] as bool?,
      );

  Map<String, dynamic> toJson() => {
    'type': type,
    if ((text ?? '').trim().isNotEmpty) 'text': text,
    if (type != 'copy_code' && (autofillText ?? '').trim().isNotEmpty)
      'autofill_text': autofillText,
    if (type != 'copy_code')
      'supported_apps': [
        for (final a in supportedApps)
          {'package_name': a.packageName, 'signature_hash': a.signatureHash},
      ],
    if (type == 'zero_tap' && zeroTapTermsAccepted != null)
      'zero_tap_terms_accepted': zeroTapTermsAccepted,
  };
}

/// Options of a verification-code (authentication) template; its text is Meta's own
/// ("*{{1}}* is your verification code."), sent with `variables: {"1": code}`.
class MessagingTemplateAuthentication {
  const MessagingTemplateAuthentication({
    this.securityRecommendation = true,
    this.codeExpirationMinutes,
    this.button = const MessagingOtpButton(),
    this.ttlSeconds,
  });

  /// Adds "For your security, do not share this code."
  final bool securityRecommendation;

  /// 1–90: footer "This code expires in N minutes."
  final int? codeExpirationMinutes;
  final MessagingOtpButton button;

  /// 30–900: Meta drops an undelivered code after this.
  final int? ttlSeconds;

  MessagingTemplateAuthentication copyWith({
    bool? securityRecommendation,
    int? Function()? codeExpirationMinutes,
    MessagingOtpButton? button,
  }) => MessagingTemplateAuthentication(
    securityRecommendation:
        securityRecommendation ?? this.securityRecommendation,
    codeExpirationMinutes: codeExpirationMinutes != null
        ? codeExpirationMinutes()
        : this.codeExpirationMinutes,
    button: button ?? this.button,
    ttlSeconds: ttlSeconds,
  );

  factory MessagingTemplateAuthentication.fromJson(Map<String, dynamic> json) =>
      MessagingTemplateAuthentication(
        securityRecommendation: json['security_recommendation'] == true,
        codeExpirationMinutes: (json['code_expiration_minutes'] as num?)
            ?.toInt(),
        button: json['button'] is Map
            ? MessagingOtpButton.fromJson(
                Map<String, dynamic>.from(json['button'] as Map),
              )
            : const MessagingOtpButton(),
        ttlSeconds: (json['ttl_seconds'] as num?)?.toInt(),
      );

  Map<String, dynamic> toJson() => {
    'security_recommendation': securityRecommendation,
    'code_expiration_minutes': ?codeExpirationMinutes,
    'button': button.toJson(),
    'ttl_seconds': ?ttlSeconds,
  };
}

/// The content of a `whatsapp` template being written: Cloud's create body without `kind` and
/// `account` ([CreateTemplate.whatsapp]). Details are named after Cloud's catalog
/// (`{{customer_name}}`); [examples] holds one example per detail (`header_<name>` for a
/// title-only one), else the catalog's is used.
class MessagingTemplateDraft {
  const MessagingTemplateDraft({
    required this.name,
    required this.locale,
    required this.category,
    this.header,
    this.body = '',
    this.footer,
    this.buttons = const [],
    this.examples = const {},
    this.authentication,
  });

  final String name;
  final String locale;

  /// [MessagingTemplateCategory]: `utility`, `marketing` or `authentication`.
  final String category;

  /// Title text (≤ 60 characters, at most one detail).
  final String? header;
  final String body;

  /// ≤ 60 characters, no details.
  final String? footer;
  final List<MessagingTemplateButtonDraft> buttons;
  final Map<String, String> examples;
  final MessagingTemplateAuthentication? authentication;

  bool get isAuthentication =>
      category == MessagingTemplateCategory.authentication;

  MessagingTemplateDraft copyWith({
    String? name,
    String? locale,
    String? category,
    String? Function()? header,
    String? body,
    String? Function()? footer,
    List<MessagingTemplateButtonDraft>? buttons,
    Map<String, String>? examples,
    MessagingTemplateAuthentication? Function()? authentication,
  }) => MessagingTemplateDraft(
    name: name ?? this.name,
    locale: locale ?? this.locale,
    category: category ?? this.category,
    header: header != null ? header() : this.header,
    body: body ?? this.body,
    footer: footer != null ? footer() : this.footer,
    buttons: buttons ?? this.buttons,
    examples: examples ?? this.examples,
    authentication: authentication != null
        ? authentication()
        : this.authentication,
  );

  // Meta stores a link's example as the whole URL: keep only what replaces `{{1}}`.
  static MessagingTemplateButtonDraft _buttonOf(Map<String, dynamic> b) {
    final type = '${b['type']}'.toLowerCase();
    final raw = switch (b['example']) {
      final List l when l.isNotEmpty => '${l.first}',
      final e => e == null ? '' : '$e',
    };
    final url = '${b['url'] ?? ''}';
    final prefix = url.split('{{').first;
    return MessagingTemplateButtonDraft.fromJson({
      ...b,
      'type': type,
      'example': type == MessagingTemplateButtonDraft.urlType
          ? (url.contains('{{') && raw.startsWith(prefix)
                ? raw.substring(prefix.length)
                : '')
          : raw,
    });
  }

  /// The editor draft of a stored `whatsapp` [template]: its body and variables, with the
  /// header, footer and buttons read back from Meta's components. Meta holds the header
  /// variable numbered; the draft writes its name.
  factory MessagingTemplateDraft.fromTemplate(MessagingTemplate template) {
    Map<String, dynamic>? component(String type) {
      for (final c in template.providerComponents ?? const []) {
        if ('${c['type']}'.toLowerCase() == type) return c;
      }
      return null;
    }

    final category = template.category ?? MessagingTemplateCategory.utility;
    final buttons = [
      for (final b in (component('buttons')?['buttons'] as List? ?? const []))
        _map(b),
    ];
    final base = MessagingTemplateDraft(
      name: template.name,
      locale: template.locale ?? '',
      category: category,
    );
    if (category == MessagingTemplateCategory.authentication) {
      final button = buttons.isEmpty ? <String, dynamic>{} : buttons.first;
      final otp = '${button['otp_type']}'.toLowerCase();
      return base.copyWith(
        authentication: () => MessagingTemplateAuthentication(
          securityRecommendation:
              component('body')?['add_security_recommendation'] == true,
          codeExpirationMinutes:
              (component('footer')?['code_expiration_minutes'] as num?)
                  ?.toInt(),
          button: MessagingOtpButton.fromJson({
            ...button,
            'type': otp == 'one_tap' || otp == 'zero_tap' ? otp : 'copy_code',
          }),
        ),
      );
    }
    final headerComponent = component('header');
    final headerName = template.variables
        .where((v) => v.slot == 'header_1')
        .map((v) => v.key)
        .firstOrNull;
    return base.copyWith(
      header: () =>
          headerComponent != null &&
              '${headerComponent['format'] ?? 'text'}'.toLowerCase() == 'text'
          ? '${headerComponent['text'] ?? ''}'.replaceAll(
              RegExp(r'\{\{\s*1\s*\}\}'),
              headerName == null ? '{{1}}' : '{{$headerName}}',
            )
          : null,
      body: template.body,
      footer: () => component('footer')?['text'] as String?,
      buttons: [
        for (final b in buttons)
          if (const {
            'quick_reply',
            'url',
            'phone_number',
            'copy_code',
          }.contains('${b['type']}'.toLowerCase()))
            _buttonOf(b),
      ],
      examples: {
        for (final v in template.variables)
          if ((v.example ?? '').isNotEmpty) v.key: v.example!,
      },
    );
  }

  factory MessagingTemplateDraft.fromJson(Map<String, dynamic> json) =>
      MessagingTemplateDraft(
        name: json['name'] as String? ?? '',
        locale: json['locale'] as String? ?? '',
        category: (json['category'] as String? ?? 'utility').toLowerCase(),
        header: json['header'] is Map
            ? (json['header'] as Map)['text'] as String?
            : null,
        body: json['body'] as String? ?? '',
        footer: json['footer'] as String?,
        buttons: [
          for (final b in (json['buttons'] as List? ?? const []))
            if (b is Map)
              MessagingTemplateButtonDraft.fromJson(
                Map<String, dynamic>.from(b),
              ),
        ],
        examples: {
          for (final e in ((json['examples'] as Map?) ?? const {}).entries)
            e.key.toString(): e.value.toString(),
        },
        authentication: json['authentication'] is Map
            ? MessagingTemplateAuthentication.fromJson(
                Map<String, dynamic>.from(json['authentication'] as Map),
              )
            : null,
      );

  /// The request body. Verification templates send only their code options; empty title,
  /// footer and examples are left out.
  Map<String, dynamic> toJson() {
    if (isAuthentication) {
      return {
        'name': name,
        'locale': locale,
        'category': category,
        'authentication':
            (authentication ?? const MessagingTemplateAuthentication())
                .toJson(),
      };
    }
    return {
      'name': name,
      'locale': locale,
      'category': category,
      if ((header ?? '').trim().isNotEmpty) 'header': {'text': header},
      'body': body,
      if ((footer ?? '').trim().isNotEmpty) 'footer': footer,
      if (buttons.isNotEmpty) 'buttons': [for (final b in buttons) b.toJson()],
      if (examples.isNotEmpty) 'examples': examples,
    };
  }
}

/// A ready-made template (`GET …/template-presets?locale=`): localized [title] and
/// [description], and the [template] to create.
class MessagingTemplatePreset {
  const MessagingTemplatePreset({
    required this.key,
    required this.title,
    required this.description,
    required this.category,
    required this.use,
    this.on,
    required this.template,
  });

  /// `order_confirmation`, `order_shipped`, `verification_code`, …
  final String key;
  final String title;
  final String description;
  final String category;

  /// `confirmation`, `rule` or `verification`.
  final String use;

  /// The rule trigger it is written for (`phase:ship`), if any.
  final String? on;
  final MessagingTemplateDraft template;

  factory MessagingTemplatePreset.fromJson(Map<String, dynamic> json) =>
      MessagingTemplatePreset(
        key: json['key'] as String,
        title: json['title'] as String? ?? '',
        description: json['description'] as String? ?? '',
        category: json['category'] as String? ?? 'utility',
        use: json['use'] as String? ?? 'rule',
        on: json['on'] as String?,
        template: MessagingTemplateDraft.fromJson(
          Map<String, dynamic>.from(json['template'] as Map),
        ),
      );
}
