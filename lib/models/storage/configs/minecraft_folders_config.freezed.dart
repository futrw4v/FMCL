// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'minecraft_folders_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MinecraftFoldersConfig {

/// 配置的版本
 int get version;/// 选择的 .minecraft 文件夹的路径
 String get selectedFolderPath;/// 所有 .minecraft 文件夹
 List<DotMinecraftFolder> get paths;
/// Create a copy of MinecraftFoldersConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MinecraftFoldersConfigCopyWith<MinecraftFoldersConfig> get copyWith => _$MinecraftFoldersConfigCopyWithImpl<MinecraftFoldersConfig>(this as MinecraftFoldersConfig, _$identity);

  /// Serializes this MinecraftFoldersConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MinecraftFoldersConfig&&(identical(other.version, version) || other.version == version)&&(identical(other.selectedFolderPath, selectedFolderPath) || other.selectedFolderPath == selectedFolderPath)&&const DeepCollectionEquality().equals(other.paths, paths));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,version,selectedFolderPath,const DeepCollectionEquality().hash(paths));

@override
String toString() {
  return 'MinecraftFoldersConfig(version: $version, selectedFolderPath: $selectedFolderPath, paths: $paths)';
}


}

/// @nodoc
abstract mixin class $MinecraftFoldersConfigCopyWith<$Res>  {
  factory $MinecraftFoldersConfigCopyWith(MinecraftFoldersConfig value, $Res Function(MinecraftFoldersConfig) _then) = _$MinecraftFoldersConfigCopyWithImpl;
@useResult
$Res call({
 int version, String selectedFolderPath, List<DotMinecraftFolder> paths
});




}
/// @nodoc
class _$MinecraftFoldersConfigCopyWithImpl<$Res>
    implements $MinecraftFoldersConfigCopyWith<$Res> {
  _$MinecraftFoldersConfigCopyWithImpl(this._self, this._then);

  final MinecraftFoldersConfig _self;
  final $Res Function(MinecraftFoldersConfig) _then;

/// Create a copy of MinecraftFoldersConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? version = null,Object? selectedFolderPath = null,Object? paths = null,}) {
  return _then(_self.copyWith(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,selectedFolderPath: null == selectedFolderPath ? _self.selectedFolderPath : selectedFolderPath // ignore: cast_nullable_to_non_nullable
as String,paths: null == paths ? _self.paths : paths // ignore: cast_nullable_to_non_nullable
as List<DotMinecraftFolder>,
  ));
}

}


/// Adds pattern-matching-related methods to [MinecraftFoldersConfig].
extension MinecraftFoldersConfigPatterns on MinecraftFoldersConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MinecraftFoldersConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MinecraftFoldersConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MinecraftFoldersConfig value)  $default,){
final _that = this;
switch (_that) {
case _MinecraftFoldersConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MinecraftFoldersConfig value)?  $default,){
final _that = this;
switch (_that) {
case _MinecraftFoldersConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int version,  String selectedFolderPath,  List<DotMinecraftFolder> paths)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MinecraftFoldersConfig() when $default != null:
return $default(_that.version,_that.selectedFolderPath,_that.paths);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int version,  String selectedFolderPath,  List<DotMinecraftFolder> paths)  $default,) {final _that = this;
switch (_that) {
case _MinecraftFoldersConfig():
return $default(_that.version,_that.selectedFolderPath,_that.paths);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int version,  String selectedFolderPath,  List<DotMinecraftFolder> paths)?  $default,) {final _that = this;
switch (_that) {
case _MinecraftFoldersConfig() when $default != null:
return $default(_that.version,_that.selectedFolderPath,_that.paths);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MinecraftFoldersConfig extends MinecraftFoldersConfig {
  const _MinecraftFoldersConfig({this.version = 1, this.selectedFolderPath = '', final  List<DotMinecraftFolder> paths = const []}): _paths = paths,super._();
  factory _MinecraftFoldersConfig.fromJson(Map<String, dynamic> json) => _$MinecraftFoldersConfigFromJson(json);

/// 配置的版本
@override@JsonKey() final  int version;
/// 选择的 .minecraft 文件夹的路径
@override@JsonKey() final  String selectedFolderPath;
/// 所有 .minecraft 文件夹
 final  List<DotMinecraftFolder> _paths;
/// 所有 .minecraft 文件夹
@override@JsonKey() List<DotMinecraftFolder> get paths {
  if (_paths is EqualUnmodifiableListView) return _paths;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_paths);
}


/// Create a copy of MinecraftFoldersConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MinecraftFoldersConfigCopyWith<_MinecraftFoldersConfig> get copyWith => __$MinecraftFoldersConfigCopyWithImpl<_MinecraftFoldersConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MinecraftFoldersConfigToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MinecraftFoldersConfig&&(identical(other.version, version) || other.version == version)&&(identical(other.selectedFolderPath, selectedFolderPath) || other.selectedFolderPath == selectedFolderPath)&&const DeepCollectionEquality().equals(other._paths, _paths));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,version,selectedFolderPath,const DeepCollectionEquality().hash(_paths));

@override
String toString() {
  return 'MinecraftFoldersConfig(version: $version, selectedFolderPath: $selectedFolderPath, paths: $paths)';
}


}

/// @nodoc
abstract mixin class _$MinecraftFoldersConfigCopyWith<$Res> implements $MinecraftFoldersConfigCopyWith<$Res> {
  factory _$MinecraftFoldersConfigCopyWith(_MinecraftFoldersConfig value, $Res Function(_MinecraftFoldersConfig) _then) = __$MinecraftFoldersConfigCopyWithImpl;
@override @useResult
$Res call({
 int version, String selectedFolderPath, List<DotMinecraftFolder> paths
});




}
/// @nodoc
class __$MinecraftFoldersConfigCopyWithImpl<$Res>
    implements _$MinecraftFoldersConfigCopyWith<$Res> {
  __$MinecraftFoldersConfigCopyWithImpl(this._self, this._then);

  final _MinecraftFoldersConfig _self;
  final $Res Function(_MinecraftFoldersConfig) _then;

/// Create a copy of MinecraftFoldersConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? version = null,Object? selectedFolderPath = null,Object? paths = null,}) {
  return _then(_MinecraftFoldersConfig(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,selectedFolderPath: null == selectedFolderPath ? _self.selectedFolderPath : selectedFolderPath // ignore: cast_nullable_to_non_nullable
as String,paths: null == paths ? _self._paths : paths // ignore: cast_nullable_to_non_nullable
as List<DotMinecraftFolder>,
  ));
}


}

// dart format on
