set -Eeuo pipefail
cd /p4tv-table2/src/P4LTL-Translator
sha=7a322f35f0c80bf20bc7fcc96f9d1ab77e5fd07a
if [[ ! -f control-plane/p4runtime/proto/p4/config/v1/p4info.proto ]]; then
  curl -fLsS --retry 2 --max-time 120 "https://codeload.github.com/p4lang/p4runtime/tar.gz/$sha" -o /p4tv-table2/cache/p4runtime.tar.gz
  mkdir -p control-plane/p4runtime
  tar -xzf /p4tv-table2/cache/p4runtime.tar.gz --strip-components=1 -C control-plane/p4runtime
fi
cmake -S . -B build -DENABLE_BMV2=OFF -DENABLE_EBPF=OFF -DENABLE_UBPF=OFF -DENABLE_DPDK=OFF -DENABLE_P4TEST=OFF -DENABLE_P4C_GRAPHS=OFF -DENABLE_GTESTS=OFF -DENABLE_P4VERIFY=ON -DENABLE_PROTOBUF_STATIC=OFF -DP4C_USE_GOLD=OFF
cmake --build build --target p4c-translator --parallel 8
