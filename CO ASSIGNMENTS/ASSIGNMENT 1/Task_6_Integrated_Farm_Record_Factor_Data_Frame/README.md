# Task 6 — Integrated Farm Record, Factor, and Data-Frame Layer

**Student:** Hitesh C  
**Register number:** 192524005

## Objective

Join farm, field, and accepted observation tables while preserving categorical factors and clear row-level relationships.

## Design and pseudocode

```text
JOIN prepared observations to fields by field_id; JOIN farm profile by farm_id; restore crop and soil factor levels; package tables and metadata as an integrated record; summarise counts.
```

## Implementation

The R implementation is [`Source_Code/task6_integrated_data.R`](../Source_Code/task6_integrated_data.R). The complete execution is reproducible with `Rscript Source_Code/run_all.R` from the assignment root.

## Result and evidence

The integrated record contains 3 farms, 5 fields, and 5 valid observations. Crop counts are Cotton 1, Maize 2, and Paddy 2.

The actual run and task output excerpt are recorded in [`Evidence/console_output.txt`](Evidence/console_output.txt). The complete console transcript is in [`Supporting_Files/execution_output.txt`](../Supporting_Files/execution_output.txt); machine-readable results are in the relevant CSV files under `Supporting_Files/`. The consolidated report in `Report/` includes this task, calculations, evidence, and source listings.

## Complexity and limitation

Two joins have implementation-dependent sorting cost, approximately O(N log N) for N observation rows; the resulting joined data uses O(N + F + L) space.

