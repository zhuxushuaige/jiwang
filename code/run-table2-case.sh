#!/usr/bin/env bash
set -Eeuo pipefail

case_id=$1
base=/p4tv-table2
repo=/procurator
results=$base/results/table2-remaining
archive=$results/inputs/benchmarks/specs/table2
programs=$repo/benchmarks/datasets
published_specs=$repo/benchmarks/specs
ltl=$archive/p4tv_p4ltl
tool=$base/src/P4LTL-Validator/releaseScripts/default/UP4LTL-linux
translator=$base/src/P4LTL-Translator/build/backends/verify/p4c-translator
core=$(taskset -p -c $$ | awk '{print $NF}')

run_timed() {
    local output=$1 phase=$2 cap=$3 rc=0
    shift 3
    mkdir -p "$output"
    printf '%q ' "$@" > "$output/$phase.command"
    printf '\n' >> "$output/$phase.command"
    /usr/bin/time -f 'wall_seconds=%e\nmax_rss_kib=%M' -o "$output/$phase.timing" \
        timeout -k 15 "$cap" "$@" > "$output/$phase.log" 2>&1 || rc=$?
    printf '%s\n' "$rc" > "$output/$phase.exit-code"
}

proc_run() (
    local variant=$1 spec=$2 setting=$3 wrap=$4
    shift 4
    output="$results/$row/procurator/$variant"
    export JAVA_HOME=/usr/lib/jvm/java-21-openjdk-amd64
    export LD_LIBRARY_PATH="$JAVA_HOME/lib:$JAVA_HOME/lib/server"
    export JAVA_TOOL_OPTIONS=-XX:ActiveProcessorCount=1
    export PYTHONPATH="$repo/src:$repo/src/p4b/python"
    cd "$repo"
    run_timed "$output" verify 1200 "$repo/.venv-wsl/bin/python3" "$repo/src/bin/procurator" verify \
        --spec "$spec" --out "$output/model.bpl" --work-dir "$output/compile" \
        --log "$output/gemcutter.log" --ultimate "$repo/.tmp/procurator/toolchains/gemcutter/UGemCutter-linux/Ultimate" \
        --toolchain ReachSafety.xml --settings "$setting" --ultimate-xmx-gb 4 \
        --boogie-harness sequential --no-two-stage --use-spec-max-steps --por \
        --wraparound "$wrap" --focused-direct off --ultimate-timeout-seconds 600 --no-resource-limits "$@"
)

baseline_run() (
    local program=$1 property=$2
    output="$results/$row/p4tv/up4ltl"
    mkdir -p "$output"
    cd "$output"
    options=()
    if [[ "$row" == X3 ]]; then
        test "$(grep -Fc 'meta.paxos_metadata.ack_acceptors <= 7' "$program")" = 1
        sed 's/meta\.paxos_metadata\.ack_acceptors <= 7/meta.paxos_metadata.ack_acceptors == 0/' "$program" > learner-zero.p4
        program="$output/learner-zero.p4"
        options+=( -I "$programs/P4xos" )
    fi
    [[ "$row" != R1 ]] || options+=( --bv2int )
    run_timed "$output" translate 120 "$translator" "$program" \
        -I "$base/src/P4LTL-Translator/p4include" --ua2 --p4ltl "$property" \
        -o "$output/model.bpl" "${options[@]}"
    [[ "$(cat translate.exit-code)" = 0 && -s model.bpl ]] || exit 0
    model="$output/model.bpl"
    if [[ "$row" == R1 ]]; then
        run_timed "$output" patch 30 /usr/bin/python3 "$ltl/patch_v1model_special_ops_bpl.py" "$model" --out "$output/model-patched.bpl"
        [[ "$(cat patch.exit-code)" = 0 && -s model-patched.bpl ]] || exit 0
        model="$output/model-patched.bpl"
    fi
    config="$output/eclipse-config"
    cp -a "$tool/configuration" "$config"
    launcher=( "$tool"/plugins/org.eclipse.equinox.launcher_*.jar )
    test -f "${launcher[0]}"
    export JAVA_HOME=/usr/lib/jvm/java-11-openjdk-amd64
    export LD_LIBRARY_PATH="$JAVA_HOME/lib/jli:$JAVA_HOME/lib:$JAVA_HOME/lib/server"
    export JAVA_TOOL_OPTIONS=-XX:ActiveProcessorCount=1
    export PATH="$tool:$JAVA_HOME/bin:$PATH"
    cd "$tool"
    run_timed "$output" verify 1800 "$JAVA_HOME/bin/java" -Xmx4g -Xms4m -jar "${launcher[0]}" \
        -configuration "$config" -data "$output/eclipse-work" \
        -tc "$tool/config/P4LTL.xml" -s "$tool/config/P4LTL.epf" -i "$model"
)

row=${case_id%%-*}
mkdir -p "$results/$row"
printf '%s %s CPU %s\n' "$(date -Is)" "$case_id" "$core"
settings=ReachSafety-32bit-GemCutter-ALL.epf
case "$case_id" in
    N1)
        spec=p4nis_safe_no_implicit_drop
        program=P4NIS/P4NIS.p4
        property=p4nis_count0_init.p4ltl
        ;;
    N2)
        spec=p4nis_safe_tunnel_egress_and_count
        program=P4NIS/P4NIS.p4
        property=p4nis_safe1_tunnel_egress_and_count.p4ltl
        ;;
    X1)
        spec=p4xos_acceptor_safe_vround_le_round
        program=P4xos/acceptor.p4
        property=p4xos_acceptor_inst0_init.p4ltl
        ;;
    X3)
        spec=p4xos_learner_unsafe_vote_counter_zero
        program=P4xos/learner.p4
        property=p4xos_learner_inst0_init.p4ltl
        ;;
    X2-off)
        spec="$published_specs/table2/p4xos_acceptor_unsafe_vround_eq_round.prop"
        proc_run prune_off "$spec" "$settings" off --no-slicing --no-env-prune
        exit 0
        ;;
    R1-negative)
        spec="$results/R1/negative-control/recirc-negative.prop"
        settings=ReachSafety-32bit-GemCutter-ALL-8g-noz3timeout-no-por-allinline.epf
        proc_run reconstructed_negative_control "$spec" "$settings" off --no-slicing --no-env-prune
        exit 0
        ;;
    R1)
        spec="$archive/recirc_next_srcaddr.prop"
        settings=ReachSafety-32bit-GemCutter-ALL-8g-noz3timeout-no-por-allinline.epf
        proc_run reconstructed "$spec" "$settings" off --no-slicing --no-env-prune
        baseline_run "$programs/table2/v1model-special-ops-bmv2.p4" "$ltl/recirc_special_ops_next_srcaddr.p4ltl"
        exit 0
        ;;
    W1-auto|W1-off)
        wrap=${case_id#W1-}
        spec="$archive/distcache_leafload_wraparound_table2.prop"
        settings=ReachSafety-32bit-GemCutter-ALL-8g-noz3timeout.epf
        proc_run "prune_on_wrap_$wrap" "$spec" "$settings" "$wrap"
        proc_run "prune_off_wrap_$wrap" "$spec" "$settings" "$wrap" --no-slicing --no-env-prune
        exit 0
        ;;
    *) printf 'Unknown case %s\n' "$case_id" >&2; exit 2 ;;
esac
proc_run prune_on "$archive/$spec.prop" "$settings" off
baseline_run "$programs/$program" "$ltl/$property"
proc_run prune_off "$archive/$spec.prop" "$settings" off --no-slicing --no-env-prune
