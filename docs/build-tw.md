# 原始碼建置 / Building from source

## 繁體中文

下載原始碼至可寫入的開發資料夾，安裝 Git、Visual Studio 2026 C++ 桌面開發工具、Go（符合 bridge/go.mod）、WinLibs POSIX UCRT、CMake、Ninja。執行 `Build-Taiwan-x64.cmd`；已有依賴時可執行 `Rebuild-TW-Bilingual.cmd`。完成後開啟 dist 內的 ZIP。搬移源碼後若 CMakeCache 路徑不符，只刪除生成的 build/msvc 快取再編譯，保留錄影及帳號設定。

## English

Install Git, Visual Studio 2026 Desktop development with C++, Go as specified in bridge/go.mod, WinLibs POSIX UCRT, CMake and Ninja. Extract the source into a writable folder and run `Build-Taiwan-x64.cmd` or `Rebuild-TW-Bilingual.cmd` when dependencies are already installed. Packages are output to dist. After moving the source, clear only the generated build/msvc directory if CMake reports a cache path mismatch.

See [original technical documentation](../README.upstream.md) for further details.
