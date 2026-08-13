#' Summarise a health-indicator time series
#'
#' @param data A data frame returned by [tanzania_health()] or [who_health()].
#' @return A one-row data frame with observation count, year range, latest
#'   value, minimum, maximum, mean, and absolute change.
#' @export
#' @examples
#' x <- structure(data.frame(year = 2020:2022, value = c(10, 12, 15)),
#'                class = c("tz_health_data", "data.frame"))
#' health_summary(x)
health_summary <- function(data) {
  if (!is.data.frame(data) || !all(c("year", "value") %in% names(data)))
    stop("`data` must contain `year` and `value` columns.", call. = FALSE)
  complete <- data[!is.na(data$year) & !is.na(data$value), c("year", "value"), drop = FALSE]
  if (!NROW(complete)) stop("`data` has no complete year/value observations.", call. = FALSE)
  yearly <- stats::aggregate(value ~ year, complete, mean)
  yearly <- yearly[order(yearly$year), , drop = FALSE]
  data.frame(
    observations = NROW(complete), first_year = min(yearly$year), last_year = max(yearly$year),
    latest_value = tail(yearly$value, 1L), minimum = min(complete$value),
    maximum = max(complete$value), mean = mean(complete$value),
    absolute_change = tail(yearly$value, 1L) - head(yearly$value, 1L),
    stringsAsFactors = FALSE
  )
}
