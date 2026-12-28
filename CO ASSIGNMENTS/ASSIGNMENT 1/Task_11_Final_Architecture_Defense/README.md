# Task 11 — Final Design Challenge — Defend the Final Architecture Under a Changed Agricultural Requirement

**Student:** Hitesh C  
**Register number:** 192524005

## Objective

Re-evaluate the design for an explicit example change because the screenshot shows the challenge title but not the changed requirement details.

## Design and pseudocode

```text
ADD Millet to configured crop levels; add a sample validated observation; recompute farm/crop output; total weekly water by field; compare with 3,000 L cap; state whether to retain, modify, or redesign.
```

## Implementation

The R implementation is [`Source_Code/task11_architecture_defense.R`](../Source_Code/task11_architecture_defense.R). The complete execution is reproducible with `Rscript Source_Code/run_all.R` from the assignment root.

## Result and evidence

The example retains the architecture and extends configuration, validation, and reporting. P003 totals 3,400 L and is flagged above the 3,000 L example cap; Millet appears under F002.

The actual run and task output excerpt are recorded in [`Evidence/console_output.txt`](Evidence/console_output.txt). The complete console transcript is in [`Supporting_Files/execution_output.txt`](../Supporting_Files/execution_output.txt); machine-readable results are in the relevant CSV files under `Supporting_Files/`. The consolidated report in `Report/` includes this task, calculations, evidence, and source listings.

## Complexity and limitation

The extension adds O(N) aggregation work and O(F*C) matrix space. The 3,000 L cap and Millet change are a labelled working example, not an instructor-provided value.

