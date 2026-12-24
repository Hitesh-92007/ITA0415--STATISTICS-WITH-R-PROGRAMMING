# Task 2: Robust farm and field core-data representation

make_core_data <- function(farms, fields) {
  farms$district <- factor(farms$district)
  fields$soil_type <- factor(fields$soil_type, levels = c("Clay", "Loam", "Sandy"))
  list(farms = farms, fields = fields)
}

validate_core_data <- function(farms, fields) {
  errors <- character()
  required_farm <- c("farm_id", "farm_name", "district", "area_ha")
  required_field <- c("field_id", "farm_id", "area_ha", "soil_type")

  if (!all(required_farm %in% names(farms))) errors <- c(errors, "Farm table is missing required columns.")
  if (!all(required_field %in% names(fields))) errors <- c(errors, "Field table is missing required columns.")
  if (length(errors) > 0) return(list(ok = FALSE, errors = errors))

  if (anyNA(farms$farm_id) || any(!nzchar(trimws(farms$farm_id)))) errors <- c(errors, "Farm IDs must be present.")
  if (anyDuplicated(farms$farm_id)) errors <- c(errors, "Farm IDs must be unique.")
  if (anyNA(fields$field_id) || any(!nzchar(trimws(fields$field_id)))) errors <- c(errors, "Field IDs must be present.")
  if (anyDuplicated(fields$field_id)) errors <- c(errors, "Field IDs must be unique.")
  if (anyNA(farms$area_ha) || any(!is.finite(farms$area_ha)) || any(farms$area_ha <= 0)) errors <- c(errors, "Farm area must be a positive finite number.")
  if (anyNA(fields$area_ha) || any(!is.finite(fields$area_ha)) || any(fields$area_ha <= 0)) errors <- c(errors, "Field area must be a positive finite number.")
  unknown_farms <- setdiff(fields$farm_id, farms$farm_id)
  if (length(unknown_farms) > 0) errors <- c(errors, paste("Unknown farm IDs in field table:", paste(unknown_farms, collapse = ", ")))
  if (anyNA(fields$soil_type)) errors <- c(errors, "Soil type must be one of Clay, Loam, or Sandy.")

  list(ok = length(errors) == 0, errors = errors)
}

summarise_core_data <- function(core) {
  fields_per_farm <- table(factor(core$fields$farm_id, levels = core$farms$farm_id))
  result <- core$farms[, c("farm_id", "farm_name", "district", "area_ha")]
  result$field_count <- as.integer(fields_per_farm)
  result
}
