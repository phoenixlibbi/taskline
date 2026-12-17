#!/usr/bin/env bash
set -euo pipefail
python3 - <<'PY'
import csv, json
out = []
for r in csv.DictReader(open("/app/input/invoices.csv")):
    exp = round(int(r["qty"]) * float(r["unit_price"]), 2)
    if abs(exp - float(r["line_total"])) > 1e-9:
        out.append({"invoice_id": r["invoice_id"], "line_no": int(r["line_no"]),
                    "expected": exp, "found": float(r["line_total"])})
out.sort(key=lambda d: (d["invoice_id"], d["line_no"]))
json.dump(out, open("/app/output/mismatches.json", "w"), indent=2)
PY
