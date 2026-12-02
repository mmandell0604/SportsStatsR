
#' Summarize an Individual Player's Statistics
#'
#' Calculates per-game averages and summarizes the statistics
#' for a selected football player.
#'
#' @param data A data frame containing football player statistics.
#' @param player_name The name of the player to summarize.
#'
#' @return A data frame containing the player's information,
#' per-game averages, and passing touchdowns.
#'
#' @examples
#' data(sports_data)
#' player_summary(sports_data, "John Smith")
#'
#' @export

player_summary <- function(data, player_name) {

  if (!is.data.frame(data)) {
    stop("data must be a data frame.")
  }

  required_columns <- c(
    "player", "team", "position", "games",
    "pass_yards", "pass_tds", "rush_yards",
    "rec_yards", "receptions"
  )

  if (!all(required_columns %in% names(data))) {
    stop("The dataset is missing required columns.")
  }

  player_data <- data[data$player == player_name, ]

  if (nrow(player_data) == 0) {
    stop("Player not found in the dataset.")
  }

  if (nrow(player_data) > 1) {
    stop("Multiple records found for this player.")
  }

  if (is.na(player_data$games) || player_data$games <= 0) {
    stop("Games played must be greater than zero.")
  }

  result <- data.frame(
    player = player_data$player,
    team = player_data$team,
    position = player_data$position,
    games = player_data$games,
    avg_pass_yards = player_data$pass_yards / player_data$games,
    avg_rush_yards = player_data$rush_yards / player_data$games,
    avg_rec_yards = player_data$rec_yards / player_data$games,
    avg_receptions = player_data$receptions / player_data$games,
    pass_tds = player_data$pass_tds
  )

  return(result)
}
