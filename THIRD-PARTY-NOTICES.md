# Third-party notices

Xiaomi Camera Viewer includes and links against the following components.

## go2rtc

The Xiaomi MISS/CS2 protocol implementation under `bridge/internal/` is derived
from [go2rtc](https://github.com/AlexxIT/go2rtc) by Alexey Khit, at revision
`v1.9.14`. Used under the MIT license, a copy of which is at
`bridge/internal/LICENSE.go2rtc`. `bridge/NOTICE.md` records precisely which
files were taken and how they were modified.

## Dear ImGui

[Dear ImGui](https://github.com/ocornut/imgui) by Omar Cornut, version
`v1.93.0-docking`, is compiled into the executable. MIT license.

That is the `docking` branch's tag of the same release rather than the one on
`master`. Multi-viewport support exists only on that branch, and it is what lets
the help and log windows be dragged out of the application and become windows of
their own. The docking feature itself is left switched off.

## UI fonts

The optional ProggyVector UI font at
`third_party/proggyvector/ProggyVector-Regular.ttf` is ProggyVector Regular by
Tristan Grimmer, based on Hack by Source Foundry Authors and Bitstream Vera Sans
Mono by Bitstream, Inc. The complete upstream license and attribution text is
included in `LICENSE.PROGGYVECTOR.txt`.

Dear ImGui also embeds the optional bitmap ProggyClean UI font by Tristan
Grimmer under the MIT license. The application uses that embedded copy, so it
does not need a separate runtime font file.

## FFmpeg

Video decoding uses [FFmpeg](https://ffmpeg.org/) 9.x, specifically
`libavcodec`, `libavformat`, `libavutil` and `libswresample`. The shipped
binaries are the LGPL-2.1-or-later configuration from the
[BtbN builds](https://github.com/BtbN/FFmpeg-Builds), linked **dynamically** as
separate DLLs. A copy of the license is included as `LICENSE.LGPL-2.1.txt`.

The pinned x64 artefact is
`ffmpeg-n9.0.2-62-gac1c6e003f-win64-lgpl-shared-9.0.zip`; the ARM64 artefact is
`ffmpeg-n9.0.2-62-gac1c6e003f-winarm64-lgpl-shared-9.0.zip`. Both come from the
`autobuild-2026-11-23-12-43` release and are downloaded by
`scripts/fetch-deps.ps1`, which verifies their architecture-specific SHA-256
hashes before extraction. That release records the build configuration, and
If the pinned asset returns HTTP 404, the Taiwan build script may select a rolling 9.1 LGPL shared asset and verify its published SHA-256. This fallback is not bit-for-bit reproducible. The actual release asset and its corresponding source must be identified when distributing a binary. FFmpeg's own source is at
<https://ffmpeg.org/download.html>.

Because the linkage is dynamic and the libraries are shipped unmodified as
replaceable DLLs, the LGPL's relinking requirement is satisfied: you may swap in
your own build of the same FFmpeg version.

No GPL-licensed FFmpeg components are included.

## nlohmann/json

[nlohmann/json](https://github.com/nlohmann/json) by Niels Lohmann, version
`v3.12.0`, header-only. MIT license.

## Go standard library and golang.org/x/crypto

The bridge is built with the [Go](https://go.dev/) toolchain and uses
`golang.org/x/crypto` for Curve25519 and ChaCha20. Both are distributed under
the BSD 3-Clause license.

## Windows components

Direct3D 11, DXGI, the Windows Imaging Component and the Data Protection API are
part of Windows and are used through their public APIs.

## Trademarks

Xiaomi, Mi Home and related names are trademarks of Xiaomi Corporation. This
project is an independent work and is not affiliated with, endorsed by, or
supported by Xiaomi.
