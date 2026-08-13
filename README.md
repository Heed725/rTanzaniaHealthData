# rTanzaniaHealthData

<!-- badges: start -->
[![R-CMD-check](https://github.com/Heed725/rTanzaniaHealthData/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/Heed725/rTanzaniaHealthData/actions/workflows/R-CMD-check.yaml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE.md)
<!-- badges: end -->

`rTanzaniaHealthData` makes national health indicators for Tanzania easy to
discover, download, and analyse in R. It provides consistent tidy outputs from
the World Bank Indicators API and the WHO Global Health Observatory.

## Installation

```r
install.packages("remotes")
remotes::install_github("Heed725/rTanzaniaHealthData")
```

## Quick start

```r
library(rTanzaniaHealthData)

# Browse curated indicators
health_catalogue(search = "mortality")

# Download World Bank data for Tanzania
life_expectancy <- tanzania_health(
  indicator = "SP.DYN.LE00.IN",
  start_year = 2000,
  end_year = 2023
)

health_summary(life_expectancy)
plot(life_expectancy$year, life_expectancy$value, type = "l",
     xlab = "Year", ylab = "Life expectancy (years)")

# Download a WHO GHO indicator
who_life_expectancy <- who_health("WHOSIS_000001", 2010, 2022)
```

## Main functions

| Function | Purpose |
|---|---|
| `health_catalogue()` | Find curated World Bank and WHO indicator codes |
| `tanzania_health()` | Retrieve a Tanzania time series from the World Bank |
| `who_health()` | Retrieve Tanzania records from WHO GHO |
| `health_summary()` | Calculate a compact time-series summary |

## Data sources and scope

The package downloads data at run time, so results reflect the upstream API at
the time of the request. World Bank data use country code `TZA`; WHO data use
spatial dimension `TZA`. Upstream estimates may be revised. Always record your
download date and consult indicator metadata before publication.

- [World Bank Indicators API](https://datahelpdesk.worldbank.org/knowledgebase/articles/889392)
- [WHO Global Health Observatory](https://www.who.int/data/gho)
- [WHO Athena API documentation](https://www.who.int/data/gho/info/athena-api)

## Contributing

Issues and pull requests are welcome. Please include the data source, indicator
code, expected unit, and a small reproducible example for new indicators or bug
reports.
