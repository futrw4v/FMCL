import 'package:material_ui/material_ui.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_config.freezed.dart';
part 'settings_config.g.dart';

/// 与 configs/settings.json 对应
@freezed
abstract class SettingsConfig with _$SettingsConfig {
  /// 构造函数，定义设置与其默认值
  const factory SettingsConfig({
    // Colors.blue = 4280391411
    @Default(4280391411) int themeColor,

    @Default(ThemeMode.system) ThemeMode themeMode,
  }) = _SettingsConfig;

  // 反序列化JSON支持
  factory SettingsConfig.fromJson(Map<String, dynamic> json) =>
      _$SettingsConfigFromJson(json);
}
