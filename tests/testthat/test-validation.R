test_that("download functions validate before networking", {
  expect_error(tanzania_health("x", 2025, 2020), "must not exceed")
  expect_error(tanzania_health(character()), "non-empty")
  expect_error(who_health("x", 2025, 2020), "must not exceed")
})
