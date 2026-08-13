test_that("catalogue filters source and search terms", {
  x <- health_catalogue(source = "world_bank", search = "mortality")
  expect_s3_class(x, "data.frame")
  expect_true(NROW(x) >= 3)
  expect_true(all(x$source == "world_bank"))
})

test_that("catalogue validates arguments", {
  expect_error(health_catalogue(source = "other"))
  expect_error(health_catalogue(search = character()))
})
