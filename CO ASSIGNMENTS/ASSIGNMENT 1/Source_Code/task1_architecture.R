# Task 1: Platform enquiry and data architecture blueprint
# The questions and design below are a working interpretation of the brief.

create_architecture_blueprint <- function() {
  enquiry <- data.frame(
    area = c("Farm identity", "Field identity", "Crop plan", "Measurements", "Quality", "Reporting"),
    question = c(
      "Which stable ID identifies each farm and who maintains its profile?",
      "Can a field belong to more than one farm, and how is its area recorded?",
      "Which crop names and seasons are allowed?",
      "Which sensor values, units, timestamps, and field IDs are collected?",
      "How are missing, malformed, out-of-range, and duplicate readings handled?",
      "Which farm-by-crop summaries should the user see?"
    ),
    design_response = c(
      "One unique farm_id per farm; keep name, district, and total area in a data frame.",
      "One field belongs to one farm in this prototype; link by farm_id.",
      "Use a factor with declared crop levels for consistent labels.",
      "Keep one observation per row with field_id, date, crop, value, and unit columns.",
      "Parse numeric values explicitly, validate units and ranges, and preserve rejection reasons.",
      "Aggregate observed yield by farm and crop; preserve unobserved combinations as NA."
    ),
    stringsAsFactors = FALSE
  )

  entities <- data.frame(
    entity = c("Farm", "Field", "Observation", "Crop category", "Sensor configuration"),
    key = c("farm_id", "field_id", "observation_id", "crop", "sensor_id"),
    R_representation = c("data.frame", "data.frame", "data.frame", "factor", "named list"),
    relationship = c(
      "One farm has one or more fields",
      "Each field references one farm_id",
      "Each observation references one field_id",
      "Each observation uses one declared crop level",
      "Stores units and valid range metadata"
    ),
    stringsAsFactors = FALSE
  )

  list(
    title = "Integrated R data representation framework for smart agriculture",
    scope = "Small, base-R teaching prototype using synthetic examples",
    enquiry = enquiry,
    entities = entities,
    processing_flow = c(
      "Farm and field catalogues", "Raw sensor observations", "Validation and cleaning",
      "Prepared observations", "Farm-by-crop matrix and summaries"
    )
  )
}

print_architecture_blueprint <- function(blueprint) {
  cat("TASK 1 - PLATFORM ENQUIRY AND DATA ARCHITECTURE\n")
  cat("Scope:", blueprint$scope, "\n\n")
  cat("Enquiry and design decisions\n")
  print(blueprint$enquiry, row.names = FALSE)
  cat("\nEntity representation\n")
  print(blueprint$entities, row.names = FALSE)
  cat("\nFlow: ", paste(blueprint$processing_flow, collapse = " -> "), "\n", sep = "")
}
