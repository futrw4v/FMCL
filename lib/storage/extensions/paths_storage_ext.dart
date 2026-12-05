import 'package:fmcl/models/storage/configs/minecraft_folders_config.dart';
import 'package:fmcl/models/storage/entities/dot_minecraft_folder.dart';
import 'package:fmcl/storage/json_storage.dart';

extension PathsStorageX on JsonStorage<MinecraftFoldersConfig> {
  Future<void> selectPath(String path) {
    return update(data.copyWith(selectedFolderPath: path));
  }

  Future<void> addPath(DotMinecraftFolder newDotMinecraftFolder) {
    // 防止重复
    final exists = data.paths.any(
      (f) => f.absolutePath == newDotMinecraftFolder.absolutePath,
    );

    if (exists) {
      return selectPath(newDotMinecraftFolder.absolutePath);
    }

    final updatedList = [...data.paths, newDotMinecraftFolder];
    final newSelectedPath = data.selectedFolderPath.isEmpty
        ? newDotMinecraftFolder.absolutePath
        : data.selectedFolderPath;

    return update(
      data.copyWith(paths: updatedList, selectedFolderPath: newSelectedPath),
    );
  }

  Future<void> removePath(String path) {
    final updatedList = data.paths
        .where((a) => a.absolutePath != path)
        .toList();
    final newSelectedPath = data.selectedFolderPath == path
        ? ''
        : data.selectedFolderPath;

    return update(
      data.copyWith(paths: updatedList, selectedFolderPath: newSelectedPath),
    );
  }
}
