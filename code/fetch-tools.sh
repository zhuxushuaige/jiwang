set -Eeuo pipefail
T=/root/autodl-pvt-A40-hdd-1/procurator-sigcomm26/noble/p4tv-table2
fetch() {
  local name=$1 sha
  sha=$(timeout 30 git ls-remote "https://github.com/NV-ThuFV/$name.git" HEAD | cut -f1)
  [[ $sha =~ ^[a-f0-9]{40}$ ]]
  printf '%s %s\n' "$name" "$sha"
  curl --connect-timeout 15 --max-time 360 --retry 2 -fLsS "https://codeload.github.com/NV-ThuFV/$name/tar.gz/$sha" -o "$T/cache/$name.tar.gz.part"
  gzip -t "$T/cache/$name.tar.gz.part"
  mkdir -p "$T/src/$name"
  tar -xzf "$T/cache/$name.tar.gz.part" --strip-components=1 --no-same-owner -C "$T/src/$name"
  mv "$T/cache/$name.tar.gz.part" "$T/cache/$name.tar.gz"
  printf '%s\n' "$sha" > "$T/src/$name/.source-revision"
}
fetch P4LTL-Translator &
translator=$!
fetch P4LTL-Validator &
validator=$!
fetch P4TV &
demo=$!
wait "$translator"
wait "$validator"
wait "$demo"
