# Task 9 — Integrate, Test and Refine the Complete Smart Agriculture R Framework

**Student:** Hitesh C  
**Register number:** 192524005

## Objective

Verify that schemas, validation, matrices, arrays, factors, S3 models, the function interface, and the changed-requirement path work together.

## Design and pseudocode

```text
RUN named checks for valid and boundary inputs; record pass/fail per assertion; WRITE a machine-readable CSV; STOP if any assertion fails.
```

## Implementation

The R implementation is [`Source_Code/task9_integration_tests.R`](../Source_Code/task9_integration_tests.R). The complete execution is reproducible with `Rscript Source_Code/run_all.R` from the assignment root.

## Result and evidence

All 23 integration assertions passed, including invalid moisture, unknown field, nonnumeric rainfall, missing matrix cells, class checks, and the water-cap scenario.

The actual run and task output excerpt are recorded in [`Evidence/console_output.txt`](Evidence/console_output.txt). The complete console transcript is in [`Supporting_Files/execution_output.txt`](../Supporting_Files/execution_output.txt); machine-readable results are in the relevant CSV files under `Supporting_Files/`. The consolidated report in `Report/` includes this task, calculations, evidence, and source listings.

## Complexity and limitation

If each assertion scans at most N records, total time is the sum of check costs; test-result storage is O(T) for T named assertions.

