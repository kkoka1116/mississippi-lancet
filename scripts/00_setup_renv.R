#!/usr/bin/env Rscript
# -----------------------------------------------------------------------------
# 00_setup_renv.R
#
# Bootstrap the renv environment for this project.
#
# Run ONCE after cloning the repo. Subsequent reproductions should use
# `renv::restore()` driven by the committed `renv.lock`.
#
# This script:
#   1. Installs the `renv` package itself if not present.
#   2. Initializes renv (bare, so it does not auto-scan for packages).
#   3. Installs the core analytic stack at known-good versions.
#   4. Snapshots to renv.lock.
#
# Why bare init + explicit installs?
#   - renv's `dependencies()` scan picks up library() calls in scripts that
#     don't exist yet (week 1: download stubs only). A bare init plus an
#     explicit install list gives us a deterministic lockfile from day one.
# -----------------------------------------------------------------------------

if (!requireNamespace("renv", quietly = TRUE)) {
  install.packages("renv", repos = "https://cloud.r-project.org")
}

# Use bare init: don't try to discover dependencies from source files yet.
if (!file.exists("renv.lock")) {
  renv::init(bare = TRUE, restart = FALSE)
}

# Core analytic stack. Pinned to CRAN; renv records the resolved versions.
pkgs <- c(
  # Data wrangling
  "tidyverse",   # dplyr, tidyr, readr, purrr, tibble, stringr, forcats, ggplot2
  "janitor",     # column-name cleanup, tabyl
  "glue",        # string interpolation
  "fs",          # filesystem ops
  "here",        # project-relative paths
  "lubridate",   # dates
  # Geospatial
  "sf",          # simple features
  "tigris",      # TIGER/Line shapefile pulls
  "tmap",        # thematic maps
  # Census / public data APIs
  "tidycensus",  # ACS pulls via the Census API
  # Drive-time / routing
  "osrm",        # OSRM REST client (used in week 2 with local Docker instance)
  # Tables and reporting
  "gt",          # publication-quality tables
  "knitr",       # required by Quarto for R code chunks
  "rmarkdown"    # required by Quarto for some PDF features
)

installed <- rownames(installed.packages())
to_install <- setdiff(pkgs, installed)

if (length(to_install) > 0) {
  message("Installing ", length(to_install), " packages via renv::install ...")
  renv::install(to_install)
}

# Snapshot to renv.lock. type = "all" captures every loaded namespace, not
# only those discovered by static analysis of the (still empty) script tree.
renv::snapshot(type = "all", prompt = FALSE)

message("renv setup complete. Lockfile written to renv.lock.")
