#' eBird Taxonomy v2026
#'
#' Clements, J. F., P. C. Rasmussen, T. S. Schulenberg, M. J. Iliff, 
#' J. A. Gerbracht, D. Lepage, A. Spencer, S. M. Billerman, B. L. Sullivan, 
#' M. Smith, and C. L. Wood. 2026. The eBird/Clements checklist of 
#' Birds of the World: v2026.
#' 
#'
#' @format ## `tax`
#' A data frame with 18,631 rows and 15 columns:
#' \describe{
#'   \item{sciName}{Scientific name}
#'   \item{comName}{Common name}
#'   \item{speciesCode}{Species code}
#'   \item{category}{Taxon category}
#'   \item{taxonOrder}{Taxonomic order}
#'   \item{bandingCodes}{Banding lookup codes}
#'   \item{comNameCodes}{Common name lookup codes}
#'   \item{sciNameCodes}{Scientific name lookup codes}
#'   \item{order}{Order scientific name}
#'   \item{familyCode}{Family code}
#'   \item{familyComName}{Family common name}
#'   \item{familySciName}{Family scientific name}
#'   \item{reportAs}{Report as taxon}
#'   \item{extinct}{Extinct}
#'   \item{extinctYear}{Extinction year}
#' }
#'
#' The taxonomy version is stored in the \code{"version"} attribute
#' (e.g. \code{attr(tax, "version")}), and can be compared with the latest
#' version available from \code{\link{ebirdtaxonomyversion}}.
#' @source \url{https://www.birds.cornell.edu/clementschecklist/download/}
"tax"
