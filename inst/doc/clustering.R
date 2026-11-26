## ----setup, include = FALSE---------------------------------------------------
knitr::opts_chunk$set(
  collapse = TRUE,
  comment = "#>",
  fig.width = 9,
  fig.height = 4.5,
  out.width = "100%",
  fig.alt = "Visualization"
)
has_cograph <- requireNamespace("cograph", quietly = TRUE)

## ----data---------------------------------------------------------------------
library(Nestimate)
net <- build_network(human_long, method = "tna", action = "cluster",
                     actor = "session_id", time = "order_in_session")

## ----hamming------------------------------------------------------------------
clusters_hamming <- build_clusters(net, k = 3)
clusters_hamming

## ----hamming-length-----------------------------------------------------------
set.seed(2026)
sequence_metrics(build_network(clusters_hamming), indices = "valid_n")

## ----choice-k-----------------------------------------------------------------
choice_k <- cluster_choice(net, k = 2:4, method = c("pam", "ward.D2",
                                                    "average"))
choice_k
plot(choice_k, type = "lines")

## ----choice-distance----------------------------------------------------------
choice_distance <- cluster_choice(net, k = 2,
                                  dissimilarity = c("hamming", "lv", "lcs",
                                                    "qgram", "cosine",
                                                    "jaccard"),
                                  method = "pam")
choice_distance
plot(choice_distance, type = "bars", abbrev = TRUE)

## ----choice-cosine------------------------------------------------------------
choice_cosine <- cluster_choice(net, k = 2:4, dissimilarity = "cosine",
                                method = c("pam", "ward.D2"))
choice_cosine
plot(choice_cosine, type = "tradeoff")

## ----clusters-----------------------------------------------------------------
clusters <- build_clusters(net, k = 2, dissimilarity = "cosine")
clusters

## ----diagnostics--------------------------------------------------------------
diagnostics <- cluster_diagnostics(clusters)
diagnostics
plot(diagnostics, type = "silhouette")

## ----mds, fig.height = 5------------------------------------------------------
plot(clusters, type = "mds")

## ----clusters-index, fig.height = 5-------------------------------------------
sequence_plot(clusters, type = "index", ncol = 2, nrow = 1, trim = 0.9)

## ----clusters-distribution----------------------------------------------------
sequence_plot(clusters, type = "distribution", ncol = 2, nrow = 1,
              trim = 0.9)

## ----clusters-indices---------------------------------------------------------
set.seed(2026)
sequence_metrics(build_network(clusters),
                 indices = c("valid_n", "transition_rate",
                             "longitudinal_entropy", "dominant_proportion"))

## ----mmm-choice---------------------------------------------------------------
mixture_choice <- compare_mmm(net, k = 2:5, seed = 2026)
mixture_choice
plot(mixture_choice)

## ----mmm----------------------------------------------------------------------
mixture <- build_mmm(net, k = 2, seed = 2026)
mixture

## ----mmm-diagnostics----------------------------------------------------------
mixture_diagnostics <- cluster_diagnostics(mixture)
mixture_diagnostics
plot(mixture_diagnostics, type = "posterior")

## ----mmm-sequences, fig.height = 5--------------------------------------------
sequence_plot(mixture, type = "index", ncol = 2, nrow = 1, trim = 0.9)

## ----networks-build-----------------------------------------------------------
cluster_networks <- build_network(clusters)
cluster_networks

## ----networks-plot, eval = has_cograph, fig.height = 5------------------------
plot(cluster_networks)

## ----networks-shortcut--------------------------------------------------------
one_call <- cluster_network(net, k = 2, cluster_by = "pam",
                            dissimilarity = "cosine")
one_call
cluster_diagnostics(one_call)

## ----networks-mmm-------------------------------------------------------------
build_network(mixture)

## ----comparison---------------------------------------------------------------
set.seed(2026)
permutation(cluster_networks, iter = 1000)

