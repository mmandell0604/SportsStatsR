
#' Create a Player Statistics Object
#'
#' Creates an object of class player_stats using an individual
#' player's statistical information.
#'
#' @param data A data frame containing football player statistics.
#' @param player_name The name of the player to summarize.
#'
#' @return An object of class player_stats.
#'
#' @examples
#' data(sports_data)
#' player_stats(sports_data, "John Smith")
#'
#' @export

player_stats <- function(data, player_name) {

  result <- player_summary(data, player_name)

  structure(
    result,
    class = c("player_stats", "data.frame")
  )
}


#' Print Player Statistics
#'
#' Displays a player_stats object in a customized format.
#'
#' @param x An object of class player_stats.
#' @param ... Additional arguments passed to print.
#'
#' @return Invisibly returns the player_stats object.
#'
#' @export

print.player_stats <- function(x, ...) {

  cat("\n")
  cat("===== SportsStatsR Player Report =====\n")
  cat("Player:", x$player, "\n")
  cat("Team:", x$team, "\n")
  cat("Position:", x$position, "\n")
  cat("======================================\n")

  NextMethod("print")

  invisible(x)
}
