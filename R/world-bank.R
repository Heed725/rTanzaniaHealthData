#' Retrieve Tanzania health indicators from the World Bank
#'
#' Downloads a single indicator for Tanzania (`TZA`) from the World Bank v2
#' Indicators API and returns a tidy data frame.
#'
#' @param indicator A World Bank indicator code. See [health_catalogue()].
#' @param start_year First year to return.
#' @param end_year Last year to return.
#' @param drop_na If `TRUE`, remove observations with missing values.
#' @return A `tz_health_data` data frame with country, ISO3 code, indicator,
#'   indicator name, year, value, unit, source, and last API update.
#' @export
#' @examples
#' \dontrun{
#' tanzania_health("SP.DYN.LE00.IN", 2000, 2023)
#' }
tanzania_health <- function(indicator = "SP.DYN.LE00.IN", start_year = 2000,
                            end_year = as.integer(format(Sys.Date(), "%Y")),
                            drop_na = TRUE) {
  .assert_scalar_character(indicator, "indicator")
  start_year <- .assert_year(start_year, "start_year")
  end_year <- .assert_year(end_year, "end_year")
  if (start_year > end_year) stop("`start_year` must not exceed `end_year`.", call. = FALSE)
  if (!is.logical(drop_na) || length(drop_na) != 1L || is.na(drop_na))
    stop("`drop_na` must be TRUE or FALSE.", call. = FALSE)

  code <- utils::URLencode(indicator, reserved = TRUE)
  url <- paste0("https://api.worldbank.org/v2/country/TZA/indicator/", code,
                "?date=", start_year, ":", end_year,
                "&format=json&per_page=1000")
  response <- .download_json(url)
  if (!is.list(response) || length(response) < 2L || is.null(response[[2L]]))
    stop("The World Bank returned no records for indicator `", indicator, "`.", call. = FALSE)
  records <- response[[2L]]
  if (!is.data.frame(records)) stop("Unexpected response from the World Bank API.", call. = FALSE)

  n <- NROW(records)
  country <- .wb_response_column(records, "country", "value", n)
  indicator_name <- .wb_response_column(records, "indicator", "value", n)

  values <- suppressWarnings(as.numeric(records$value))
  out <- data.frame(
    country = country,
    iso3 = as.character(records$countryiso3code),
    indicator = rep(indicator, n),
    indicator_name = indicator_name,
    year = suppressWarnings(as.integer(records$date)),
    value = values,
    unit = rep(.catalogue_unit(indicator, "world_bank"), n),
    source = rep("World Bank", n),
    last_updated = rep(as.character(response[[1L]]$lastupdated), n),
    stringsAsFactors = FALSE
  )
  if (drop_na) out <- out[!is.na(out$value), , drop = FALSE]
  out <- out[order(out$year), , drop = FALSE]
  rownames(out) <- NULL
  .new_health_data(out, "World Bank Indicators API", indicator)
}

.wb_response_column <- function(records, parent, child, n = NROW(records)) {
  nested <- records[[parent]]
  if (is.data.frame(nested) && child %in% names(nested))
    return(as.character(nested[[child]]))

  flattened <- paste(parent, child, sep = ".")
  if (flattened %in% names(records))
    return(as.character(records[[flattened]]))

  rep(NA_character_, n)
}

.catalogue_unit <- function(code, source) {
  catalogue <- .health_catalogue_data()
  hit <- catalogue$unit[catalogue$code == code & catalogue$source == source]
  if (length(hit)) hit[[1L]] else NA_character_
}
