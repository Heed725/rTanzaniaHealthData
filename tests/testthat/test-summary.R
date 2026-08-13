test_that("health_summary computes ordered change", {
  x <- data.frame(year = c(2022, 2020, 2021), value = c(15, 10, 12))
  out <- health_summary(x)
  expect_equal(out$latest_value, 15)
  expect_equal(out$absolute_change, 5)
  expect_equal(out$first_year, 2020)
})

test_that("health_summary rejects incomplete input", {
  expect_error(health_summary(data.frame(x = 1)))
  expect_error(health_summary(data.frame(year = NA, value = NA)))
})
