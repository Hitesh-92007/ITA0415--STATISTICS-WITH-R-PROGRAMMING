# Assignment 1 integrated test harness. Uses only base R.
args <- commandArgs(trailingOnly = FALSE)
file_arg <- grep("^--file=", args, value = TRUE)
script_path <- if (length(file_arg)) sub("^--file=", "", file_arg[1]) else "Source_Code/run_all.R"
project_root <- normalizePath(file.path(dirname(script_path), ".."), winslash = "/", mustWork = TRUE)
setwd(project_root)

source("Source_Code/task1_architecture.R")
source("Source_Code/task2_core_data.R")
source("Source_Code/task3_measurement_prep.R")
source("Source_Code/task4_matrix_engine.R")

output_dir <- "Supporting_Files"
dir.create(output_dir, showWarnings = FALSE, recursive = TRUE)
log_path <- file.path(output_dir, "execution_output.txt")
sink(log_path, split = TRUE)
cat("ITA0415 ASSIGNMENT 1 - BASE R EXECUTION\n")
cat("Dataset: small synthetic classroom example; not field-collected data.\n")
cat("R version:", R.version.string, "\n\n")

blueprint <- create_architecture_blueprint()
print_architecture_blueprint(blueprint)

farms <- read.csv("Supporting_Files/farms.csv", stringsAsFactors = FALSE)
fields <- read.csv("Supporting_Files/fields.csv", stringsAsFactors = FALSE)
core <- make_core_data(farms, fields)
core_check <- validate_core_data(core$farms, core$fields)
cat("\nTASK 2 - FARM AND FIELD CORE DATA\n")
cat("Validation passed:", core_check$ok, "\n")
if (!core_check$ok) stop(paste(core_check$errors, collapse = " | "))
print(summarise_core_data(core), row.names = FALSE)
cat("Farm district type:", class(core$farms$district), "\n")
cat("Field soil type:", class(core$fields$soil_type), "\n")

raw <- read.csv("Supporting_Files/raw_measurements.csv", stringsAsFactors = FALSE,
                na.strings = character(), colClasses = "character", check.names = FALSE)
prepared_result <- prepare_measurements(raw, core$fields)
prepared <- prepared_result$prepared
rejected <- prepared_result$rejected
write.csv(prepared, file.path(output_dir, "prepared_measurements.csv"), row.names = FALSE, na = "")
write.csv(rejected, file.path(output_dir, "rejected_measurements.csv"), row.names = FALSE, na = "")
cat("\nTASK 3 - MEASUREMENT-SAFE PREPARATION\n")
cat("Input rows:", nrow(raw), " Accepted:", nrow(prepared), " Rejected:", nrow(rejected), "\n")
cat("Accepted observations (soil moisture missing is explicitly flagged):\n")
print(prepared, row.names = FALSE)
cat("Rejected observations and reasons:\n")
if (nrow(rejected)) print(rejected[, c("observation_id", "rejection_reason")], row.names = FALSE)

engine <- build_farm_crop_matrix(prepared, core$fields, core$farms)
matrix_table <- matrix_as_data_frame(engine)
write.csv(matrix_table, file.path(output_dir, "farm_crop_matrix.csv"), row.names = FALSE, na = "NA")
cat("\nTASK 4 - FARM-BY-CROP MATRIX PROCESSING\n")
cat("Cell value: mean valid yield in tonnes per hectare; NA means no observation.\n")
print(round(engine$matrix, 2))
cat("Mean yield by farm (t/ha):\n"); print(round(engine$farm_average, 2))
cat("Mean yield by crop (t/ha):\n"); print(round(engine$crop_average, 2))

# Tests: boundary values, missing-but-allowed soil moisture, and rejected records.
stopifnot(core_check$ok)
duplicate_field_test <- validate_core_data(core$farms, rbind(core$fields, core$fields[1, , drop = FALSE]))
stopifnot(!duplicate_field_test$ok && any(grepl("Field IDs must be unique", duplicate_field_test$errors)))
stopifnot(nrow(prepared) == 5L)
stopifnot(nrow(rejected) == 3L)
stopifnot(any(prepared$soil_moisture_missing))
stopifnot(any(grepl("soil moisture is outside 0-100", rejected$rejection_reason, fixed = TRUE)))
stopifnot(any(grepl("unknown field_id", rejected$rejection_reason, fixed = TRUE)))
stopifnot(any(grepl("rainfall is not numeric", rejected$rejection_reason, fixed = TRUE)))
stopifnot(is.na(engine$matrix["F001", "Cotton"]))
stopifnot(isTRUE(all.equal(unname(engine$matrix["F001", "Paddy"]), 4.2)))
stopifnot(isTRUE(all.equal(unname(engine$crop_average["Paddy"]), 4.65)))
stopifnot(strict_numeric("0") == 0)
stopifnot(is.na(strict_numeric("not-a-number")))
cat("\nTESTS: 13 assertions passed.\n")

png(file.path(output_dir, "farm_crop_yield_plot.png"), width = 900, height = 520)
barplot(engine$crop_average, main = "Mean observed yield by crop", ylab = "Yield (tonnes per hectare)",
        xlab = "Crop", col = c("#78A55A", "#E4B84A", "#5D9CC7"), border = NA)
dev.off()
cat("Generated: prepared_measurements.csv, rejected_measurements.csv, farm_crop_matrix.csv, farm_crop_yield_plot.png\n")
cat("\nAll four task modules completed.\n")
sink()
