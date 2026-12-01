#!/usr/bin/env bash
set -Eeuo pipefail

base=/p4tv-table2
repo=/procurator
out=$base/results/table2-x2
tool=$base/src/P4LTL-Validator/releaseScripts/default/UP4LTL-linux
translator=$base/src/P4LTL-Translator/build/backends/verify/p4c-translator
specdir=$repo/benchmarks/specs/table2
program=$repo/benchmarks/datasets/P4xos/acceptor.p4
property=$specdir/p4tv_p4ltl/p4xos_acceptor_inst0_init.p4ltl
launcher=( "$tool"/plugins/org.eclipse.equinox.launcher_*.jar )

mkdir -p "$out/p4tv" "$out/procurator-matched-scheduling"

measure() {
    local dir=$1 phase=$2 rc=0
    shift 2
    printf '%q ' "$@" > "$dir/$phase.command"
    printf '\n' >> "$dir/$phase.command"
    /usr/bin/time -f 'wall_seconds=%e\nmax_rss_kib=%M' -o "$dir/$phase.timing" \
        timeout -k 15 1200 "$@" > "$dir/$phase.log" 2>&1 || rc=$?
    printf '%s\n' "$rc" > "$dir/$phase.exit-code"
}

if [[ "${1:-all}" != procurator ]]; then
    test -x "$translator"
    test -s "$tool/config/P4LTL.xml"
    test -f "${launcher[0]}"
mutated="$out/p4tv/acceptor-equality.p4"
test "$(grep -Fc 'hdr.paxos.vrnd <= meta.paxos_metadata.round' "$program")" = 1
sed 's/hdr\.paxos\.vrnd <= meta\.paxos_metadata\.round/hdr.paxos.vrnd == meta.paxos_metadata.round/' "$program" > "$mutated"

(
    cd "$out/p4tv"
    measure "$out/p4tv" translate "$translator" "$mutated" \
        -I "$repo/benchmarks/datasets/P4xos" \
        -I "$base/src/P4LTL-Translator/p4include" \
        --ua2 --p4ltl "$property" -o "$out/p4tv/model.bpl"
    test "$(cat translate.exit-code)" = 0
    test -s model.bpl
    grep -q 'assertDummy' model.bpl

    export JAVA_HOME=/usr/lib/jvm/java-11-openjdk-amd64
    export LD_LIBRARY_PATH="$JAVA_HOME/lib/jli:$JAVA_HOME/lib:$JAVA_HOME/lib/server"
    export JAVA_TOOL_OPTIONS=-XX:ActiveProcessorCount=1
    export PATH="$tool:$JAVA_HOME/bin:$PATH"
    cd "$tool"
    measure "$out/p4tv" verify "$JAVA_HOME/bin/java" -Xmx4g -Xms4m \
        -jar "${launcher[0]}" -tc "$tool/config/P4LTL.xml" \
        -s "$tool/config/P4LTL.epf" -i "$out/p4tv/model.bpl"
)
fi

if [[ "${1:-all}" != p4tv ]]; then
(
    cd "$repo"
    export JAVA_HOME=/usr/lib/jvm/java-21-openjdk-amd64
    export LD_LIBRARY_PATH="$JAVA_HOME/lib:$JAVA_HOME/lib/server"
    export JAVA_TOOL_OPTIONS=-XX:ActiveProcessorCount=1
    export PYTHONPATH="$repo/src:$repo/src/p4b/python"
    measure "$out/procurator-matched-scheduling" verify "$repo/.venv-wsl/bin/python3" "$repo/src/bin/procurator" verify \
        --spec "$specdir/p4xos_acceptor_unsafe_vround_eq_round.prop" \
        --out "$out/procurator-matched-scheduling/model.bpl" --work-dir "$out/procurator-matched-scheduling/compile" \
        --log "$out/procurator-matched-scheduling/gemcutter.log" \
        --ultimate "$repo/.tmp/procurator/toolchains/gemcutter/UGemCutter-linux/Ultimate" \
        --toolchain ReachSafety.xml --settings ReachSafety-32bit-GemCutter-ALL.epf \
        --boogie-harness sequential --no-two-stage --use-spec-max-steps --por \
        --wraparound off --focused-direct off --ultimate-timeout-seconds 600 --no-resource-limits
)
fi
