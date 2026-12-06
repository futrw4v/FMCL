import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart' show BlockPicker;
import 'package:fmcl/constants.dart';
import 'package:fmcl/models/storage/configs/settings_config.dart';
import 'package:fmcl/storage/json_storage.dart';
import 'package:fmcl/storage/managers/file_manager.dart';
import 'package:fmcl/widgets/app_card.dart';
import 'package:path/path.dart' as p;
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class LauncherSettingsPage extends StatelessWidget {
  const LauncherSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsNotifier = context.watch<JsonStorage<SettingsConfig>>();
    final settings = settingsNotifier.data;
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.symmetric(
        horizontal: kDefaultPadding * 2,
        vertical: kDefaultPadding,
      ),

      children: [
        // 大标题
        Text('启动器设置', style: textTheme.headlineMedium),

        const SizedBox(height: kDefaultPadding),

        Text('外观', style: textTheme.titleMedium),

        const SizedBox(height: kDefaultPadding / 2),

        AppCard(
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,

                child: Padding(
                  padding: const EdgeInsets.all(kDefaultPadding),

                  child: SegmentedButton<ThemeMode>(
                    style: SegmentedButton.styleFrom(side: BorderSide.none),

                    segments: const [
                      ButtonSegment(
                        value: ThemeMode.system,
                        icon: Icon(Icons.brightness_auto_outlined, size: 18),
                        label: Text('跟随系统'),
                      ),
                      ButtonSegment(
                        value: ThemeMode.light,
                        icon: Icon(Icons.light_mode_outlined, size: 18),
                        label: Text('浅色'),
                      ),
                      ButtonSegment(
                        value: ThemeMode.dark,
                        icon: Icon(Icons.dark_mode_outlined, size: 18),
                        label: Text('深色'),
                      ),
                    ],
                    selected: {settings.themeMode},

                    onSelectionChanged: (Set<ThemeMode> newSelection) {
                      settingsNotifier.update(
                        settings.copyWith(themeMode: newSelection.first),
                      );
                    },
                  ),
                ),
              ),

              // 主题色选择
              ListTile(
                leading: const Icon(Icons.color_lens_outlined),
                title: const Text('主题配色'),
                subtitle: const Text('点击选择软件全局配色方案'),
                trailing: CircleAvatar(
                  backgroundColor: Color(settings.themeColor),
                  radius: 12,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
                onTap: () => _selectColor(context, settingsNotifier),
              ),
            ],
          ),
        ),

        const SizedBox(height: kDefaultPadding * 1.5),

        Text('其他', style: textTheme.titleMedium),

        const SizedBox(height: kDefaultPadding / 2),

        AppCard(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.open_in_new),
                title: const Text('打开配置文件所在文件夹'),

                subtitle: Text(
                  p.join(FileManager.baseDirectory.path, 'configs'),
                ),

                onTap: () async {
                  final configDirPath = p.join(
                    FileManager.baseDirectory.path,
                    'configs',
                  );
                  final dir = Directory(configDirPath);

                  if (!await dir.exists()) {
                    await dir.create(recursive: true);
                  }

                  final uri = Uri.directory(dir.path);

                  if (await canLaunchUrl(uri)) {
                    await launchUrl(uri);
                  } else if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('无法打开文件夹：${dir.path}')),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// 颜色选择弹窗
  void _selectColor(
    BuildContext context,
    JsonStorage<SettingsConfig> settingsStorage,
  ) {
    final settings = settingsStorage.data;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('选择主题配色'),
          content: BlockPicker(
            pickerColor: Color(settings.themeColor),
            availableColors: Colors.primaries,
            itemBuilder: (color, isCurrentColor, changeColor) {
              return GestureDetector(
                onTap: changeColor,
                child: Container(
                  margin: const EdgeInsets.all(kDefaultPadding / 4),
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: isCurrentColor
                        ? Border.all(color: Colors.black54, width: 3)
                        : null,
                  ),
                  width: 40,
                  height: 40,
                ),
              );
            },
            onColorChanged: (Color color) {
              settingsStorage.update(
                settings.copyWith(themeColor: color.toARGB32()),
              );
            },
          ),
          actions: [
            TextButton(
              child: const Text('确定'),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        );
      },
    );
  }
}
