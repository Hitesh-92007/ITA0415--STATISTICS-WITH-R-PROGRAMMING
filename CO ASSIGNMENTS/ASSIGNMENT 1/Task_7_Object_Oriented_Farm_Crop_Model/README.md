# Task 7 — Object-Oriented Farm/Crop Model Using R Classes

**Student:** Hitesh C  
**Register number:** 192524005

## Objective

Encapsulate farm and crop data with base-R S3 objects and methods without requiring an external class package.

## Design and pseudocode

```text
VALIDATE one farm row and crop target; BUILD farm_record with linked fields and observations; BUILD crop_record with name, season, and target; DISPATCH print and summary methods.
```

## Implementation

The R implementation is [`Source_Code/task7_s3_classes.R`](../Source_Code/task7_s3_classes.R). The complete execution is reproducible with `Rscript Source_Code/run_all.R` from the assignment root.

## Result and evidence

S3 farm_record and crop_record objects were created and printed. F001 summary reports 2 fields, 2 observations, and mean yield 4.0 t/ha.

The actual run and task output excerpt are recorded in [`Evidence/console_output.txt`](Evidence/console_output.txt). The complete console transcript is in [`Supporting_Files/execution_output.txt`](../Supporting_Files/execution_output.txt); machine-readable results are in the relevant CSV files under `Supporting_Files/`. The consolidated report in `Report/` includes this task, calculations, evidence, and source listings.

## Complexity and limitation

Object construction is O(k) for the selected farm rows and O(1) for crop metadata; farm summary is O(n) in that farm's observations.

