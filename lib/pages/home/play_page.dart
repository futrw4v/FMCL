import 'package:material_ui/material_ui.dart';
import 'package:fmcl/launch/vanilla.dart';
import 'package:fmcl/storage/storage_service.dart';
import 'package:fmcl/utils/log_util.dart';

class PlayPage extends StatefulWidget {
  const PlayPage({super.key});

  @override
  PlayPageState createState() => PlayPageState();
}

class PlayPageState extends State<PlayPage> {
  String _gameType = '';
  List<String>? accountInfo;
  String _message = '正在启动游戏...';
  bool _launching = false;

  Future<void> _launch() async {
    final currentFolder = StorageService.pathsConfig.selectedFolder;
    if (currentFolder == null) {
      LogUtil.log('未选择游戏文件夹，无法启动', level: 'ERROR');
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('请先选择游戏文件夹！')));
      return;
    }

    final selectedGame = currentFolder.selectedGame;
    if (selectedGame == null) {
      LogUtil.log('未选择游戏版本，无法启动', level: 'ERROR');
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('请先选择要启动的游戏版本！')));
      return;
    }

    try {
      await vanillaLauncher(
        onProgress: (message) {
          if (!mounted) return;
          setState(() {
            _message = message;
          });
        },
      );
    } catch (e) {
      LogUtil.log('启动过程发生异常: $e', level: 'ERROR');
    } finally {
      if (mounted) {
        setState(() {
          _launching = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('正在启动$_gameType')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            _message,
            style: const TextStyle(fontSize: 18),
            textAlign: TextAlign.center,
          ),
        ),
      ),
      floatingActionButton: _launching
          ? FloatingActionButton(
              onPressed: () {
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              child: const Icon(Icons.check),
            )
          : null,
    );
  }

  @override
  void initState() {
    super.initState();
    _launch();
  }
}
