
#' Compare Football Players
#'
#' Creates a comparison table for selected football players.
#'
#' @param data A data frame containing football player statistics.
#' @param players A character vector containing player names.
#'
#' @return A data frame containing the selected players and their statistics.
#'
#' @examples
#' data(sports_data)
#' compare_players(
#'   sports_data,
#'   c("John Smith", "Mike Johnson")
#' )
#'
#' @export

compare_players <- function(data, players) {

  if (!is.data.frame(data)) {
    stop("data must be a data frame.")
  }

  if (!is.character(players) || length(players) < 2) {
    stop("Please provide at least two player names.")
  }

  if (!"player" %in% names(data)) {
    stop("The dataset must contain a player column.")
  }

  if (anyDuplicated(data$player)) {
    stop("Each player must have only one record.")
  }

  missing_players <- setdiff(players, data$player)

  if (length(missing_players) > 0) {
    stop(
      paste(
        "Players not found:",
        paste(missing_players, collapse = ", ")
      )
    )
  }

  selected <- data[data$player %in% players, ]

  selected <- selected[
    match(players, selected$player),
  ]

  rownames(selected) <- NULL

  return(selected)
}
