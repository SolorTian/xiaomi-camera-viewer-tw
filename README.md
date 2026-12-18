# Xiaomi Camera Viewer TW｜小米監視器台灣雙語版

**非官方開源 Windows 客戶端｜Unofficial open-source Windows client**

[繁體中文](#繁體中文) · [English](#english) · [原始專案 / Upstream](https://github.com/lubos-hnanicek/xiaomi-camera-viewer) · [Releases](https://github.com/SolorTian/xiaomi-camera-viewer-tw/releases) · [Issues](https://github.com/SolorTian/xiaomi-camera-viewer-tw/issues)

> 目前為基於上游 v0.7.13 的開發／測試版，並非小米官方軟體。此版本的 Windows 完整編譯與新款實機功能仍須驗證。 / Development snapshot based on upstream v0.7.13; not an official Xiaomi product. Full Windows build and newer-model hardware validation are still pending.

## 繁體中文

### 功能與修改

- 台灣小米帳號地域（tw），使用台灣雲端 API 進行登入與設備清單。
- 繁體中文／英文可切換，預設繁中，語言設定會保存。
- 多攝影機即時監看、單格／多格顯示、錄影至電腦、監聽音訊及自動重連（依機型）。
- 支援部分機型的 microSD 記憶卡回放及片段匯出；這與電腦本機錄影不同。
- C701 Pro（xiaomi.camera.083ae2）實驗性雲台、變焦及部分 MIoT 設定介面。
- FFmpeg 依賴下載修正：原固定下載找不到時可採用經發布方 SHA-256 驗證的 LGPL shared 9.1 備援。備援不保證可重現固定版本。
- 新設定預設關閉自動更新，更新來源改為本專案，避免覆蓋為上游原版。

### 相容性及限制

| 機型 | 即時監看 | 雲台／設定 | 攝影機記憶卡回放 |
| --- | --- | --- | --- |
| CW500（雙鏡頭） | 先前台灣版實際可用 | 上游支援，依功能與韌體 | 上游支援雙鏡頭；第二鏡頭需先下載片段 |
| C500 Dual | 先前台灣版使用者回報即時畫面可用；雙鏡頭實作仍屬暫定 | 部分設定，依實際模型 ID | 尚未支援 |
| C701 Pro | 先前台灣版使用者回報畫面可用 | **實驗性，尚未實機驗證成功** | 尚未支援 |
| CW400、C400、C301、C701、全球版 CW300 | 上游有支援；台灣改版未逐一測試 | 依機型而異 | 上游有支援，並非所有韌體均已驗證 |
| CW501D、CW700S 等其他機型 | 暫定／依上游與韌體 | 未全面驗證 | 不保證可用 |

**重要限制：**

1. PC 與攝影機需在同一區域網路／子網路。**不支援直接異地觀看、外網遠端 P2P、中繼或雲端錄影回放。** 小米雲端用於登入、取設備及必要的連線／設備設定資料，影像由本地網路傳輸。
2. 主要支援 CS2 傳輸，較舊 TUTK 機型或其他協議可能無法使用；台灣伺服器並不代表所有台灣販售機型都相容。
3. 記憶卡回放不能暫停或在片段中任意定位，只能跳至片段起點；部分鏡頭需等待下載。片段匯出、速度與完整性依韌體及網路狀況而異，不能取代重要錄影的備份。
4. 單向監聽，**不支援雙向語音對講**；亦不保證所有型號的音訊、變焦、品質選擇、AI 追蹤或其他設定功能。
5. 中文化涵蓋主要操作介面，裝置名稱、診斷、部分技術錯誤與上游內容仍可能使用英文。需 Windows 中文字型（微軟正黑體優先），缺少時會回退英文。
6. 本專案僅提供 Windows 原生客戶端；目前主要面向 x64，ARM64 構建保留但未經台灣版實機驗證。未提供 macOS、Linux、iOS 或 Android 版本。
7. 登入受小米帳戶、地區、驗證碼、兩步驗證及服務變動影響；更新韌體或 API 可能使部分功能停止。不是官方支援產品，沒有可用性或資料保存保證。
8. 早期台灣版的實機結果不等於本次整合版已測試成功。現有 C++ 翻譯表與模型判斷測試已在隔離環境執行；完整 Windows 建置、中文字型顯示及 C701 Pro 實機需另行驗證。

### 安裝／建置

- 若 [Releases](https://github.com/SolorTian/xiaomi-camera-viewer-tw/releases) 未有 Windows ZIP，代表尚未發布可下載執行檔。不要把 Source code ZIP 誤當成已編譯軟體。
- 開發者可從 **Code → Download ZIP** 下載原始碼；解壓至有寫入權限的資料夾（如 `C:\\XiaomiViewerTW`），避免直接在 Program Files 開發。
- 安裝 Git、Visual Studio 2026 的 C++ 桌面開發工具、Go（符合 `bridge/go.mod`）、WinLibs POSIX UCRT、CMake、Ninja。參考 [上游完整建置說明](README.upstream.md)。
- 執行 `Build-Taiwan-x64.cmd`，它會下載依賴、編譯並將 ZIP 放在 `dist`。已有依賴時可執行 `Rebuild-TW-Bilingual.cmd`。
- 若搬移源碼後發生 CMakeCache 路徑不符，先關閉程式，只刪除源碼資料夾內的 `build/msvc` 建置快取，再重新執行建置；保留帳號設定、錄影及舊版 dist。
- 啟動 `XiaomiViewer.exe`，選擇台灣地區，使用自己的小米帳號登入。上方「語言 / Language」選擇繁體中文或 English。

### 隱私、安全及授權

帳號登入及設定由小米伺服器處理，Windows DPAPI 加密本機登入 Token，影像及錄影不由本專案上傳。不要在公開 Issue 或 GitHub 上傳帳號 Token、密碼、設備 ID、MAC、IP、家庭監控畫面或未清理的診斷檔；僅用於你有權管理的攝影機。格式化記憶卡等設備設定可能造成錄影遺失，請先備份。

MIT 授權基於 [lubos-hnanicek/xiaomi-camera-viewer v0.7.13](https://github.com/lubos-hnanicek/xiaomi-camera-viewer/releases/tag/v0.7.13)，保留原作者及第三方授權。查看 [LICENSE](LICENSE)、[第三方聲明](THIRD-PARTY-NOTICES.md)、[原始上游 README](README.upstream.md)。本專案非小米官方，也無小米背書。

---

## English

### Features and Taiwan modifications

- Taiwan (tw) Xiaomi Home account region and regional cloud API for login/device discovery.
- Switchable Traditional Chinese and English interface; Traditional Chinese is the default and the preference persists.
- Multi-camera live view, one-tile/grid layouts, local PC recording, one-way audio monitoring and reconnection (model-dependent).
- On-camera microSD playback and clip export for supported models; separate from PC recordings.
- Experimental pan/tilt, zoom and selected MIoT settings for C701 Pro (xiaomi.camera.083ae2).
- FFmpeg dependency fallback to a publisher-checksum-verified LGPL shared 9.1 asset if the pinned asset returns 404; rolling fallback is not reproducible.
- Automatic update checks default to off for new configurations; updates target this Taiwan repository, not upstream.

### Compatibility and limitations

| Model | Live view | PTZ/settings | On-camera SD playback |
| --- | --- | --- | --- |
| CW500 (dual-lens) | Working on the earlier Taiwan build | Upstream support; firmware-dependent | Both lenses supported upstream; second lens downloads segments first |
| C500 Dual | Live video reported on earlier TW build; dual-feed implementation remains provisional | Selected model-specific settings | Not supported |
| C701 Pro | Live video reported on earlier TW build | **Experimental; not validated on physical hardware** | Not supported |
| CW400, C400, C301, C701, global CW300 | Upstream support; not individually retested in TW edition | Model-dependent | Upstream support; firmware coverage varies |
| CW501D, CW700S and other models | Provisional/model-dependent | Not comprehensively validated | Not guaranteed |

**Important limitations:**

1. PC and cameras must be on the same local network/subnet. **No direct remote viewing, internet P2P relay or cloud recording playback.** Cloud services are used for sign-in, device list, connection metadata and camera settings; video is delivered locally.
2. CS2 transport is the main supported protocol. Older TUTK or other transports may not work. Taiwan-region login does not guarantee support for every Taiwan-market camera.
3. On-camera SD playback cannot pause or seek within a clip; playback starts at clip boundaries. Some lenses must download segments first. Clip export, transfer speed and completeness depend on camera firmware and network; keep independent backups of important footage.
4. Audio monitoring is one-way; **no two-way talkback**. Zoom, quality selection, AI tracking, audio and settings vary by model.
5. Main UI is bilingual; device names, some technical errors, diagnostics and legacy documentation can remain in English. Traditional Chinese requires a suitable Windows font (Microsoft JhengHei preferred); otherwise English is used.
6. Native Windows client, primarily x64. ARM64 build definitions are retained but the Taiwan edition is not hardware-validated on ARM64. No macOS, Linux, iOS or Android application.
7. Xiaomi account login, region, captcha, MFA, API and firmware changes can affect operation. No official support or guarantees of availability or data preservation.
8. Prior hardware reports are for earlier TW builds, not this combined snapshot. Isolated C++ localization and camera-model checks were exercised; the full Windows build, font rendering and C701 Pro hardware require validation.

### Install / build

- If [Releases](https://github.com/SolorTian/xiaomi-camera-viewer-tw/releases) does not contain a Windows ZIP, a compiled release is not yet available. A source ZIP is not an executable package.
- Download the source via **Code → Download ZIP** and extract to a writable development directory (e.g. `C:\\XiaomiViewerTW`).
- Install Git, Visual Studio 2026 Desktop development with C++, Go as specified in `bridge/go.mod`, WinLibs POSIX UCRT, CMake and Ninja. See [upstream build documentation](README.upstream.md).
- Run `Build-Taiwan-x64.cmd` to fetch dependencies, build and package to `dist`. With dependencies already present, run `Rebuild-TW-Bilingual.cmd`.
- If moving the source causes a CMakeCache path mismatch, close the viewer, remove only its generated `build/msvc` directory and rebuild. Keep recordings, account configuration and prior working packages.
- Run `XiaomiViewer.exe`, select Taiwan and sign in with your own Xiaomi account; use the **Language** menu to switch languages.

### Privacy / security / licensing

Xiaomi handles account sign-in and settings. Local sign-in tokens are encrypted with Windows DPAPI. The viewer does not upload recordings. Never publish credentials, tokens, device IDs, MAC/IP addresses, private camera footage or unredacted logs/diagnostics. Only use cameras you are authorized to manage. Back up footage before using destructive device settings such as SD formatting.

This is an unofficial MIT-licensed adaptation of [lubos-hnanicek/xiaomi-camera-viewer v0.7.13](https://github.com/lubos-hnanicek/xiaomi-camera-viewer/releases/tag/v0.7.13). Original copyrights and third-party notices remain intact. See [LICENSE](LICENSE), [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md) and [original upstream README](README.upstream.md). Not affiliated with or endorsed by Xiaomi.
