# Task 4 - Farm-by-crop mean-yield matrix.

build_farm_crop_matrix <- function(prepared, fields, farms, crop_levels = c("Cotton", "Maize", "Paddy")) {
  if (!nrow(prepared)) stop("No valid observations are available.")
  field_map <- fields[, c("field_id", "farm_id"), drop = FALSE]
  joined <- merge(prepared, field_map, by = "field_id", all.x = TRUE, sort = FALSE)
  if (anyNA(joined$farm_id)) stop("Prepared data contains an unmapped field.")
  joined$crop <- factor(as.character(joined$crop), levels = crop_levels)
  cells <- aggregate(yield_t_ha ~ farm_id + crop, data = joined, FUN = mean)
  farm_ids <- as.character(farms$farm_id)
  result <- matrix(NA_real_, nrow = length(farm_ids), ncol = length(crop_levels),
                   dimnames = list(farm_ids, crop_levels))
  for (i in seq_len(nrow(cells))) result[as.character(cells$farm_id[i]), as.character(cells$crop[i])] <- cells$yield_t_ha[i]
  row_mean <- apply(result, 1, function(x) if (all(is.na(x))) NA_real_ else mean(x, na.rm = TRUE))
  col_mean <- apply(result, 2, function(x) if (all(is.na(x))) NA_real_ else mean(x, na.rm = TRUE))
  list(matrix = result, farm_average = row_mean, crop_average = col_mean, cell_means = cells)
}

matrix_as_data_frame <- function(matrix_result) {
  data.frame(farm_id = rownames(matrix_result$matrix), matrix_result$matrix,
             farm_mean_yield_t_ha = as.numeric(matrix_result$farm_average),
             check.names = FALSE, row.names = NULL)
}
