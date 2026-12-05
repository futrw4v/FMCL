// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'javas_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_JavasConfig _$JavasConfigFromJson(Map<String, dynamic> json) => _JavasConfig(
  version: (json['version'] as num?)?.toInt() ?? 1,
  selectedJavaPath: json['selectedJavaPath'] as String? ?? '',
  javas:
      (json['javas'] as List<dynamic>?)
          ?.map((e) => JavaRuntime.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$JavasConfigToJson(_JavasConfig instance) =>
    <String, dynamic>{
      'version': instance.version,
      'selectedJavaPath': instance.selectedJavaPath,
      'javas': instance.javas,
    };
