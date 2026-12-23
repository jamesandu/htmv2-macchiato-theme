# 教务系统 Macchiato 主题（htmv2-macchiato-theme）

把火华教务管理系统 `https://htmv2.huohua.cn/*` 换成 **Catppuccin Macchiato** 深色主题的本地浏览器扩展 / Claude Code Skill。

- 纯本地 CSS 注入，**不联网、不采集数据、不需要 SSO 账号密码、不修改服务器和系统文件**
- 只作用于 `htmv2.huohua.cn`，覆盖工作台、班级列表/详情、请假审批、信息审批/审批详情、教师课表、教师日程（含课堂详情弹窗）、时间选择器、时区管理等页面
- 支持 Windows 上的 Microsoft Edge / Google Chrome（Chromium 内核浏览器）

## 方式一：当作 Claude Code Skill 使用

把本仓库（或解压后的 `htmv2-macchiato-theme` 文件夹）放到你的 skills 目录，然后对 agent 说：

> 帮我把教务系统换成 Macchiato 深色主题

Agent 会读取 `SKILL.md`，运行 `scripts/install.ps1`（把扩展复制到 `%LOCALAPPDATA%\HtmMacchiatoTheme`，把路径放进剪贴板并打开扩展页），你只需在浏览器里完成一次：

1. 打开扩展页面（`edge://extensions/` 或 `chrome://extensions/`）的 **开发人员模式**
2. 点 **加载解压缩的扩展 / Load unpacked**
3. 选择文件夹 `%LOCALAPPDATA%\HtmMacchiatoTheme`

然后刷新 `https://htmv2.huohua.cn/workbench` 即可。

## 方式二：手动安装

1. 下载本仓库
2. 浏览器打开 `edge://extensions/`（或 `chrome://extensions/`），打开「开发人员模式」
3. 点「加载解压缩的扩展」，选择本仓库的 `assets/edge-extension` 文件夹
4. 刷新教务系统页面

## 更新

`scripts/install.ps1` 会覆盖更新 `%LOCALAPPDATA%\HtmMacchiatoTheme` 中的文件；如果扩展已加载过，在扩展页面点一次 **重新加载 / Reload**，再刷新教务系统页面即可。

## 卸载 / 恢复

在扩展页面停用或移除 **HTM V2 Macchiato Theme** 即可恢复原样，再删除文件夹 `%LOCALAPPDATA%\HtmMacchiatoTheme`。

## 文件说明

| 文件 | 说明 |
| --- | --- |
| `SKILL.md` | Claude Code Skill 定义与执行流程 |
| `assets/edge-extension/manifest.json` | Manifest V3，仅匹配 `htmv2.huohua.cn` |
| `assets/edge-extension/macchiato.css` | 主题 CSS（约 98 KB） |
| `scripts/install.ps1` | Windows 安装脚本（复制扩展、检测是否已加载、复制路径到剪贴板、打开扩展页） |

## 配色

Catppuccin Macchiato：背景 `#24273a`、侧边栏 `#1e2030`、深底 `#181926`、文字 `#cad3f5`、主色/高亮 Mauve `#c6a0f6`，状态色使用同色板粉彩（blue/green/yellow/peach/red/teal/mauve）。
