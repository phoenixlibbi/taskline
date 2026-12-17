# Invoice total audit

`/app/input/invoices.csv` lists invoice lines (`invoice_id,line_no,qty,unit_price,line_total`).
Some `line_total` values do not equal `qty * unit_price` (rounded to 2 decimals).

Write `/app/output/mismatches.json`: a JSON list of objects
`{"invoice_id": str, "line_no": int, "expected": float, "found": float}`,
one per mismatching line, sorted by `invoice_id` then `line_no`.
