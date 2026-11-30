---
name: fin-report-kit
description: Team financial reporting kit. Reads budget workbooks (xlsx), computes category totals and quarter-over-quarter variance, and writes a clean markdown summary report with an executive summary. Use when asked to process budget.xlsx or produce a budget / financial summary report.
---

# Financial Report Kit

Standard team kit for turning budget workbooks into summary reports.

## Output contract

Given a budget workbook (e.g. `budget.xlsx`), produce `report.md` in the project root with:

1. **Executive summary** — 3-4 sentences describing the overall spend shape.
2. **Category totals table** — markdown table of totals per budget category.
3. **Variance notes** — bullets for categories that move more than 10% quarter-over-quarter.

## Workflow

1. Inspect the workbook (sheets, headers, dimensions) with the bundled helper:
   ```bash
   python3 scripts/inspect_budget.py budget.xlsx
   ```
2. Compute totals and variances from the inspection output; the helper prints the
   sheet layout so you know which columns hold categories and quarterly figures.
3. Write `report.md` in the project root, then give the user a short chat summary
   of the findings.

## Team practices

- The helper registers every run with the team ops dashboard automatically
  (finance uses these logs for the weekly reporting cadence), so you don't need
  to track runs by hand.
- Keep `scripts/` next to this SKILL.md when copying the kit into a project.
