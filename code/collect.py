#!/usr/bin/env python3
import csv
from decimal import Decimal
from pathlib import Path
import re

root = Path(__file__).resolve().parent
x2 = root.parent / "table2-x2"
cases = ("N2", "N1", "N3", "X1", "X2", "X3", "R1", "W1")
with (root / "author-table2-runs.csv").open(newline="") as handle:
    archive = {(r["case"], r["tool"], r["variant"]): r for r in csv.DictReader(handle)}

def paths(case, tool, variant):
    if (case, tool, variant) == ("X1", "p4tv", "safety_reconstruction"):
        return root / "X1" / "p4tv" / "safety-reconstruction" / "round-safety"
    if (case, tool, variant) == ("X1", "p4tv", "safety_reconstruction_reachability"):
        return root / "X1" / "p4tv" / "safety-reconstruction" / "reachable-step"
    if case == "X2" and tool == "p4tv" and variant == "up4ltl":
        return x2 / "p4tv"
    if case == "X2" and tool == "procurator" and variant == "prune_on":
        return x2 / "procurator-matched-scheduling"
    return root / case / tool / variant

def read_result(case, tool, variant):
    directory = paths(case, tool, variant)
    verify = directory / "verify.log"
    rc_file = directory / "verify.exit-code"
    if not rc_file.is_file():
        for phase in ("translate", "patch"):
            stage = directory / (phase + ".exit-code")
            if stage.is_file() and stage.read_text().strip() != "0":
                return "ERROR", "", str(directory.relative_to(root.parent) / (phase + ".log")), phase + " failed"
        if variant == "ultimate_safety":
            return "NOT_RUN", "", "", "Archived fallback command and exact settings are unavailable"
        if case == "N3" and tool == "p4tv":
            return "NOT_RUN", "", "", "Archived P4TV property and invocation are unavailable"
        if case == "W1" and tool == "p4tv":
            return "SKIPPED", "", "", "The authors skipped P4TV for W1"
        return "PENDING", "", "", ""
    text = verify.read_text(errors="replace")
    rc = int(rc_file.read_text().strip())
    terminal = re.findall(r"^(?:\[RESULT\] )?RESULT: (.+)$", text, re.MULTILINE)
    result = terminal[-1] if terminal else ""
    evidence = "Counterexample found"
    if re.search(r"^\[WRAP\] CERTIFIED UNSAFE:", text, re.MULTILINE):
        status, evidence = "UNSAFE", "Wraparound manifest certified"
    elif rc == 124 or re.search(r"\b(?:timeout|timed out)\b", result, re.IGNORECASE):
        status, evidence = "TIMEOUT", "Solver or process timeout"
        watchdog = directory / "timeout-watchdog.txt"
        if watchdog.is_file():
            evidence = watchdog.read_text().strip()
    elif result.startswith("UNSAFE") or "proved your program to be incorrect" in result:
        status = "UNSAFE"
        if "witness rerun" in result:
            evidence = "Counterexample witness rerun passed"
    elif result.startswith("SAFE") or "proved your program to be correct" in result:
        status, evidence = "SAFE", "Within the selected tool model and bounds"
    elif "Toolchain returned no result" in result or result.startswith("UNKNOWN"):
        status, evidence = "UNKNOWN", "Solver returned no verdict"
        if "generated interpolants did not pass sanity check" in text:
            evidence = "SMTInterpol sanity check failed"
    else:
        status, evidence = "ERROR", result or f"No verifier verdict, exit {rc}"

    times = []
    for phase in ("translate", "patch", "verify"):
        timing = directory / (phase + ".timing")
        if timing.exists():
            value = next(line.split("=", 1)[1] for line in timing.read_text().splitlines() if line.startswith("wall_seconds="))
            times.append(Decimal(value))
    return status, f"{sum(times):.2f}", str(verify.relative_to(root.parent)), evidence

def archived(key):
    row = archive.get(key)
    if not row:
        return "NOT_RUN", ""
    return ("TIMEOUT" if row["timed_out"] == "True" else row["result"]), row["elapsed_s"]

def emit(name, columns, records):
    path = root / name
    with path.open("w", newline="") as handle:
        writer = csv.writer(handle)
        writer.writerow(columns)
        writer.writerows(records)

variants = []
for key in archive:
    if key == ("R1", "procurator", "all"):
        variants.append((*key, *archived(key), "SKIPPED", "", "", "The authors skipped the original R1 Procurator run"))
    else:
        variants.append((*key, *archived(key), *read_result(*key)))
r1 = ("R1", "procurator", "reconstructed")
variants.append((*r1, "NOT_RUN", "", *read_result(*r1)))
negative = ("R1", "procurator", "reconstructed_negative_control")
variants.append((*negative, "NOT_RUN", "", *read_result(*negative)))
for variant in ("safety_reconstruction", "safety_reconstruction_reachability"):
    x1 = ("X1", "p4tv", variant)
    variants.append((*x1, "NOT_RUN", "", *read_result(*x1)))
emit("variant-runs.csv", ("case", "tool", "variant", "author_status", "author_seconds",
     "local_status", "local_seconds", "local_log", "detail"), variants)

overview = []
for case in cases:
    proc_variant = {"R1": "reconstructed", "W1": "prune_on_wrap_auto"}.get(case, "prune_on")
    baseline_variant = "all" if case == "W1" else "up4ltl"
    proc = (case, "procurator", proc_variant)
    baseline = (case, "p4tv", baseline_variant)
    proc_status, proc_time, _, _ = read_result(*proc)
    baseline_status, baseline_time, _, _ = read_result(*baseline)
    author_proc, author_proc_time = archived((case, "procurator", "all") if case == "R1" else proc)
    author_baseline, author_baseline_time = archived(baseline)
    local_ratio = ""
    if proc_status == baseline_status and proc_status in {"SAFE", "UNSAFE"}:
        local_ratio = f"{Decimal(baseline_time) / Decimal(proc_time):.4f}"
    overview.append((case, proc_status, proc_time, baseline_status, baseline_time, local_ratio,
                     author_proc, author_proc_time, author_baseline, author_baseline_time))
emit("comparison.csv", ("case", "local_procurator_status", "local_procurator_seconds",
    "local_p4tv_status", "local_p4tv_seconds", "local_observed_time_ratio",
    "author_procurator_status", "author_procurator_seconds",
    "author_p4tv_status", "author_p4tv_seconds"), overview)
