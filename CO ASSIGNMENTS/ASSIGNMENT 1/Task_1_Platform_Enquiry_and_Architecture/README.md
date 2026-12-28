# Task 1 — Platform Enquiry and Data Architecture Blueprint

**Student:** Hitesh C  
**Register number:** 192524005

## Objective

Identify the platform questions, entities, keys, quality rules, relationships, and reporting needs before choosing R structures.

## Design and pseudocode

```text
LIST enquiry areas; DEFINE entities, keys, units, and relationships; MAP each entity to a suitable R structure; ORDER the ingestion-to-reporting flow; RETURN the blueprint.
```

## Implementation

The R implementation is [`Source_Code/task1_architecture.R`](../Source_Code/task1_architecture.R). The complete execution is reproducible with `Rscript Source_Code/run_all.R` from the assignment root.

## Result and evidence

The blueprint contains seven enquiry areas, five entity types, and an ordered flow from catalogues to reports. It prioritises correct linkage and measurement quality.

The actual run and task output excerpt are recorded in [`Evidence/console_output.txt`](Evidence/console_output.txt). The complete console transcript is in [`Supporting_Files/execution_output.txt`](../Supporting_Files/execution_output.txt); machine-readable results are in the relevant CSV files under `Supporting_Files/`. The consolidated report in `Report/` includes this task, calculations, evidence, and source listings.

## Complexity and limitation

O(1) for constructing this fixed blueprint; O(1) space for the fixed design tables. This is design metadata, not a sensor or database integration.

