# Task 2 - Robust farm and field core-data representation.

make_core_data <- function(farms, fields) {
  if (!is.data.frame(farms) || !is.data.frame(fields)) stop("Farm and field inputs must be data frames.")
  if ("district" %in% names(farms)) farms$district <- factor(trimws(as.character(farms$district)))
  if ("soil_type" %in% names(fields)) {
    fields$soil_type <- factor(trimws(as.character(fields$soil_type)), levels = c("Clay", "Loam", "Sandy"))
  }
  structure(list(farms = farms, fields = fields), class = c("farm_field_core", "list"))
}

validate_core_data <- function(farms, fields) {
  errors <- character()
  required_farm <- c("farm_id", "farm_name", "district", "area_ha")
  required_field <- c("field_id", "farm_id", "area_ha", "soil_type")
  if (!is.data.frame(farms) || !is.data.frame(fields)) return(list(ok = FALSE, errors = "Both inputs must be data frames."))
  if (!all(required_farm %in% names(farms))) errors <- c(errors, "Farm table is missing required columns.")
  if (!all(required_field %in% names(fields))) errors <- c(errors, "Field table is missing required columns.")
  if (length(errors)) return(list(ok = FALSE, errors = errors))
  if (anyNA(farms$farm_id) || any(!nzchar(trimws(as.character(farms$farm_id))))) errors <- c(errors, "Farm IDs must be present.")
  if (anyDuplicated(farms$farm_id)) errors <- c(errors, "Farm IDs must be unique.")
  if (anyNA(fields$field_id) || any(!nzchar(trimws(as.character(fields$field_id))))) errors <- c(errors, "Field IDs must be present.")
  if (anyDuplicated(fields$field_id)) errors <- c(errors, "Field IDs must be unique.")
  if (!is.numeric(farms$area_ha) || anyNA(farms$area_ha) || any(!is.finite(farms$area_ha)) || any(farms$area_ha <= 0))
    errors <- c(errors, "Farm area must be a positive finite number.")
  if (!is.numeric(fields$area_ha) || anyNA(fields$area_ha) || any(!is.finite(fields$area_ha)) || any(fields$area_ha <= 0))
    errors <- c(errors, "Field area must be a positive finite number.")
  unknown_farms <- setdiff(as.character(fields$farm_id), as.character(farms$farm_id))
  if (length(unknown_farms)) errors <- c(errors, paste("Unknown farm IDs:", paste(unknown_farms, collapse = ", ")))
  if (anyNA(fields$soil_type)) errors <- c(errors, "Soil type must be Clay, Loam, or Sandy.")
  if (!length(unknown_farms) && is.numeric(farms$area_ha) && is.numeric(fields$area_ha)) {
    field_totals <- aggregate(fields$area_ha, list(farm_id = fields$farm_id), sum)
    names(field_totals)[2] <- "field_area_ha"
    matched <- match(field_totals$farm_id, farms$farm_id)
    if (any(field_totals$field_area_ha > farms$area_ha[matched])) errors <- c(errors, "Total field area exceeds its farm area.")
  }
  list(ok = !length(errors), errors = errors)
}

summarise_core_data <- function(core) {
  if (!inherits(core, "farm_field_core")) stop("Expected farm_field_core from make_core_data().")
  counts <- table(factor(core$fields$farm_id, levels = as.character(core$farms$farm_id)))
  out <- core$farms[, c("farm_id", "farm_name", "district", "area_ha"), drop = FALSE]
  out$field_count <- as.integer(counts)
  out
}
