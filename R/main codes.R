usethis::use_mit_license()

usethis::use_readme_md()

list.files()

sports_data <- data.frame(
  player = c(
    "John Smith", "Mike Johnson", "Chris Davis",
    "James Wilson", "Robert Brown", "David Miller",
    "Kevin Anderson", "Daniel Thomas"
  ),

  team = c(
    "TB", "KC", "BUF", "SF",
    "PHI", "DAL", "MIA", "BAL"
  ),

  position = c(
    "QB", "QB", "RB", "RB",
    "WR", "WR", "WR", "RB"
  ),

  games = c(17, 16, 15, 17, 16, 15, 17, 14),

  pass_yards = c(
    4200, 3850, 0, 0, 0, 0, 0, 0
  ),

  pass_tds = c(
    32, 28, 0, 0, 0, 0, 0, 0
  ),

  rush_yards = c(
    250, 180, 1250, 1100, 45, 30, 20, 980
  ),

  rec_yards = c(
    0, 0, 350, 275, 1350, 1180, 1050, 420
  ),

  receptions = c(
    0, 0, 45, 38, 95, 82, 76, 52
  )
)

usethis::use_data(
  sports_data,
  overwrite = TRUE
)

head(sports_data)

usethis::use_r("sports_data")

devtools::document()

usethis::use_r("player_summary")

devtools::load_all()

data("sports_data", package = "SportsStatsR")

player_summary(sports_data, "John Smith")

player_summary(sports_data, "Tom Brady")

usethis::use_r("rank_players")

devtools::document()
devtools::load_all()

rank_players(sports_data, "rush_yards")

rank_players(
  sports_data,
  "rush_yards",
  decreasing = FALSE
)

rank_players(sports_data, "rec_yards")

rank_players(sports_data, "fake_stat")

usethis::use_r("compare_players")

devtools::document()
devtools::load_all()

compare_players(
  sports_data,
  c("John Smith", "Mike Johnson")
)

compare_players(
  sports_data,
  c("John Smith", "Robert Brown", "David Miller")
)

usethis::use_r("player_stats")

devtools::document()

devtools::load_all()

data("sports_data", package = "SportsStatsR")

john <- player_stats(sports_data, "John Smith")

john

usethis::use_r("rolling_average")

devtools::document()
devtools::load_all()

yards <- c(85, 110, 95, 120, 105, 130)

rolling_average(yards, window = 3)

usethis::use_package("ggplot2")

usethis::use_r("plot_player_stats")

devtools::document()
devtools::load_all()

plot_player_stats(sports_data, "rush_yards")

devtools::document()
devtools::check()

devtools::install()
library(SportsStatsR)

usethis::use_git()

usethis::use_git_config(
  user.name = "mmandell0604",
  user.email = "mjman0604@gmail.com"
)

usethis::use_github()

