
import 'package:material_ui/material_ui.dart';
import 'package:fmcl/constants.dart';
import 'package:fmcl/models/game/minecraft_version.dart';
import 'package:fmcl/pages/download/download_version/download_vanilla_page.dart';
import 'package:fmcl/storage/storage_service.dart';
import 'package:fmcl/utils/slide_page_route.dart';

class DownloadGamePage extends StatefulWidget {
  const DownloadGamePage({super.key, required this.version});

  final MinecraftVersion version;

  @override
  DownloadGamePageState createState() => DownloadGamePageState();
}

class DownloadGamePageState extends State<DownloadGamePage> {
  String _versionFolderName = '';
  late final TextEditingController _versionFolderController;

  final _formKey = GlobalKey<FormState>();
  // 用于跟踪Form是否有效
  bool _isFormValid = false;

  String _selectedLoader = 'Vanilla';
  List<String> _versionList = [];

  @override
  void initState() {
    super.initState();
    _versionFolderController = TextEditingController();
    _versionFolderController.text = widget.version.id;
    _versionFolderName = widget.version.id;

    //检查一次初始文本是否有效
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        _isFormValid = _formKey.currentState?.validate() ?? false;
      });
    });

    _loadVersionList();
  }

  @override
  void dispose() {
    _versionFolderController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('安装 ${widget.version.id}')),

      body: Padding(
        padding: const EdgeInsets.all(kDefaultPadding),
        child: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: kDefaultPadding / 2,
                horizontal: kDefaultPadding,
              ),
              child: Form(
                key: _formKey,

                child: TextFormField(
                  autofocus: true,
                  controller: _versionFolderController,
                  decoration: InputDecoration(
                    labelText: '版本名称',
                    border: const OutlineInputBorder(),
                  ),

                  // 实时验证输入内容
                  autovalidateMode: AutovalidateMode.onUserInteraction,

                  onChanged: (value) => setState(() {
                    _versionFolderName = value;

                    // 更新状态变量
                    _isFormValid = _formKey.currentState!.validate();
                  }),

                  // 检测文本输入是否有效
                  validator: (String? value) {
                    // TODO:添加更多检测，包装一个检查路径的Util

                    // 判断是否为空
                    if (value == null || value.isEmpty) {
                      return '文件夹名称不能为空';
                    }

                    // 判断是否已经存在
                    final String folderName = value.trim();
                    if (_versionList.contains(folderName)) {
                      return "已存在名为 '$folderName' 的文件夹！";
                    }

                    // 所有检查通过
                    return null;
                  },
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: kDefaultPadding / 2,
                horizontal: kDefaultPadding,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('模组加载器'),
                  DropdownButton<String>(
                    padding: const EdgeInsets.symmetric(
                      horizontal: kDefaultPadding,
                    ), // 添加左右内边距
                    underline: const SizedBox(), // 去除底部下划线
                    value: _selectedLoader,
                    hint: const Text('选择模组加载器'),

                    items: modLoadersDropdownMenuItems,
                    onChanged: (value) {
                      setState(() {
                        _selectedLoader = value!;
                      });
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // 表单检测无效时直接禁用点击
          if (!_isFormValid) {
            return;
          }

          switch (_selectedLoader) {
            case "Vanilla":
              Navigator.push(
                context,
                SlidePageRoute(
                  page: DownloadVanillaPage(
                    version: widget.version.id,
                    url: widget.version.url,
                    name: _versionFolderName,
                  ),
                ),
              );
              break;
          }
        },
        child: const Icon(Icons.download),
      ),
    );
  }

  static final List<DropdownMenuItem<String>> modLoadersDropdownMenuItems =
      const [
        DropdownMenuItem<String>(value: 'Vanilla', child: Text('不安装模组加载器')),
      ];

  // 读取版本列表
  Future<void> _loadVersionList() async {
    final selectedPath = StorageService.pathsConfig.selectedFolder!;
    final gameList = selectedPath.versions;

    if (!mounted) return;

    setState(() {
      _versionList = gameList.map((game) => game.folderName).toList();
      _isFormValid = _formKey.currentState?.validate() ?? false;
    });
  }
}
