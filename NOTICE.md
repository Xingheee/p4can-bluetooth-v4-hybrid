# Notice / provenance

This project is an unofficial integration patch. It derives from **P4-CAN / P4can-No-Reboot**
by **baicyber** (firmware, official iOS and Android apps, and the official UI update 147).

- iOS base: official `P4-CAN-v4.0.07-unsigned.ipa` (SHA-256 `6cfbd2f0…72127`)
- Android base: official `P4-CAN-Android-v4.0.07.apk` (internally 4.0.10/50; SHA-256 `59d96a55…3eca`)
- UI page: `p4-ui-update(13).json` payload 147, extracted HTML SHA-256 `f17dcd6d…ffd`
- Latest firmware reference: `P4can-No-Reboot-v3.29.3-rmparkbelt-rev3-32m-ota.bin` SHA-256 `38d38473…54e06`

The official app binaries, app UI page, and firmware HTML are **not relicensed by this patch**.
Only the added Wi-Fi bridge (`P4WiFiBridge` iOS framework / Android helper), UI glue code, and
build/test scripts are original to this repository. See `docs/PROVENANCE.md` for the full
hash list. Do not redistribute the patched binaries without complying with the original
author's terms; this repository has no affiliation with or endorsement by the original author.
