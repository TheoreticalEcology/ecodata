# Notes for contributors and coding agents

EcoData is an R package with ecological datasets for teaching. Several courses load the datasets by name, so names, columns, types and row order should stay stable.

## Adding or changing a dataset

1. Put the raw file in `data-raw/`, unchanged.
2. Add the code that creates the dataset to `data-raw/DataCreationMaster.Rmd`, ending with `usethis::use_data()`. Do not edit files in `data/` by hand. If you change a dataset, compare the old and the new version, and make sure that only the intended values changed.
3. Write the help in `R/data.R` (roxygen2): what was measured, by whom, where and when; all variables with unit, coding and missing values; source and reference. Write "not documented" instead of guessing. Start `@format` with "A data frame with" and list the variables with `\item` in `\describe{}`, because `R CMD check` then compares the documented variables with the data. Then run `roxygen2::roxygenise()`; do not edit `man/` by hand.
4. Add a short example in `inst/examples/` and link it with `@example`. Packages used there must be listed in `DESCRIPTION`. Add the dataset to a topic table and to the method table in `vignettes/EcoData.Rmd`; the vignette stops with an error if a dataset is missing in the topic tables.
5. Add a test in `tests/testthat/test-datasets.R` if you corrected or changed values. Loading and the existence of a help page are tested for all datasets.
6. Describe changes that can affect the results of users in `NEWS.md` and in the pull request, and increase the version number (see below).

The missing values of the response in `titanic_ml`, `plantPollinator_df`, `nasa` and `wine` are test sets that are withheld on purpose. Do not fill them.

## Checking

```r
devtools::test()
devtools::check()
```

## Version number

Every state of the data on `master` has its own version number. Between releases, the version in `DESCRIPTION` has a fourth part that starts at 9000, e.g. 0.3.0.9000 after the release of 0.3.0. Increase it (9001, 9002, ...) with every change of a dataset or of `dataset_flower()`, and list the change in `NEWS.md` under "EcoData 0.3.0.9000 (development version)", with the current number. For a release, use a new minor version (0.4.0) if datasets were changed, added or removed, and a patch version (0.3.1) for other corrections. Set it in `DESCRIPTION` and as heading in `NEWS.md`, and tag this commit with the same number (v0.4.0). Directly afterwards, set the version to 0.4.0.9000.

## Where the datasets are used

Before you change or remove a dataset, check the current sources of the courses that use it. Update this table when the use changes.

| Repository | Datasets |
|---|---|
| [TheoreticalEcology/AdvancedRegressionModels](https://github.com/TheoreticalEcology/AdvancedRegressionModels) | anolisData, anolisTree, barbetData, barbetTree, bees, birdfeeding, elemental, elephant, elk, gpa, plantcounts, plantHeight, plantPhylo, redCards, scoutingAnts, seedBank, snails, snouter, soep, solomonislands, thickness, titanic, volcanoisland |
| [TheoreticalEcology/machinelearning](https://github.com/TheoreticalEcology/machinelearning) | dataset_flower(), nasa, plantPollinator_df, titanic_ml, wine |
| [TheoreticalEcology/DataScienceInR](https://github.com/TheoreticalEcology/DataScienceInR) | arthritis, birdabundance, birdfeeding, elephant, plantHeight, regrowth, titanic |
| [TheoreticalEcology/BScStatistikUndBioinformatik](https://github.com/TheoreticalEcology/BScStatistikUndBioinformatik) | birdfeeding, plantHeight, soep, titanic |
| [florianhartig/LearningBayes](https://github.com/florianhartig/LearningBayes) | volcanoisland |
| [citoverse/cito-workshop](https://github.com/citoverse/cito-workshop) | dataset_flower(), elephant |
| [eco4cast/Statistical-Methods-Seminar-Series](https://github.com/eco4cast/Statistical-Methods-Seminar-Series) | elephant |
