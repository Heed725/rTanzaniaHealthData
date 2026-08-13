#' Retrieve Tanzania indicators from the WHO Global Health Observatory
#'
#' Uses the WHO GHO OData API, restricting results to Tanzania (`TZA`). WHO
#' indicator codes can be discovered through [health_catalogue()] or the GHO.
#'
#' @param indicator A WHO GHO indicator code.
#' @param start_year Optional first year.
#' @param end_year Optional last year.
#' @return A `tz_health_data` data frame. Multiple rows per year can occur when
#'   WHO publishes sex, age, or other dimensional disaggregations.
#' @export
#' @examples
#' \dontrun{
#' who_health("WHOSIS_000001", 2010, 2022)
#' }
who_health <- function(indicator = "WHOSIS_000001", start_year = NULL, end_year = NULL) {
  .assert_scalar_character(indicator, "indicator")
  if (!is.null(start_year)) start_year <- .assert_year(start_year, "start_year")
  if (!is.null(end_year)) end_year <- .assert_year(end_year, "end_year")
  if (!is.null(start_year) && !is.null(end_year) && start_year > end_year)
    stop("`start_year` must not exceed `end_year`.", call. = FALSE)

  filter <- "SpatialDim eq 'TZA'"
  if (!is.null(start_year)) filter <- paste0(filter, " and TimeDim ge ", start_year)
  if (!is.null(end_year)) filter <- paste0(filter, " and TimeDim le ", end_year)
  url <- paste0("https://ghoapi.azureedge.net/api/", utils::URLencode(indicator, reserved = TRUE),
                "?$filter=", utils::URLencode(filter, reserved = TRUE))
  response <- .download_json(url)
  records <- response$value
  if (is.null(records) || !NROW(records))
    stop("WHO returned no records for indicator `", indicator, "` and the selected years.", call. = FALSE)
  if (!is.data.frame(records)) records <- as.data.frame(records, stringsAsFactors = FALSE)
  get_col <- function(name, default = NA) if (name %in% names(records)) records[[name]] else rep(default, NROW(records))
  numeric_value <- suppressWarnings(as.numeric(get_col("NumericValue")))
  display_value <- as.character(get_col("Value", NA_character_))
  numeric_value[is.na(numeric_value)] <- suppressWarnings(as.numeric(display_value[is.na(numeric_value)]))
  out <- data.frame(
    country = "United Republic of Tanzania", iso3 = "TZA", indicator = indicator,
    year = suppressWarnings(as.integer(get_col("TimeDim"))), value = numeric_value,
    display_value = display_value, sex = as.character(get_col("Dim1", NA_character_)),
    age_group = as.character(get_col("Dim2", NA_character_)),
    unit = .catalogue_unit(indicator, "who"), source = "WHO GHO",
    stringsAsFactors = FALSE
  )
  out <- out[order(out$year), , drop = FALSE]
  rownames(out) <- NULL
  .new_health_data(out, "WHO Global Health Observatory", indicator)
}
