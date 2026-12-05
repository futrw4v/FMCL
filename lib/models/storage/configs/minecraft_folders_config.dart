import 'package:fmcl/models/storage/entities/dot_minecraft_folder.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'minecraft_folders_config.freezed.dart';
part 'minecraft_folders_config.g.dart';

/// 与 configs/paths.json 对应
@freezed
abstract class MinecraftFoldersConfig with _$MinecraftFoldersConfig {
  const MinecraftFoldersConfig._();

  const factory MinecraftFoldersConfig({
    /// 配置的版本
    @Default(1) int version,

    /// 选择的 .minecraft 文件夹的路径
    @Default('') String selectedFolderPath,

    /// 所有 .minecraft 文件夹
    @Default([]) List<DotMinecraftFolder> paths,
  }) = _MinecraftFoldersConfig;

  /// 通过路径获取 .minecraft 文件夹
  DotMinecraftFolder? getFolderByPath(String targetPath) {
    if (targetPath.isEmpty) return null;
    try {
      return paths.firstWhere((folder) => folder.absolutePath == targetPath);
    } catch (_) {
      return null;
    }
  }

  /// 获取所选的 .minecraft 文件夹
  DotMinecraftFolder? get selectedFolder => getFolderByPath(selectedFolderPath);

  factory MinecraftFoldersConfig.fromJson(Map<String, dynamic> json) =>
      _$MinecraftFoldersConfigFromJson(json);
}
