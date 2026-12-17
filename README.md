# luluape/apps

个人 Homebrew Tap，收录 macOS 应用，安装包直接来自上游。

| 应用 | 支持的架构 | 上游 |
| --- | --- | --- |
| OpenUU | Apple Silicon、Intel | [正式版下载](https://github.com/onekb/OpenUU/releases/latest) |

## 安装

```sh
brew tap luluape/apps
brew install --cask luluape/apps/openuu
```

若已手动安装 OpenUU，请先退出应用并备份原有的 OpenUU.app，避免目标路径冲突。

## 更新

```sh
brew update
brew upgrade --cask luluape/apps/openuu
```

[Sync apps](https://github.com/luluape/homebrew-apps/actions/workflows/sync-apps.yml) 每 6 小时检查一次上游，也可以手动运行。工作流仅更新仓库，Mac 上的应用由 brew upgrade 升级。

## 添加应用

先确认官方未收录，再参照 apps.json 添加一项。键为 Cask 名，值依次为 GitHub 仓库、应用名（不含 .app）和安装包文件名模板。提交清单后会触发同步。

当前模板适用于 v 开头的点分数字版本、arm64 和 x86_64 独立安装包、包内同名 .app。只跟踪 GitHub 最新正式版。缺少任一架构或 SHA-256、版本回退、同版本校验值变化时会停止发布，请查看 Actions 日志。其他命名规则需调整 sync.py。
