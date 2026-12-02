
#' Rank Football Players
#'
#' Ranks football players based on a selected statistical category.
#'
#' @param data A data frame containing player statistics.
#' @param statistic The numeric column used to rank players.
#' @param decreasing Logical. If TRUE, highest values rank first.
#'
#' @return A data frame containing player statistics and a ranking column.
#'
#' @examples
#' data(sports_data)
#' rank_players(sports_data, "rush_yards")
#' rank_players(sports_data, "pass_yards")
#'
#' @export

rank_players <- function(data, statistic = "pass_yards",
                         decreasing = TRUE) {

  if (!is.data.frame(data)) {
    stop("data must be a data frame.")
  }

  if (!"player" %in% names(data)) {
    stop("The dataset must contain a player column.")
  }

  if (!statistic %in% names(data)) {
    stop("The selected statistic does not exist.")
  }

  if (!is.numeric(data[[statistic]])) {
    stop("The selected statistic must be numeric.")
  }

  if (!is.logical(decreasing) || length(decreasing) != 1 ||
      is.na(decreasing)) {
    stop("decreasing must be TRUE or FALSE.")
  }

  result <- data

  if (decreasing) {
    result$rank <- rank(
      -result[[statistic]],
      ties.method = "min",
      na.last = "keep"
    )
  } else {
    result$rank <- rank(
      result[[statistic]],
      ties.method = "min",
      na.last = "keep"
    )
  }

  result <- result[
    order(result$rank, na.last = TRUE),
  ]

  result <- result[
    c("rank", setdiff(names(result), "rank"))
  ]

  rownames(result) <- NULL

  return(result)
}
