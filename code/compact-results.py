import csv
import json
import sys
from pathlib import Path

for source, dest in zip(sys.argv[1::2], sys.argv[2::2]):
    records = json.loads(Path(source).read_text())["results"]
    with Path(dest).open("w", newline="") as handle:
        writer = csv.writer(handle)
        writer.writerow(("spec", "category", "mode", "status", "sanity", "wall_seconds"))
        for spec, record in sorted(records.items()):
            for mode in ("slicing", "noslicing"):
                result = record.get(mode, {}).get("result")
                if result:
                    writer.writerow((spec, record.get("category", ""), mode,
                        result.get("status", ""), result.get("sanity", ""), result.get("wall_s", "")))
