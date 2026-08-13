\name{who_health}
\alias{who_health}
\title{Retrieve Tanzania indicators from the WHO Global Health Observatory}
\usage{who_health(indicator = "WHOSIS_000001", start_year = NULL, end_year = NULL)}
\arguments{
\item{indicator}{A WHO Global Health Observatory indicator code.}
\item{start_year}{Optional first year.}
\item{end_year}{Optional last year.}
}
\value{A \code{tz_health_data} data frame; disaggregated indicators can have multiple rows per year.}
\description{Queries the WHO GHO OData service and restricts results to Tanzania.}
\examples{
\dontrun{who_health("WHOSIS_000001", 2010, 2022)}
}
