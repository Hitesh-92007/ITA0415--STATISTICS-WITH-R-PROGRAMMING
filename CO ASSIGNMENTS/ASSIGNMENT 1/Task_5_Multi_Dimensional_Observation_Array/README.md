# Task 5 — Multi-Dimensional Farm Observation Array Model

**Student:** Hitesh C  
**Register number:** 192524005

## Objective

Store numeric sensor measurements in a homogeneous three-dimensional array indexed by field, metric, and observation date.

## Design and pseudocode

```text
SET dimensions to fields x metrics x dates; initialise totals and counts; ADD each non-missing metric to its cell; divide sums by counts; leave unobserved cells NA; RETURN values and dimensions.
```

## Implementation

The R implementation is [`Source_Code/task5_observation_array.R`](../Source_Code/task5_observation_array.R). The complete execution is reproducible with `Rscript Source_Code/run_all.R` from the assignment root.

## Result and evidence

The run created a 5 x 3 x 3 array with 14 observed cells out of 45 possible cells. P001 soil/yield dimensions can be looked up by explicit names.

The actual run and task output excerpt are recorded in [`Evidence/console_output.txt`](Evidence/console_output.txt). The complete console transcript is in [`Supporting_Files/execution_output.txt`](../Supporting_Files/execution_output.txt); machine-readable results are in the relevant CSV files under `Supporting_Files/`. The consolidated report in `Report/` includes this task, calculations, evidence, and source listings.

## Complexity and limitation

Construction is O(N + F*M*D) time and O(F*M*D) space for totals, counts, and values; a sparse representation is preferable if most cells are absent.

