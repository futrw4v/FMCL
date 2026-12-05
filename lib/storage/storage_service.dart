import 'dart:async';

import 'package:fmcl/models/storage/configs/accounts_config.dart';
import 'package:fmcl/models/storage/configs/javas_config.dart';
import 'package:fmcl/models/storage/configs/minecraft_folders_config.dart';
import 'package:fmcl/models/storage/configs/settings_config.dart';
import 'package:fmcl/models/storage/entities/dot_minecraft_folder.dart';
import 'package:fmcl/storage/json_storage.dart';
import 'package:fmcl/storage/managers/file_manager.dart';

/// 全局存储服务
///
/// 负责应用所有数据的持久化存取与内存状态管理
class StorageService {
  /// 内存中缓存的设置模型单例与对外接口
  static final accountsJson = JsonStorage<AccountsConfig>(
    jsonPath: 'configs/accounts.json',
    toJson: (data) => data.toJson(),
    fromJson: AccountsConfig.fromJson,
    createDefault: () => const AccountsConfig(),
  );

  static final settingsJson = JsonStorage<SettingsConfig>(
    jsonPath: 'configs/settings.json',
    toJson: (data) => data.toJson(),
    fromJson: SettingsConfig.fromJson,
    createDefault: () => const SettingsConfig(),
  );

  static final minecraftFoldersJson = JsonStorage<MinecraftFoldersConfig>(
    jsonPath: 'configs/minecraft_folders.json',
    toJson: (data) => data.toJson(),
    fromJson: MinecraftFoldersConfig.fromJson,
    createDefault: () {
      final defaultFolder = DotMinecraftFolder(
        name: '当前目录',
        absolutePath: FileManager.defaultDotMinecraftPath,
      );

      final officialFolder = DotMinecraftFolder(
        name: '官方启动器目录',
        absolutePath: FileManager.officialDotMinecraftPath,
      );

      defaultFolder.ensureStructureExists();
      officialFolder.ensureStructureExists();

      return MinecraftFoldersConfig(
        selectedFolderPath: FileManager.defaultDotMinecraftPath,
        paths: [defaultFolder, if (!FileManager.portableMode) officialFolder],
      );
    },
  );

  static final javasJson = JsonStorage<JavasConfig>(
    jsonPath: 'configs/javas.json',
    fromJson: JavasConfig.fromJson,
    toJson: (data) => data.toJson(),
    createDefault: () => const JavasConfig(),
  );

  static JavasConfig get javasConfig => javasJson.data;
  static SettingsConfig get settingsConfig => settingsJson.data;
  static AccountsConfig get accountsConfig => accountsJson.data;
  static MinecraftFoldersConfig get pathsConfig => minecraftFoldersJson.data;

  /// 初始化存储服务
  static Future<void> init() async {
    await FileManager.init();

    // 加载所有子配置文件
    await Future.wait([
      settingsJson.load(),
      accountsJson.load(),
      minecraftFoldersJson.load(),
    ]);
  }
}
