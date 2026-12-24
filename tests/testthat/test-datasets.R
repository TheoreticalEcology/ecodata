test_that("every dataset loads and has a help page", {
  datasets = utils::data(package = "EcoData")$results[, "Item"]
  expect_true(length(datasets) > 0)
  for (d in datasets) {
    env = new.env()
    utils::data(list = d, package = "EcoData", envir = env)
    expect_true(exists(d, envir = env, inherits = FALSE), info = d)
    # not utils::help(), which finds no help pages in devtools::test()
    expect_true(length(help(d, package = "EcoData")) > 0, info = d)
  }
})

test_that("seedBank has one row per site and species", {
  expect_equal(nrow(seedBank), 1312)
  expect_false(any(duplicated(seedBank[, c("Site", "Species")])))
})

test_that("nitrogenPlant has complete collection dates", {
  expect_s3_class(nitrogenPlant$Collectiondate, "Date")
  expect_false(anyNA(nitrogenPlant$Collectiondate))
  # only three specimens have a date that does not fit the year in the source
  expect_equal(sum(format(nitrogenPlant$Collectiondate, "%Y") != nitrogenPlant$Year), 3)
})

test_that("the categorical variables of arthritis are factors", {
  expect_equal(levels(arthritis$Treatment), c("Placebo", "Treated"))
  expect_equal(levels(arthritis$Sex), c("Female", "Male"))
  expect_s3_class(arthritis$Improved, "ordered")
  expect_equal(levels(arthritis$Improved), c("None", "Some", "Marked"))
})

test_that("students has one row per student, with the same answers in both courses", {
  same = c("guardian", "traveltime", "studytime", "schoolsup", "famsup", "activities", "higher",
           "romantic", "famrel", "freetime", "goout", "Dalc", "Walc", "health")
  expect_equal(nrow(students), 370)
  expect_true(all(students[paste0(same, ".x")] == students[paste0(same, ".y")]))
  expect_false(any(duplicated(students[, c(names(students)[1:13], paste0(same, ".x"))])))
})

test_that("the precipitation sums of marmots are consistent", {
  with(marmots, {
    expect_equal(JUNEPRECIP + JULYPRECIP, JUNJULPRECIP, tolerance = 1e-6)
    expect_equal(JULYPRECIP + AUGPRECIP, JULAUGPRECIP, tolerance = 1e-6)
    expect_equal(JUNEPRECIP + JULYPRECIP + AUGPRECIP, JUNAUGPRECIP, tolerance = 1e-6)
  })
})
