# Task 10 — Evidence-Based Scalability and Maintainability Evaluation

**Student:** Hitesh C  
**Register number:** 192524005

## Objective

Measure group-summary time and input size over repeatable synthetic datasets and discuss maintainability with concrete project evidence.

## Design and pseudocode

```text
SET seed; generate 1,000, 10,000, and 50,000 rows; repeat farm/crop aggregation five times; record median elapsed seconds, throughput, and object size; compare trend.
```

## Implementation

The R implementation is [`Source_Code/task10_scalability.R`](../Source_Code/task10_scalability.R). The complete execution is reproducible with `Rscript Source_Code/run_all.R` from the assignment root.

## Result and evidence

The executed run recorded measured timings in scalability_results.csv and generated scalability_plot.png. Values are machine- and R-version-specific, not universal guarantees.

The actual run and task output excerpt are recorded in [`Evidence/console_output.txt`](Evidence/console_output.txt). The complete console transcript is in [`Supporting_Files/execution_output.txt`](../Supporting_Files/execution_output.txt); machine-readable results are in the relevant CSV files under `Supporting_Files/`. The consolidated report in `Report/` includes this task, calculations, evidence, and source listings.

## Complexity and limitation

Benchmark aggregation is approximately O(N log N) when grouping sorts; memory is O(N). Median timings are experimental and should be rerun on another machine.

