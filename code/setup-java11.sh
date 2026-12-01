set -Eeuo pipefail
cd /p4tv-table2/cache
apt-get download openjdk-11-jdk-headless=11.0.33.1+1-1ubuntu1~24.04.1 openjdk-11-jre-headless=11.0.33.1+1-1ubuntu1~24.04.1
for package in openjdk-11-*_amd64.deb; do dpkg-deb -x "$package" /; done
