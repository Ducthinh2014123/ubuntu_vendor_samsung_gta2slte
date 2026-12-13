#!/usr/bin/env bash
set -euo pipefail

# Extract device-specific Wi-Fi calibration and remoteproc firmware
# directly from your own Samsung SM-T385 (gta2slte) running Android via ADB.

OUT_DIR="${1:-./extracted-firmware}"
mkdir -p "$OUT_DIR/wlan/prima" "$OUT_DIR/qcom"

echo "[1/3] Checking ADB device..."
adb wait-for-device
adb root >/dev/null 2>&1 || true

echo "[2/3] Pulling WCNSS Wi-Fi config & NV calibration..."
for f in WCNSS_qcom_wlan_nv.bin WCNSS_cfg.dat WCNSS_wlan_dictionary.dat WCNSS_qcom_cfg.ini; do
    adb pull "/vendor/firmware/wlan/prima/$f" "$OUT_DIR/wlan/prima/$f" || \
    adb pull "/system/vendor/firmware/wlan/prima/$f" "$OUT_DIR/wlan/prima/$f" || \
    echo "  WARN: could not pull $f"
done

echo "[3/3] Pulling remoteproc firmware (wcnss, adsp, venus) from /vendor/firmware-modem/image/..."
for prefix in wcnss adsp venus; do
    adb shell "ls /vendor/firmware-modem/image/${prefix}.* 2>/dev/null" | tr -d '\r' | while read -r path; do
        [ -n "$path" ] && adb pull "$path" "$OUT_DIR/qcom/$(basename "$path")"
    done
done

echo "Done! Firmware saved to: $OUT_DIR"
echo "Copy into your Ubuntu rootfs:"
echo "  sudo cp -v $OUT_DIR/wlan/prima/* <ROOTFS>/lib/firmware/wlan/prima/"
echo "  sudo cp -v $OUT_DIR/qcom/* <ROOTFS>/lib/firmware/"
