# Ubuntu 24.04 Server Device Support & Tools — Samsung SM-T385 (`gta2slte`)

Companion repository for [`ubuntu_kernel_samsung_msm8937`](https://github.com/Ducthinh2014123/ubuntu_kernel_samsung_msm8937) (`ubuntu-24.04-server` branch).

Contains open-source helper configs, firmware extraction script, triple-boot switchers, and the 1-tap Android dual-boot switcher app — **no proprietary firmware blobs are distributed here**.

## Contents

- `scripts/extract-firmware.sh` — pulls `WCNSS_*`, `adsp.*`, `wcnss.*`, and `venus.*` directly from your own SM-T385 via ADB.
- `scripts/to-kde` — switches `cache/extlinux/extlinux.conf` to **Ubuntu 24.04 KDE Plasma** (`LABEL=kde-root`) and reboots (POSIX `'\002'`).
- `scripts/to-gnome` — switches `cache/extlinux/extlinux.conf` to **Ubuntu 24.04 GNOME** (`LABEL=gnome-root`) and reboots (POSIX `'\002'`).
- `scripts/to-server` — switches `cache/extlinux/extlinux.conf` to **Ubuntu 24.04 Server** (`LABEL=server-root`) and reboots.
- `scripts/to-desktop` — switches `cache/extlinux/extlinux.conf` back to **Ubuntu 24.04 Desktop** and reboots.
- `audio/HiFi.conf` — PipeWire/ALSA UCM config routing audio to the `NXP TFA9890` bottom loudspeaker (requires `qcom,sd-lines = <0>;` in the kernel DTS).
- `apps/VaoUbuntu/` — minimal Android app (`com.t385.vaoubuntu`) that flips `param` byte `0x00` to `0x02` via root (KernelSU/Magisk) and reboots straight into Ubuntu 24.04.

## Extracting Firmware from Your Device

```bash
chmod +x scripts/extract-firmware.sh
./scripts/extract-firmware.sh
```

## Triple-Boot Switch (`param` byte `0x00` + `cache/extlinux`)

- `0x01` → **Android / LineageOS 24.0** (`boot`)
- `0x02` → **Ubuntu 24.04** (`recovery` → `lk2nd` → `extlinux.conf` on `cache`)
  - `sudo to-server` → **Ubuntu 24.04 Server** (`mmcblk1p3`, `LABEL=server-root`)
  - `sudo to-desktop` → **Ubuntu 24.04 Desktop** (`mmcblk1p2`, `LABEL=ubuntu-root`)
