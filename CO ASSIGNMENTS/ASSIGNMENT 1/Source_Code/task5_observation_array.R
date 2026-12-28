# Task 5 - Three-dimensional field x measurement x date observation array.

build_observation_array <- function(prepared, fields) {
  metrics <- c("soil_moisture_pct", "rainfall_mm", "yield_t_ha")
  field_ids <- as.character(fields$field_id)
  dates <- sort(unique(as.character(prepared$observed_on)))
  dims <- c(length(field_ids), length(metrics), length(dates))
  total <- array(0, dim = dims, dimnames = list(field_ids, metrics, dates))
  count <- array(0L, dim = dims, dimnames = dimnames(total))
  for (i in seq_len(nrow(prepared))) {
    fid <- as.character(prepared$field_id[i]); day <- as.character(prepared$observed_on[i])
    for (metric in metrics) {
      value <- prepared[[metric]][i]
      if (!is.na(value)) {
        total[fid, metric, day] <- total[fid, metric, day] + value
        count[fid, metric, day] <- count[fid, metric, day] + 1L
      }
    }
  }
  result <- array(NA_real_, dim = dims, dimnames = dimnames(total))
  valid <- count > 0L
  result[valid] <- total[valid] / count[valid]
  list(values = result, metrics = metrics, fields = field_ids, dates = dates,
       observed_cells = sum(valid), possible_cells = length(result))
}
