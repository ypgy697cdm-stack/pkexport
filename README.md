# pkexport

pkexport is an R package that turns raw clinical pharmacokinetic (PK) data into a file ready for Monolix.

It has two functions:

- `standardize_pk_data()` combines separate dose, drug level, and covariate tables into one standard table, sorted by patient and time, with TIME (hours since first dose) and TAD (hours since the most recent dose).
- `to_monolix()` converts that standard table into Monolix format (ID, TIME, AMT, TINF, DV, EVID, MDV, plus covariates) and can write it to a .csv file.

## Installation

```r
# install.packages("devtools")
devtools::install_github("ypgy697cdm-stack/pkexport", build_vignettes = TRUE)
```

## Example

```r
library(pkexport)

std <- standardize_pk_data(pk_doses, pk_levels, pk_covariates)
mlx <- to_monolix(std, file = "monolix_data.csv")
```

The package includes made-up example data for 4 patients (`pk_doses`, `pk_levels`, `pk_covariates`). Times are hours since midnight on each patient's first dosing day.

For a full walkthrough, see the vignette:

```r
vignette("pkexport-intro", package = "pkexport")
```

## Authors

Charlie Salow and Shiva Kannayiram, PHC 6099 Final Project, University of Florida.
