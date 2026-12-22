# 二维码条码扫描器 2.7.6（旗舰瘦身增强版 v5.1 / 纯离线隐私版）

[![Build & Release](https://github.com/zhengwuji/QR-code/actions/workflows/build-release.yml/badge.svg)](https://github.com/zhengwuji/QR-code/actions/workflows/build-release.yml)
[![GitHub release](https://img.shields.io/github/v/release/zhengwuji/QR-code)](https://github.com/zhengwuji/QR-code/releases)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Offline](https://img.shields.io/badge/Privacy-Offline_Variant-brightgreen.svg)](#四隐私与安全声明)

基于高性能 Android 扫码应用 `qrcodereader.barcodescanner.scan.qrscanner`（v2.7.6）深度重构的无广告旗舰增强版与纯离线隐私版。

彻底移除全部广告/评分/反馈链路、自杀校验（`VerifyUtils`）、开机自启后台组件与冗余权限，修复历史 `VerifyError`（含 `remoteconfig/internal/m` 空引用 `<init>`），清理 20 个零引用残留资源并裁剪非中英语言包（`resources.arsc` 由 **1.87 MB 降至 0.92 MB**），总体积从原版 **47.10 MB 极致瘦身至 14.26 MB（-69.7%）**；完整纳入独立 Java 模块源码 [`qrfix_src/`](qrfix_src/)（25 个 Java 文件 / 199 个 smali 类，`smali_classes5`）与可复现构建脚本 [`tools/build_qrfix.py`](tools/build_qrfix.py)，经 Android 14（API 34）模拟器全量实测通过（0 崩溃 / 0 `VerifyError`）。

---

## 一、版本说明与产物

| 版本分类 | 文件名 | 体积 | 说明 |
|---|---|---|---|
| **旗舰增强版 (Fixed)** | `二维码条码扫描器_修复版.apk` / `QRScanner_2.7.6_Fixed.apk` | **14.26 MiB** | 推荐日常使用。全功能增强、零广告零反馈、保留正常打开网页等能力。 |
| **纯离线隐私版 (Offline)** | `二维码条码扫描器_纯离线版.apk` / `QRScanner_2.7.6_Offline.apk` | **14.26 MiB** | 移除 `INTERNET` 与 `ACCESS_NETWORK_STATE` 权限，系统级物理断网，100% 本地离线扫码生码，URL 卡片自动提示系统浏览器打开。 |

---

## 二、核心功能一览（v5.1）

### 1. 极致快捷入口与桌面小组件
- **桌面小组件（`QuickQrWidgetProvider`）**：2×1 简洁圆角双按钮（扫一扫 + 剪贴板生码），完整适配深色模式。
- **下拉通知栏「扫一扫」磁贴**（`QuickScanTileService`）：任意界面一步直达扫码。
- **桌面长按快捷方式（4 项）**：扫一扫、创建二维码、扫描历史、剪贴板生码。
- **任意 App 选中文字直接生码**（`ACTION_PROCESS_TEXT`）与 **剪贴板一键生码**（`qrscanner://clipboard`）。
- **音量键盲操手电筒**、**双击空白处快捷切换 `1x / 2x`**。

### 2. 扫码与相册识图增强
- **相机悬浮增强栏**：`1x / 2x / 3x` 快捷变焦、连续扫码（实时计数 + 同码去重）、无痕模式、批量识图入口。
- **1D 横条窄框辅助导引**（适合快递单/书号）、**暗光环境智能开灯提示胶囊**（`Sensor.TYPE_LIGHT` < 15 lux 提醒，不强制开灯）、震动/提示音开关。
- **系统分享单图 / 多图识图**：`ACTION_SEND`（支持可选「极速结果弹窗」模式）与 `ACTION_SEND_MULTIPLE`（进入 `BatchScanActivity` 并发识别）。
- **反色二维码 & 超长截图自动增强**（`EnhancedDecoder`）：MLKit 未命中时自动触发 ZXing 反相解码与超长聊天截图重叠切片解码。

### 3. 结果页离线智能分析卡片 (`ScanResultEnhancer` + `SmartAnalyzer` + `TotpHelper`)
- **2FA / TOTP 实时动态验证码**：纯本地 RFC 4226/6238 计算（HMAC-SHA1/256/512，6/8 位），每秒刷新动态口令与剩余秒数倒计时，支持一键复制动态码与保存到本地 2FA 验证器列表（`TotpDialogHelper`）。
- **URL 防钓鱼检测 & 追踪参数净化**：识别明文 HTTP、短链接、纯 IP、Punycode、`.apk`/`.exe` 直链，新增**主域名高亮**（防 `alipay.com.evil.com` 仿冒子域）与**用户自定义域名黑名单**；自动剥离 `utm_*`、`spm`、`fbclid`、`gclid`、`vd_source` 等 30+ 追踪参数。
- **国内快递单号离线识别**：规则推测识别顺丰、京东、圆通、中通、申通、韵达、EMS、极兔、德邦、菜鸟并一键复制单号（零联网）。
- **更多离线结构化卡片**：`vCard` / `MECARD` 名片一键存入通讯录、`VEVENT` 日程一键写入系统日历、`SMSTO:` / `mailto:` / `tel:` 快捷拉起、支付宝直达、Android 10+ Wi-Fi 智能连接、`geo:` 地图直达。
- **技术文本智能格式化/解码**：自动识别 `JSON`、`Base64`、`URL Encoded` 并弹窗格式化/解码查看。
- **纯离线版感知提示**：检测到无 `INTERNET` 权限时显式提示点击将交由系统浏览器打开，并突出「复制干净链接」。

### 4. 二维码美化、多码制工作室 & 海报/批量生码 (`QrStudioActivity`)
- **二维码美化**：6 套配色主题、经典方格 / 圆点风格、H 级 30% 高容错、嵌入应用图标或相册 Logo，导出 1024×1024 PNG。
- **9 大码制全家桶**（复用内置 ZXing，零额外体积）：`Code 128`、`EAN-13`、`Code 39`、`EAN-8`、`UPC-A`、`ITF`、`PDF417`、`DataMatrix`、`Aztec`（含校验位自动补全与输入校验提示）。
- **Wi-Fi 访客卡片海报**（`WifiCardHelper`）：一键渲染 1080×1400 美观可打印卡片海报（可选明文/隐藏密码）。
- **批量生码导出 ZIP**（`BatchGenHelper`）：多行文本（支持 `标签|内容`）后台生成高清 PNG 并打包分享（单批最多 100 条）。

### 5. 高级历史管理、隐私锁与加密备份 (`HistoryProActivity` + `CryptoBackupHelper` + `BiometricLockHelper`)
- **搜索、筛选、收藏、备注、统计分析 & 一键去重**：实时搜索、7 类筛选、收藏置顶、自定义备注、类型分布/Top 5 域名统计、按 `raw` 去重（保留最新与收藏项）。
- **CSV 导出 & AES-256-GCM 加密 JSON 备份恢复**：PBKDF2WithHmacSHA256（100,000 次迭代）+ AES-GCM 口令加密导出/导入，自动兼容旧版明文 JSON 备份。
- **生物识别/锁屏隐私锁**：API 28+ 原生 `BiometricPrompt`（API 24–27 回退 `KeyguardManager`，无锁屏时自动安全放行防锁死）。
- **2FA 验证器弹窗 & 域名黑名单管理**：统一管理本地保存的 `otpauth://` 条目与可疑域名黑名单。
- **深色模式全链路适配**：包含设置页、底栏、全部工具页与桌面小组件（`layout-night` + `drawable-night`）及二维码防反色纯白留白区保护。

---

## 三、工程结构与自动化构建 (CI/CD)

- `app/`：完整可构建的 apktool 工程（含 `smali_classes5/`）。
- `qrfix_src/`：`qrfix` v5 全部 25 个 Java 源码与 `Dex2Smali.java`。
- `tools/build_qrfix.py`：跨平台可复现编译脚本（`JAVA_HOME` + `ANDROID_HOME`）。
- [`.github/workflows/build-release.yml`](.github/workflows/build-release.yml)：已移除硬编码默认密码兜底；配置 `KEYSTORE_BASE64` 时必须同时提供全部签名凭据，未配置正式签名时除非 `workflow_dispatch` 显式勾选 `allow_debug_sign=true` 否则直接失败退出，防止误发测试签名包。

---

## 四、隐私与安全声明

1. **零广告与零遥测**：彻底移除广告 SDK、评分弹窗与反馈逻辑，剥离 WorkManager 开机自启。
2. **物理断网可选**：纯离线版在 `AndroidManifest.xml` 中完全移除 `INTERNET` 与 `ACCESS_NETWORK_STATE` 权限，所有识别、TOTP 计算、防钓鱼分析、参数净化、加密备份与条码生成均 100% 本地完成。
3. **正式签名发布**：使用独立 2048 位 RSA 发布密钥签署，通过 zipalign 对齐与 v2/v3 签名校验；原生 `.so` 均满足 `0x4000`（16 KB）ELF 页对齐。
