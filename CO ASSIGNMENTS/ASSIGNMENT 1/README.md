# ITA0415 Statistics with R Programming — Assignment 1

Student: Hitesh C  
Register number: 192524005

## Project

This project interprets the Classroom brief **“Design and Develop an Integrated R Data Representation Framework for a Smart Agriculture and Crop Monitoring System.”** The visible task headings are implemented as four connected modules: platform enquiry and architecture, farm/field core data, measurement-safe preparation, and a farm-by-crop matrix engine.

The four course notes supplied with the assignment are used as the learning references. They cover R basics and data types; functions and validation; and lists, matrices, arrays, factors, and data frames. The project uses base R only.

## Important assumptions

The Classroom screenshots show task headings, but no formal question sheet, required dataset, rubric, or exact field definitions. This solution therefore uses a small, invented teaching dataset and explicit validation rules. These are reasonable design choices, not instructor-confirmed requirements. Confirm them with the instructor before treating this interpretation as the official specification.

All farm and measurement values are synthetic examples. The project is not based on actual farms or sensor readings.

## Run

From this folder, run:

```text
Rscript Source_Code/run_all.R
```

The script writes console output and prepared/rejected data to `Supporting_Files/`. It also creates a matrix CSV and a PNG plot.

## Structure

- `Task_1_...` through `Task_4_...`: task analysis, assumptions, and pseudocode.
- `Source_Code/`: executable base-R modules and test harness.
- `Supporting_Files/`: synthetic input data and generated outputs.
- `Report/`: consolidated report in Word and PDF.

## Data and validation choices

- Farm and field IDs are unique; every field must reference a known farm; areas must be positive.
- Crop names are restricted to Paddy, Maize, and Cotton for this sample.
- Soil moisture is recorded as a percentage from 0 to 100; a missing moisture reading is allowed and flagged.
- Rainfall is in millimetres and must be from 0 to 1,000 per observation.
- Yield is in tonnes per hectare and must be from 0 to 30 for the sample design.
- Invalid rows are kept in a separate rejection file with a reason. Missing crop-by-farm combinations remain `NA` in the matrix; they are not treated as zero yield.

## Notes and limitations

The implementation demonstrates the named R structures and data-validation practices from the supplied notes. It is a small classroom prototype, not a production farm-management system. The thresholds, units, schema, and sample values should be changed if the instructor supplies an official specification.
