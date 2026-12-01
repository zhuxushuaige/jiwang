set -Eeuo pipefail
cd /p4tv-table2/cache
export TMPDIR=/tmp
export DEBIAN_FRONTEND=noninteractive
apt-get -o Acquire::Retries=2 -o Dpkg::Use-Pty=0 install -y --no-install-recommends libprotobuf-dev protobuf-compiler automake libtool zip libboost-filesystem-dev python3-ply time || {
  command -v protoc
  command -v zip
  test -f /usr/include/google/protobuf/message.h
  test -x /usr/bin/time
}
apt-get download openjdk-21-jdk-headless=21.0.13.1+2-1~24.04.1
dpkg-deb -x openjdk-21-jdk-headless_*_amd64.deb /
MAVEN_URL=https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/3.9.11/apache-maven-3.9.11-bin.tar.gz
curl -fLsS --retry 2 --max-time 120 "$MAVEN_URL" -o maven.tar.gz
expected=$(curl -fLsS --retry 2 --max-time 30 "$MAVEN_URL.sha512")
printf '%s  maven.tar.gz\n' "${expected%% *}" | sha512sum -c -
mkdir -p ../tools
tar xzf maven.tar.gz -C ../tools
