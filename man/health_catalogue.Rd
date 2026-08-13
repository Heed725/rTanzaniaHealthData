\name{health_catalogue}
\alias{health_catalogue}
\title{Catalogue of commonly used Tanzania health indicators}
\usage{health_catalogue(source = NULL, search = NULL)}
\arguments{
\item{source}{Optional source filter: \code{"world_bank"} or \code{"who"}.}
\item{search}{Optional case-insensitive text matched across catalogue fields.}
}
\value{A data frame with source, code, indicator, topic, unit, and description.}
\description{Lists and filters the package's curated indicator catalogue.}
\examples{
health_catalogue()
health_catalogue(search = "mortality")
}
