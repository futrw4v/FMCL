// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SettingsConfig {

// Colors.blue = 4280391411
 int get themeColor; ThemeMode get themeMode;
/// Create a copy of SettingsConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsConfigCopyWith<SettingsConfig> get copyWith => _$SettingsConfigCopyWithImpl<SettingsConfig>(this as SettingsConfig, _$identity);

  /// Serializes this SettingsConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsConfig&&(identical(other.themeColor, themeColor) || other.themeColor == themeColor)&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,themeColor,themeMode);

@override
String toString() {
  return 'SettingsConfig(themeColor: $themeColor, themeMode: $themeMode)';
}


}

/// @nodoc
abstract mixin class $SettingsConfigCopyWith<$Res>  {
  factory $SettingsConfigCopyWith(SettingsConfig value, $Res Function(SettingsConfig) _then) = _$SettingsConfigCopyWithImpl;
@useResult
$Res call({
 int themeColor, ThemeMode themeMode
});




}
/// @nodoc
class _$SettingsConfigCopyWithImpl<$Res>
    implements $SettingsConfigCopyWith<$Res> {
  _$SettingsConfigCopyWithImpl(this._self, this._then);

  final SettingsConfig _self;
  final $Res Function(SettingsConfig) _then;

/// Create a copy of SettingsConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? themeColor = null,Object? themeMode = null,}) {
  return _then(_self.copyWith(
themeColor: null == themeColor ? _self.themeColor : themeColor // ignore: cast_nullable_to_non_nullable
as int,themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as ThemeMode,
  ));
}

}


/// Adds pattern-matching-related methods to [SettingsConfig].
extension SettingsConfigPatterns on SettingsConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SettingsConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SettingsConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SettingsConfig value)  $default,){
final _that = this;
switch (_that) {
case _SettingsConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SettingsConfig value)?  $default,){
final _that = this;
switch (_that) {
case _SettingsConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int themeColor,  ThemeMode themeMode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SettingsConfig() when $default != null:
return $default(_that.themeColor,_that.themeMode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int themeColor,  ThemeMode themeMode)  $default,) {final _that = this;
switch (_that) {
case _SettingsConfig():
return $default(_that.themeColor,_that.themeMode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int themeColor,  ThemeMode themeMode)?  $default,) {final _that = this;
switch (_that) {
case _SettingsConfig() when $default != null:
return $default(_that.themeColor,_that.themeMode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SettingsConfig implements SettingsConfig {
  const _SettingsConfig({this.themeColor = 4280391411, this.themeMode = ThemeMode.system});
  factory _SettingsConfig.fromJson(Map<String, dynamic> json) => _$SettingsConfigFromJson(json);

// Colors.blue = 4280391411
@override@JsonKey() final  int themeColor;
@override@JsonKey() final  ThemeMode themeMode;

/// Create a copy of SettingsConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SettingsConfigCopyWith<_SettingsConfig> get copyWith => __$SettingsConfigCopyWithImpl<_SettingsConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SettingsConfigToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SettingsConfig&&(identical(other.themeColor, themeColor) || other.themeColor == themeColor)&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,themeColor,themeMode);

@override
String toString() {
  return 'SettingsConfig(themeColor: $themeColor, themeMode: $themeMode)';
}


}

/// @nodoc
abstract mixin class _$SettingsConfigCopyWith<$Res> implements $SettingsConfigCopyWith<$Res> {
  factory _$SettingsConfigCopyWith(_SettingsConfig value, $Res Function(_SettingsConfig) _then) = __$SettingsConfigCopyWithImpl;
@override @useResult
$Res call({
 int themeColor, ThemeMode themeMode
});




}
/// @nodoc
class __$SettingsConfigCopyWithImpl<$Res>
    implements _$SettingsConfigCopyWith<$Res> {
  __$SettingsConfigCopyWithImpl(this._self, this._then);

  final _SettingsConfig _self;
  final $Res Function(_SettingsConfig) _then;

/// Create a copy of SettingsConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? themeColor = null,Object? themeMode = null,}) {
  return _then(_SettingsConfig(
themeColor: null == themeColor ? _self.themeColor : themeColor // ignore: cast_nullable_to_non_nullable
as int,themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as ThemeMode,
  ));
}


}

// dart format on
