# 开发与贡献

感谢你对本项目的关注与支持！本项目欢迎任何形式的正向贡献！

## 参与贡献

### 提交 Issue

如果你发现了问题或有新的想法，欢迎提交 Issue：

- Bug 反馈：请尽可能提供复现步骤、运行环境以及相关日志
- 功能建议：请描述使用场景以及期望效果
- UI / 交互调整：涉及较大改动前，请先创建 Issue 讨论方案

### 提交 Pull Request

1. Fork 本仓库
2. 基于最新的 main 分支创建开发分支（例如 `feat/add-theme` 或 `fix/login-bug`）：
```bash
git checkout main && git pull
git checkout -b <type>/<name>
```
3. 提交你的修改并编写规范的 Commit 信息
4. 推送到你的 Fork 仓库
5. 在 GitHub 上发起 Pull Request，并在描述中关联对应的 Issue

---

## 本地构建

在自行编译或贡献代码前，请确保本地已配置好 Flutter 开发环境及对应的 IDE

### 构建步骤
1. **克隆仓库**
   ```bash
   git clone https://github.com/futrw4v/FMCL.git
   cd FMCL
   ```

2. **获取依赖**
   ```bash
   flutter pub get
   ```

3. **运行项目**
   ```bash
   flutter run
   ```

4. **构建发布版本**
   * **Windows**: `flutter build windows`
   * **macOS**: `flutter build macos`
   * **Linux**: `flutter build linux`

> **注意**：为了保证项目依赖一致性，本项目统一使用官方 `pub.dev` 作为 `pubspec.lock` 的下载源。如因网络原因需要临时使用中国镜像，**请勿将变更后的 `pubspec.lock` 提交至代码库**

**macOS / Linux:**
```bash
export PUB_HOSTED_URL="https://pub.flutter-io.cn"
export FLUTTER_STORAGE_BASE_URL="https://storage.flutter-io.cn"
```

**Windows (PowerShell):**
```powershell
$env:PUB_HOSTED_URL="https://pub.flutter-io.cn"
$env:FLUTTER_STORAGE_BASE_URL="https://storage.flutter-io.cn"
```

---