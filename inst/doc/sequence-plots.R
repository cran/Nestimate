## ----include = FALSE----------------------------------------------------------
knitr::opts_chunk$set(collapse = TRUE, comment = "#>",
                      fig.width = 9, fig.height = 4.5,
                      out.width = "100%",
                      dev = "png", dpi = 72)

## ----data---------------------------------------------------------------------
library(Nestimate)
head(trajectories)

## ----heatmap, fig.height = 5.5------------------------------------------------
sequence_plot(trajectories)

## ----heatmap-start, fig.height = 5.5------------------------------------------
sequence_plot(trajectories, sort = "start")

## ----heatmap-k, fig.height = 5.5----------------------------------------------
sequence_plot(trajectories, k = 3)

## ----clusters-----------------------------------------------------------------
clusters <- build_clusters(trajectories, k = 3,
                           dissimilarity = "hamming", method = "ward.D2")
clusters

## ----index-clusters, fig.height = 4-------------------------------------------
sequence_plot(clusters, type = "index", ncol = 3, nrow = 1)

## ----distribution-------------------------------------------------------------
sequence_plot(trajectories, type = "distribution")

## ----distribution-observed----------------------------------------------------
sequence_plot(trajectories, type = "distribution", na = FALSE)

## ----distribution-clusters, fig.height = 4------------------------------------
sequence_plot(clusters, type = "distribution", ncol = 3, nrow = 1)

## ----event-log, fig.height = 5.5----------------------------------------------
sequence_plot(human_long, actor = "session_id", action = "cluster",
              time = "order_in_session", trim = 0.9)

## ----daily--------------------------------------------------------------------
head(daily_actions)

## ----daily-single, fig.height = 5---------------------------------------------
sequence_plot(daily_actions, actor = "student", action = "action",
              type = "index")

## ----daily-stretch, fig.height = 5--------------------------------------------
sequence_plot(daily_actions, actor = "student", action = "action",
              periods = "day")

## ----daily-border, fig.height = 5---------------------------------------------
sequence_plot(daily_actions, actor = "student", action = "action",
              periods = "day", type = "index", row_gap = 0.15,
              cell_border = "white")

## ----daily-pad, fig.height = 5------------------------------------------------
sequence_plot(daily_actions, actor = "student", action = "action",
              periods = "day", type = "index", row_gap = 0.15,
              fill = "pad")

## ----daily-clusters, fig.height = 5-------------------------------------------
sequence_plot(daily_actions, actor = "student", action = "action",
              periods = "day", k = 3, k_color = "black")

## ----daily-network, fig.height = 5--------------------------------------------
daily_net <- build_network(daily_actions, method = "relative",
                           actor = "student", action = "action",
                           session = "day")
sequence_plot(daily_net, periods = "day")

## ----mcml, fig.height = 7-----------------------------------------------------
fit <- build_mcml(
  group_regulation_long,
  clusters = list(Cognitive  = c("discuss", "synthesis", "consensus",
                                 "cohesion"),
                  Regulation = c("plan", "monitor", "adapt", "coregulate"),
                  Affective  = "emotion"),
  actor = "Actor", action = "Action", time = "Time")
sequence_plot(fit, type = "distribution")

## ----appearance, fig.height = 5.5---------------------------------------------
sequence_plot(trajectories, k = 3,
              state_colors = c("#009E73", "#E69F00", "#D55E00"),
              legend = "bottom", legend_title = "Engagement",
              cell_border = "grey70", tick = 3,
              main = "Student engagement trajectories")

## ----colours, fig.height = 5--------------------------------------------------
engagement <- build_network(trajectories, method = "relative")
engagement <- set_state_colors(engagement, c(Active = "#009E73",
                                             Average = "#56B4E9",
                                             Disengaged = "#D55E00"))
state_colors(engagement)
sequence_plot(engagement, k = 3)

