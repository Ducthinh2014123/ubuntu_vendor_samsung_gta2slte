# Ubuntu 24.04 Device Support & Tools — Samsung SM-T385 (`gta2slte`)

Companion repository for [`ubuntu_kernel_samsung_msm8937`](https://github.com/Ducthinh2014123/ubuntu_kernel_samsung_msm8937) (`ubuntu-24.04` branch).

Contains open-source helper configs, firmware extraction script, and the 1-tap Android dual-boot switcher app — **no proprietary firmware blobs are distributed here**.

## Contents

- `scripts/extract-firmware.sh` — pulls `WCNSS_*`, `adsp.*`, `wcnss.*`, and `venus.*` directly from your own SM-T385 via ADB.
- `audio/HiFi.conf` — PipeWire/ALSA UCM config routing audio to the `NXP TFA9890` bottom loudspeaker (requires `qcom,sd-lines = <0>;` in the kernel DTS).
- `apps/VaoUbuntu/` — minimal Android app (`com.t385.vaoubuntu`) that flips `param` byte `0x00` to `0x02` via root (KernelSU/Magisk) and reboots straight into Ubuntu 24.04.

## Extracting Firmware from Your Device

```bash
chmod +x scripts/extract-firmware.sh
./scripts/extract-firmware.sh
```

## Dual-Boot Switch (`param` byte `0x00`)

- `0x01` → **Android / LineageOS 24.0** (`boot`)
- `0x02` → **Ubuntu 24.04** (`recovery` → `lk2nd` → `extlinux.conf` on `cache`)
