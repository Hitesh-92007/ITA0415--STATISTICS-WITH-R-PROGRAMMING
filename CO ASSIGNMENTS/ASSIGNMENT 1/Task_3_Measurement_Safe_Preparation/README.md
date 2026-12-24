# Task 3 — Measurement-Safe Data Preparation Module

## Purpose

Sensor values arrive as text and can have inconsistent units, missing values, or invalid content. The module parses them explicitly, normalises accepted unit labels, validates ranges and IDs, and records a rejection reason for every rejected row.

## Assumed measurement rules

- Soil moisture: `%`, `percent`, or `percentage`, normalised to percent; range 0–100. A blank value is allowed and marked as missing.
- Rainfall: `mm`, range 0–1,000.
- Yield: `t/ha` or `tonnes/ha`, range 0–30.
- Dates use `YYYY-MM-DD`; crop must be Paddy, Maize, or Cotton; field IDs must exist.

These are teaching limits chosen because the prompt does not provide official ones.

## Pseudocode

```text
FOR each raw observation
    parse date and numeric strings without silent coercion
    check crop, field reference, units, and numeric ranges
    allow missing soil moisture but mark it explicitly
    IF any required check fails, save the row with all rejection reasons
    ELSE save the standardised typed observation
RETURN accepted and rejected tables
```

## Test cases

The synthetic file has eight rows: five accepted and three rejected. It includes `%` as an alternate unit label, one allowed missing moisture value, moisture above 100%, an unknown field ID, and nonnumeric rainfall. The harness checks counts, the missing-value flag, strict numeric parsing, and the resulting matrix values.

## Complexity

The row-by-row checks take `O(N)` time for `N` observations and `O(N)` additional space for accepted/rejected results. A rejected row is retained with a reason so a user can fix source data and retry.
