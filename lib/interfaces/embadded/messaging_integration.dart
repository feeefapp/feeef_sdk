/// WhatsApp, Telegram & SMS order messages (Feeef Cloud Messaging), kept in
/// `store.integrations.messaging` (backend `services/integrations/messaging_rules.ts`).
///
/// - **Status updates** ([MessagingUpdates]): rules like ad pixel rules. When an order reaches
///   [MessagingRule.on] (a phase, a catalog status or paid) an approved template is sent.
/// - **Confirmation**: when an order is placed, a template with Confirm / Cancel quick
///   replies goes out; the customer's tap applies the chosen catalog status.
///
/// Each of the two has an ordered list of account ids (`MessagingAccount.id`): the first
/// account that can reach the customer sends.
///
/// Triggers use [PixelTrigger] (same strings as pixel rules).
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import 'pixel_events.dart';

part 'messaging_integration.freezed.dart';
part 'messaging_integration.g.dart';

/// Max rules a store keeps (backend `MAX_MESSAGING_RULES`).
const kMaxMessagingRules = 20;

/// `store.integrations.messaging`. A null is written as null on purpose: `confirmation: null`
/// means no confirmation question.
@freezed
abstract class MessagingIntegration with _$MessagingIntegration {
  const factory MessagingIntegration({
    @Default(false) bool active,
    MessagingConfirmation? confirmation,
    @Default(MessagingUpdates()) MessagingUpdates updates,
  }) = _MessagingIntegration;

  factory MessagingIntegration.fromJson(Map<String, dynamic> json) =>
      _$MessagingIntegrationFromJson(json);
}

/// Status updates: [rules] sent from the first of [accounts] that can reach the customer.
@freezed
abstract class MessagingUpdates with _$MessagingUpdates {
  const factory MessagingUpdates({
    /// Account ids, in order (`MessagingAccount.id`).
    @Default([]) List<String> accounts,
    @Default([]) List<MessagingRule> rules,

    /// Status messages due inside them wait until they end; null = send any time.
    @JsonKey(includeIfNull: false) QuietHours? quietHours,
  }) = _MessagingUpdates;

  factory MessagingUpdates.fromJson(Map<String, dynamic> json) =>
      _$MessagingUpdatesFromJson(json);
}

/// `HH:mm` in Algiers time, possibly across midnight.
class QuietHours {
  const QuietHours({required this.from, required this.to});

  factory QuietHours.fromJson(Map<String, dynamic> json) =>
      QuietHours(from: json['from'] as String, to: json['to'] as String);

  final String from;
  final String to;

  Map<String, dynamic> toJson() => {'from': from, 'to': to};

  @override
  bool operator ==(Object other) =>
      other is QuietHours && other.from == from && other.to == to;

  @override
  int get hashCode => Object.hash(from, to);
}

/// "When the order reaches [on], send [template]" from the updates' first account that works.
@freezed
abstract class MessagingRule with _$MessagingRule {
  const MessagingRule._();

  const factory MessagingRule({
    required String id,

    /// `phase:<draft|open|pack|ship|done|fail>`, `status:<statusId>` or `paid`.
    required String on,

    /// A template id (`mtp_…`); its variables are filled from the order.
    required String template,

    /// `user:<id>` of a store member: after the send, an unassigned thread goes to them.
    String? assignTo,

    /// Up to 5 labels (`a-z`, digits, `_`) added to the thread after the send.
    @Default([]) List<String> addLabels,
  }) = _MessagingRule;

  factory MessagingRule.fromJson(Map<String, dynamic> json) =>
      _$MessagingRuleFromJson(json);

  PixelTrigger? get trigger => PixelTrigger.parse(on);
}

/// The order confirmation question: sent when the order is placed, the customer's tap
/// confirms or cancels it.
@freezed
abstract class MessagingConfirmation with _$MessagingConfirmation {
  const factory MessagingConfirmation({
    @Default(false) bool enabled,

    /// Account ids, in order (`MessagingAccount.id`): the first that can reach the customer
    /// sends the question. A Telegram bot can't write first, so it never reaches a new customer.
    @Default([]) List<String> accounts,

    /// Always `phase:open` (placed orders; never drafts).
    @Default('phase:open') String on,

    /// A template id (`mtp_…`) with quick replies; its variables are filled from the order.
    required String template,

    /// Quick-reply ids as Cloud reports them: `q` + position among all the template's buttons.
    required String confirmButton,
    String? cancelButton,

    /// Catalog statuses to apply; null = the store's default confirmed / cancelled status.
    String? confirmStatusId,
    String? cancelStatusId,

    /// Taps after this many hours are recorded but not applied (0.25–72).
    @Default(24) double waitHours,
  }) = _MessagingConfirmation;

  factory MessagingConfirmation.fromJson(Map<String, dynamic> json) =>
      _$MessagingConfirmationFromJson(json);
}
