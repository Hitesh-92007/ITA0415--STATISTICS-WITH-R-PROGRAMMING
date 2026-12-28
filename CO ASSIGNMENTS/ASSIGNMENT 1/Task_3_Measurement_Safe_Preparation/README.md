# Task 3 — Measurement-Safe Data Preparation Module

**Student:** Hitesh C  
**Register number:** 192524005

## Objective

Convert raw character values only after parsing and validate IDs, dates, units, and sample bounds while preserving rejected rows.

## Design and pseudocode

```text
FOR each row: parse date and numeric fields; check crop and field; normalise permitted units; allow and flag missing moisture; collect every failed rule; append to accepted or rejected table; RETURN both tables.
```

## Implementation

The R implementation is [`Source_Code/task3_measurement_prep.R`](../Source_Code/task3_measurement_prep.R). The complete execution is reproducible with `Rscript Source_Code/run_all.R` from the assignment root.

## Result and evidence

The actual run accepted 5 of 8 rows and rejected 3. O004 keeps missing moisture with a TRUE flag; O005, O007, and O008 carry distinct rejection reasons.

The actual run and task output excerpt are recorded in [`Evidence/console_output.txt`](Evidence/console_output.txt). The complete console transcript is in [`Supporting_Files/execution_output.txt`](../Supporting_Files/execution_output.txt); machine-readable results are in the relevant CSV files under `Supporting_Files/`. The consolidated report in `Report/` includes this task, calculations, evidence, and source listings.

## Complexity and limitation

For N rows and a fixed number of fields, time is O(N); accepted plus rejected output storage is O(N). The current row-wise implementation favours readable validation over maximum throughput.

