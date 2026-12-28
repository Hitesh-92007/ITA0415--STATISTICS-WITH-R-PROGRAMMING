# Task 7 - Object-oriented farm and crop models using base-R S3 classes.

new_farm_record <- function(farm_row, fields, observations) {
  if (nrow(farm_row) != 1L) stop("farm_row must contain exactly one farm.")
  farm_id <- as.character(farm_row$farm_id[1])
  field_rows <- fields[as.character(fields$farm_id) == farm_id, , drop = FALSE]
  observation_rows <- observations[as.character(observations$farm_id) == farm_id, , drop = FALSE]
  structure(list(profile = farm_row, fields = field_rows, observations = observation_rows), class = "farm_record")
}

new_crop_record <- function(name, season, target_yield_t_ha) {
  if (length(name) != 1L || is.na(name) || !nzchar(trimws(name))) stop("Crop name is required.")
  if (length(target_yield_t_ha) != 1L || !is.finite(target_yield_t_ha) || target_yield_t_ha < 0)
    stop("Target yield must be one non-negative finite number.")
  structure(list(name = trimws(name), season = trimws(season), target_yield_t_ha = target_yield_t_ha), class = "crop_record")
}

print.farm_record <- function(x, ...) {
  cat("Farm record:", as.character(x$profile$farm_name[1]), "(", as.character(x$profile$farm_id[1]), ")\n", sep = "")
  cat("Fields:", nrow(x$fields), " | Observations:", nrow(x$observations), "\n")
  invisible(x)
}

summary.farm_record <- function(object, ...) {
  mean_yield <- if (nrow(object$observations)) mean(object$observations$yield_t_ha, na.rm = TRUE) else NA_real_
  list(farm_id = as.character(object$profile$farm_id[1]), fields = nrow(object$fields),
       observations = nrow(object$observations), mean_yield_t_ha = mean_yield)
}

print.crop_record <- function(x, ...) {
  cat("Crop:", x$name, " | Season:", x$season, " | Target yield:", x$target_yield_t_ha, "t/ha\n")
  invisible(x)
}
