// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'minecraft_folders_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MinecraftFoldersConfig _$MinecraftFoldersConfigFromJson(
  Map<String, dynamic> json,
) => _MinecraftFoldersConfig(
  version: (json['version'] as num?)?.toInt() ?? 1,
  selectedFolderPath: json['selectedFolderPath'] as String? ?? '',
  paths:
      (json['paths'] as List<dynamic>?)
          ?.map((e) => DotMinecraftFolder.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$MinecraftFoldersConfigToJson(
  _MinecraftFoldersConfig instance,
) => <String, dynamic>{
  'version': instance.version,
  'selectedFolderPath': instance.selectedFolderPath,
  'paths': instance.paths,
};
