# Task 9 - Integration tests and refinement checks.

run_framework_tests <- function(core, core_validation, prepared_result, matrix_result,
                                observation_array, integrated, farm_object, crop_object,
                                library, defense_result) {
  tests <- list(
    list("farm-field keys and areas are valid", function() core_validation$ok),
    list("farm districts are factors", function() is.factor(core$farms$district)),
    list("field soil types are factors", function() is.factor(core$fields$soil_type)),
    list("farm IDs are unique", function() !anyDuplicated(core$farms$farm_id)),
    list("field IDs are unique", function() !anyDuplicated(core$fields$field_id)),
    list("measurement input has 8 rows", function() nrow(prepared_result$prepared) + nrow(prepared_result$rejected) == 8L),
    list("missing moisture is retained and flagged", function() any(prepared_result$prepared$soil_moisture_missing)),
    list("out-of-range moisture is rejected", function() any(grepl("outside 0-100", prepared_result$rejected$rejection_reason))),
    list("unknown field is rejected", function() any(grepl("unknown field_id", prepared_result$rejected$rejection_reason))),
    list("nonnumeric rainfall is rejected", function() any(grepl("rainfall is not numeric", prepared_result$rejected$rejection_reason))),
    list("zero rainfall is accepted", function() any(prepared_result$prepared$rainfall_mm == 0)),
    list("matrix dimensions match farms and crop levels", function() identical(dim(matrix_result$matrix), c(nrow(core$farms), 3L))),
    list("unobserved matrix cells remain NA", function() anyNA(matrix_result$matrix)),
    list("matrix cell mean matches hand calculation", function() isTRUE(all.equal(unname(matrix_result$matrix["F001", "Paddy"]), 4.2))),
    list("observation array has three dimensions", function() length(dim(observation_array$values)) == 3L),
    list("observation array retains missing cells", function() anyNA(observation_array$values)),
    list("integrated record links observations to farms", function() !anyNA(integrated$observations$farm_name)),
    list("integrated crop column is a factor", function() is.factor(integrated$observations$crop)),
    list("farm model uses S3 class", function() inherits(farm_object, "farm_record")),
    list("crop model uses S3 class", function() inherits(crop_object, "crop_record")),
    list("function library exposes the core API", function() all(c("validate_core_data", "prepare_measurements", "build_farm_crop_matrix") %in% names(library))),
    list("changed requirement adds Millet", function() "Millet" %in% colnames(defense_result$matrix$matrix)),
    list("water cap flags the test field", function() any(defense_result$water_status$within_cap == FALSE))
  )
  results <- lapply(tests, function(test) {
    value <- tryCatch(isTRUE(test[[2]]()), error = function(e) FALSE)
    data.frame(test = test[[1]], passed = value, stringsAsFactors = FALSE)
  })
  do.call(rbind, results)
}
