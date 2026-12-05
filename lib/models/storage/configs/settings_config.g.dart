// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SettingsConfig _$SettingsConfigFromJson(Map<String, dynamic> json) =>
    _SettingsConfig(
      themeColor: (json['themeColor'] as num?)?.toInt() ?? 4280391411,
      themeMode:
          $enumDecodeNullable(_$ThemeModeEnumMap, json['themeMode']) ??
          ThemeMode.system,
    );

Map<String, dynamic> _$SettingsConfigToJson(_SettingsConfig instance) =>
    <String, dynamic>{
      'themeColor': instance.themeColor,
      'themeMode': _$ThemeModeEnumMap[instance.themeMode]!,
    };

const _$ThemeModeEnumMap = {
  ThemeMode.system: 'system',
  ThemeMode.light: 'light',
  ThemeMode.dark: 'dark',
};
