set -Eeuo pipefail
variant=$1
base=/p4tv-table2/results/table2-remaining/X1/p4tv/safety-reconstruction
out="$base/$variant"
u=/procurator/.tmp/procurator/toolchains/gemcutter/UGemCutter-linux
conf=/procurator/src/dslc/toolchain/ultimate
export JAVA_HOME=/usr/lib/jvm/java-21-openjdk-amd64
export LD_LIBRARY_PATH="$JAVA_HOME/lib:$JAVA_HOME/lib/server"
export JAVA_TOOL_OPTIONS="-XX:ActiveProcessorCount=1 -Duser.home=$out"
export PATH="$u:$JAVA_HOME/bin:$PATH"
cd "$out"
cmd=( "$u/Ultimate" -data "$out/workspace" -tc "$conf/toolchains/ReachSafety.xml" -s "$conf/settings/gemcutter/base/ReachSafety-32bit-GemCutter-ALL.epf" -i "$out/model.bpl" )
printf '%q ' "${cmd[@]}" > verify.command
printf '\n' >> verify.command
rc=0
/usr/bin/time -f 'wall_seconds=%e\nmax_rss_kib=%M' -o verify.timing timeout -k 15 600 "${cmd[@]}" > verify.log 2>&1 || rc=$?
printf '%s\n' "$rc" > verify.exit-code
