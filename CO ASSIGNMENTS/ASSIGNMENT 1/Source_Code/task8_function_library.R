# Task 8 - Small reusable base-R function library interface.

agri_function_library <- function() {
  api <- list(
    architecture = create_architecture_blueprint,
    make_core_data = make_core_data,
    validate_core_data = validate_core_data,
    prepare_measurements = prepare_measurements,
    build_farm_crop_matrix = build_farm_crop_matrix,
    build_observation_array = build_observation_array,
    build_integrated_record = build_integrated_record,
    new_farm_record = new_farm_record,
    new_crop_record = new_crop_record
  )
  structure(api, class = c("agri_function_library", "list"))
}

print.agri_function_library <- function(x, ...) {
  cat("Reusable agriculture function library (base R)\n")
  cat("Functions:", paste(names(x), collapse = ", "), "\n")
  invisible(x)
}
