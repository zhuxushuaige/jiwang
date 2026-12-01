#!/usr/bin/env bash
set -Eeuo pipefail
result=$1
for variant in prune_on_wrap_off prune_off_wrap_off; do
    dir="$result/W1/procurator/$variant"
    model="/p4tv-table2/results/table2-remaining/W1/procurator/$variant/model.bpl"
    ini="/p4tv-table2/results/table2-remaining/W1/procurator/$variant/ultimate-home/"
    while [[ ! -f "$dir/verify.exit-code" ]]; do
        read -r timer elapsed < <(ps -eo pid=,etimes=,comm=,args= | awk -v model="$model" '$3=="timeout" && index($0, "--out " model " ") { print $1,$2; exit }') || :
        if [[ "${elapsed:-0}" -ge 605 ]]; then
            groups=$(ps -eo pid=,pgid=,comm=,args= | awk -v ini="$ini" '$3=="Ultimate" && $1==$2 && index($0, ini) { print $1 }')
            printf '%s outer watchdog fired at %s seconds; the solver timeout was 600 seconds\n' "$(date -Is)" "$elapsed" > "$dir/timeout-watchdog.txt"
            kill -ALRM "$timer" 2>/dev/null || :
            for group in $groups; do kill -TERM -- "-$group" 2>/dev/null || :; done
            break
        fi
        sleep 3
    done
done
