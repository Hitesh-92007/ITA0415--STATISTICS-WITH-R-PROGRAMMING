# Task 1 — Platform Enquiry and Data Architecture Blueprint

## Problem analysis

The brief asks for an integrated R representation for smart agriculture. A useful first step is to identify what must be recorded, linked, checked, and reported before choosing data structures.

## Working assumptions

The available Classroom text provides the project title and task heading, but not a formal schema or rubric. This design assumes one farm has multiple fields, each field belongs to one farm, and observations record one crop and timestamp with sensor measurements and explicit units. These assumptions need instructor confirmation.

## Platform enquiry

The module asks six practical questions: what uniquely identifies a farm; how fields connect to farms; which crops are allowed; what each observation stores; how invalid or missing values are handled; and which summaries the user needs. Proposed answers are encoded in `Source_Code/task1_architecture.R`.

## Data architecture

```text
Farm data frame (farm_id)
        1
        |
        +----< Field data frame (field_id, farm_id, area, soil_type)
                    1
                    |
                    +----< Observation data frame (date, crop, readings, units)
                                  |
                                  +--> validated observations
                                            |
                                            +--> Farm x Crop matrix
```

Use data frames for rectangular farm, field, and observation records; a factor for controlled crop and category levels; a named list to group related tables and configuration; a matrix for the two-dimensional farm-by-crop result; and an array only if the analysis later adds another dimension such as season or month. This follows the supplied R structures notes.

## Pseudocode

```text
LIST the questions the farm platform must answer
DEFINE entities, keys, units, relationships, and quality rules
MAP each entity to a suitable R structure
DRAW the ingestion-to-reporting flow
RETURN the blueprint and its assumptions
```

## Output and analysis

The function returns an enquiry table, entity/representation table, and processing flow. It does not connect to a real sensor or database. The architecture separates raw readings from validated readings so invalid source data can be reviewed instead of silently changed.
