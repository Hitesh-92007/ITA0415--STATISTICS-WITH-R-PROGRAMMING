# Task 2 — Farm and Field Core-Data Representation

## Data design

`farms.csv` stores a stable `farm_id`, farm name, district, and total hectares. `fields.csv` stores a stable `field_id`, its parent `farm_id`, field area, and soil type. This is a one-to-many relationship: a farm can contain several fields; each field points to one farm.

The R module converts district and soil type to factors and groups the two data frames in a named list. It checks required columns, missing or duplicate identifiers, positive finite area, allowed soil levels, and unknown farm references.

## Pseudocode

```text
READ farm and field tables
CONVERT district and soil categories to factors
CHECK required columns and identifiers
CHECK all areas are positive finite numbers
CHECK each field's farm_id exists in the farm table
IF any check fails, RETURN the errors
ELSE return the validated list and a field-count summary
```

## Test cases

The sample contains three farms and five fields, including multiple fields under a farm. The integrated harness checks that the valid data passes and reports field counts of 2, 2, and 1. The validation function also defines explicit error paths for duplicate IDs, missing columns, non-positive area, invalid soil type, and orphan fields.

## Complexity

For `F` farms and `L` fields, validation and summary operations are linear in the input sizes for this small design, approximately `O(F + L)` time and `O(F + L)` storage for the inputs and grouped result. Factors provide controlled labels; they do not replace validation of the source records.
