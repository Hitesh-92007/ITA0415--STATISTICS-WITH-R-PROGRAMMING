# Task 4: Farm-by-crop matrix processing engine

build_farm_crop_matrix <- function(prepared, fields, farms, crop_levels = c("Cotton", "Maize", "Paddy")) {
  if (nrow(prepared) == 0) stop("No valid observations are available.")
  field_map <- fields[, c("field_id", "farm_id"), drop = FALSE]
  joined <- merge(prepared, field_map, by = "field_id", all.x = TRUE, sort = FALSE)
  if (anyNA(joined$farm_id)) stop("Prepared data contains a field without a farm mapping.")

  cell_means <- aggregate(yield_t_ha ~ farm_id + crop, data = joined, FUN = mean)
  farm_ids <- as.character(farms$farm_id)
  matrix_values <- matrix(NA_real_, nrow = length(farm_ids), ncol = length(crop_levels),
                          dimnames = list(farm_ids, crop_levels))
  for (i in seq_len(nrow(cell_means))) {
    matrix_values[as.character(cell_means$farm_id[i]), as.character(cell_means$crop[i])] <- cell_means$yield_t_ha[i]
  }

  row_average <- apply(matrix_values, 1, function(x) if (all(is.na(x))) NA_real_ else mean(x, na.rm = TRUE))
  crop_average <- apply(matrix_values, 2, function(x) if (all(is.na(x))) NA_real_ else mean(x, na.rm = TRUE))
  list(matrix = matrix_values, farm_average = row_average, crop_average = crop_average, cell_means = cell_means)
}

matrix_as_data_frame <- function(matrix_result) {
  out <- data.frame(farm_id = rownames(matrix_result$matrix), matrix_result$matrix,
                    farm_mean_yield_t_ha = as.numeric(matrix_result$farm_average),
                    check.names = FALSE, row.names = NULL)
  out
}
