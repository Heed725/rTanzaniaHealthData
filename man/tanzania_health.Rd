\name{tanzania_health}
\alias{tanzania_health}
\title{Retrieve Tanzania health indicators from the World Bank}
\usage{
tanzania_health(indicator = "SP.DYN.LE00.IN", start_year = 2000,
  end_year = as.integer(format(Sys.Date(), "\%Y")), drop_na = TRUE)
}
\arguments{
\item{indicator}{A World Bank indicator code.}
\item{start_year}{First year to return.}
\item{end_year}{Last year to return.}
\item{drop_na}{Whether observations with missing values should be removed.}
}
\value{A \code{tz_health_data} data frame containing a national time series.}
\description{Downloads a health indicator for Tanzania from the World Bank v2 Indicators API.}
\examples{
\dontrun{tanzania_health("SP.DYN.LE00.IN", 2000, 2023)}
}
