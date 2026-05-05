# Desktop Organizer

Windows 桌面图标整理工具。程序使用 PowerShell 和 Windows Forms 构建，可按分类预览桌面图标布局，并把桌面图标移动到规划位置；同时支持撤销上一次排列、恢复分类文件夹中的项目、自定义分类规则。

## 主要功能

- 扫描当前用户桌面和公共桌面图标。
- 根据内置规则把快捷方式、文档、设计、开发、聊天、影音、游戏等项目自动分类。
- 在图形界面中预览分类布局。
- 支持按分类选择、调整间距、边距、分类间距和排序方式。
- 排列前保存桌面图标位置，便于撤销。
- 支持自定义分类，并保存为本地个人配置。

## 文件说明

- `DesktopOrganizer.ps1`: 主程序。
- `DesktopOrganizerCategoryRules.json`: 默认分类规则和分类颜色。
- `启动桌面整理工具.bat`: 隐藏 PowerShell 窗口启动主程序。
- `check_syntax.ps1`: PowerShell 语法检查脚本。

以下文件是本机运行数据，默认不会提交到 Git：

- `DesktopOrganizerConfig.json`
- `DesktopOrganizerCustomCategories.json`
- `DesktopOrganizerLastPositions.json`
- `debug.log`

## 运行方式

双击 `启动桌面整理工具.bat`，或在 PowerShell 中运行：

```powershell
powershell -ExecutionPolicy Bypass -File .\DesktopOrganizer.ps1
```

## 检查语法

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\check_syntax.ps1
```

## 使用注意

- 排列前请关闭 Windows 桌面的“自动排列图标”，并建议使用“大图标”视图。
- 程序会调用 Windows 桌面 ListView 相关 API 来读取和设置图标位置。
- 撤销依赖最近一次排列前保存的本地位置文件；如果删除运行态文件，将无法恢复上一次位置。
- 恢复分类文件夹项目时，若桌面已有同名文件，会自动添加编号避免覆盖。
