# Reproduce Tasks 1-10 and the final architecture defense from the project root.
args <- commandArgs(trailingOnly = FALSE)
file_arg <- grep("^--file=", args, value = TRUE)
script_path <- if (length(file_arg)) sub("^--file=", "", file_arg[1]) else "Source_Code/run_all.R"
project_root <- normalizePath(file.path(dirname(script_path), ".."), winslash = "/", mustWork = TRUE)
setwd(project_root)

source_files <- c(
  "task1_architecture.R", "task2_core_data.R", "task3_measurement_prep.R", "task4_matrix_engine.R",
  "task5_observation_array.R", "task6_integrated_data.R", "task7_s3_classes.R",
  "task8_function_library.R", "task9_integration_tests.R", "task10_scalability.R",
  "task11_architecture_defense.R"
)
invisible(lapply(file.path("Source_Code", source_files), source, local = .GlobalEnv))

out_dir <- "Supporting_Files"
dir.create(out_dir, showWarnings = FALSE, recursive = TRUE)
log_path <- file.path(out_dir, "execution_output.txt")
sink(log_path, split = TRUE)
cat("ITA0415 STATISTICS WITH R PROGRAMMING - ASSIGNMENT 1\n")
cat("Student: Hitesh C | Register number: 192524005\n")
cat("R version:", R.version.string, "\n")
cat("All input data are synthetic classroom examples.\n")
cat("The classroom screenshots provided task titles; specific values and the final changed requirement are stated assumptions.\n\n")

blueprint <- create_architecture_blueprint()
print_architecture_blueprint(blueprint)

farms_raw <- read.csv("Supporting_Files/farms.csv", stringsAsFactors = FALSE)
fields_raw <- read.csv("Supporting_Files/fields.csv", stringsAsFactors = FALSE)
core <- make_core_data(farms_raw, fields_raw)
core_validation <- validate_core_data(core$farms, core$fields)
cat("\nTASK 2 - FARM AND FIELD CORE DATA\n")
cat("Core validation passed:", core_validation$ok, "\n")
if (!core_validation$ok) stop(paste(core_validation$errors, collapse = " | "))
print(summarise_core_data(core), row.names = FALSE)

raw <- read.csv("Supporting_Files/raw_measurements.csv", stringsAsFactors = FALSE,
                colClasses = "character", check.names = FALSE, na.strings = character())
prepared_result <- prepare_measurements(raw, core$fields)
prepared <- prepared_result$prepared
rejected <- prepared_result$rejected
write.csv(prepared, file.path(out_dir, "prepared_measurements.csv"), row.names = FALSE, na = "")
write.csv(rejected, file.path(out_dir, "rejected_measurements.csv"), row.names = FALSE, na = "")
cat("\nTASK 3 - MEASUREMENT-SAFE DATA PREPARATION\n")
cat("Rows:", nrow(raw), " | accepted:", nrow(prepared), " | rejected:", nrow(rejected), "\n")
cat("Accepted observations (missing moisture is flagged, not imputed):\n")
print(prepared, row.names = FALSE)
cat("Rejected observations and reasons:\n")
print(rejected[, c("observation_id", "rejection_reason"), drop = FALSE], row.names = FALSE)

matrix_result <- build_farm_crop_matrix(prepared, core$fields, core$farms)
write.csv(matrix_as_data_frame(matrix_result), file.path(out_dir, "farm_crop_matrix.csv"), row.names = FALSE, na = "NA")
cat("\nTASK 4 - FARM-BY-CROP MATRIX PROCESSING\n")
cat("Cell = mean accepted yield in t/ha; NA = no observed value.\n")
print(round(matrix_result$matrix, 2))
cat("Crop mean yields (t/ha):\n"); print(round(matrix_result$crop_average, 2))

observation_array <- build_observation_array(prepared, core$fields)
array_long <- as.data.frame.table(observation_array$values, responseName = "value", stringsAsFactors = FALSE)
names(array_long) <- c("field_id", "metric", "observed_on", "value")
write.csv(array_long, file.path(out_dir, "observation_array_long.csv"), row.names = FALSE, na = "")
cat("\nTASK 5 - MULTI-DIMENSIONAL OBSERVATION ARRAY\n")
cat("Dimensions (field x metric x date):", paste(dim(observation_array$values), collapse = " x "), "\n")
cat("Observed cells:", observation_array$observed_cells, "of", observation_array$possible_cells, "\n")
cat("Example P001 yield on 2026-12-20:", observation_array$values["P001", "yield_t_ha", "2026-12-20"], "t/ha\n")

integrated <- build_integrated_record(core, prepared)
integrated_summary <- summary(integrated)
cat("\nTASK 6 - INTEGRATED FARM, FACTOR, AND DATA-FRAME LAYER\n")
cat("Farms:", integrated_summary$farm_count, " Fields:", integrated_summary$field_count,
    " Observations:", integrated_summary$observation_count, "\n")
cat("Crop factor levels:", paste(levels(integrated$observations$crop), collapse = ", "), "\n")
cat("Crop counts:\n"); print(integrated_summary$crop_counts)

farm_object <- new_farm_record(core$farms[core$farms$farm_id == "F001", , drop = FALSE],
                               core$fields, integrated$observations)
crop_object <- new_crop_record("Paddy", "Monsoon", 5.0)
cat("\nTASK 7 - S3 FARM AND CROP CLASSES\n")
print(farm_object); print(crop_object)
cat("Farm summary:\n"); print(summary(farm_object))

library_api <- agri_function_library()
cat("\nTASK 8 - REUSABLE FUNCTION LIBRARY\n")
print(library_api)

defense_result <- defend_changed_requirement(prepared, core$fields, core$farms)
cat("\nFINAL DESIGN CHALLENGE - CHANGED AGRICULTURAL REQUIREMENT\n")
cat("Working scenario: add Millet and a per-field weekly cap of", defense_result$cap_l, "L.\n")
cat(defense_result$design_decision, "\n")
cat("Expanded farm-by-crop matrix:\n"); print(round(defense_result$matrix$matrix, 2))
cat("Water-cap check (the example data cover one sample week):\n"); print(defense_result$water_status, row.names = FALSE)

test_results <- run_framework_tests(core, core_validation, prepared_result, matrix_result,
                                    observation_array, integrated, farm_object, crop_object,
                                    library_api, defense_result)
write.csv(test_results, file.path(out_dir, "test_results.csv"), row.names = FALSE)
cat("\nTASK 9 - INTEGRATION TESTS\n")
print(test_results, row.names = FALSE)
cat("Tests passed:", sum(test_results$passed), "of", nrow(test_results), "\n")
if (!all(test_results$passed)) stop("One or more integration tests failed.")

benchmark <- run_scalability_benchmark()
write.csv(benchmark, file.path(out_dir, "scalability_results.csv"), row.names = FALSE)
cat("\nTASK 10 - SCALABILITY BENCHMARK\n")
cat("Measured on this Windows R session; median of", unique(benchmark$repetitions), "runs per size.\n")
print(benchmark, row.names = FALSE)

png(file.path(out_dir, "farm_crop_yield_plot.png"), width = 1000, height = 600, res = 120)
barplot(matrix_result$crop_average, main = "Mean observed yield by crop", ylab = "Yield (tonnes per hectare)",
        xlab = "Crop", col = c("#7BAA68", "#E4B84A", "#5C9BC5"), border = NA)
dev.off()
png(file.path(out_dir, "scalability_plot.png"), width = 1000, height = 600, res = 120)
plot(benchmark$rows, benchmark$median_summary_seconds, type = "b", pch = 19, log = "x",
     xlab = "Synthetic observation rows (log scale)", ylab = "Median aggregation seconds",
     main = "Measured summary time by input size", col = "#315B7D")
dev.off()
writeLines(capture.output(sessionInfo()), file.path(out_dir, "session_info.txt"))
cat("\nGenerated supporting evidence: test_results.csv, scalability_results.csv, farm_crop_matrix.csv, observation_array_long.csv, plots, and session_info.txt.\n")
cat("ASSIGNMENT COMPLETE: all 10 topics and the final design challenge were executed.\n")
sink()
