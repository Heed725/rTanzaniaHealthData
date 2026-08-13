test_that("download functions validate before networking", {
  expect_error(tanzania_health("x", 2025, 2020), "must not exceed")
  expect_error(tanzania_health(character()), "non-empty")
  expect_error(who_health("x", 2025, 2020), "must not exceed")
})

test_that("World Bank nested response columns are parsed", {
  records <- data.frame(
    countryiso3code = c("TZA", "TZA"),
    date = c("2023", "2022"),
    value = c(66.4, 66.1),
    stringsAsFactors = FALSE
  )
  records$country <- data.frame(id = c("TZ", "TZ"), value = c("Tanzania", "Tanzania"))
  records$indicator <- data.frame(
    id = c("SP.DYN.LE00.IN", "SP.DYN.LE00.IN"),
    value = c("Life expectancy at birth", "Life expectancy at birth")
  )

  country <- rTanzaniaHealthData:::.wb_response_column(records, "country", "value")
  indicator <- rTanzaniaHealthData:::.wb_response_column(records, "indicator", "value")

  expect_equal(country, c("Tanzania", "Tanzania"))
  expect_equal(indicator, rep("Life expectancy at birth", 2))
})
