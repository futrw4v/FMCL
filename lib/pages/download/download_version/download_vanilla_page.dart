import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:fmcl/constants.dart';
import 'package:fmcl/models/enums/minecraft_version_type.dart';
import 'package:fmcl/models/enums/mod_loader_type.dart';
import 'package:fmcl/models/game/minecraft_game.dart';
import 'package:fmcl/storage/storage_service.dart' show StorageService;
import 'package:fmcl/utils/download.dart';
import 'package:fmcl/utils/extract_natives.dart';
import 'package:fmcl/utils/log_util.dart';
import 'package:fmcl/widgets/app_card.dart';
import 'package:path/path.dart' as p;

class DownloadVanillaPage extends StatefulWidget {
  const DownloadVanillaPage({
    super.key,
    required this.version,
    required this.url,
    required this.name,
  });

  final String version;
  final String url;
  final String name;

  @override
  DownloadVanillaPageState createState() => DownloadVanillaPageState();
}

class DownloadVanillaPageState extends State<DownloadVanillaPage> {
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  double _progress = 0.0;
  bool _downloadJson = false;
  bool _parseGameJson = false;
  bool _parseAssetJson = false;
  bool _downloadAssetJson = false;
  bool _downloadClient = false;
  bool _downloadLibrary = false;
  bool _downloadAsset = false;
  bool _extractedLwjglNativesPath = false;
  bool _extractedLwjglNatives = false;
  bool _writeConfig = false;
  String? assetIndexURL;
  String? clientURL;
  String? assetIndexId;
  List<String> librariesPath = [];
  List<String> librariesURL = [];
  final List<String> _assetHash = [];
  List<String> lwjglNativeNames = [];
  List<String> lwjglNativePaths = [];

  @override
  void initState() {
    super.initState();
    _initNotifications();
    _startDownload();
  }

  // BMCLAPI 镜像
  String replaceWithMirror(String url) {
    return url
        .replaceAll('piston-meta.mojang.com', 'bmclapi2.bangbang93.com')
        .replaceAll('piston-data.mojang.com', 'bmclapi2.bangbang93.com')
        .replaceAll('launcher.mojang.com', 'bmclapi2.bangbang93.com')
        .replaceAll('launchermeta.mojang.com', 'bmclapi2.bangbang93.com')
        .replaceAll('libraries.minecraft.net', 'bmclapi2.bangbang93.com/maven')
        .replaceAll(
          'resources.download.minecraft.net',
          'bmclapi2.bangbang93.com/assets',
        );
  }

  // 初始化通知
  Future<void> _initNotifications() async {
    if (Platform.isMacOS || Platform.isLinux || Platform.isWindows) {
      const DarwinInitializationSettings initializationSettingsDarwin =
          DarwinInitializationSettings();

      const LinuxInitializationSettings initializationSettingsLinux =
          LinuxInitializationSettings(defaultActionName: 'Open');

      const WindowsInitializationSettings initializationSettingsWindows =
          WindowsInitializationSettings(
            appName: kAppName,
            appUserModelId: 'futrw4v.$kAppId',
            guid: '11451419-0721-0721-0721-114514191981',
          );

      const InitializationSettings initializationSettings =
          InitializationSettings(
            macOS: initializationSettingsDarwin,
            linux: initializationSettingsLinux,
            windows: initializationSettingsWindows,
          );

      await flutterLocalNotificationsPlugin.initialize(
        settings: initializationSettings,
      );
    }
  }

  // 弹出通知
  Future<void> _showNotification(String title, String body) async {
    if (Platform.isMacOS || Platform.isLinux || Platform.isWindows) {
      const DarwinNotificationDetails darwinDetails =
          DarwinNotificationDetails();
      const LinuxNotificationDetails linuxDetails = LinuxNotificationDetails();
      const NotificationDetails platformChannelSpecifics = NotificationDetails(
        macOS: darwinDetails,
        linux: linuxDetails,
      );
      await flutterLocalNotificationsPlugin.show(
        id: 0,
        title: title,
        body: body,
        notificationDetails: platformChannelSpecifics,
      );
    }
  }

  // 游戏Json解析
  Future<void> parseGameJson(String jsonFilePath) async {
    try {
      final file = File(jsonFilePath);
      if (!file.existsSync()) {
        throw Exception('JSON文件不存在: $jsonFilePath');
      }
      final jsonString = await file.readAsString();
      final jsonData = jsonDecode(jsonString);

      // 提取assetIndex URL和ID
      if (jsonData['assetIndex'] != null) {
        if (jsonData['assetIndex']['url'] != null) {
          assetIndexURL = replaceWithMirror(jsonData['assetIndex']['url']);
        }
        if (jsonData['assetIndex']['id'] != null) {
          assetIndexId = jsonData['assetIndex']['id'];
        }
      }

      // 提取client URL
      if (jsonData['downloads'] != null &&
          jsonData['downloads']['client'] != null &&
          jsonData['downloads']['client']['url'] != null) {
        clientURL = replaceWithMirror(jsonData['downloads']['client']['url']);
      }

      librariesPath.clear();
      librariesURL.clear();

      final currentOs = Platform.isWindows
          ? 'windows'
          : (Platform.isMacOS ? 'osx' : 'linux');

      // 提取libraries的path和URL
      if (jsonData['libraries'] != null && jsonData['libraries'] is List) {
        for (var lib in jsonData['libraries']) {
          if (lib is! Map) continue;
          final allowed = _isLibraryAllowedOnCurrentOs(lib['rules']);
          final downloads = lib['downloads'];
          if (downloads is! Map) continue;

          // 普通 artifact 库
          if (allowed) {
            final artifact = downloads['artifact'];
            if (artifact is Map) {
              final path = artifact['path'];
              final url = artifact['url'];
              if (path is String &&
                  path.isNotEmpty &&
                  url is String &&
                  url.isNotEmpty) {
                librariesPath.add(path);
                librariesURL.add(replaceWithMirror(url));
              }
            }
          }

          // 当前平台的 natives classifier 库
          final natives = lib['natives'];
          final classifiers = downloads['classifiers'];
          if (allowed && natives is Map && classifiers is Map) {
            final rawClassifier = natives[currentOs];
            if (rawClassifier is String && rawClassifier.isNotEmpty) {
              final classifierKey = rawClassifier.replaceAll('\${arch}', '64');
              final nativeArtifact = classifiers[classifierKey];
              if (nativeArtifact is Map) {
                final nativePath = nativeArtifact['path'];
                final nativeUrl = nativeArtifact['url'];
                if (nativePath is String &&
                    nativePath.isNotEmpty &&
                    nativeUrl is String &&
                    nativeUrl.isNotEmpty) {
                  librariesPath.add(nativePath);
                  librariesURL.add(replaceWithMirror(nativeUrl));
                }
              }
            }
          }
        }

        await LogUtil.log(
          '找到 ${librariesPath.length} 个库文件路径,找到 ${librariesURL.length} 个库文件URL',
          level: 'INFO',
        );
      }

      if (!mounted) return;
      setState(() {
        _parseGameJson = true;
      });
    } catch (e) {
      await _showNotification('解析JSON失败', e.toString());
      await LogUtil.log('解析JSON失败: $e', level: 'ERROR');
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('解析JSON失败: $e')));
      setState(() {
        _parseGameJson = false;
      });
    }
  }

  // 解析Assset JSON
  Future<void> parseAssetIndex(String assetIndexPath) async {
    try {
      final file = File(assetIndexPath);

      if (!file.existsSync()) {
        throw Exception('资产索引文件不存在: $assetIndexPath');
      }

      final jsonString = await file.readAsString();
      final jsonData = jsonDecode(jsonString);

      _assetHash.clear();

      if (jsonData['objects'] == null) {
        throw Exception('资产索引JSON中缺少objects字段');
      }

      final objects = jsonData['objects'] as Map<String, dynamic>;

      objects.forEach((assetPath, info) {
        if (info['hash'] != null) {
          _assetHash.add(info['hash']);
        }
      });

      await LogUtil.log('已解析 ${_assetHash.length} 个资产哈希值', level: 'INFO');
      setState(() {
        _parseAssetJson = true;
      });
    } catch (e) {
      await _showNotification('解析资产索引失败', e.toString());

      await LogUtil.log('解析资产索引失败: $e', level: 'ERROR');

      setState(() {
        _parseAssetJson = false;
      });
    }
  }

  // 下载库
  Future<void> _downloadLibraries(String gamePath) async {
    if (librariesURL.isEmpty || librariesPath.isEmpty) {
      await _showNotification('库文件列表为空', '无法下载库文件');
      await LogUtil.log('库文件列表为空,无法下载库文件', level: 'ERROR');
      return;
    }

    List<Map<String, String>> downloadTasks = [];

    for (int i = 0; i < librariesURL.length; i++) {
      final url = librariesURL[i];
      final relativePath = librariesPath[i];
      final fullPath = p.join(gamePath, 'libraries', relativePath);
      final file = File(fullPath);

      if (!(await file.exists())) {
        downloadTasks.add({'url': url, 'path': fullPath});
      }
    }

    if (downloadTasks.isEmpty) {
      await LogUtil.log('所有库文件已存在,无需下载', level: 'INFO');
      setState(() {
        _downloadLibrary = true;
      });
      return;
    }

    final result = await DownloadUtils.batchDownload(
      tasks: downloadTasks,
      onProgress: (progress) {
        setState(() {
          _progress = progress;
        });
      },
      fileType: '库文件',
    );

    if (!result.success) {
      await LogUtil.log(
        '库文件下载完成,失败 ${result.failedList.length} 个',
        level: 'WARNING',
      );
    }

    setState(() {
      _downloadLibrary = true;
      _progress = 0;
    });
  }

  // 下载资源
  Future<void> _downloadAssets(String gamePath) async {
    final assetsDir = p.join(gamePath, 'assets');

    List<Map<String, String>> downloadTasks = [];

    for (int i = 0; i < _assetHash.length; i++) {
      final hash = _assetHash[i];
      final hashPrefix = hash.substring(0, 2);

      final assetDir = p.join(assetsDir, 'objects', hashPrefix);
      final assetPath = p.join(assetDir, hash);

      final directory = Directory(assetDir);

      if (!directory.existsSync()) {
        directory.createSync(recursive: true);
      }

      final file = File(assetPath);
      if (!file.existsSync()) {
        final url = 'https://bmclapi2.bangbang93.com/assets/$hashPrefix/$hash';
        downloadTasks.add({'url': url, 'path': assetPath});
      }
    }

    if (downloadTasks.isEmpty) {
      await LogUtil.log('所有资源文件已存在,无需下载', level: 'INFO');
      setState(() {
        _downloadAsset = true;
      });
      return;
    }

    final result = await DownloadUtils.batchDownload(
      tasks: downloadTasks,
      onProgress: (progress) {
        setState(() {
          _progress = progress;
        });
      },
      fileType: '资源文件',
    );

    if (!result.success) {
      await LogUtil.log(
        '资源文件下载完成,失败 ${result.failedList.length} 个',
        level: 'WARNING',
      );
    }

    setState(() {
      _downloadAsset = true;
    });
  }

  bool _isLibraryAllowedOnCurrentOs(dynamic rules) {
    if (rules is! List || rules.isEmpty) return true;

    final currentOs = Platform.isWindows
        ? 'windows'
        : (Platform.isMacOS ? 'osx' : 'linux');

    bool allowed = false;
    for (final rule in rules) {
      if (rule is! Map) continue;
      final action = rule['action'];
      final os = rule['os'];

      bool matchesOs = true;
      if (os is Map && os['name'] is String) {
        matchesOs = os['name'] == currentOs;
      }

      if (matchesOs) {
        if (action == 'allow') {
          allowed = true;
        } else if (action == 'disallow') {
          allowed = false;
        }
      }
    }
    return allowed;
  }

  Future<void> _extractLwjglNativeLibrariesPath(
    String jsonFilePath,
    String gamePath,
  ) async {
    final namesList = <String>[];
    final pathsList = <String>[];

    final file = File(jsonFilePath);
    if (!await file.exists()) {
      await LogUtil.log('版本JSON文件不存在: $jsonFilePath', level: 'ERROR');
      await _showNotification('提取LWJGL本地库失败', '版本JSON文件不存在');
      if (!mounted) return;
      setState(() {
        lwjglNativeNames = namesList;
        lwjglNativePaths = pathsList;
        _extractedLwjglNativesPath = true;
      });
      return;
    }

    late final dynamic root;
    try {
      root = jsonDecode(await file.readAsString());
    } catch (e) {
      await LogUtil.log('JSON 解析失败: $e', level: 'ERROR');
      await _showNotification('提取LWJGL本地库失败', e.toString());
      if (!mounted) return;
      setState(() {
        lwjglNativeNames = namesList;
        lwjglNativePaths = pathsList;
        _extractedLwjglNativesPath = true;
      });
      return;
    }

    final libs = root is Map ? root['libraries'] : null;
    if (libs is! List) {
      await LogUtil.log('JSON中没有libraries字段或格式错误', level: 'ERROR');
      await _showNotification('提取LWJGL本地库失败', 'JSON中没有libraries字段或格式错误');
      if (!mounted) return;
      setState(() {
        lwjglNativeNames = namesList;
        lwjglNativePaths = pathsList;
        _extractedLwjglNativesPath = true;
      });
      return;
    }

    const arch = '64';

    for (final item in libs) {
      if (item is! Map) continue;
      if (!_isLibraryAllowedOnCurrentOs(item['rules'])) continue;

      final natives = item['natives'];
      final downloads = item['downloads'];
      if (natives is! Map || downloads is! Map) continue;

      final osClassifier = natives['windows'];
      if (osClassifier is! String || osClassifier.isEmpty) continue;

      final resolvedClassifier = osClassifier.replaceAll('\${arch}', arch);
      final classifiers = downloads['classifiers'];
      if (classifiers is! Map) continue;

      final nativeArtifact = classifiers[resolvedClassifier];
      if (nativeArtifact is! Map) continue;

      final relPath = nativeArtifact['path'];
      if (relPath is! String || relPath.isEmpty) continue;

      final fileName = relPath.split('/').last;
      final nativeRelPath = relPath.replaceAll('/', Platform.pathSeparator);
      final fullPath = p.join(gamePath, 'libraries', nativeRelPath);

      namesList.add(fileName);
      pathsList.add(fullPath);
      await LogUtil.log(
        '找到Windows Native库: $fileName, 路径: $fullPath',
        level: 'INFO',
      );
    }

    await LogUtil.log(
      '总共找到 ${namesList.length} 个Windows Native库',
      level: 'INFO',
    );
    if (!mounted) return;
    setState(() {
      lwjglNativeNames = namesList;
      lwjglNativePaths = pathsList;
      _extractedLwjglNativesPath = true;
    });
  }

  // 提取LWJGL Natives
  Future<void> _extractLwjglNatives(String gamePath) async {
    if (lwjglNativePaths.isEmpty || lwjglNativeNames.isEmpty) {
      await LogUtil.log('没有找到LWJGL本地库,跳过提取', level: 'WARNING');
      setState(() {
        _extractedLwjglNatives = true;
      });
      return;
    }

    final nativesDir = p.join(gamePath, 'natives');
    final nativesDirObj = Directory(nativesDir);

    if (!await nativesDirObj.exists()) {
      await nativesDirObj.create(recursive: true);
      await LogUtil.log('创建natives目录: $nativesDir', level: 'INFO');
    }

    await LogUtil.log('开始提取LWJGL本地库到: $nativesDir', level: 'INFO');
    int successCount = 0;
    List<String> extractedFiles = [];
    for (int i = 0; i < lwjglNativePaths.length; i++) {
      final fullPath = lwjglNativePaths[i];
      final fileName = lwjglNativeNames[i];

      try {
        final jarDir = fullPath.substring(
          0,
          fullPath.lastIndexOf(Platform.pathSeparator),
        );

        await LogUtil.log(
          '提取: $fileName 从 $jarDir 到 $nativesDir',
          level: 'INFO',
        );

        // 调用extractNatives函数提取本地库
        final extracted = await extractNatives(jarDir, fileName, nativesDir);

        if (extracted.isNotEmpty) {
          successCount++;
          extractedFiles.addAll(extracted);
          await LogUtil.log(
            '成功从 $fileName 提取了 ${extracted.length} 个文件',
            level: 'INFO',
          );
        }
      } catch (e) {
        await LogUtil.log('提取 $fileName 时出错: $e', level: 'ERROR');
      }
    }

    await LogUtil.log(
      '完成LWJGL本地库提取, 共处理 ${lwjglNativePaths.length} 个文件, 成功: $successCount',
      level: 'INFO',
    );

    await LogUtil.log('提取的文件: ${extractedFiles.join(', ')}', level: 'INFO');

    setState(() {
      _extractedLwjglNatives = true;
    });
  }

  // 文件下载
  Future<void> _downloadFile(path, url) async {
    bool success = false;
    try {
      await DownloadUtils.downloadFile(
        url: url,
        savePath: path,
        onProgress: (progress) {
          setState(() {
            _progress = progress;
          });
        },
        onSuccess: () {
          success = true;
        },
        onError: (error) async {
          await LogUtil.log('下载失败: $error, URL: $url', level: 'ERROR');
        },
      );
      final file = File(path);
      if (await file.exists()) {
        success = true;
      }
      if (!success) {
        throw Exception('下载失败: $url');
      }
    } catch (e) {
      await LogUtil.log('下载异常: $e, URL: $url', level: 'ERROR');
      throw Exception('下载出错: $e');
    }
  }

  // 游戏配置文件创建
  Future<void> _writeGameConfig(String versionName) async {
    final currentFolder = StorageService.pathsConfig.selectedFolder;
    if (currentFolder == null) return;

    final newGame = MinecraftGame(
      id: versionName,
      folderName: versionName,
      parentFolderPath: currentFolder.absolutePath,
      type: MinecraftVersionType.release,
      modLoaderType: ModLoaderType.vanilla,
      assetsIndexId: assetIndexId ?? '',
      label: versionName,
    );

    final updatedVersions = [...currentFolder.versions, newGame];
    final newSelectedVersion = currentFolder.selectedVersionFolderName.isEmpty
        ? versionName
        : currentFolder.selectedVersionFolderName;

    final updatedFolder = currentFolder.copyWith(
      versions: updatedVersions,
      selectedVersionFolderName: newSelectedVersion,
    );
    final updatedPaths = StorageService.pathsConfig.paths.map((folder) {
      return folder.absolutePath == currentFolder.absolutePath
          ? updatedFolder
          : folder;
    }).toList();

    await StorageService.minecraftFoldersJson.update(
      StorageService.pathsConfig.copyWith(paths: updatedPaths),
    );

    LogUtil.log(
      '已将 $versionName 添加到游戏列表,当前列表: $updatedVersions',
      level: 'INFO',
    );

    setState(() {
      _writeConfig = true;
    });
  }

  // 下载逻辑
  Future<void> _startDownload() async {
    final dotMinecraftPath = StorageService.pathsConfig.selectedFolderPath;

    if (dotMinecraftPath.isEmpty) {
      LogUtil.log('未选择 .minecraft 路径，无法开始下载', level: 'ERROR');
      return;
    }

    final versionName = widget.name;

    final gameFolderPath = p.join(dotMinecraftPath, 'versions', versionName);
    final versionJsonPath = p.join(gameFolderPath, '$versionName.json');
    final clientJarPath = p.join(gameFolderPath, '$versionName.jar');

    final gameJsonURL = replaceWithMirror(widget.url);

    try {
      await LogUtil.log('开始下载 $versionName ', level: 'INFO');
      await _showNotification(
        '开始下载',
        '正在下载 $versionName \n你可以将启动器置于后台,安装完成将有通知提醒',
      );

      // 创建文件夹
      final gameDirectory = Directory(gameFolderPath);

      if (!await gameDirectory.exists()) {
        await gameDirectory.create(recursive: true);
        await LogUtil.log('创建目录: $gameFolderPath', level: 'INFO');
      }

      // 下载版本json
      try {
        await _downloadFile(versionJsonPath, gameJsonURL);

        setState(() {
          _downloadJson = true;
        });
      } catch (e) {
        await _showNotification('下载失败', '版本Json下载失败\n$e');
        setState(() {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('下载版本Json失败: $e')));
        });
        return;
      }

      // 解析游戏Json
      await parseGameJson(versionJsonPath);

      // 下载资源索引文件
      if (assetIndexURL != null) {
        final assetIndexDir = p.join(dotMinecraftPath, 'assets', 'indexes');
        final assetIndexPath = p.join(assetIndexDir, '$assetIndexId.json');

        try {
          await _downloadFile(assetIndexPath, assetIndexURL!);

          setState(() {
            _downloadAssetJson = true;
          });
        } catch (e) {
          setState(() {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('下载资产索引失败: $e')));
          });
          return;
        }

        // 解析资产索引
        await parseAssetIndex(assetIndexPath);

        // 下载客户端
        try {
          await _downloadFile(clientJarPath, clientURL);

          setState(() {
            _downloadClient = true;
          });
        } catch (e) {
          setState(() {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('下载客户端失败: $e')));
          });
          return;
        }

        // 下载库文件
        // TODO: 全局 libraries 共享
        await _downloadLibraries(gameFolderPath);

        // 下载游戏资源
        await _downloadAssets(dotMinecraftPath);

        // 提取LWJGL本地库路径
        await _extractLwjglNativeLibrariesPath(versionJsonPath, gameFolderPath);

        // 提取LWJGL Natives
        await _extractLwjglNatives(gameFolderPath);

        // 写入游戏配置文件
        await _writeGameConfig(versionName);

        // 完成通知
        await _showNotification('完成下载', '点击查看详细');
      }
    } catch (e) {
      setState(() {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('发生错误: $e')));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('正在下载原版游戏'),
        automaticallyImplyLeading: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          AppCard(
            child: ListTile(
              title: const Text('正在下载游戏Json'),
              subtitle: Text(_downloadJson ? '下载完成' : '下载中...'),
              trailing: _downloadJson
                  ? const Icon(Icons.check)
                  : const CircularProgressIndicator(),
            ),
          ),
          if (_downloadJson) ...[
            AppCard(
              child: ListTile(
                title: const Text('正在解析游戏Json'),
                subtitle: Text(_parseGameJson ? '解析完成' : '解析中...'),
                trailing: _parseGameJson
                    ? const Icon(Icons.check)
                    : const CircularProgressIndicator(),
              ),
            ),
            if (_parseAssetJson) ...[
              AppCard(
                child: ListTile(
                  title: const Text('正在下载资源Json'),
                  subtitle: Text(_downloadAssetJson ? '下载完成' : '下载中...'),
                  trailing: _downloadAssetJson
                      ? const Icon(Icons.check)
                      : const CircularProgressIndicator(),
                ),
              ),
            ],
          ],
          if (_downloadAssetJson) ...[
            AppCard(
              child: ListTile(
                title: const Text('正在解析资源Json'),
                subtitle: Text(_parseAssetJson ? '解析完成' : '解析中...'),
                trailing: _parseAssetJson
                    ? const Icon(Icons.check)
                    : const CircularProgressIndicator(),
              ),
            ),
          ],
          if (_parseGameJson) ...[
            AppCard(
              child: Column(
                children: [
                  ListTile(
                    title: const Text('正在下载客户端'),
                    subtitle: Text(
                      _downloadClient
                          ? '下载完成'
                          : '下载中... 已下载${(_progress * 100).toStringAsFixed(2)}%',
                    ),
                    trailing: _downloadClient
                        ? const Icon(Icons.check)
                        : const CircularProgressIndicator(),
                  ),
                  if (!_downloadClient)
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: LinearProgressIndicator(value: _progress),
                    ),
                ],
              ),
            ),
          ],
          if (_downloadClient) ...[
            AppCard(
              child: Column(
                children: [
                  ListTile(
                    title: const Text('正在下载游戏库'),
                    subtitle: Text(
                      _downloadLibrary
                          ? '下载完成'
                          : '下载中... 已下载${(_progress * 100).toStringAsFixed(2)}%',
                    ),
                    trailing: _downloadLibrary
                        ? const Icon(Icons.check)
                        : const CircularProgressIndicator(),
                  ),
                  if (!_downloadLibrary)
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: LinearProgressIndicator(value: _progress),
                    ),
                ],
              ),
            ),
          ],
          if (_downloadLibrary) ...[
            AppCard(
              child: Column(
                children: [
                  ListTile(
                    title: const Text('正在下载游戏资源'),
                    subtitle: Text(
                      _downloadAsset
                          ? '下载完成'
                          : '下载中... 已下载${(_progress * 100).toStringAsFixed(2)}%',
                    ),
                    trailing: _downloadAsset
                        ? const Icon(Icons.check)
                        : const CircularProgressIndicator(),
                  ),
                  if (!_downloadAsset)
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: LinearProgressIndicator(value: _progress),
                    ),
                ],
              ),
            ),
          ],
          if (_downloadAsset) ...[
            AppCard(
              child: ListTile(
                title: const Text('正在提取LWJGL路径'),
                subtitle: Text(_extractedLwjglNativesPath ? '提取完成' : '提取中...'),
                trailing: _extractedLwjglNativesPath
                    ? const Icon(Icons.check)
                    : const CircularProgressIndicator(),
              ),
            ),
          ],
          if (_extractedLwjglNativesPath) ...[
            AppCard(
              child: ListTile(
                title: const Text('正在提取LWJGL'),
                subtitle: Text(_extractedLwjglNatives ? '提取完成' : '提取中...'),
                trailing: _extractedLwjglNatives
                    ? const Icon(Icons.check)
                    : const CircularProgressIndicator(),
              ),
            ),
          ],
          if (_extractedLwjglNatives) ...[
            AppCard(
              child: ListTile(
                title: const Text('正在写入配置文件'),
                subtitle: Text(_writeConfig ? '写入完成' : '写入中...'),
                trailing: _writeConfig
                    ? const Icon(Icons.check)
                    : const CircularProgressIndicator(),
              ),
            ),
          ],
        ],
      ),
      floatingActionButton: _writeConfig
          ? FloatingActionButton(
              onPressed: () {
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              child: const Icon(Icons.check),
            )
          : null,
    );
  }
}
