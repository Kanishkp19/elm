// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'story_node.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UnlockCondition {

@JsonKey(name: 'requires_flags') List<String> get requiresFlags;@JsonKey(name: 'requires_nodes_viewed') List<String> get requiresNodesViewed;@JsonKey(name: 'requires_devices') List<String> get requiresDevices;
/// Create a copy of UnlockCondition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnlockConditionCopyWith<UnlockCondition> get copyWith => _$UnlockConditionCopyWithImpl<UnlockCondition>(this as UnlockCondition, _$identity);

  /// Serializes this UnlockCondition to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnlockCondition&&const DeepCollectionEquality().equals(other.requiresFlags, requiresFlags)&&const DeepCollectionEquality().equals(other.requiresNodesViewed, requiresNodesViewed)&&const DeepCollectionEquality().equals(other.requiresDevices, requiresDevices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(requiresFlags),const DeepCollectionEquality().hash(requiresNodesViewed),const DeepCollectionEquality().hash(requiresDevices));

@override
String toString() {
  return 'UnlockCondition(requiresFlags: $requiresFlags, requiresNodesViewed: $requiresNodesViewed, requiresDevices: $requiresDevices)';
}


}

/// @nodoc
abstract mixin class $UnlockConditionCopyWith<$Res>  {
  factory $UnlockConditionCopyWith(UnlockCondition value, $Res Function(UnlockCondition) _then) = _$UnlockConditionCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'requires_flags') List<String> requiresFlags,@JsonKey(name: 'requires_nodes_viewed') List<String> requiresNodesViewed,@JsonKey(name: 'requires_devices') List<String> requiresDevices
});




}
/// @nodoc
class _$UnlockConditionCopyWithImpl<$Res>
    implements $UnlockConditionCopyWith<$Res> {
  _$UnlockConditionCopyWithImpl(this._self, this._then);

  final UnlockCondition _self;
  final $Res Function(UnlockCondition) _then;

/// Create a copy of UnlockCondition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? requiresFlags = null,Object? requiresNodesViewed = null,Object? requiresDevices = null,}) {
  return _then(_self.copyWith(
requiresFlags: null == requiresFlags ? _self.requiresFlags : requiresFlags // ignore: cast_nullable_to_non_nullable
as List<String>,requiresNodesViewed: null == requiresNodesViewed ? _self.requiresNodesViewed : requiresNodesViewed // ignore: cast_nullable_to_non_nullable
as List<String>,requiresDevices: null == requiresDevices ? _self.requiresDevices : requiresDevices // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [UnlockCondition].
extension UnlockConditionPatterns on UnlockCondition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UnlockCondition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UnlockCondition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UnlockCondition value)  $default,){
final _that = this;
switch (_that) {
case _UnlockCondition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UnlockCondition value)?  $default,){
final _that = this;
switch (_that) {
case _UnlockCondition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'requires_flags')  List<String> requiresFlags, @JsonKey(name: 'requires_nodes_viewed')  List<String> requiresNodesViewed, @JsonKey(name: 'requires_devices')  List<String> requiresDevices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UnlockCondition() when $default != null:
return $default(_that.requiresFlags,_that.requiresNodesViewed,_that.requiresDevices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'requires_flags')  List<String> requiresFlags, @JsonKey(name: 'requires_nodes_viewed')  List<String> requiresNodesViewed, @JsonKey(name: 'requires_devices')  List<String> requiresDevices)  $default,) {final _that = this;
switch (_that) {
case _UnlockCondition():
return $default(_that.requiresFlags,_that.requiresNodesViewed,_that.requiresDevices);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'requires_flags')  List<String> requiresFlags, @JsonKey(name: 'requires_nodes_viewed')  List<String> requiresNodesViewed, @JsonKey(name: 'requires_devices')  List<String> requiresDevices)?  $default,) {final _that = this;
switch (_that) {
case _UnlockCondition() when $default != null:
return $default(_that.requiresFlags,_that.requiresNodesViewed,_that.requiresDevices);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UnlockCondition implements UnlockCondition {
  const _UnlockCondition({@JsonKey(name: 'requires_flags') final  List<String> requiresFlags = const [], @JsonKey(name: 'requires_nodes_viewed') final  List<String> requiresNodesViewed = const [], @JsonKey(name: 'requires_devices') final  List<String> requiresDevices = const []}): _requiresFlags = requiresFlags,_requiresNodesViewed = requiresNodesViewed,_requiresDevices = requiresDevices;
  factory _UnlockCondition.fromJson(Map<String, dynamic> json) => _$UnlockConditionFromJson(json);

 final  List<String> _requiresFlags;
@override@JsonKey(name: 'requires_flags') List<String> get requiresFlags {
  if (_requiresFlags is EqualUnmodifiableListView) return _requiresFlags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_requiresFlags);
}

 final  List<String> _requiresNodesViewed;
@override@JsonKey(name: 'requires_nodes_viewed') List<String> get requiresNodesViewed {
  if (_requiresNodesViewed is EqualUnmodifiableListView) return _requiresNodesViewed;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_requiresNodesViewed);
}

 final  List<String> _requiresDevices;
@override@JsonKey(name: 'requires_devices') List<String> get requiresDevices {
  if (_requiresDevices is EqualUnmodifiableListView) return _requiresDevices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_requiresDevices);
}


/// Create a copy of UnlockCondition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnlockConditionCopyWith<_UnlockCondition> get copyWith => __$UnlockConditionCopyWithImpl<_UnlockCondition>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UnlockConditionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnlockCondition&&const DeepCollectionEquality().equals(other._requiresFlags, _requiresFlags)&&const DeepCollectionEquality().equals(other._requiresNodesViewed, _requiresNodesViewed)&&const DeepCollectionEquality().equals(other._requiresDevices, _requiresDevices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_requiresFlags),const DeepCollectionEquality().hash(_requiresNodesViewed),const DeepCollectionEquality().hash(_requiresDevices));

@override
String toString() {
  return 'UnlockCondition(requiresFlags: $requiresFlags, requiresNodesViewed: $requiresNodesViewed, requiresDevices: $requiresDevices)';
}


}

/// @nodoc
abstract mixin class _$UnlockConditionCopyWith<$Res> implements $UnlockConditionCopyWith<$Res> {
  factory _$UnlockConditionCopyWith(_UnlockCondition value, $Res Function(_UnlockCondition) _then) = __$UnlockConditionCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'requires_flags') List<String> requiresFlags,@JsonKey(name: 'requires_nodes_viewed') List<String> requiresNodesViewed,@JsonKey(name: 'requires_devices') List<String> requiresDevices
});




}
/// @nodoc
class __$UnlockConditionCopyWithImpl<$Res>
    implements _$UnlockConditionCopyWith<$Res> {
  __$UnlockConditionCopyWithImpl(this._self, this._then);

  final _UnlockCondition _self;
  final $Res Function(_UnlockCondition) _then;

/// Create a copy of UnlockCondition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? requiresFlags = null,Object? requiresNodesViewed = null,Object? requiresDevices = null,}) {
  return _then(_UnlockCondition(
requiresFlags: null == requiresFlags ? _self._requiresFlags : requiresFlags // ignore: cast_nullable_to_non_nullable
as List<String>,requiresNodesViewed: null == requiresNodesViewed ? _self._requiresNodesViewed : requiresNodesViewed // ignore: cast_nullable_to_non_nullable
as List<String>,requiresDevices: null == requiresDevices ? _self._requiresDevices : requiresDevices // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$BoardPinEffect {

 String get label;@JsonKey(name: 'connects_to') List<String> get connectsTo;
/// Create a copy of BoardPinEffect
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BoardPinEffectCopyWith<BoardPinEffect> get copyWith => _$BoardPinEffectCopyWithImpl<BoardPinEffect>(this as BoardPinEffect, _$identity);

  /// Serializes this BoardPinEffect to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BoardPinEffect&&(identical(other.label, label) || other.label == label)&&const DeepCollectionEquality().equals(other.connectsTo, connectsTo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,label,const DeepCollectionEquality().hash(connectsTo));

@override
String toString() {
  return 'BoardPinEffect(label: $label, connectsTo: $connectsTo)';
}


}

/// @nodoc
abstract mixin class $BoardPinEffectCopyWith<$Res>  {
  factory $BoardPinEffectCopyWith(BoardPinEffect value, $Res Function(BoardPinEffect) _then) = _$BoardPinEffectCopyWithImpl;
@useResult
$Res call({
 String label,@JsonKey(name: 'connects_to') List<String> connectsTo
});




}
/// @nodoc
class _$BoardPinEffectCopyWithImpl<$Res>
    implements $BoardPinEffectCopyWith<$Res> {
  _$BoardPinEffectCopyWithImpl(this._self, this._then);

  final BoardPinEffect _self;
  final $Res Function(BoardPinEffect) _then;

/// Create a copy of BoardPinEffect
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? connectsTo = null,}) {
  return _then(_self.copyWith(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,connectsTo: null == connectsTo ? _self.connectsTo : connectsTo // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [BoardPinEffect].
extension BoardPinEffectPatterns on BoardPinEffect {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BoardPinEffect value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BoardPinEffect() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BoardPinEffect value)  $default,){
final _that = this;
switch (_that) {
case _BoardPinEffect():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BoardPinEffect value)?  $default,){
final _that = this;
switch (_that) {
case _BoardPinEffect() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label, @JsonKey(name: 'connects_to')  List<String> connectsTo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BoardPinEffect() when $default != null:
return $default(_that.label,_that.connectsTo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label, @JsonKey(name: 'connects_to')  List<String> connectsTo)  $default,) {final _that = this;
switch (_that) {
case _BoardPinEffect():
return $default(_that.label,_that.connectsTo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label, @JsonKey(name: 'connects_to')  List<String> connectsTo)?  $default,) {final _that = this;
switch (_that) {
case _BoardPinEffect() when $default != null:
return $default(_that.label,_that.connectsTo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BoardPinEffect implements BoardPinEffect {
  const _BoardPinEffect({required this.label, @JsonKey(name: 'connects_to') final  List<String> connectsTo = const []}): _connectsTo = connectsTo;
  factory _BoardPinEffect.fromJson(Map<String, dynamic> json) => _$BoardPinEffectFromJson(json);

@override final  String label;
 final  List<String> _connectsTo;
@override@JsonKey(name: 'connects_to') List<String> get connectsTo {
  if (_connectsTo is EqualUnmodifiableListView) return _connectsTo;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_connectsTo);
}


/// Create a copy of BoardPinEffect
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BoardPinEffectCopyWith<_BoardPinEffect> get copyWith => __$BoardPinEffectCopyWithImpl<_BoardPinEffect>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BoardPinEffectToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BoardPinEffect&&(identical(other.label, label) || other.label == label)&&const DeepCollectionEquality().equals(other._connectsTo, _connectsTo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,label,const DeepCollectionEquality().hash(_connectsTo));

@override
String toString() {
  return 'BoardPinEffect(label: $label, connectsTo: $connectsTo)';
}


}

/// @nodoc
abstract mixin class _$BoardPinEffectCopyWith<$Res> implements $BoardPinEffectCopyWith<$Res> {
  factory _$BoardPinEffectCopyWith(_BoardPinEffect value, $Res Function(_BoardPinEffect) _then) = __$BoardPinEffectCopyWithImpl;
@override @useResult
$Res call({
 String label,@JsonKey(name: 'connects_to') List<String> connectsTo
});




}
/// @nodoc
class __$BoardPinEffectCopyWithImpl<$Res>
    implements _$BoardPinEffectCopyWith<$Res> {
  __$BoardPinEffectCopyWithImpl(this._self, this._then);

  final _BoardPinEffect _self;
  final $Res Function(_BoardPinEffect) _then;

/// Create a copy of BoardPinEffect
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? connectsTo = null,}) {
  return _then(_BoardPinEffect(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,connectsTo: null == connectsTo ? _self._connectsTo : connectsTo // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$OnViewEffects {

@JsonKey(name: 'set_flags') List<String> get setFlags;@JsonKey(name: 'unlock_nodes') List<String> get unlockNodes;@JsonKey(name: 'unlock_devices') List<String> get unlockDevices;@JsonKey(name: 'pin_to_board') BoardPinEffect? get pinToBoard;
/// Create a copy of OnViewEffects
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnViewEffectsCopyWith<OnViewEffects> get copyWith => _$OnViewEffectsCopyWithImpl<OnViewEffects>(this as OnViewEffects, _$identity);

  /// Serializes this OnViewEffects to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnViewEffects&&const DeepCollectionEquality().equals(other.setFlags, setFlags)&&const DeepCollectionEquality().equals(other.unlockNodes, unlockNodes)&&const DeepCollectionEquality().equals(other.unlockDevices, unlockDevices)&&(identical(other.pinToBoard, pinToBoard) || other.pinToBoard == pinToBoard));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(setFlags),const DeepCollectionEquality().hash(unlockNodes),const DeepCollectionEquality().hash(unlockDevices),pinToBoard);

@override
String toString() {
  return 'OnViewEffects(setFlags: $setFlags, unlockNodes: $unlockNodes, unlockDevices: $unlockDevices, pinToBoard: $pinToBoard)';
}


}

/// @nodoc
abstract mixin class $OnViewEffectsCopyWith<$Res>  {
  factory $OnViewEffectsCopyWith(OnViewEffects value, $Res Function(OnViewEffects) _then) = _$OnViewEffectsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'set_flags') List<String> setFlags,@JsonKey(name: 'unlock_nodes') List<String> unlockNodes,@JsonKey(name: 'unlock_devices') List<String> unlockDevices,@JsonKey(name: 'pin_to_board') BoardPinEffect? pinToBoard
});


$BoardPinEffectCopyWith<$Res>? get pinToBoard;

}
/// @nodoc
class _$OnViewEffectsCopyWithImpl<$Res>
    implements $OnViewEffectsCopyWith<$Res> {
  _$OnViewEffectsCopyWithImpl(this._self, this._then);

  final OnViewEffects _self;
  final $Res Function(OnViewEffects) _then;

/// Create a copy of OnViewEffects
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? setFlags = null,Object? unlockNodes = null,Object? unlockDevices = null,Object? pinToBoard = freezed,}) {
  return _then(_self.copyWith(
setFlags: null == setFlags ? _self.setFlags : setFlags // ignore: cast_nullable_to_non_nullable
as List<String>,unlockNodes: null == unlockNodes ? _self.unlockNodes : unlockNodes // ignore: cast_nullable_to_non_nullable
as List<String>,unlockDevices: null == unlockDevices ? _self.unlockDevices : unlockDevices // ignore: cast_nullable_to_non_nullable
as List<String>,pinToBoard: freezed == pinToBoard ? _self.pinToBoard : pinToBoard // ignore: cast_nullable_to_non_nullable
as BoardPinEffect?,
  ));
}
/// Create a copy of OnViewEffects
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BoardPinEffectCopyWith<$Res>? get pinToBoard {
    if (_self.pinToBoard == null) {
    return null;
  }

  return $BoardPinEffectCopyWith<$Res>(_self.pinToBoard!, (value) {
    return _then(_self.copyWith(pinToBoard: value));
  });
}
}


/// Adds pattern-matching-related methods to [OnViewEffects].
extension OnViewEffectsPatterns on OnViewEffects {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OnViewEffects value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnViewEffects() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OnViewEffects value)  $default,){
final _that = this;
switch (_that) {
case _OnViewEffects():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OnViewEffects value)?  $default,){
final _that = this;
switch (_that) {
case _OnViewEffects() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'set_flags')  List<String> setFlags, @JsonKey(name: 'unlock_nodes')  List<String> unlockNodes, @JsonKey(name: 'unlock_devices')  List<String> unlockDevices, @JsonKey(name: 'pin_to_board')  BoardPinEffect? pinToBoard)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnViewEffects() when $default != null:
return $default(_that.setFlags,_that.unlockNodes,_that.unlockDevices,_that.pinToBoard);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'set_flags')  List<String> setFlags, @JsonKey(name: 'unlock_nodes')  List<String> unlockNodes, @JsonKey(name: 'unlock_devices')  List<String> unlockDevices, @JsonKey(name: 'pin_to_board')  BoardPinEffect? pinToBoard)  $default,) {final _that = this;
switch (_that) {
case _OnViewEffects():
return $default(_that.setFlags,_that.unlockNodes,_that.unlockDevices,_that.pinToBoard);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'set_flags')  List<String> setFlags, @JsonKey(name: 'unlock_nodes')  List<String> unlockNodes, @JsonKey(name: 'unlock_devices')  List<String> unlockDevices, @JsonKey(name: 'pin_to_board')  BoardPinEffect? pinToBoard)?  $default,) {final _that = this;
switch (_that) {
case _OnViewEffects() when $default != null:
return $default(_that.setFlags,_that.unlockNodes,_that.unlockDevices,_that.pinToBoard);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OnViewEffects implements OnViewEffects {
  const _OnViewEffects({@JsonKey(name: 'set_flags') final  List<String> setFlags = const [], @JsonKey(name: 'unlock_nodes') final  List<String> unlockNodes = const [], @JsonKey(name: 'unlock_devices') final  List<String> unlockDevices = const [], @JsonKey(name: 'pin_to_board') this.pinToBoard}): _setFlags = setFlags,_unlockNodes = unlockNodes,_unlockDevices = unlockDevices;
  factory _OnViewEffects.fromJson(Map<String, dynamic> json) => _$OnViewEffectsFromJson(json);

 final  List<String> _setFlags;
@override@JsonKey(name: 'set_flags') List<String> get setFlags {
  if (_setFlags is EqualUnmodifiableListView) return _setFlags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_setFlags);
}

 final  List<String> _unlockNodes;
@override@JsonKey(name: 'unlock_nodes') List<String> get unlockNodes {
  if (_unlockNodes is EqualUnmodifiableListView) return _unlockNodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_unlockNodes);
}

 final  List<String> _unlockDevices;
@override@JsonKey(name: 'unlock_devices') List<String> get unlockDevices {
  if (_unlockDevices is EqualUnmodifiableListView) return _unlockDevices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_unlockDevices);
}

@override@JsonKey(name: 'pin_to_board') final  BoardPinEffect? pinToBoard;

/// Create a copy of OnViewEffects
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnViewEffectsCopyWith<_OnViewEffects> get copyWith => __$OnViewEffectsCopyWithImpl<_OnViewEffects>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OnViewEffectsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnViewEffects&&const DeepCollectionEquality().equals(other._setFlags, _setFlags)&&const DeepCollectionEquality().equals(other._unlockNodes, _unlockNodes)&&const DeepCollectionEquality().equals(other._unlockDevices, _unlockDevices)&&(identical(other.pinToBoard, pinToBoard) || other.pinToBoard == pinToBoard));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_setFlags),const DeepCollectionEquality().hash(_unlockNodes),const DeepCollectionEquality().hash(_unlockDevices),pinToBoard);

@override
String toString() {
  return 'OnViewEffects(setFlags: $setFlags, unlockNodes: $unlockNodes, unlockDevices: $unlockDevices, pinToBoard: $pinToBoard)';
}


}

/// @nodoc
abstract mixin class _$OnViewEffectsCopyWith<$Res> implements $OnViewEffectsCopyWith<$Res> {
  factory _$OnViewEffectsCopyWith(_OnViewEffects value, $Res Function(_OnViewEffects) _then) = __$OnViewEffectsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'set_flags') List<String> setFlags,@JsonKey(name: 'unlock_nodes') List<String> unlockNodes,@JsonKey(name: 'unlock_devices') List<String> unlockDevices,@JsonKey(name: 'pin_to_board') BoardPinEffect? pinToBoard
});


@override $BoardPinEffectCopyWith<$Res>? get pinToBoard;

}
/// @nodoc
class __$OnViewEffectsCopyWithImpl<$Res>
    implements _$OnViewEffectsCopyWith<$Res> {
  __$OnViewEffectsCopyWithImpl(this._self, this._then);

  final _OnViewEffects _self;
  final $Res Function(_OnViewEffects) _then;

/// Create a copy of OnViewEffects
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? setFlags = null,Object? unlockNodes = null,Object? unlockDevices = null,Object? pinToBoard = freezed,}) {
  return _then(_OnViewEffects(
setFlags: null == setFlags ? _self._setFlags : setFlags // ignore: cast_nullable_to_non_nullable
as List<String>,unlockNodes: null == unlockNodes ? _self._unlockNodes : unlockNodes // ignore: cast_nullable_to_non_nullable
as List<String>,unlockDevices: null == unlockDevices ? _self._unlockDevices : unlockDevices // ignore: cast_nullable_to_non_nullable
as List<String>,pinToBoard: freezed == pinToBoard ? _self.pinToBoard : pinToBoard // ignore: cast_nullable_to_non_nullable
as BoardPinEffect?,
  ));
}

/// Create a copy of OnViewEffects
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BoardPinEffectCopyWith<$Res>? get pinToBoard {
    if (_self.pinToBoard == null) {
    return null;
  }

  return $BoardPinEffectCopyWith<$Res>(_self.pinToBoard!, (value) {
    return _then(_self.copyWith(pinToBoard: value));
  });
}
}


/// @nodoc
mixin _$StoryNode {

@JsonKey(name: 'node_id') String get nodeId; NodeType get type; String get device; String? get app;@JsonKey(name: 'thread_id') String? get threadId; String? get sender; String? get content; int? get chapter;@JsonKey(name: 'unlock_condition') UnlockCondition get unlockCondition;@JsonKey(name: 'on_view_effects') OnViewEffects get onViewEffects;
/// Create a copy of StoryNode
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoryNodeCopyWith<StoryNode> get copyWith => _$StoryNodeCopyWithImpl<StoryNode>(this as StoryNode, _$identity);

  /// Serializes this StoryNode to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoryNode&&(identical(other.nodeId, nodeId) || other.nodeId == nodeId)&&(identical(other.type, type) || other.type == type)&&(identical(other.device, device) || other.device == device)&&(identical(other.app, app) || other.app == app)&&(identical(other.threadId, threadId) || other.threadId == threadId)&&(identical(other.sender, sender) || other.sender == sender)&&(identical(other.content, content) || other.content == content)&&(identical(other.chapter, chapter) || other.chapter == chapter)&&(identical(other.unlockCondition, unlockCondition) || other.unlockCondition == unlockCondition)&&(identical(other.onViewEffects, onViewEffects) || other.onViewEffects == onViewEffects));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,nodeId,type,device,app,threadId,sender,content,chapter,unlockCondition,onViewEffects);

@override
String toString() {
  return 'StoryNode(nodeId: $nodeId, type: $type, device: $device, app: $app, threadId: $threadId, sender: $sender, content: $content, chapter: $chapter, unlockCondition: $unlockCondition, onViewEffects: $onViewEffects)';
}


}

/// @nodoc
abstract mixin class $StoryNodeCopyWith<$Res>  {
  factory $StoryNodeCopyWith(StoryNode value, $Res Function(StoryNode) _then) = _$StoryNodeCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'node_id') String nodeId, NodeType type, String device, String? app,@JsonKey(name: 'thread_id') String? threadId, String? sender, String? content, int? chapter,@JsonKey(name: 'unlock_condition') UnlockCondition unlockCondition,@JsonKey(name: 'on_view_effects') OnViewEffects onViewEffects
});


$UnlockConditionCopyWith<$Res> get unlockCondition;$OnViewEffectsCopyWith<$Res> get onViewEffects;

}
/// @nodoc
class _$StoryNodeCopyWithImpl<$Res>
    implements $StoryNodeCopyWith<$Res> {
  _$StoryNodeCopyWithImpl(this._self, this._then);

  final StoryNode _self;
  final $Res Function(StoryNode) _then;

/// Create a copy of StoryNode
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nodeId = null,Object? type = null,Object? device = null,Object? app = freezed,Object? threadId = freezed,Object? sender = freezed,Object? content = freezed,Object? chapter = freezed,Object? unlockCondition = null,Object? onViewEffects = null,}) {
  return _then(_self.copyWith(
nodeId: null == nodeId ? _self.nodeId : nodeId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NodeType,device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
as String,app: freezed == app ? _self.app : app // ignore: cast_nullable_to_non_nullable
as String?,threadId: freezed == threadId ? _self.threadId : threadId // ignore: cast_nullable_to_non_nullable
as String?,sender: freezed == sender ? _self.sender : sender // ignore: cast_nullable_to_non_nullable
as String?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,chapter: freezed == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int?,unlockCondition: null == unlockCondition ? _self.unlockCondition : unlockCondition // ignore: cast_nullable_to_non_nullable
as UnlockCondition,onViewEffects: null == onViewEffects ? _self.onViewEffects : onViewEffects // ignore: cast_nullable_to_non_nullable
as OnViewEffects,
  ));
}
/// Create a copy of StoryNode
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UnlockConditionCopyWith<$Res> get unlockCondition {
  
  return $UnlockConditionCopyWith<$Res>(_self.unlockCondition, (value) {
    return _then(_self.copyWith(unlockCondition: value));
  });
}/// Create a copy of StoryNode
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OnViewEffectsCopyWith<$Res> get onViewEffects {
  
  return $OnViewEffectsCopyWith<$Res>(_self.onViewEffects, (value) {
    return _then(_self.copyWith(onViewEffects: value));
  });
}
}


/// Adds pattern-matching-related methods to [StoryNode].
extension StoryNodePatterns on StoryNode {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoryNode value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoryNode() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoryNode value)  $default,){
final _that = this;
switch (_that) {
case _StoryNode():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoryNode value)?  $default,){
final _that = this;
switch (_that) {
case _StoryNode() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'node_id')  String nodeId,  NodeType type,  String device,  String? app, @JsonKey(name: 'thread_id')  String? threadId,  String? sender,  String? content,  int? chapter, @JsonKey(name: 'unlock_condition')  UnlockCondition unlockCondition, @JsonKey(name: 'on_view_effects')  OnViewEffects onViewEffects)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoryNode() when $default != null:
return $default(_that.nodeId,_that.type,_that.device,_that.app,_that.threadId,_that.sender,_that.content,_that.chapter,_that.unlockCondition,_that.onViewEffects);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'node_id')  String nodeId,  NodeType type,  String device,  String? app, @JsonKey(name: 'thread_id')  String? threadId,  String? sender,  String? content,  int? chapter, @JsonKey(name: 'unlock_condition')  UnlockCondition unlockCondition, @JsonKey(name: 'on_view_effects')  OnViewEffects onViewEffects)  $default,) {final _that = this;
switch (_that) {
case _StoryNode():
return $default(_that.nodeId,_that.type,_that.device,_that.app,_that.threadId,_that.sender,_that.content,_that.chapter,_that.unlockCondition,_that.onViewEffects);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'node_id')  String nodeId,  NodeType type,  String device,  String? app, @JsonKey(name: 'thread_id')  String? threadId,  String? sender,  String? content,  int? chapter, @JsonKey(name: 'unlock_condition')  UnlockCondition unlockCondition, @JsonKey(name: 'on_view_effects')  OnViewEffects onViewEffects)?  $default,) {final _that = this;
switch (_that) {
case _StoryNode() when $default != null:
return $default(_that.nodeId,_that.type,_that.device,_that.app,_that.threadId,_that.sender,_that.content,_that.chapter,_that.unlockCondition,_that.onViewEffects);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StoryNode implements StoryNode {
  const _StoryNode({@JsonKey(name: 'node_id') required this.nodeId, required this.type, required this.device, this.app, @JsonKey(name: 'thread_id') this.threadId, this.sender, this.content, this.chapter, @JsonKey(name: 'unlock_condition') this.unlockCondition = const UnlockCondition(), @JsonKey(name: 'on_view_effects') this.onViewEffects = const OnViewEffects()});
  factory _StoryNode.fromJson(Map<String, dynamic> json) => _$StoryNodeFromJson(json);

@override@JsonKey(name: 'node_id') final  String nodeId;
@override final  NodeType type;
@override final  String device;
@override final  String? app;
@override@JsonKey(name: 'thread_id') final  String? threadId;
@override final  String? sender;
@override final  String? content;
@override final  int? chapter;
@override@JsonKey(name: 'unlock_condition') final  UnlockCondition unlockCondition;
@override@JsonKey(name: 'on_view_effects') final  OnViewEffects onViewEffects;

/// Create a copy of StoryNode
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoryNodeCopyWith<_StoryNode> get copyWith => __$StoryNodeCopyWithImpl<_StoryNode>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoryNodeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoryNode&&(identical(other.nodeId, nodeId) || other.nodeId == nodeId)&&(identical(other.type, type) || other.type == type)&&(identical(other.device, device) || other.device == device)&&(identical(other.app, app) || other.app == app)&&(identical(other.threadId, threadId) || other.threadId == threadId)&&(identical(other.sender, sender) || other.sender == sender)&&(identical(other.content, content) || other.content == content)&&(identical(other.chapter, chapter) || other.chapter == chapter)&&(identical(other.unlockCondition, unlockCondition) || other.unlockCondition == unlockCondition)&&(identical(other.onViewEffects, onViewEffects) || other.onViewEffects == onViewEffects));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,nodeId,type,device,app,threadId,sender,content,chapter,unlockCondition,onViewEffects);

@override
String toString() {
  return 'StoryNode(nodeId: $nodeId, type: $type, device: $device, app: $app, threadId: $threadId, sender: $sender, content: $content, chapter: $chapter, unlockCondition: $unlockCondition, onViewEffects: $onViewEffects)';
}


}

/// @nodoc
abstract mixin class _$StoryNodeCopyWith<$Res> implements $StoryNodeCopyWith<$Res> {
  factory _$StoryNodeCopyWith(_StoryNode value, $Res Function(_StoryNode) _then) = __$StoryNodeCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'node_id') String nodeId, NodeType type, String device, String? app,@JsonKey(name: 'thread_id') String? threadId, String? sender, String? content, int? chapter,@JsonKey(name: 'unlock_condition') UnlockCondition unlockCondition,@JsonKey(name: 'on_view_effects') OnViewEffects onViewEffects
});


@override $UnlockConditionCopyWith<$Res> get unlockCondition;@override $OnViewEffectsCopyWith<$Res> get onViewEffects;

}
/// @nodoc
class __$StoryNodeCopyWithImpl<$Res>
    implements _$StoryNodeCopyWith<$Res> {
  __$StoryNodeCopyWithImpl(this._self, this._then);

  final _StoryNode _self;
  final $Res Function(_StoryNode) _then;

/// Create a copy of StoryNode
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nodeId = null,Object? type = null,Object? device = null,Object? app = freezed,Object? threadId = freezed,Object? sender = freezed,Object? content = freezed,Object? chapter = freezed,Object? unlockCondition = null,Object? onViewEffects = null,}) {
  return _then(_StoryNode(
nodeId: null == nodeId ? _self.nodeId : nodeId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NodeType,device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
as String,app: freezed == app ? _self.app : app // ignore: cast_nullable_to_non_nullable
as String?,threadId: freezed == threadId ? _self.threadId : threadId // ignore: cast_nullable_to_non_nullable
as String?,sender: freezed == sender ? _self.sender : sender // ignore: cast_nullable_to_non_nullable
as String?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,chapter: freezed == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int?,unlockCondition: null == unlockCondition ? _self.unlockCondition : unlockCondition // ignore: cast_nullable_to_non_nullable
as UnlockCondition,onViewEffects: null == onViewEffects ? _self.onViewEffects : onViewEffects // ignore: cast_nullable_to_non_nullable
as OnViewEffects,
  ));
}

/// Create a copy of StoryNode
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UnlockConditionCopyWith<$Res> get unlockCondition {
  
  return $UnlockConditionCopyWith<$Res>(_self.unlockCondition, (value) {
    return _then(_self.copyWith(unlockCondition: value));
  });
}/// Create a copy of StoryNode
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OnViewEffectsCopyWith<$Res> get onViewEffects {
  
  return $OnViewEffectsCopyWith<$Res>(_self.onViewEffects, (value) {
    return _then(_self.copyWith(onViewEffects: value));
  });
}
}

// dart format on
