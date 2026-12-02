
#' Calculate a Rolling Average
#'
#' Calculates a rolling average of a player's statistics
#' across consecutive games.
#'
#' @param x A numeric vector containing game-by-game statistics.
#' @param window An integer specifying the number of games
#' to include in each rolling average. Defaults to 3.
#'
#' @return A data frame containing game numbers, original
#' statistics, and rolling averages.
#'
#' @examples
#' yards <- c(85, 110, 95, 120, 105, 130)
#' rolling_average(yards, window = 3)
#'
#' @export
rolling_average <- function(x, window = 3) {

  if (!is.numeric(x) || is.matrix(x) || !is.null(dim(x))) {
    stop("x must be a numeric vector.")
  }

  if (length(x) < 1 || any(!is.finite(x))) {
    stop("x must contain finite numeric values.")
  }

  if (!is.numeric(window) || length(window) != 1 ||
      !is.finite(window) || window < 1 ||
      window != as.integer(window)) {
    stop("window must be a positive integer.")
  }

  if (window > length(x)) {
    stop("window cannot be larger than the length of x.")
  }

  averages <- rep(NA_real_, length(x))

  for (i in seq(window, length(x))) {
    averages[i] <- mean(x[(i - window + 1):i])
  }

  result <- data.frame(
    game = seq_along(x),
    statistic = x,
    rolling_average = averages
  )

  return(result)
}
