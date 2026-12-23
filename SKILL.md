---
name: htmv2-macchiato-theme
description: 把火华教务管理系统 htmv2.huohua.cn 换成 Catppuccin Macchiato 深蓝灰主题（含工作台、班级列表/详情、请假审批、教师管理/信息审批、教师课表、教师日程、时间选择器、弹窗等页面）。当用户说“教务系统换配色 / 美化教务系统 / 教务系统太亮/晃眼/看不清 / 把 htmv2 换成 Macchiato/深色主题”时使用。
---

# 教务系统 Macchiato 主题

把 `https://htmv2.huohua.cn/*` 的样式在本地浏览器端替换为 Catppuccin Macchiato 深色主题。

## 原理与边界

- 本质上是一个**本地未打包浏览器扩展（Manifest V3）**：`assets/edge-extension/` 里只有 `manifest.json` 和 `macchiato.css`，content_scripts 仅匹配 `htmv2.huohua.cn`，把 CSS 注入到页面 `document_start`。
- **不改服务器、不碰业务数据、不需要 SSO / 账号密码、不联网**，纯本地静态样式。
- 支持 Windows 上的 **Microsoft Edge / Google Chrome**（Chromium 内核均兼容）。
- 浏览器安全限制：无法完全静默安装扩展，需要用户做一次「开启开发人员模式 → 加载解压缩的扩展 → 选择文件夹」的确认。

## 使用步骤（给 agent 的执行流程）

1. 确认用户在用 Windows + Edge 或 Chrome。
2. 用 PowerShell 执行本技能目录下的 `scripts\install.ps1`：
   ```powershell
   powershell -ExecutionPolicy Bypass -File "<skill目录>\scripts\install.ps1"
   ```
   脚本会：
   - 把 `assets\edge-extension\` 复制到 `%LOCALAPPDATA%\HtmMacchiatoTheme`
   - 把路径复制到剪贴板
   - 打开 `edge://extensions/`（或 `chrome://extensions/`）
   - 输出 `STATUS: ALREADY_LOADED`（已装过、需要 reload）或 `STATUS: NEED_LOAD_UNPACKED`（首次加载）
3. 若输出 `NEED_LOAD_UNPACKED`，告诉用户按三步操作：
   - 在已打开的扩展页面（`edge://extensions/` 或 `chrome://extensions/`）打开 **开发人员模式**
   - 点 **加载解压缩的扩展**（Load unpacked）
   - 选择文件夹 `%LOCALAPPDATA%\HtmMacchiatoTheme`（路径已在剪贴板）
4. 让用户打开/刷新 `https://htmv2.huohua.cn/workbench`（可 `Ctrl+F5`）确认已变成深蓝灰主题。
5. 若输出 `ALREADY_LOADED`（说明之前装过，本次只是更新 CSS）：在扩展页面找到 **HTM V2 Macchiato Theme** 点一次「重新加载 / Reload」，再刷新教务系统页面即可。

## 验证

- 教务系统页面背景变为 `#24273a`、侧边栏 `#1e2030`、文字 `#cad3f5`、主按钮/高亮为 Mauve `#c6a0f6`。
- 常见页面：工作台、班级列表、班级详情、新增请假、信息审批、审批详情、教师课表/教师日程（含课堂详情弹窗）、试听课教学资源盘点。
- 若页面没变化：确认扩展已启用、URL 是 `https://htmv2.huohua.cn/...`，并在扩展页点一次 Reload 后刷新。

## 卸载 / 恢复

- 在 `edge://extensions/`（或 `chrome://extensions/`）停用或移除 **HTM V2 Macchiato Theme** 即可恢复原样。
- 也可直接删除文件夹 `%LOCALAPPDATA%\HtmMacchiatoTheme`（移除扩展后删除）。

## 文件说明

- `assets/edge-extension/manifest.json`：扩展清单（仅匹配 `htmv2.huohua.cn`）
- `assets/edge-extension/macchiato.css`：主题 CSS（从 Stylus 用户样式去壳而来，约 95 KB）
- `scripts/install.ps1`：复制扩展文件、检查是否已加载、复制路径到剪贴板、打开扩展页
