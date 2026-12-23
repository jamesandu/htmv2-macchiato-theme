# 教务系统 Macchiato 主题（htmv2-macchiato-theme）

把火华教务管理系统 `https://htmv2.huohua.cn/*` 换成 **Catppuccin Macchiato** 深色主题的本地浏览器扩展 / Claude Code Skill，并可选把浏览器外框（标签栏/工具栏/地址栏/新标签页）也套上 **Catppuccin Macchiato Mauve** 主题。

- 纯本地 CSS 注入，**不联网、不采集数据、不需要 SSO 账号密码、不修改服务器和系统文件**
- 页面主题扩展只作用于 `htmv2.huohua.cn`，覆盖工作台、班级列表/详情、请假审批、信息审批/审批详情、教师课表、教师日程（含课堂详情弹窗）、时间选择器、时区管理等页面
- 浏览器外框主题来自官方 [Catppuccin Chrome Theme](https://github.com/catppuccin/chrome)（Macchiato Mauve v5.0.0），可选安装
- 支持 Windows 上的 Microsoft Edge / Google Chrome / 其他 Chromium 内核浏览器（Brave、Vivaldi 等）；不支持 Firefox/Safari/手机浏览器

## 内容

| 文件夹 | 作用 |
| --- | --- |
| `assets/edge-extension/` | 教务系统页面主题扩展（Manifest V3，只匹配 `htmv2.huohua.cn`） |
| `assets/browser-theme/` | 浏览器外框主题（Chromium theme，可选） |
| `scripts/install.ps1` | Windows 安装脚本 |
| `SKILL.md` | Claude Code Skill 定义与执行流程 |

## 方式一：当作 Claude Code Skill 使用

把本仓库放到你的 skills 目录（或下载 zip 解压），然后对 agent 说：

> 帮我把教务系统换成 Macchiato 深色主题，浏览器外框也一起换

Agent 会读取 `SKILL.md`，运行 `scripts/install.ps1`：把两个扩展复制到本地、把路径放进剪贴板、打开扩展页。用户只需在浏览器里完成一次：

1. 打开扩展页面（`edge://extensions/` 或 `chrome://extensions/`）的 **开发人员模式**
2. 点 **加载解压缩的扩展 / Load unpacked**
3. 选择文件夹：
   - `%LOCALAPPDATA%\HtmMacchiatoTheme`（页面主题，必需）
   - `%LOCALAPPDATA%\HtmMacchiatoBrowserTheme`（浏览器外框主题，可选）

然后刷新 `https://htmv2.huohua.cn/workbench` 即可。

如果只想要教务系统页面变色、不想动浏览器外框，运行时加 `-PagesOnly`，或只加载第一个文件夹。

## 方式二：手动安装

1. 下载本仓库
2. 浏览器打开 `edge://extensions/`（或 `chrome://extensions/`），打开「开发人员模式」
3. 点「加载解压缩的扩展」：
   - 选 `assets/edge-extension` 文件夹（页面主题）
   - 可选：选 `assets/browser-theme` 文件夹（浏览器外框主题）
4. 刷新教务系统页面

浏览器外框主题也可以直接用商店版本：[Catppuccin Chrome Theme - Macchiato](https://chromewebstore.google.com/detail/catppuccin-chrome-theme-m/cmpdlhmnmjhihmcfnigoememnffkimlk)（Edge/Chrome 通用；注意主题只能同时生效一个）。

## 更新

`scripts/install.ps1` 会覆盖更新 `%LOCALAPPDATA%\HtmMacchiatoTheme` 与 `%LOCALAPPDATA%\HtmMacchiatoBrowserTheme` 中的文件；如果扩展已加载过，在扩展页面点一次 **重新加载 / Reload**，再刷新教务系统页面即可。

## 卸载 / 恢复

在扩展页面停用或移除 **HTM V2 Macchiato Theme** 恢复教务系统原样；移除 **Catppuccin Chrome Theme - Macchiato Mauve**（或浏览器设置→外观→主题 切回默认）恢复浏览器外框。之后再删除 `%LOCALAPPDATA%\HtmMacchiatoTheme` 与 `%LOCALAPPDATA%\HtmMacchiatoBrowserTheme`。

## 配色

Catppuccin Macchiato：背景 `#24273a`、侧边栏 `#1e2030`、深底 `#181926`、文字 `#cad3f5`、主色/高亮 Mauve `#c6a0f6`，状态色使用同色板粉彩（blue/green/yellow/peach/red/teal/mauve）。
