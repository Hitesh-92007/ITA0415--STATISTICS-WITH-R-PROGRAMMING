# Task 6 - Integrated farm record, categorical factors, and data-frame layer.

build_integrated_record <- function(core, prepared) {
  field_map <- core$fields[, c("field_id", "farm_id", "area_ha", "soil_type"), drop = FALSE]
  farm_map <- core$farms[, c("farm_id", "farm_name", "district"), drop = FALSE]
  observations <- merge(prepared, field_map, by = "field_id", all.x = TRUE, sort = FALSE)
  observations <- merge(observations, farm_map, by = "farm_id", all.x = TRUE, sort = FALSE)
  observations$crop <- factor(as.character(observations$crop), levels = levels(prepared$crop))
  observations$soil_type <- factor(as.character(observations$soil_type), levels = levels(core$fields$soil_type))
  rownames(observations) <- NULL
  out <- list(farms = core$farms, fields = core$fields, observations = observations,
              crop_levels = levels(observations$crop), row_count = nrow(observations))
  class(out) <- c("integrated_agri_record", "list")
  out
}

summary.integrated_agri_record <- function(object, ...) {
  list(farm_count = nrow(object$farms), field_count = nrow(object$fields),
       observation_count = nrow(object$observations), crop_counts = table(object$observations$crop),
       missing_moisture_count = sum(object$observations$soil_moisture_missing))
}
