// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'messaging_integration.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessagingIntegration {

 bool get active; MessagingConfirmation? get confirmation; MessagingUpdates get updates;
/// Create a copy of MessagingIntegration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessagingIntegrationCopyWith<MessagingIntegration> get copyWith => _$MessagingIntegrationCopyWithImpl<MessagingIntegration>(this as MessagingIntegration, _$identity);

  /// Serializes this MessagingIntegration to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MessagingIntegration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessagingIntegration&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.confirmation, _this.confirmation) || other.confirmation == _this.confirmation)&&(identical(other.updates, _this.updates) || other.updates == _this.updates));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MessagingIntegration;
  return Object.hash(runtimeType,_this.active,_this.confirmation,_this.updates);
}

@override
String toString() {
  final _this = this as MessagingIntegration;
  return 'MessagingIntegration(active: ${_this.active}, confirmation: ${_this.confirmation}, updates: ${_this.updates})';
}


}

/// @nodoc
abstract mixin class $MessagingIntegrationCopyWith<$Res>  {
  factory $MessagingIntegrationCopyWith(MessagingIntegration value, $Res Function(MessagingIntegration) _then) = _$MessagingIntegrationCopyWithImpl;
@useResult
$Res call({
 bool active, MessagingConfirmation? confirmation, MessagingUpdates updates
});


$MessagingConfirmationCopyWith<$Res>? get confirmation;$MessagingUpdatesCopyWith<$Res> get updates;

}
/// @nodoc
class _$MessagingIntegrationCopyWithImpl<$Res>
    implements $MessagingIntegrationCopyWith<$Res> {
  _$MessagingIntegrationCopyWithImpl(this._self, this._then);

  final MessagingIntegration _self;
  final $Res Function(MessagingIntegration) _then;

/// Create a copy of MessagingIntegration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = null,Object? confirmation = freezed,Object? updates = null,}) {
  return _then(MessagingIntegration(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,confirmation: freezed == confirmation ? _self.confirmation : confirmation // ignore: cast_nullable_to_non_nullable
as MessagingConfirmation?,updates: null == updates ? _self.updates : updates // ignore: cast_nullable_to_non_nullable
as MessagingUpdates,
  ));
}
/// Create a copy of MessagingIntegration
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessagingConfirmationCopyWith<$Res>? get confirmation {
    if (_self.confirmation == null) {
    return null;
  }

  return $MessagingConfirmationCopyWith<$Res>(_self.confirmation!, (value) {
    return _then(_self.copyWith(confirmation: value));
  });
}/// Create a copy of MessagingIntegration
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessagingUpdatesCopyWith<$Res> get updates {
  
  return $MessagingUpdatesCopyWith<$Res>(_self.updates, (value) {
    return _then(_self.copyWith(updates: value));
  });
}
}


/// Adds pattern-matching-related methods to [MessagingIntegration].
extension MessagingIntegrationPatterns on MessagingIntegration {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MessagingIntegration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MessagingIntegration() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MessagingIntegration value)  $default,){
final _that = this;
switch (_that) {
case _MessagingIntegration():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MessagingIntegration value)?  $default,){
final _that = this;
switch (_that) {
case _MessagingIntegration() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool active,  MessagingConfirmation? confirmation,  MessagingUpdates updates)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MessagingIntegration() when $default != null:
return $default(_that.active,_that.confirmation,_that.updates);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool active,  MessagingConfirmation? confirmation,  MessagingUpdates updates)  $default,) {final _that = this;
switch (_that) {
case _MessagingIntegration():
return $default(_that.active,_that.confirmation,_that.updates);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool active,  MessagingConfirmation? confirmation,  MessagingUpdates updates)?  $default,) {final _that = this;
switch (_that) {
case _MessagingIntegration() when $default != null:
return $default(_that.active,_that.confirmation,_that.updates);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MessagingIntegration implements MessagingIntegration {
  const _MessagingIntegration({this.active = false, this.confirmation, this.updates = const MessagingUpdates()});
  factory _MessagingIntegration.fromJson(Map<String, dynamic> json) => _$MessagingIntegrationFromJson(json);

@override@JsonKey() final  bool active;
@override final  MessagingConfirmation? confirmation;
@override@JsonKey() final  MessagingUpdates updates;

/// Create a copy of MessagingIntegration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessagingIntegrationCopyWith<_MessagingIntegration> get copyWith => __$MessagingIntegrationCopyWithImpl<_MessagingIntegration>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MessagingIntegrationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessagingIntegration&&(identical(other.active, active) || other.active == active)&&(identical(other.confirmation, confirmation) || other.confirmation == confirmation)&&(identical(other.updates, updates) || other.updates == updates));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,active,confirmation,updates);
}

@override
String toString() {
    return 'MessagingIntegration(active: $active, confirmation: $confirmation, updates: $updates)';
}


}

/// @nodoc
abstract mixin class _$MessagingIntegrationCopyWith<$Res> implements $MessagingIntegrationCopyWith<$Res> {
  factory _$MessagingIntegrationCopyWith(_MessagingIntegration value, $Res Function(_MessagingIntegration) _then) = __$MessagingIntegrationCopyWithImpl;
@override @useResult
$Res call({
 bool active, MessagingConfirmation? confirmation, MessagingUpdates updates
});


@override $MessagingConfirmationCopyWith<$Res>? get confirmation;@override $MessagingUpdatesCopyWith<$Res> get updates;

}
/// @nodoc
class __$MessagingIntegrationCopyWithImpl<$Res>
    implements _$MessagingIntegrationCopyWith<$Res> {
  __$MessagingIntegrationCopyWithImpl(this._self, this._then);

  final _MessagingIntegration _self;
  final $Res Function(_MessagingIntegration) _then;

/// Create a copy of MessagingIntegration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = null,Object? confirmation = freezed,Object? updates = null,}) {
  return _then(_MessagingIntegration(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,confirmation: freezed == confirmation ? _self.confirmation : confirmation // ignore: cast_nullable_to_non_nullable
as MessagingConfirmation?,updates: null == updates ? _self.updates : updates // ignore: cast_nullable_to_non_nullable
as MessagingUpdates,
  ));
}

/// Create a copy of MessagingIntegration
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessagingConfirmationCopyWith<$Res>? get confirmation {
    if (_self.confirmation == null) {
    return null;
  }

  return $MessagingConfirmationCopyWith<$Res>(_self.confirmation!, (value) {
    return _then(_self.copyWith(confirmation: value));
  });
}/// Create a copy of MessagingIntegration
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessagingUpdatesCopyWith<$Res> get updates {
  
  return $MessagingUpdatesCopyWith<$Res>(_self.updates, (value) {
    return _then(_self.copyWith(updates: value));
  });
}
}


/// @nodoc
mixin _$MessagingUpdates {

/// Account ids, in order (`MessagingAccount.id`).
 List<String> get accounts; List<MessagingRule> get rules;@JsonKey(includeIfNull: false) QuietHours? get quietHours;
/// Create a copy of MessagingUpdates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessagingUpdatesCopyWith<MessagingUpdates> get copyWith => _$MessagingUpdatesCopyWithImpl<MessagingUpdates>(this as MessagingUpdates, _$identity);

  /// Serializes this MessagingUpdates to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MessagingUpdates;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessagingUpdates&&const DeepCollectionEquality().equals(other.accounts, _this.accounts)&&const DeepCollectionEquality().equals(other.rules, _this.rules)&&(identical(other.quietHours, _this.quietHours) || other.quietHours == _this.quietHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MessagingUpdates;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.accounts),const DeepCollectionEquality().hash(_this.rules),_this.quietHours);
}

@override
String toString() {
  final _this = this as MessagingUpdates;
  return 'MessagingUpdates(accounts: ${_this.accounts}, rules: ${_this.rules}, quietHours: ${_this.quietHours})';
}


}

/// @nodoc
abstract mixin class $MessagingUpdatesCopyWith<$Res>  {
  factory $MessagingUpdatesCopyWith(MessagingUpdates value, $Res Function(MessagingUpdates) _then) = _$MessagingUpdatesCopyWithImpl;
@useResult
$Res call({
 List<String> accounts, List<MessagingRule> rules,@JsonKey(includeIfNull: false) QuietHours? quietHours
});




}
/// @nodoc
class _$MessagingUpdatesCopyWithImpl<$Res>
    implements $MessagingUpdatesCopyWith<$Res> {
  _$MessagingUpdatesCopyWithImpl(this._self, this._then);

  final MessagingUpdates _self;
  final $Res Function(MessagingUpdates) _then;

/// Create a copy of MessagingUpdates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accounts = null,Object? rules = null,Object? quietHours = freezed,}) {
  return _then(MessagingUpdates(
accounts: null == accounts ? _self.accounts : accounts // ignore: cast_nullable_to_non_nullable
as List<String>,rules: null == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as List<MessagingRule>,quietHours: freezed == quietHours ? _self.quietHours : quietHours // ignore: cast_nullable_to_non_nullable
as QuietHours?,
  ));
}

}


/// Adds pattern-matching-related methods to [MessagingUpdates].
extension MessagingUpdatesPatterns on MessagingUpdates {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MessagingUpdates value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MessagingUpdates() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MessagingUpdates value)  $default,){
final _that = this;
switch (_that) {
case _MessagingUpdates():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MessagingUpdates value)?  $default,){
final _that = this;
switch (_that) {
case _MessagingUpdates() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> accounts,  List<MessagingRule> rules, @JsonKey(includeIfNull: false)  QuietHours? quietHours)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MessagingUpdates() when $default != null:
return $default(_that.accounts,_that.rules,_that.quietHours);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> accounts,  List<MessagingRule> rules, @JsonKey(includeIfNull: false)  QuietHours? quietHours)  $default,) {final _that = this;
switch (_that) {
case _MessagingUpdates():
return $default(_that.accounts,_that.rules,_that.quietHours);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> accounts,  List<MessagingRule> rules, @JsonKey(includeIfNull: false)  QuietHours? quietHours)?  $default,) {final _that = this;
switch (_that) {
case _MessagingUpdates() when $default != null:
return $default(_that.accounts,_that.rules,_that.quietHours);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MessagingUpdates implements MessagingUpdates {
  const _MessagingUpdates({ List<String> accounts = const [],  List<MessagingRule> rules = const [], @JsonKey(includeIfNull: false) this.quietHours}): _accounts = accounts,_rules = rules;
  factory _MessagingUpdates.fromJson(Map<String, dynamic> json) => _$MessagingUpdatesFromJson(json);

/// Account ids, in order (`MessagingAccount.id`).
 final  List<String> _accounts;
/// Account ids, in order (`MessagingAccount.id`).
@override@JsonKey() List<String> get accounts {
  if (_accounts is EqualUnmodifiableListView) return _accounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_accounts);
}

 final  List<MessagingRule> _rules;
@override@JsonKey() List<MessagingRule> get rules {
  if (_rules is EqualUnmodifiableListView) return _rules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rules);
}

@override@JsonKey(includeIfNull: false) final  QuietHours? quietHours;


/// Create a copy of MessagingUpdates
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessagingUpdatesCopyWith<_MessagingUpdates> get copyWith => __$MessagingUpdatesCopyWithImpl<_MessagingUpdates>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MessagingUpdatesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessagingUpdates&&const DeepCollectionEquality().equals(other.accounts, _accounts)&&const DeepCollectionEquality().equals(other.rules, _rules)&&(identical(other.quietHours, quietHours) || other.quietHours == quietHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_accounts),const DeepCollectionEquality().hash(_rules),quietHours);
}

@override
String toString() {
    return 'MessagingUpdates(accounts: $accounts, rules: $rules, quietHours: $quietHours)';
}


}

/// @nodoc
abstract mixin class _$MessagingUpdatesCopyWith<$Res> implements $MessagingUpdatesCopyWith<$Res> {
  factory _$MessagingUpdatesCopyWith(_MessagingUpdates value, $Res Function(_MessagingUpdates) _then) = __$MessagingUpdatesCopyWithImpl;
@override @useResult
$Res call({
 List<String> accounts, List<MessagingRule> rules,@JsonKey(includeIfNull: false) QuietHours? quietHours
});




}
/// @nodoc
class __$MessagingUpdatesCopyWithImpl<$Res>
    implements _$MessagingUpdatesCopyWith<$Res> {
  __$MessagingUpdatesCopyWithImpl(this._self, this._then);

  final _MessagingUpdates _self;
  final $Res Function(_MessagingUpdates) _then;

/// Create a copy of MessagingUpdates
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accounts = null,Object? rules = null,Object? quietHours = freezed,}) {
  return _then(_MessagingUpdates(
accounts: null == accounts ? _self._accounts : accounts // ignore: cast_nullable_to_non_nullable
as List<String>,rules: null == rules ? _self._rules : rules // ignore: cast_nullable_to_non_nullable
as List<MessagingRule>,quietHours: freezed == quietHours ? _self.quietHours : quietHours // ignore: cast_nullable_to_non_nullable
as QuietHours?,
  ));
}


}


/// @nodoc
mixin _$MessagingRule {

 String get id;/// `phase:<draft|open|pack|ship|done|fail>`, `status:<statusId>` or `paid`.
 String get on;/// A template id (`mtp_…`); its variables are filled from the order.
 String get template;/// `user:<id>` of a store member: after the send, an unassigned thread goes to them.
 String? get assignTo;/// Up to 5 labels (`a-z`, digits, `_`) added to the thread after the send.
 List<String> get addLabels;
/// Create a copy of MessagingRule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessagingRuleCopyWith<MessagingRule> get copyWith => _$MessagingRuleCopyWithImpl<MessagingRule>(this as MessagingRule, _$identity);

  /// Serializes this MessagingRule to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MessagingRule;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessagingRule&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.on, _this.on) || other.on == _this.on)&&(identical(other.template, _this.template) || other.template == _this.template)&&(identical(other.assignTo, _this.assignTo) || other.assignTo == _this.assignTo)&&const DeepCollectionEquality().equals(other.addLabels, _this.addLabels));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MessagingRule;
  return Object.hash(runtimeType,_this.id,_this.on,_this.template,_this.assignTo,const DeepCollectionEquality().hash(_this.addLabels));
}

@override
String toString() {
  final _this = this as MessagingRule;
  return 'MessagingRule(id: ${_this.id}, on: ${_this.on}, template: ${_this.template}, assignTo: ${_this.assignTo}, addLabels: ${_this.addLabels})';
}


}

/// @nodoc
abstract mixin class $MessagingRuleCopyWith<$Res>  {
  factory $MessagingRuleCopyWith(MessagingRule value, $Res Function(MessagingRule) _then) = _$MessagingRuleCopyWithImpl;
@useResult
$Res call({
 String id, String on, String template, String? assignTo, List<String> addLabels
});




}
/// @nodoc
class _$MessagingRuleCopyWithImpl<$Res>
    implements $MessagingRuleCopyWith<$Res> {
  _$MessagingRuleCopyWithImpl(this._self, this._then);

  final MessagingRule _self;
  final $Res Function(MessagingRule) _then;

/// Create a copy of MessagingRule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? on = null,Object? template = null,Object? assignTo = freezed,Object? addLabels = null,}) {
  return _then(MessagingRule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,on: null == on ? _self.on : on // ignore: cast_nullable_to_non_nullable
as String,template: null == template ? _self.template : template // ignore: cast_nullable_to_non_nullable
as String,assignTo: freezed == assignTo ? _self.assignTo : assignTo // ignore: cast_nullable_to_non_nullable
as String?,addLabels: null == addLabels ? _self.addLabels : addLabels // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [MessagingRule].
extension MessagingRulePatterns on MessagingRule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MessagingRule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MessagingRule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MessagingRule value)  $default,){
final _that = this;
switch (_that) {
case _MessagingRule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MessagingRule value)?  $default,){
final _that = this;
switch (_that) {
case _MessagingRule() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String on,  String template,  String? assignTo,  List<String> addLabels)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MessagingRule() when $default != null:
return $default(_that.id,_that.on,_that.template,_that.assignTo,_that.addLabels);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String on,  String template,  String? assignTo,  List<String> addLabels)  $default,) {final _that = this;
switch (_that) {
case _MessagingRule():
return $default(_that.id,_that.on,_that.template,_that.assignTo,_that.addLabels);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String on,  String template,  String? assignTo,  List<String> addLabels)?  $default,) {final _that = this;
switch (_that) {
case _MessagingRule() when $default != null:
return $default(_that.id,_that.on,_that.template,_that.assignTo,_that.addLabels);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MessagingRule extends MessagingRule {
  const _MessagingRule({required this.id, required this.on, required this.template, this.assignTo,  List<String> addLabels = const []}): _addLabels = addLabels,super._();
  factory _MessagingRule.fromJson(Map<String, dynamic> json) => _$MessagingRuleFromJson(json);

@override final  String id;
/// `phase:<draft|open|pack|ship|done|fail>`, `status:<statusId>` or `paid`.
@override final  String on;
/// A template id (`mtp_…`); its variables are filled from the order.
@override final  String template;
/// `user:<id>` of a store member: after the send, an unassigned thread goes to them.
@override final  String? assignTo;
/// Up to 5 labels (`a-z`, digits, `_`) added to the thread after the send.
 final  List<String> _addLabels;
/// Up to 5 labels (`a-z`, digits, `_`) added to the thread after the send.
@override@JsonKey() List<String> get addLabels {
  if (_addLabels is EqualUnmodifiableListView) return _addLabels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_addLabels);
}


/// Create a copy of MessagingRule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessagingRuleCopyWith<_MessagingRule> get copyWith => __$MessagingRuleCopyWithImpl<_MessagingRule>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MessagingRuleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessagingRule&&(identical(other.id, id) || other.id == id)&&(identical(other.on, on) || other.on == on)&&(identical(other.template, template) || other.template == template)&&(identical(other.assignTo, assignTo) || other.assignTo == assignTo)&&const DeepCollectionEquality().equals(other.addLabels, _addLabels));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,on,template,assignTo,const DeepCollectionEquality().hash(_addLabels));
}

@override
String toString() {
    return 'MessagingRule(id: $id, on: $on, template: $template, assignTo: $assignTo, addLabels: $addLabels)';
}


}

/// @nodoc
abstract mixin class _$MessagingRuleCopyWith<$Res> implements $MessagingRuleCopyWith<$Res> {
  factory _$MessagingRuleCopyWith(_MessagingRule value, $Res Function(_MessagingRule) _then) = __$MessagingRuleCopyWithImpl;
@override @useResult
$Res call({
 String id, String on, String template, String? assignTo, List<String> addLabels
});




}
/// @nodoc
class __$MessagingRuleCopyWithImpl<$Res>
    implements _$MessagingRuleCopyWith<$Res> {
  __$MessagingRuleCopyWithImpl(this._self, this._then);

  final _MessagingRule _self;
  final $Res Function(_MessagingRule) _then;

/// Create a copy of MessagingRule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? on = null,Object? template = null,Object? assignTo = freezed,Object? addLabels = null,}) {
  return _then(_MessagingRule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,on: null == on ? _self.on : on // ignore: cast_nullable_to_non_nullable
as String,template: null == template ? _self.template : template // ignore: cast_nullable_to_non_nullable
as String,assignTo: freezed == assignTo ? _self.assignTo : assignTo // ignore: cast_nullable_to_non_nullable
as String?,addLabels: null == addLabels ? _self._addLabels : addLabels // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$MessagingConfirmation {

 bool get enabled;/// Account ids, in order (`MessagingAccount.id`): the first that can reach the customer
/// sends the question. A Telegram bot can't write first, so it never reaches a new customer.
 List<String> get accounts;/// Always `phase:open` (placed orders; never drafts).
 String get on;/// A template id (`mtp_…`) with quick replies; its variables are filled from the order.
 String get template;/// Quick-reply ids as Cloud reports them: `q` + position among all the template's buttons.
 String get confirmButton; String? get cancelButton;/// Catalog statuses to apply; null = the store's default confirmed / cancelled status.
 String? get confirmStatusId; String? get cancelStatusId;/// Taps after this many hours are recorded but not applied (0.25–72).
 double get waitHours;
/// Create a copy of MessagingConfirmation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessagingConfirmationCopyWith<MessagingConfirmation> get copyWith => _$MessagingConfirmationCopyWithImpl<MessagingConfirmation>(this as MessagingConfirmation, _$identity);

  /// Serializes this MessagingConfirmation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MessagingConfirmation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessagingConfirmation&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&const DeepCollectionEquality().equals(other.accounts, _this.accounts)&&(identical(other.on, _this.on) || other.on == _this.on)&&(identical(other.template, _this.template) || other.template == _this.template)&&(identical(other.confirmButton, _this.confirmButton) || other.confirmButton == _this.confirmButton)&&(identical(other.cancelButton, _this.cancelButton) || other.cancelButton == _this.cancelButton)&&(identical(other.confirmStatusId, _this.confirmStatusId) || other.confirmStatusId == _this.confirmStatusId)&&(identical(other.cancelStatusId, _this.cancelStatusId) || other.cancelStatusId == _this.cancelStatusId)&&(identical(other.waitHours, _this.waitHours) || other.waitHours == _this.waitHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MessagingConfirmation;
  return Object.hash(runtimeType,_this.enabled,const DeepCollectionEquality().hash(_this.accounts),_this.on,_this.template,_this.confirmButton,_this.cancelButton,_this.confirmStatusId,_this.cancelStatusId,_this.waitHours);
}

@override
String toString() {
  final _this = this as MessagingConfirmation;
  return 'MessagingConfirmation(enabled: ${_this.enabled}, accounts: ${_this.accounts}, on: ${_this.on}, template: ${_this.template}, confirmButton: ${_this.confirmButton}, cancelButton: ${_this.cancelButton}, confirmStatusId: ${_this.confirmStatusId}, cancelStatusId: ${_this.cancelStatusId}, waitHours: ${_this.waitHours})';
}


}

/// @nodoc
abstract mixin class $MessagingConfirmationCopyWith<$Res>  {
  factory $MessagingConfirmationCopyWith(MessagingConfirmation value, $Res Function(MessagingConfirmation) _then) = _$MessagingConfirmationCopyWithImpl;
@useResult
$Res call({
 bool enabled, List<String> accounts, String on, String template, String confirmButton, String? cancelButton, String? confirmStatusId, String? cancelStatusId, double waitHours
});




}
/// @nodoc
class _$MessagingConfirmationCopyWithImpl<$Res>
    implements $MessagingConfirmationCopyWith<$Res> {
  _$MessagingConfirmationCopyWithImpl(this._self, this._then);

  final MessagingConfirmation _self;
  final $Res Function(MessagingConfirmation) _then;

/// Create a copy of MessagingConfirmation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? accounts = null,Object? on = null,Object? template = null,Object? confirmButton = null,Object? cancelButton = freezed,Object? confirmStatusId = freezed,Object? cancelStatusId = freezed,Object? waitHours = null,}) {
  return _then(MessagingConfirmation(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,accounts: null == accounts ? _self.accounts : accounts // ignore: cast_nullable_to_non_nullable
as List<String>,on: null == on ? _self.on : on // ignore: cast_nullable_to_non_nullable
as String,template: null == template ? _self.template : template // ignore: cast_nullable_to_non_nullable
as String,confirmButton: null == confirmButton ? _self.confirmButton : confirmButton // ignore: cast_nullable_to_non_nullable
as String,cancelButton: freezed == cancelButton ? _self.cancelButton : cancelButton // ignore: cast_nullable_to_non_nullable
as String?,confirmStatusId: freezed == confirmStatusId ? _self.confirmStatusId : confirmStatusId // ignore: cast_nullable_to_non_nullable
as String?,cancelStatusId: freezed == cancelStatusId ? _self.cancelStatusId : cancelStatusId // ignore: cast_nullable_to_non_nullable
as String?,waitHours: null == waitHours ? _self.waitHours : waitHours // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [MessagingConfirmation].
extension MessagingConfirmationPatterns on MessagingConfirmation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MessagingConfirmation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MessagingConfirmation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MessagingConfirmation value)  $default,){
final _that = this;
switch (_that) {
case _MessagingConfirmation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MessagingConfirmation value)?  $default,){
final _that = this;
switch (_that) {
case _MessagingConfirmation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  List<String> accounts,  String on,  String template,  String confirmButton,  String? cancelButton,  String? confirmStatusId,  String? cancelStatusId,  double waitHours)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MessagingConfirmation() when $default != null:
return $default(_that.enabled,_that.accounts,_that.on,_that.template,_that.confirmButton,_that.cancelButton,_that.confirmStatusId,_that.cancelStatusId,_that.waitHours);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  List<String> accounts,  String on,  String template,  String confirmButton,  String? cancelButton,  String? confirmStatusId,  String? cancelStatusId,  double waitHours)  $default,) {final _that = this;
switch (_that) {
case _MessagingConfirmation():
return $default(_that.enabled,_that.accounts,_that.on,_that.template,_that.confirmButton,_that.cancelButton,_that.confirmStatusId,_that.cancelStatusId,_that.waitHours);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  List<String> accounts,  String on,  String template,  String confirmButton,  String? cancelButton,  String? confirmStatusId,  String? cancelStatusId,  double waitHours)?  $default,) {final _that = this;
switch (_that) {
case _MessagingConfirmation() when $default != null:
return $default(_that.enabled,_that.accounts,_that.on,_that.template,_that.confirmButton,_that.cancelButton,_that.confirmStatusId,_that.cancelStatusId,_that.waitHours);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MessagingConfirmation implements MessagingConfirmation {
  const _MessagingConfirmation({this.enabled = false,  List<String> accounts = const [], this.on = 'phase:open', required this.template, required this.confirmButton, this.cancelButton, this.confirmStatusId, this.cancelStatusId, this.waitHours = 24}): _accounts = accounts;
  factory _MessagingConfirmation.fromJson(Map<String, dynamic> json) => _$MessagingConfirmationFromJson(json);

@override@JsonKey() final  bool enabled;
/// Account ids, in order (`MessagingAccount.id`): the first that can reach the customer
/// sends the question. A Telegram bot can't write first, so it never reaches a new customer.
 final  List<String> _accounts;
/// Account ids, in order (`MessagingAccount.id`): the first that can reach the customer
/// sends the question. A Telegram bot can't write first, so it never reaches a new customer.
@override@JsonKey() List<String> get accounts {
  if (_accounts is EqualUnmodifiableListView) return _accounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_accounts);
}

/// Always `phase:open` (placed orders; never drafts).
@override@JsonKey() final  String on;
/// A template id (`mtp_…`) with quick replies; its variables are filled from the order.
@override final  String template;
/// Quick-reply ids as Cloud reports them: `q` + position among all the template's buttons.
@override final  String confirmButton;
@override final  String? cancelButton;
/// Catalog statuses to apply; null = the store's default confirmed / cancelled status.
@override final  String? confirmStatusId;
@override final  String? cancelStatusId;
/// Taps after this many hours are recorded but not applied (0.25–72).
@override@JsonKey() final  double waitHours;

/// Create a copy of MessagingConfirmation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessagingConfirmationCopyWith<_MessagingConfirmation> get copyWith => __$MessagingConfirmationCopyWithImpl<_MessagingConfirmation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MessagingConfirmationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessagingConfirmation&&(identical(other.enabled, enabled) || other.enabled == enabled)&&const DeepCollectionEquality().equals(other.accounts, _accounts)&&(identical(other.on, on) || other.on == on)&&(identical(other.template, template) || other.template == template)&&(identical(other.confirmButton, confirmButton) || other.confirmButton == confirmButton)&&(identical(other.cancelButton, cancelButton) || other.cancelButton == cancelButton)&&(identical(other.confirmStatusId, confirmStatusId) || other.confirmStatusId == confirmStatusId)&&(identical(other.cancelStatusId, cancelStatusId) || other.cancelStatusId == cancelStatusId)&&(identical(other.waitHours, waitHours) || other.waitHours == waitHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,enabled,const DeepCollectionEquality().hash(_accounts),on,template,confirmButton,cancelButton,confirmStatusId,cancelStatusId,waitHours);
}

@override
String toString() {
    return 'MessagingConfirmation(enabled: $enabled, accounts: $accounts, on: $on, template: $template, confirmButton: $confirmButton, cancelButton: $cancelButton, confirmStatusId: $confirmStatusId, cancelStatusId: $cancelStatusId, waitHours: $waitHours)';
}


}

/// @nodoc
abstract mixin class _$MessagingConfirmationCopyWith<$Res> implements $MessagingConfirmationCopyWith<$Res> {
  factory _$MessagingConfirmationCopyWith(_MessagingConfirmation value, $Res Function(_MessagingConfirmation) _then) = __$MessagingConfirmationCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, List<String> accounts, String on, String template, String confirmButton, String? cancelButton, String? confirmStatusId, String? cancelStatusId, double waitHours
});




}
/// @nodoc
class __$MessagingConfirmationCopyWithImpl<$Res>
    implements _$MessagingConfirmationCopyWith<$Res> {
  __$MessagingConfirmationCopyWithImpl(this._self, this._then);

  final _MessagingConfirmation _self;
  final $Res Function(_MessagingConfirmation) _then;

/// Create a copy of MessagingConfirmation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? accounts = null,Object? on = null,Object? template = null,Object? confirmButton = null,Object? cancelButton = freezed,Object? confirmStatusId = freezed,Object? cancelStatusId = freezed,Object? waitHours = null,}) {
  return _then(_MessagingConfirmation(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,accounts: null == accounts ? _self._accounts : accounts // ignore: cast_nullable_to_non_nullable
as List<String>,on: null == on ? _self.on : on // ignore: cast_nullable_to_non_nullable
as String,template: null == template ? _self.template : template // ignore: cast_nullable_to_non_nullable
as String,confirmButton: null == confirmButton ? _self.confirmButton : confirmButton // ignore: cast_nullable_to_non_nullable
as String,cancelButton: freezed == cancelButton ? _self.cancelButton : cancelButton // ignore: cast_nullable_to_non_nullable
as String?,confirmStatusId: freezed == confirmStatusId ? _self.confirmStatusId : confirmStatusId // ignore: cast_nullable_to_non_nullable
as String?,cancelStatusId: freezed == cancelStatusId ? _self.cancelStatusId : cancelStatusId // ignore: cast_nullable_to_non_nullable
as String?,waitHours: null == waitHours ? _self.waitHours : waitHours // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
