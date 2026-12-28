# Final design challenge - defend the architecture after an agricultural change.
# Working scenario: add a Millet crop and a 3,000 L per-field weekly water cap.

defend_changed_requirement <- function(prepared, fields, farms,
                                       crop_levels = c("Cotton", "Maize", "Paddy"),
                                       changed_crop = "Millet", weekly_water_cap_l = 3000) {
  extended_levels <- unique(c(crop_levels, changed_crop))
  new_observation <- data.frame(
    observation_id = "D001", field_id = "P003", crop = changed_crop,
    observed_on = as.Date("2026-12-22"), soil_moisture_pct = 30,
    soil_moisture_missing = FALSE, rainfall_mm = 0, yield_t_ha = 3.4,
    water_litres = 1600, sensor_id = "S04", stringsAsFactors = FALSE
  )
  combined <- rbind(as.data.frame(prepared), new_observation)
  combined$crop <- factor(as.character(combined$crop), levels = extended_levels)
  expanded_matrix <- build_farm_crop_matrix(combined, fields, farms, crop_levels = extended_levels)
  water_status <- aggregate(water_litres ~ field_id, data = combined, FUN = sum)
  names(water_status)[2] <- "weekly_water_litres"
  water_status$within_cap <- water_status$weekly_water_litres <= weekly_water_cap_l
  water_status$weekly_water_cap_l <- weekly_water_cap_l
  list(matrix = expanded_matrix, water_status = water_status, changed_crop = changed_crop,
       cap_l = weekly_water_cap_l, design_decision = "Retain the core architecture; extend configuration, schema validation, and tests.")
}
