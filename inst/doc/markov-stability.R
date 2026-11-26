## ----setup, include=FALSE-----------------------------------------------------
knitr::opts_chunk$set(
  collapse  = TRUE,
  comment   = "#>",
  out.width = "100%",
  fig.width = 7,
  fig.height = 5,
  dpi       = 96,
  warning   = FALSE,
  message   = FALSE
)

## ----network------------------------------------------------------------------
library(Nestimate)
net <- build_network(trajectories, method = "relative")
net

## ----passage------------------------------------------------------------------
pt <- passage_time(net)
print(pt, digits = 2)
plot(pt)

## ----stability----------------------------------------------------------------
ms <- markov_stability(net)
summary(ms)
plot(ms)

## ----clusters-----------------------------------------------------------------
clusters <- build_clusters(trajectories, k = 3, seed = 2026)
clusters

## ----cluster-networks---------------------------------------------------------
cluster_networks <- build_network(clusters)
state_distribution(cluster_networks)

## ----cluster-passage, fig.width = 10, fig.height = 4--------------------------
cluster_pt <- passage_time(cluster_networks)
summary(cluster_pt)
plot(cluster_pt)

## ----cluster-stability--------------------------------------------------------
cluster_ms <- markov_stability(cluster_networks)
summary(cluster_ms)
plot(cluster_ms)

