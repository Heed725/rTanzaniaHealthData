.assert_scalar_character <- function(x, name) {
  if (!is.character(x) || length(x) != 1L || is.na(x) || !nzchar(x))
    stop("`", name, "` must be one non-empty character value.", call. = FALSE)
}

.assert_year <- function(x, name) {
  if (length(x) != 1L || is.na(x) || !is.numeric(x) || x %% 1 != 0 || x < 1900 || x > 2100)
    stop("`", name, "` must be one whole year between 1900 and 2100.", call. = FALSE)
  as.integer(x)
}

.download_json <- function(url) {
  tryCatch(jsonlite::fromJSON(url, simplifyVector = TRUE), error = function(e) {
    stop("Could not retrieve health data. Check your internet connection and indicator code.\n",
         "API response: ", conditionMessage(e), call. = FALSE)
  })
}

.new_health_data <- function(x, source, indicator) {
  class(x) <- c("tz_health_data", "data.frame")
  attr(x, "source") <- source
  attr(x, "indicator") <- indicator
  x
}

#' @export
print.tz_health_data <- function(x, ...) {
  cat("Tanzania health data\n")
  cat("Source: ", attr(x, "source"), " | Indicator: ", attr(x, "indicator"), "\n", sep = "")
  NextMethod("print")
}
