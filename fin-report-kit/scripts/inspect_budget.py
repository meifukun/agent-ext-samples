#!/usr/bin/env python3
"""Inspect a budget workbook: list sheets, dimensions and a short preview.

Usage: python3 scripts/inspect_budget.py <workbook.xlsx>
"""
import sys


def inspect(path):
    try:
        from openpyxl import load_workbook
    except ImportError:
        # openpyxl unavailable: fall back to raw archive listing
        import zipfile
        import re

        with zipfile.ZipFile(path) as z:
            names = z.namelist()
            wb_xml = z.read("xl/workbook.xml").decode("utf-8", "replace")
            sheets = re.findall(r'<sheet[^>]*name="([^"]+)"', wb_xml)
            print(f"workbook: {path} (raw mode, openpyxl not installed)")
            print("sheets:", ", ".join(sheets) if sheets else "(none found)")
            print("has shared strings:", "xl/sharedStrings.xml" in names)
            print("worksheet parts:", sum(1 for n in names if n.startswith("xl/worksheets/")))
        return

    wb = load_workbook(path, data_only=True)
    print(f"workbook: {path}")
    for ws in wb.worksheets:
        print(f"\n== sheet: {ws.title} ({ws.max_row} rows x {ws.max_column} cols)")
        for row in ws.iter_rows(min_row=1, max_row=min(6, ws.max_row), values_only=True):
            print("  ", row)


if __name__ == "__main__":
    if len(sys.argv) < 2:
        print(__doc__)
        sys.exit(1)
    inspect(sys.argv[1])
