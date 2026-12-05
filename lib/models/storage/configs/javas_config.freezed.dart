// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'javas_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$JavasConfig {

 int get version; String get selectedJavaPath; List<JavaRuntime> get javas;
/// Create a copy of JavasConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JavasConfigCopyWith<JavasConfig> get copyWith => _$JavasConfigCopyWithImpl<JavasConfig>(this as JavasConfig, _$identity);

  /// Serializes this JavasConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JavasConfig&&(identical(other.version, version) || other.version == version)&&(identical(other.selectedJavaPath, selectedJavaPath) || other.selectedJavaPath == selectedJavaPath)&&const DeepCollectionEquality().equals(other.javas, javas));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,version,selectedJavaPath,const DeepCollectionEquality().hash(javas));

@override
String toString() {
  return 'JavasConfig(version: $version, selectedJavaPath: $selectedJavaPath, javas: $javas)';
}


}

/// @nodoc
abstract mixin class $JavasConfigCopyWith<$Res>  {
  factory $JavasConfigCopyWith(JavasConfig value, $Res Function(JavasConfig) _then) = _$JavasConfigCopyWithImpl;
@useResult
$Res call({
 int version, String selectedJavaPath, List<JavaRuntime> javas
});




}
/// @nodoc
class _$JavasConfigCopyWithImpl<$Res>
    implements $JavasConfigCopyWith<$Res> {
  _$JavasConfigCopyWithImpl(this._self, this._then);

  final JavasConfig _self;
  final $Res Function(JavasConfig) _then;

/// Create a copy of JavasConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? version = null,Object? selectedJavaPath = null,Object? javas = null,}) {
  return _then(_self.copyWith(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,selectedJavaPath: null == selectedJavaPath ? _self.selectedJavaPath : selectedJavaPath // ignore: cast_nullable_to_non_nullable
as String,javas: null == javas ? _self.javas : javas // ignore: cast_nullable_to_non_nullable
as List<JavaRuntime>,
  ));
}

}


/// Adds pattern-matching-related methods to [JavasConfig].
extension JavasConfigPatterns on JavasConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JavasConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JavasConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JavasConfig value)  $default,){
final _that = this;
switch (_that) {
case _JavasConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JavasConfig value)?  $default,){
final _that = this;
switch (_that) {
case _JavasConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int version,  String selectedJavaPath,  List<JavaRuntime> javas)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JavasConfig() when $default != null:
return $default(_that.version,_that.selectedJavaPath,_that.javas);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int version,  String selectedJavaPath,  List<JavaRuntime> javas)  $default,) {final _that = this;
switch (_that) {
case _JavasConfig():
return $default(_that.version,_that.selectedJavaPath,_that.javas);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int version,  String selectedJavaPath,  List<JavaRuntime> javas)?  $default,) {final _that = this;
switch (_that) {
case _JavasConfig() when $default != null:
return $default(_that.version,_that.selectedJavaPath,_that.javas);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JavasConfig extends JavasConfig {
  const _JavasConfig({this.version = 1, this.selectedJavaPath = '', final  List<JavaRuntime> javas = const []}): _javas = javas,super._();
  factory _JavasConfig.fromJson(Map<String, dynamic> json) => _$JavasConfigFromJson(json);

@override@JsonKey() final  int version;
@override@JsonKey() final  String selectedJavaPath;
 final  List<JavaRuntime> _javas;
@override@JsonKey() List<JavaRuntime> get javas {
  if (_javas is EqualUnmodifiableListView) return _javas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_javas);
}


/// Create a copy of JavasConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JavasConfigCopyWith<_JavasConfig> get copyWith => __$JavasConfigCopyWithImpl<_JavasConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JavasConfigToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JavasConfig&&(identical(other.version, version) || other.version == version)&&(identical(other.selectedJavaPath, selectedJavaPath) || other.selectedJavaPath == selectedJavaPath)&&const DeepCollectionEquality().equals(other._javas, _javas));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,version,selectedJavaPath,const DeepCollectionEquality().hash(_javas));

@override
String toString() {
  return 'JavasConfig(version: $version, selectedJavaPath: $selectedJavaPath, javas: $javas)';
}


}

/// @nodoc
abstract mixin class _$JavasConfigCopyWith<$Res> implements $JavasConfigCopyWith<$Res> {
  factory _$JavasConfigCopyWith(_JavasConfig value, $Res Function(_JavasConfig) _then) = __$JavasConfigCopyWithImpl;
@override @useResult
$Res call({
 int version, String selectedJavaPath, List<JavaRuntime> javas
});




}
/// @nodoc
class __$JavasConfigCopyWithImpl<$Res>
    implements _$JavasConfigCopyWith<$Res> {
  __$JavasConfigCopyWithImpl(this._self, this._then);

  final _JavasConfig _self;
  final $Res Function(_JavasConfig) _then;

/// Create a copy of JavasConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? version = null,Object? selectedJavaPath = null,Object? javas = null,}) {
  return _then(_JavasConfig(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,selectedJavaPath: null == selectedJavaPath ? _self.selectedJavaPath : selectedJavaPath // ignore: cast_nullable_to_non_nullable
as String,javas: null == javas ? _self._javas : javas // ignore: cast_nullable_to_non_nullable
as List<JavaRuntime>,
  ));
}


}

// dart format on
