#' Catalogue of commonly used Tanzania health indicators
#'
#' @param source Optional source filter: `"world_bank"` or `"who"`.
#' @param search Optional case-insensitive text to match in indicator names,
#'   codes, topics, or descriptions.
#' @return A data frame containing source, code, indicator, topic, unit, and
#'   description.
#' @export
#' @examples
#' health_catalogue()
#' health_catalogue(search = "mortality")
health_catalogue <- function(source = NULL, search = NULL) {
  catalogue <- .health_catalogue_data()
  if (!is.null(source)) {
    source <- match.arg(source, c("world_bank", "who"))
    catalogue <- catalogue[catalogue$source == source, , drop = FALSE]
  }
  if (!is.null(search)) {
    .assert_scalar_character(search, "search")
    haystack <- apply(catalogue[c("code", "indicator", "topic", "description")],
                      1L, paste, collapse = " ")
    catalogue <- catalogue[grepl(search, haystack, ignore.case = TRUE), , drop = FALSE]
  }
  rownames(catalogue) <- NULL
  catalogue
}

.health_catalogue_data <- function() {
  data.frame(
    source = c(rep("world_bank", 12), rep("who", 5)),
    code = c(
      "SP.DYN.LE00.IN", "SP.DYN.IMRT.IN", "SH.DYN.MORT", "SH.STA.MMRT",
      "SH.XPD.CHEX.GD.ZS", "SH.XPD.OOPC.CH.ZS", "SH.MED.BEDS.ZS",
      "SH.MED.PHYS.ZS", "SH.IMM.IDPT", "SH.IMM.MEAS", "SH.H2O.BASW.ZS",
      "SH.STA.BRTC.ZS", "WHOSIS_000001", "WHOSIS_000002",
      "MDG_0000000001_EST", "WHS4_100", "WHS8_110"
    ),
    indicator = c(
      "Life expectancy at birth", "Infant mortality rate",
      "Under-five mortality rate", "Maternal mortality ratio",
      "Current health expenditure", "Out-of-pocket health expenditure",
      "Hospital beds", "Physicians", "DPT immunization coverage",
      "Measles immunization coverage", "Basic drinking water services",
      "Births attended by skilled health staff", "Life expectancy at birth",
      "Healthy life expectancy at birth", "Infant mortality rate",
      "Medical doctors", "Hospital beds"
    ),
    topic = c("mortality", "mortality", "mortality", "maternal health",
              "health financing", "health financing", "health workforce",
              "health workforce", "immunization", "immunization", "WASH",
              "maternal health", "mortality", "mortality", "mortality",
              "health workforce", "health services"),
    unit = c("years", "per 1,000 live births", "per 1,000 live births",
             "per 100,000 live births", "% of GDP", "% of current health expenditure",
             "per 1,000 people", "per 1,000 people", "% of children ages 12-23 months",
             "% of children ages 12-23 months", "% of population", "% of total",
             "years", "years", "per 1,000 live births", "density", "density"),
    description = c(
      "Expected years of life at birth.", "Deaths before age one per 1,000 live births.",
      "Deaths before age five per 1,000 live births.",
      "Maternal deaths per 100,000 live births.",
      "Health spending as a share of gross domestic product.",
      "Household out-of-pocket share of current health expenditure.",
      "Available hospital beds per 1,000 people.", "Physicians per 1,000 people.",
      "Children receiving three DPT doses.", "Children receiving measles vaccine.",
      "Population using at least basic drinking water services.",
      "Births attended by skilled personnel.", "WHO estimate of life expectancy.",
      "Expected years lived in full health.", "WHO estimate of infant mortality.",
      "WHO medical-doctor density indicator.", "WHO hospital-bed density indicator."
    ), stringsAsFactors = FALSE
  )
}
