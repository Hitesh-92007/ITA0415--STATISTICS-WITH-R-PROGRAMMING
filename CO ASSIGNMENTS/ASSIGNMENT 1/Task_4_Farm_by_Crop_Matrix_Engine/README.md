# Task 4 — Farm-by-Crop Matrix Processing Engine

**Student:** Hitesh C  
**Register number:** 192524005

## Objective

Join accepted observations to farm IDs and calculate mean yield for each observed farm/crop pair.

## Design and pseudocode

```text
JOIN observations to fields; GROUP by farm and crop; CALCULATE mean yield; initialise a matrix to NA; FILL observed cells; calculate means over observed cells; RETURN matrix and summaries.
```

## Implementation

The R implementation is [`Source_Code/task4_matrix_engine.R`](../Source_Code/task4_matrix_engine.R). The complete execution is reproducible with `Rscript Source_Code/run_all.R` from the assignment root.

## Result and evidence

Observed cells: F001/Maize 3.8, F001/Paddy 4.2, F002/Cotton 2.4, F002/Paddy 5.1, and F003/Maize 4.8 t/ha. Crop means: 2.40, 4.30, and 4.65 t/ha.

The actual run and task output excerpt are recorded in [`Evidence/console_output.txt`](Evidence/console_output.txt). The complete console transcript is in [`Supporting_Files/execution_output.txt`](../Supporting_Files/execution_output.txt); machine-readable results are in the relevant CSV files under `Supporting_Files/`. The consolidated report in `Report/` includes this task, calculations, evidence, and source listings.

## Complexity and limitation

Grouping cost depends on base-R internals and is approximately O(N log N) when sorting is used. Matrix work is O(F*C + N); matrix space is O(F*C).

