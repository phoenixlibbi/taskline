import json
from pathlib import Path

EXPECTED = [
    {"invoice_id": "INV-002", "line_no": 1, "expected": 99.99, "found": 99.9},
    {"invoice_id": "INV-003", "line_no": 2, "expected": 8.4, "found": 8.04},
]


def test_mismatches_exact():
    got = json.loads(Path("/app/output/mismatches.json").read_text())
    assert got == EXPECTED
