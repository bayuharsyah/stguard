#' Classify Stunting Status
#'
#' Classifies whether a child is stunted based on HAZ score.
#'
#' @param haz Height-for-Age Z-score
#' @return "Stunted" or "Normal"
#' @examples
#' classify_stunting(-2.5)
#' @export

classify_stunting <- function(haz) {
  if (!is.numeric(haz)) {
    stop("haz must be numeric")
  }

  if (haz < -2) {
    return("Stunted")
  } else {
    return("Normal")
  }
}
