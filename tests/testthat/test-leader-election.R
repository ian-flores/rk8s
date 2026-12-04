test_that("a lease observer starts empty", {
  obs <- rk8s:::new_lease_observer()
  expect_null(obs$record)
  expect_true(is.na(obs$time))
})
