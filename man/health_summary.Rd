\name{health_summary}
\alias{health_summary}
\title{Summarise a health-indicator time series}
\usage{health_summary(data)}
\arguments{\item{data}{A data frame with \code{year} and \code{value} columns.}}
\value{A one-row data frame containing the period, latest value, range, mean, and change.}
\description{Produces a compact numeric summary of a Tanzania health time series.}
\examples{
x <- data.frame(year = 2020:2022, value = c(10, 12, 15))
health_summary(x)
}
