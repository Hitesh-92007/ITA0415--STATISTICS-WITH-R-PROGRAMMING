# Task 1 - Platform enquiry and data architecture blueprint.

create_architecture_blueprint <- function() {
  enquiry <- data.frame(
    area = c("Farm identity", "Field identity", "Crop plan", "Observations", "Quality", "Reporting", "Growth"),
    question = c(
      "What stable identifier and profile does each farm need?",
      "Does each field belong to one farm, and how is field area recorded?",
      "Which crops are grown, and must categories be ordered or extendable?",
      "Which sensor values, units, timestamps, and field IDs are collected?",
      "How are missing, malformed, out-of-range, and duplicate readings handled?",
      "Which farm, field, crop, and time summaries are needed?",
      "How will new crops, sensors, and seasons be introduced without rewriting the pipeline?"
    ),
    design_response = c(
      "Use a unique farm_id and a data-frame row for each farm.",
      "Use a unique field_id and a foreign-key farm_id; require positive areas.",
      "Store observed crop labels as factors with explicit, configurable levels.",
      "Use one observation per row with explicit value and unit columns.",
      "Parse strictly, validate ranges, allow flagged missing moisture, and retain rejection reasons.",
      "Keep farm/field/observation tables and derive matrices and summaries from validated rows.",
      "Keep levels and measurement definitions configurable; add validation and tests for extensions."
    ), stringsAsFactors = FALSE
  )
  entities <- data.frame(
    entity = c("Farm", "Field", "Observation", "Crop", "Sensor configuration"),
    key = c("farm_id", "field_id", "observation_id", "crop", "sensor_id"),
    R_representation = c("data.frame row", "data.frame row", "data.frame row", "factor", "named list"),
    relationship = c("One farm has one or more fields", "Each field references one farm_id",
                     "Each observation references one field_id", "Each row uses one configured crop level",
                     "Metadata describes sensor units and accepted values"),
    stringsAsFactors = FALSE
  )
  priorities <- data.frame(
    requirement = c("Correct farm/field linkage", "Measurement quality", "Traceability", "Useful summaries", "Extensibility"),
    priority = c("Critical", "Critical", "High", "High", "Medium"),
    reason = c("Incorrect linkage assigns observations to the wrong farm.",
               "Invalid values can mislead crop and irrigation decisions.",
               "IDs, dates, units, and rejection reasons support review.",
               "Managers need crop and farm summaries for monitoring.",
               "A later crop or sensor should require configuration and tests, not a full rewrite."),
    stringsAsFactors = FALSE
  )
  list(
    title = "Integrated R data representation framework for smart agriculture",
    student = "Hitesh C", register_number = "192524005",
    scope = "Base-R classroom prototype using the supplied task headings and synthetic observations.",
    enquiry = enquiry, entities = entities, priorities = priorities,
    processing_flow = c("Farm and field catalogues", "Raw sensor observations", "Validated observations",
                        "Arrays and farm-by-crop summaries", "Reports and extension checks")
  )
}

print_architecture_blueprint <- function(blueprint) {
  cat("TASK 1 - PLATFORM ENQUIRY AND DATA ARCHITECTURE\n")
  cat("Scope:", blueprint$scope, "\n\n")
  cat("Enquiry and design decisions\n"); print(blueprint$enquiry, row.names = FALSE)
  cat("\nCore entities\n"); print(blueprint$entities, row.names = FALSE)
  cat("\nPriority order\n"); print(blueprint$priorities, row.names = FALSE)
  cat("\nFlow: ", paste(blueprint$processing_flow, collapse = " -> "), "\n", sep = "")
}
