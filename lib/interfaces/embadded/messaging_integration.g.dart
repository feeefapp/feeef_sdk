// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'messaging_integration.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MessagingIntegration _$MessagingIntegrationFromJson(
  Map<String, dynamic> json,
) => _MessagingIntegration(
  active: json['active'] as bool? ?? false,
  confirmation: json['confirmation'] == null
      ? null
      : MessagingConfirmation.fromJson(
          json['confirmation'] as Map<String, dynamic>,
        ),
  updates: json['updates'] == null
      ? const MessagingUpdates()
      : MessagingUpdates.fromJson(json['updates'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MessagingIntegrationToJson(
  _MessagingIntegration instance,
) => <String, dynamic>{
  'active': instance.active,
  'confirmation': instance.confirmation?.toJson(),
  'updates': instance.updates.toJson(),
};

_MessagingUpdates _$MessagingUpdatesFromJson(Map<String, dynamic> json) =>
    _MessagingUpdates(
      accounts:
          (json['accounts'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      rules:
          (json['rules'] as List<dynamic>?)
              ?.map((e) => MessagingRule.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$MessagingUpdatesToJson(_MessagingUpdates instance) =>
    <String, dynamic>{
      'accounts': instance.accounts,
      'rules': instance.rules.map((e) => e.toJson()).toList(),
    };

_MessagingRule _$MessagingRuleFromJson(
  Map<String, dynamic> json,
) => _MessagingRule(
  id: json['id'] as String,
  on: json['on'] as String,
  template: json['template'] as String,
  locale: json['locale'] as String,
  variables:
      (json['variables'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  assignTo: json['assignTo'] as String?,
  addLabels:
      (json['addLabels'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
);

Map<String, dynamic> _$MessagingRuleToJson(_MessagingRule instance) =>
    <String, dynamic>{
      'id': instance.id,
      'on': instance.on,
      'template': instance.template,
      'locale': instance.locale,
      'variables': instance.variables,
      'assignTo': instance.assignTo,
      'addLabels': instance.addLabels,
    };

_MessagingConfirmation _$MessagingConfirmationFromJson(
  Map<String, dynamic> json,
) => _MessagingConfirmation(
  enabled: json['enabled'] as bool? ?? false,
  accounts:
      (json['accounts'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  on: json['on'] as String? ?? 'phase:open',
  template: json['template'] as String,
  locale: json['locale'] as String,
  variables:
      (json['variables'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  confirmButton: json['confirmButton'] as String,
  cancelButton: json['cancelButton'] as String?,
  confirmStatusId: json['confirmStatusId'] as String?,
  cancelStatusId: json['cancelStatusId'] as String?,
  waitHours: (json['waitHours'] as num?)?.toDouble() ?? 24,
);

Map<String, dynamic> _$MessagingConfirmationToJson(
  _MessagingConfirmation instance,
) => <String, dynamic>{
  'enabled': instance.enabled,
  'accounts': instance.accounts,
  'on': instance.on,
  'template': instance.template,
  'locale': instance.locale,
  'variables': instance.variables,
  'confirmButton': instance.confirmButton,
  'cancelButton': instance.cancelButton,
  'confirmStatusId': instance.confirmStatusId,
  'cancelStatusId': instance.cancelStatusId,
  'waitHours': instance.waitHours,
};
