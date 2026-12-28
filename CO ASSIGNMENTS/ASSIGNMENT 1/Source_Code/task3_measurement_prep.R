# Task 3 - Measurement-safe data preparation and explicit rejection reasons.

strict_numeric <- function(x) {
  if (length(x) != 1L || is.na(x)) return(NA_real_)
  text <- trimws(as.character(x))
  if (!nzchar(text)) return(NA_real_)
  value <- suppressWarnings(as.numeric(text))
  if (length(value) != 1L || !is.finite(value)) NA_real_ else value
}

normalize_soil_unit <- function(x) {
  unit <- tolower(trimws(as.character(x)))
  if (unit %in% c("%", "percent", "percentage")) "percent" else unit
}

prepare_measurements <- function(raw, fields, crop_levels = c("Cotton", "Maize", "Paddy")) {
  required <- c("observation_id", "field_id", "crop", "observed_on", "soil_moisture", "soil_moisture_unit",
                "rainfall", "rainfall_unit", "yield", "yield_unit", "sensor_id", "water_litres", "water_unit")
  missing_columns <- setdiff(required, names(raw))
  if (length(missing_columns)) stop(paste("Missing input columns:", paste(missing_columns, collapse = ", ")))
  accepted <- list(); rejected <- list()
  for (i in seq_len(nrow(raw))) {
    row <- raw[i, , drop = FALSE]; reasons <- character()
    crop <- trimws(as.character(row$crop))
    field_id <- trimws(as.character(row$field_id))
    if (is.na(crop) || !crop %in% crop_levels) reasons <- c(reasons, "unknown crop")
    if (is.na(field_id) || !field_id %in% as.character(fields$field_id)) reasons <- c(reasons, "unknown field_id")
    date_text <- trimws(as.character(row$observed_on))
    date_value <- suppressWarnings(as.Date(date_text, format = "%Y-%m-%d"))
    if (is.na(date_value)) reasons <- c(reasons, "invalid observed_on date")

    moisture_text <- trimws(as.character(row$soil_moisture))
    moisture_missing <- is.na(moisture_text) || !nzchar(moisture_text)
    moisture <- if (moisture_missing) NA_real_ else strict_numeric(moisture_text)
    if (normalize_soil_unit(row$soil_moisture_unit) != "percent") reasons <- c(reasons, "soil moisture unit must be % or percent")
    if (!moisture_missing && is.na(moisture)) reasons <- c(reasons, "soil moisture is not numeric")
    if (!is.na(moisture) && (moisture < 0 || moisture > 100)) reasons <- c(reasons, "soil moisture outside 0-100 percent")

    rainfall <- strict_numeric(row$rainfall)
    if (tolower(trimws(as.character(row$rainfall_unit))) != "mm") reasons <- c(reasons, "rainfall unit must be mm")
    if (is.na(rainfall)) reasons <- c(reasons, "rainfall is not numeric")
    if (!is.na(rainfall) && (rainfall < 0 || rainfall > 1000)) reasons <- c(reasons, "rainfall outside 0-1000 mm")

    yield_value <- strict_numeric(row$yield)
    yield_unit <- tolower(trimws(as.character(row$yield_unit)))
    if (!yield_unit %in% c("t/ha", "tonnes/ha")) reasons <- c(reasons, "yield unit must be t/ha")
    if (is.na(yield_value)) reasons <- c(reasons, "yield is not numeric")
    if (!is.na(yield_value) && (yield_value < 0 || yield_value > 30)) reasons <- c(reasons, "yield outside 0-30 t/ha")

    water <- strict_numeric(row$water_litres)
    if (tolower(trimws(as.character(row$water_unit))) != "l") reasons <- c(reasons, "water unit must be L")
    if (is.na(water)) reasons <- c(reasons, "water use is not numeric")
    if (!is.na(water) && (water < 0 || water > 50000)) reasons <- c(reasons, "water use outside 0-50000 L")

    if (length(reasons)) {
      row$rejection_reason <- paste(unique(reasons), collapse = "; ")
      rejected[[length(rejected) + 1L]] <- row
    } else {
      accepted[[length(accepted) + 1L]] <- data.frame(
        observation_id = as.character(row$observation_id), field_id = field_id, crop = crop,
        observed_on = date_value, soil_moisture_pct = moisture, soil_moisture_missing = is.na(moisture),
        rainfall_mm = rainfall, yield_t_ha = yield_value, water_litres = water,
        sensor_id = as.character(row$sensor_id), stringsAsFactors = FALSE
      )
    }
  }
  prepared <- if (length(accepted)) do.call(rbind, accepted) else data.frame()
  rejected_rows <- if (length(rejected)) do.call(rbind, rejected) else data.frame()
  if (nrow(prepared)) prepared$crop <- factor(prepared$crop, levels = crop_levels)
  list(prepared = prepared, rejected = rejected_rows, crop_levels = crop_levels)
}
