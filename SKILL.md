---
name: htmv2-macchiato-theme
description: 把火华教务管理系统 htmv2.huohua.cn 换成 Catppuccin Macchiato 深蓝灰主题（含工作台、班级列表/详情、请假审批、信息审批、教师课表/日程、时间选择器、时区管理、弹窗等页面），并可同时给 Edge/Chrome 浏览器外框套上 Macchiato Mauve 主题。当用户说“教务系统换配色 / 美化教务系统 / 教务系统太亮/晃眼/看不清 / 把 htmv2 换成 Macchiato/深色主题 / 浏览器也换成这个颜色”时使用。
---

# 教务系统 Macchiato 主题（网页 + 可选浏览器外框）

把 `https://htmv2.huohua.cn/*` 的样式在本地浏览器端替换为 Catppuccin Macchiato 深色主题；附带一个可选的浏览器主题（标签栏/工具栏/地址栏），两者都是本地未打包扩展。

## 两个部分

1. **教务系统页面主题扩展**（必需）
   - `assets/edge-extension/`：`manifest.json` + `macchiato.css`
   - Manifest V3 content_scripts，仅匹配 `htmv2.huohua.cn`，页面启动时注入 CSS
   - 纯本地，不改服务器、不需要 SSO/账号密码、不联网
2. **浏览器外框主题**（可选）
   - `assets/browser-theme/`：官方 Catppuccin Chrome Theme - Macchiato Mauve（`manifest.json` + `images/`）
   - 改变浏览器标签栏/工具栏/地址栏/新标签页颜色（`#24273a` / `#181926` / 淡紫 `#c6a0f6`）；本质是 Chromium theme 扩展
   - 若用户只想改教务系统页面、不想动浏览器外观，可跳过这一项或运行脚本时加 `-PagesOnly`

支持 Windows 上的 **Microsoft Edge / Google Chrome / 其他 Chromium 内核浏览器（Brave、Vivaldi 等）**；不支持 Firefox/Safari/手机浏览器。系统窗口标题栏/任务栏颜色属于 Windows 强调色设置，不在本 skill 内。

## 使用步骤（给 agent 的执行流程）

1. 确认用户在用 Windows + Edge / Chrome / Chromium 内核浏览器。
2. 用 PowerShell 执行本技能目录下的 `scripts\install.ps1`：
   ```powershell
   powershell -ExecutionPolicy Bypass -File "<skill目录>\scripts\install.ps1"
   ```
   （如果用户只要教务系统页面、不要浏览器外框：追加 `-PagesOnly`。）
   脚本会：
   - 把 `assets\edge-extension\` 复制到 `%LOCALAPPDATA%\HtmMacchiatoTheme`
   - 把 `assets\browser-theme\` 复制到 `%LOCALAPPDATA%\HtmMacchiatoBrowserTheme`
   - 检查两个文件夹是否已被浏览器加载过
   - 把页面主题路径复制到剪贴板并打开扩展页（优先 Edge，其次 Chrome / Brave）
   - 输出 `PAGE_NEED_LOAD_UNPACKED` / `PAGE_ALREADY_LOADED` 与 `BROWSER_THEME_NEED_LOAD_UNPACKED` / `BROWSER_THEME_ALREADY_LOADED`
3. 若输出 `NEED_LOAD_UNPACKED`，告诉用户按浏览器里的三步操作：
   - 在已打开的扩展页面（`edge://extensions/` 或 `chrome://extensions/`）打开 **开发人员模式**
   - 点 **加载解压缩的扩展**（Load unpacked）
   - 依次选择文件夹：
     - 页面主题：`%LOCALAPPDATA%\HtmMacchiatoTheme`（必需）
     - 浏览器主题：`%LOCALAPPDATA%\HtmMacchiatoBrowserTheme`（可选，改浏览器外框）
4. 让用户打开/刷新 `https://htmv2.huohua.cn/workbench`（可 `Ctrl+F5`）确认已变成深蓝灰主题。
5. 若输出 `ALREADY_LOADED`（之前装过，本次只是更新）：在扩展页面找到 **HTM V2 Macchiato Theme**（和 **Catppuccin Chrome Theme - Macchiato Mauve**）各点一次「重新加载 / Reload」，再刷新教务系统页面。
6. 浏览器外框主题也可以用官方商店替代：Chrome Web Store 搜索 **Catppuccin Chrome Theme - Macchiato**（id `cmpdlhmnmjhihmcfnigoememnffkimlk`）。

## 验证

- 教务系统页面背景 `#24273a`、侧边栏 `#1e2030`、文字 `#cad3f5`、主按钮/高亮 Mauve `#c6a0f6`。
- 常见页面：工作台、班级列表、班级详情、新增请假、信息审批、审批详情、教师课表/教师日程（含课堂详情弹窗）、试听课教学资源盘点、时区管理。
- 若页面没变化：确认扩展已启用、URL 是 `https://htmv2.huohua.cn/...`，并在扩展页点一次 Reload 后刷新。
- 若浏览器外框没变化：确认 **Catppuccin Chrome Theme - Macchiato Mauve** 已加载启用（主题只能同时生效一个，会替换原有主题）。

## 卸载 / 恢复

- 在 `edge://extensions/`（或 `chrome://extensions/`）停用或移除 **HTM V2 Macchiato Theme** 恢复教务系统原样；移除 **Catppuccin Chrome Theme - Macchiato Mauve** 或在浏览器设置→外观→主题 切回默认即可恢复浏览器外框。
- 也可直接删除 `%LOCALAPPDATA%\HtmMacchiatoTheme` 和 `%LOCALAPPDATA%\HtmMacchiatoBrowserTheme`（移除扩展后删除）。

## 文件说明

- `assets/edge-extension/manifest.json`：页面主题扩展清单（仅匹配 `htmv2.huohua.cn`）
- `assets/edge-extension/macchiato.css`：页面主题 CSS（约 98 KB）
- `assets/browser-theme/`：浏览器外框主题（官方 Catppuccin Chrome Theme - Macchiato Mauve v5.0.0）
- `scripts/install.ps1`：复制两个扩展文件夹、检测加载状态、复制路径到剪贴板、打开扩展页
