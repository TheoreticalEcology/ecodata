test_that("every dataset loads and has a help page", {
  datasets = utils::data(package = "EcoData")$results[, "Item"]
  expect_true(length(datasets) > 0)
  for (d in datasets) {
    env = new.env()
    utils::data(list = d, package = "EcoData", envir = env)
    expect_true(exists(d, envir = env, inherits = FALSE), info = d)
    expect_true(length(utils::help(d, package = "EcoData")) > 0, info = d)
  }
})
