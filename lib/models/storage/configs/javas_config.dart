import 'package:fmcl/models/java/java_runtime.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'javas_config.freezed.dart';
part 'javas_config.g.dart';

@freezed
abstract class JavasConfig with _$JavasConfig {
  const JavasConfig._();

  const factory JavasConfig({
    @Default(1) int version,

    @Default('') String selectedJavaPath,

    @Default([]) List<JavaRuntime> javas,
  }) = _JavasConfig;

  /// JSON 反序列化支持
  factory JavasConfig.fromJson(Map<String, dynamic> json) =>
      _$JavasConfigFromJson(json);
}
