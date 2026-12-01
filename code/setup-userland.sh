set -Eeuo pipefail
W=/root/autodl-pvt-A40-hdd-1/procurator-sigcomm26
R=$W/noble
export TMPDIR=$W/tmp
status() { printf '%s %s\n' "$(date -Is)" "$*" | tee -a "$W/status.log"; }
trap 'rc=$?; status "FAILED rc=$rc line=$LINENO"; exit "$rc"' ERR
status "Preparing Ubuntu 24.04 userland"
cd "$W/cache"
BASE=https://cdimage.ubuntu.com/ubuntu-base/releases/24.04/release
ARCHIVE=ubuntu-base-24.04.5-base-amd64.tar.gz
if [[ ! -f $ARCHIVE ]]; then
  curl --retry 3 --connect-timeout 15 --max-time 240 -fL "$BASE/$ARCHIVE" -o "$ARCHIVE.part"
  mv "$ARCHIVE.part" "$ARCHIVE"
fi
printf '%s  %s\n' e77b6f10c2590cef872b33ee9f635a0e3fd1f57fb074c0e52b5c7f56147a0c86 "$ARCHIVE" | sha256sum -c -
if [[ ! -f "$R/.base-extracted" ]]; then
  mkdir -p "$R"
  tar --numeric-owner -xzf "$ARCHIVE" -C "$R"
  touch "$R/.base-extracted"
fi
cp -L /etc/resolv.conf "$R/etc/resolv.conf"
for spec in 'null 1 3' 'zero 1 5' 'full 1 7' 'random 1 8' 'urandom 1 9' 'tty 5 0'; do
  read -r name major minor <<< "$spec"
  if [[ ! -e "$R/dev/$name" ]]; then
    mknod -m 666 "$R/dev/$name" c "$major" "$minor"
  fi
done
chroot "$R" /bin/bash -c 'cat /etc/os-release; test "$(head -c 1 /dev/zero | wc -c)" = 1'
status "Installing build and solver dependencies inside the data disk"
chroot "$R" /usr/bin/env TMPDIR=/tmp DEBIAN_FRONTEND=noninteractive /bin/bash -eu -c '
apt-get -o Acquire::Retries=3 -o Acquire::http::Timeout=25 update
apt-get -o Acquire::Retries=3 -o Acquire::http::Timeout=25 -o Dpkg::Use-Pty=0 install -y --no-install-recommends ca-certificates curl unzip git cmake build-essential pkg-config bison flex libfl-dev libgc-dev libgmp-dev libboost-dev libboost-iostreams-dev libboost-graph-dev openjdk-21-jre-headless python3 python3-venv z3
java -version
python3 --version
z3 --version
'
status "Toolchain packages ready"
