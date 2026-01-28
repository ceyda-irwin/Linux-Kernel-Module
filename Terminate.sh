#!/bin/bash
set -e

# Script'in bulunduğu klasöre cd yap
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

IMAGE="${SCRIPT_DIR}/storage_machine.img"
MOUNTPOINT="${SCRIPT_DIR}/bmachine_mount"
STATE_FILE="${SCRIPT_DIR}/.bmachine_loopdev"

echo ">>> Terminate: storage_machine.img bağlantısı kesiliyor..."

# 1) Mount edilmişse unmount et
if grep -q " $MOUNTPOINT " /proc/mounts; then
    echo ">>> $MOUNTPOINT unmount ediliyor..."
    sudo umount "$MOUNTPOINT"
else
    echo ">>> $MOUNTPOINT şu anda mount değil."
fi

# 2) Loop device'ı detach et
LOOPDEV=""
if [ -f "$STATE_FILE" ]; then
    LOOPDEV=$(cat "$STATE_FILE")
fi

if [ -n "$LOOPDEV" ]; then
    echo ">>> Loop device detach ediliyor: $LOOPDEV"
    sudo losetup -d "$LOOPDEV" || echo ">>> Uyarı: $LOOPDEV detach edilemedi (belki zaten detach)."
else
    echo ">>> Kayıtlı loop device yok, losetup çıktısından imajı arıyorum..."
    DEV=$(sudo losetup -a | grep "storage_machine.img" | cut -d: -f1 || true)
    if [ -n "$DEV" ]; then
        echo ">>> Bulunan loop device: $DEV, detach ediliyor..."
        sudo losetup -d "$DEV" || echo ">>> Uyarı: $DEV detach edilemedi."
    else
        echo ">>> Herhangi bir loop device bulunamadı."
    fi
fi

# 3) /dev/bmachine'i sil
if [ -e /dev/bmachine ]; then
    echo ">>> /dev/bmachine siliniyor..."
    sudo rm -f /dev/bmachine
fi

# 4) State dosyasını sil
rm -f "$STATE_FILE"

echo ">>> Terminate tamam."
