# Xiaomi Camera Viewer TW｜小米攝影機台灣雙語版

**在 Windows 電腦上輕鬆監看小米智慧攝影機。**  
A native Windows viewer for Xiaomi smart cameras, with Taiwan-region sign-in and a bilingual interface.

[繁體中文](#繁體中文) · [English](#english) · [下載 / Download](https://github.com/SolorTian/xiaomi-camera-viewer-tw/releases) · [問題回報 / Issues](https://github.com/SolorTian/xiaomi-camera-viewer-tw/issues)

![Multi-camera view](docs/screenshot.jpg)

## 繁體中文

### 主要功能

- 台灣地區小米帳號登入，支援繁體中文與英文即時切換。
- 多台攝影機同步即時監看，單畫面及多宮格切換。
- 雙鏡頭攝影機獨立畫面、雲台方向控制、變焦及攝影機設定（依機型）。
- 電腦本機錄影、音訊監聽、記憶卡回放及影片片段儲存。
- 自動重新連線、視窗置頂與硬體影像解碼。
- 免安裝 Windows x64 版，無須 Docker、WSL 或自行編譯。

### 支援機型

| 機型 | 即時監看 | 記憶卡回放 |
| --- | --- | --- |
| CW400 | ✓ | ✓ |
| CW500（雙鏡頭） | ✓ | ✓ |
| C400 | ✓ | ✓ |
| C301 | ✓ | ✓ |
| C701 | ✓ | ✓ |
| CW300（全球版） | ✓ | ✓ |
| C500 Dual | ✓ | — |
| C701 Pro | ✓ | — |
| 雲台版 2K Pro（chuangmi.camera.021a04） | ✓ | ✓ |
| CW501D、CW700S | 測試支援 | 依機型 |

> 雲台、變焦、雙鏡頭、音訊與設定選項依機型及韌體而異。C701 Pro 雲台控制目前為實驗性功能。CW500 第二鏡頭回放需等待片段下載。雲台版 2K Pro 支援片段內任意秒數定位、暫停、1x／4x／16x 倍速及事件類型標示。

### 下載與使用

1. 前往 **[Releases 下載 Windows x64 ZIP](https://github.com/SolorTian/xiaomi-camera-viewer-tw/releases)**。
2. 將 ZIP 完整解壓縮至資料夾，雙擊 `XiaomiViewer.exe`。
3. 選擇台灣地區，登入自己的小米帳號，加入要監看的攝影機。
4. 在上方「語言 / Language」選擇繁體中文或 English。

若最新預覽版尚在打包，可從 [Actions 編譯紀錄](https://github.com/SolorTian/xiaomi-camera-viewer-tw/actions/runs/50295570499) 下載已通過測試的 x64 Artifact（需登入 GitHub）。

### 使用須知

- 電腦與攝影機須位於同一區域網路／子網路；目前不提供異地遠端監看、雙向語音對講及雲端錄影回放。
- 記憶卡回放以片段為單位，多數機型不能在片段內任意跳轉（雲台版 2K Pro 除外）。舊款 TUTK 傳輸協議或不同韌體可能不完全相容。
- Windows x64 預覽版已通過自動編譯及測試，實際功能仍依攝影機而異；部分技術訊息保留英文。程式尚未數位簽署。

### 隱私與安全

影像由區域網路傳輸，帳號驗證由小米伺服器處理，登入 Token 以 Windows DPAPI 加密儲存在本機。不會由本專案上傳監控影片。請只使用你有權管理的攝影機；公開回報問題前，請移除帳號、設備識別資料及私人監控畫面。

## English

### Features

- Xiaomi account sign-in for the Taiwan region; switch between Traditional Chinese and English.
- Multi-camera live view, single-view and multi-tile layouts.
- Independent dual-lens views, pan/tilt, zoom and camera settings (model-dependent).
- Local PC recording, audio monitoring, microSD playback and clip export.
- Automatic reconnection, always-on-top mode and hardware video decoding.
- Portable Windows x64 app — no Docker, WSL or local compilation required.

### Supported cameras

| Model | Live view | microSD playback |
| --- | --- | --- |
| CW400 | ✓ | ✓ |
| CW500 (dual-lens) | ✓ | ✓ |
| C400 | ✓ | ✓ |
| C301 | ✓ | ✓ |
| C701 | ✓ | ✓ |
| CW300 (Global) | ✓ | ✓ |
| C500 Dual | ✓ | — |
| C701 Pro | ✓ | — |
| 2K Pro PTZ (chuangmi.camera.021a04) | ✓ | ✓ |
| CW501D, CW700S | Provisional | Model-dependent |

> PTZ, zoom, dual-lens functions, audio and settings vary by model and firmware. C701 Pro PTZ is experimental. CW500 second-lens playback requires a segment download. The 2K Pro PTZ supports in-clip seeking, pause, 1x/4x/16x playback and event-type labels.

### Download and use

1. Download the Windows x64 ZIP from **[Releases](https://github.com/SolorTian/xiaomi-camera-viewer-tw/releases)**.
2. Extract the complete ZIP and run `XiaomiViewer.exe`.
3. Select Taiwan, sign in with your own Xiaomi account and add cameras.
4. Switch languages using the **Language** menu.

If the newest preview is still being packaged, the tested x64 artifact is available in the [Actions build run](https://github.com/SolorTian/xiaomi-camera-viewer-tw/actions/runs/50295570499) (GitHub sign-in required).

### Notes

- PC and cameras must share a local network/subnet. Direct remote viewing, two-way talkback and cloud recording playback are not currently available.
- microSD playback uses clip boundaries rather than arbitrary in-clip seeking on most models (the 2K Pro PTZ can seek within a clip). Older TUTK transports and different firmware may affect compatibility.
- The Windows x64 preview has passed automated builds and tests; device behavior varies. Some technical messages remain in English. The application is unsigned.

### Privacy

Video travels over the local network. Xiaomi handles sign-in and Windows DPAPI protects stored tokens. The project does not upload footage. Use only cameras you are authorized to manage and redact private information before filing issues.

---

## 開發與授權 / Development & License

- 原始碼建置 / Build from source: [Developer instructions](docs/build-tw.md)
- MIT License · [LICENSE](LICENSE) · [Third-party notices](THIRD-PARTY-NOTICES.md)
- 基於 / Based on [Xiaomi Camera Viewer v0.7.13](https://github.com/lubos-hnanicek/xiaomi-camera-viewer/releases/tag/v0.7.13). 詳細技術文件 / Detailed technical documentation: [Original README](README.upstream.md).

本專案為非官方開源軟體，與小米公司無隸屬或背書關係。  
An independent open-source project, not affiliated with or endorsed by Xiaomi.
