# Task 8 — Reusable R Function Library for the Agriculture Framework

**Student:** Hitesh C  
**Register number:** 192524005

## Objective

Expose the task functions through a small named base-R API and keep modules separable and reusable.

## Design and pseudocode

```text
COLLECT architecture, data, preparation, matrix, array, integration, and S3 constructors into a named list; CLASSIFY as agri_function_library; PRINT its public function names.
```

## Implementation

The R implementation is [`Source_Code/task8_function_library.R`](../Source_Code/task8_function_library.R). The complete execution is reproducible with `Rscript Source_Code/run_all.R` from the assignment root.

## Result and evidence

The runtime library lists nine public functions. The project uses base R only and can be sourced using the common run script.

The actual run and task output excerpt are recorded in [`Evidence/console_output.txt`](Evidence/console_output.txt). The complete console transcript is in [`Supporting_Files/execution_output.txt`](../Supporting_Files/execution_output.txt); machine-readable results are in the relevant CSV files under `Supporting_Files/`. The consolidated report in `Report/` includes this task, calculations, evidence, and source listings.

## Complexity and limitation

API construction is O(K) in the number of exported functions, with O(K) references; data processing costs belong to each API function.

