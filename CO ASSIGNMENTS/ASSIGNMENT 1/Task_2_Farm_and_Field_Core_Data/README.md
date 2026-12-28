# Task 2 — Robust Farm and Field Core-Data Representation

**Student:** Hitesh C  
**Register number:** 192524005

## Objective

Represent farms and fields as rectangular data frames, categories as factors, and their relationship with stable IDs.

## Design and pseudocode

```text
READ farm and field tables; CONVERT district and soil labels to factors; CHECK schema, unique IDs, positive areas, valid soil levels, foreign keys, and field-area totals; RETURN data and validation result.
```

## Implementation

The R implementation is [`Source_Code/task2_core_data.R`](../Source_Code/task2_core_data.R). The complete execution is reproducible with `Rscript Source_Code/run_all.R` from the assignment root.

## Result and evidence

Validation passed for 3 farms and 5 fields. Farm field counts are 2, 2, and 1. Duplicate IDs, invalid areas, unknown farms, and area overflow are checked.

The actual run and task output excerpt are recorded in [`Evidence/console_output.txt`](Evidence/console_output.txt). The complete console transcript is in [`Supporting_Files/execution_output.txt`](../Supporting_Files/execution_output.txt); machine-readable results are in the relevant CSV files under `Supporting_Files/`. The consolidated report in `Report/` includes this task, calculations, evidence, and source listings.

## Complexity and limitation

For F farms and L fields, scans and key checks are approximately O(F + L) expected time; data and summary storage are O(F + L). Exact costs depend on base-R operations.

