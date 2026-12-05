import 'package:fmcl/models/enums/minecraft_version_type.dart';
import 'package:fmcl/models/enums/mod_loader_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:path/path.dart' as p;

part 'minecraft_game.freezed.dart';
part 'minecraft_game.g.dart';

@freezed
abstract class MinecraftGame with _$MinecraftGame {
  const MinecraftGame._();

  const factory MinecraftGame({
    /// UI显示的名称
    required String label,

    /// 版本JSON内的原生ID
    required String id,

    // 所在的文件夹的名字
    required parentFolderPath,

    /// 真实的文件夹名字
    required String folderName,

    required MinecraftVersionType type,

    required ModLoaderType modLoaderType,

    // 资源索引 ID
    required String assetsIndexId,

    // 留空为全局默认
    @Default('') String javaExecutablePath,

    @Default('net.minecraft.client.main.Main') String mainClass,
  }) = _MinecraftGame;

  String get absolutePath => p.join(parentFolderPath, folderName);

  factory MinecraftGame.fromJson(Map<String, dynamic> json) =>
      _$MinecraftGameFromJson(json);
}
