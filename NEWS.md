# EcoData 0.2.3.9000 (development version)

This version corrects several datasets, so analyses with these datasets can give different results than before. The changes are relative to the GitHub release 0.2.2. `packageVersion("EcoData")` shows 0.2.3 for the GitHub release 0.2.2 and for several older development versions with different data, and 0.2.3.9000 or higher from this version on.

## Changed datasets

- `seedBank`: 901 rows that were exact copies of other rows are removed (1312 instead of 2213 rows).
- `students`: 12 rows that combined two different students are removed (370 instead of 382 rows).
- `marmots`: the value of `JUNAUGPRECIP` for 1981 is corrected (2.08 instead of 4.61).
- `nitrogenPlant`: `Collectiondate` is now a date. Before, it was text, and most of the dates were stored as numbers.
- `arthritis`: `Treatment`, `Sex` and `Improved` are now factors. `Improved` is an ordered factor (None < Some < Marked).
- `melanoma`: all variables were in one single column. They are now in separate columns.
- `rikz` and `streams`: the column names were in the first row of the data. They are now the names of the columns, and all columns are numeric instead of text.

## Removed datasets

- `nitrofen` is removed, because all variables were in one single column. The data are in package boot (`boot::nitrofen`).

## Other changes

- `dataset_flower()`: on Windows, the downloaded file could not be loaded. After an interrupted download, the incomplete file was used again. Both problems are fixed. If you still get an error, delete the old file as described in `?dataset_flower`.
- The help pages of all datasets were revised and now describe all variables, or say what is not documented. Several sources were added, e.g. for `solomonislands` and `plantPhylo`.
- The vignette now lists all datasets by topic and by statistical method.
- New website with all help pages: <https://theoreticalecology.github.io/ecodata/>
