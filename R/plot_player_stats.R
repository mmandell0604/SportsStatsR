
#' Plot Football Player Statistics
#'
#' Creates a bar chart comparing players using a selected
#' statistical category.
#'
#' @param data A data frame containing football player statistics.
#' @param statistic The numeric statistic to visualize.
#'
#' @return A ggplot object displaying player statistics.
#'
#' @examples
#' data(sports_data)
#' plot_player_stats(sports_data, "rush_yards")
#' plot_player_stats(sports_data, "rec_yards")
#'
#' @export

plot_player_stats <- function(data, statistic = "rush_yards") {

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

  if (anyDuplicated(data$player)) {
    stop("Each player must have only one record.")
  }

  plot_data <- data.frame(
    player = data$player,
    value = data[[statistic]]
  )

  plot_data <- plot_data[!is.na(plot_data$value), ]

  if (nrow(plot_data) == 0) {
    stop("There are no valid values to plot.")
  }

  plot <- ggplot2::ggplot(
    plot_data,
    ggplot2::aes(
      x = stats::reorder(player, value),
      y = value
    )
  ) +
    ggplot2::geom_col(fill = "steelblue") +
    ggplot2::coord_flip() +
    ggplot2::labs(
      title = paste("Player Comparison:", statistic),
      x = "Player",
      y = statistic
    ) +
    ggplot2::theme_minimal()

  return(plot)
}
