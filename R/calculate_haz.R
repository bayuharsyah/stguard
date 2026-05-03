#' Calculate Height-for-Age Z-score
#'
#' @param height Child height in cm
#' @param age Age in months
#' @param sex "male" or "female"
#' @return Z-score
#' @export

calculate_haz <- function(height, age, sex) {

  # check inputs
  if (!sex %in% c("male", "female")) {
    stop("sex must be 'male' or 'female'")
  }

  if (!is.numeric(height) || !is.numeric(age)) {
    stop("height and age must be numeric")
  }

  # simplified example (not real WHO calculation)
  if (sex == "male") {
    haz <- (height - (50 + age * 0.5)) / 5
  } else {
    haz <- (height - (49 + age * 0.45)) / 5
  }

  return(haz)
}
