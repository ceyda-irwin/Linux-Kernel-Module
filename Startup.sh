#!/bin/bash
set -e

# Script'in bulunduğu klasöre cd yap (nereden çağrılırsa çağrılsın düzgün çalışsın)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

IMAGE="${SCRIPT_DIR}/storage_machine.img"
MOUNTPOINT="${SCRIPT_DIR}/bmachine_mount"
STATE_FILE="${SCRIPT_DIR}/.bmachine_loopdev"

echo ">>> Startup: storage_machine.img hazırlanıyor..."

# 1) 10MB'lik ext4 imaj dosyasını oluştur (yoksa)
if [ ! -f "$IMAGE" ]; then
    echo ">>> Disk imajı yok, oluşturuluyor: $IMAGE"
    dd if=/dev/zero of="$IMAGE" bs=1M count=10
    sudo mkfs.ext4 -F "$IMAGE"
else
    echo ">>> Disk imajı zaten var: $IMAGE"
fi

# 2) Mount noktası klasörünü hazırla
sudo mkdir -p "$MOUNTPOINT"

# Eğer zaten mount edilmişse tekrar uğraşma
if grep -q " $MOUNTPOINT " /proc/mounts; then
    echo ">>> $MOUNTPOINT zaten mount edilmiş."
    exit 0
fi

# 3) Boş bir loop device bul ve imajı oraya bağla
echo ">>> Loop device aranıyor ve imaja bağlanıyor..."
LOOPDEV=$(sudo losetup -f --show "$IMAGE")
echo ">>> Kullanılan loop device: $LOOPDEV"

# Hangi loop kullanıldığını Terminate.sh için sakla
echo "$LOOPDEV" > "$STATE_FILE"

# 4) /dev/bmachine block device'ını oluştur (loop dev ile aynı major/minor)
if [ ! -e /dev/bmachine ]; then
    major_hex=$(stat -c '%t' "$LOOPDEV")
    minor_hex=$(stat -c '%T' "$LOOPDEV")
    major=$((16#$major_hex))
    minor=$((16#$minor_hex))

    echo ">>> /dev/bmachine oluşturuluyor (major=$major, minor=$minor)..."
    sudo mknod /dev/bmachine b "$major" "$minor"
else
    echo ">>> /dev/bmachine zaten var."
fi

# 5) /dev/bmachine'i mount et
echo ">>> /dev/bmachine, $MOUNTPOINT içine mount ediliyor..."
sudo mount /dev/bmachine "$MOUNTPOINT"

echo ">>> Startup tamam. Mount noktası: $MOUNTPOINT"
echo ">>> İmajın içine koymak istediğin dosyaları buraya kopyalayabilirsin."
