# Task 10 - Reproducible scalability and maintainability evidence.

run_scalability_benchmark <- function(sizes = c(1000L, 10000L, 50000L), repetitions = 5L, seed = 415L) {
  set.seed(seed)
  results <- lapply(sizes, function(n) {
    data <- data.frame(
      farm_id = sprintf("F%03d", sample(seq_len(100L), n, replace = TRUE)),
      crop = factor(sample(c("Paddy", "Maize", "Cotton"), n, replace = TRUE),
                    levels = c("Cotton", "Maize", "Paddy")),
      yield_t_ha = runif(n, 0, 9), stringsAsFactors = FALSE
    )
    times <- replicate(repetitions, unname(system.time(aggregate(yield_t_ha ~ farm_id + crop, data, mean))["elapsed"]))
    elapsed <- median(times)
    data.frame(rows = n, median_summary_seconds = elapsed,
               rows_per_second = if (elapsed > 0) round(n / elapsed, 0) else NA_real_,
               input_size_mb = round(as.numeric(object.size(data)) / 1024^2, 3),
               repetitions = repetitions, stringsAsFactors = FALSE)
  })
  do.call(rbind, results)
}
