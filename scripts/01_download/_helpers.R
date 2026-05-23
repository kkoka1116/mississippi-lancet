# -----------------------------------------------------------------------------
# _helpers.R
#
# Shared utilities for the download scripts in this directory. Every download
# script sources this file. Keeping these helpers in one place means a fix to
# (e.g.) the download-log format propagates to all sources at once.
# -----------------------------------------------------------------------------

suppressPackageStartupMessages({
  if (requireNamespace("fs", quietly = TRUE))    library(fs)
  if (requireNamespace("glue", quietly = TRUE))  library(glue)
  if (requireNamespace("here", quietly = TRUE))  library(here)
})

# Compute the raw-data subdirectory for a given source slug. Creates the
# directory if it doesn't exist. All download scripts write into
# data/raw/<slug>/ so that re-running a single script touches only its own
# output.
raw_dir_for <- function(slug) {
  # Use here() if available so the script works regardless of cwd.
  base <- if (requireNamespace("here", quietly = TRUE)) {
    here::here("data", "raw", slug)
  } else {
    file.path("data", "raw", slug)
  }
  if (!dir.exists(base)) dir.create(base, recursive = TRUE)
  base
}

# Append-only log of what was downloaded, when, and from where. Each download
# script calls this after a successful pull. The log lives alongside the data
# in data/raw/<slug>/_download.log; reading the log is the canonical way to
# learn which snapshot of a source we have.
log_download <- function(slug, source_url, file_path, notes = "") {
  log_file <- file.path(raw_dir_for(slug), "_download.log")
  line <- paste0(
    "ts=", format(Sys.time(), "%Y-%m-%dT%H:%M:%S%z"),
    " | source=", source_url,
    " | file=", file_path,
    " | size_bytes=", if (file.exists(file_path)) file.size(file_path) else NA,
    " | notes=", notes
  )
  cat(line, "\n", file = log_file, append = TRUE)
  invisible(NULL)
}

# Validate that a downloaded file is non-trivially non-empty and exists. Used
# as a sanity check immediately after every download. The threshold of 1 KB
# is a conservative lower bound — every real source returns far more than
# that, and a sub-1-KB file is almost always an error page.
assert_downloaded <- function(file_path, min_bytes = 1024L) {
  if (!file.exists(file_path)) {
    stop("Expected file not found after download: ", file_path)
  }
  sz <- file.size(file_path)
  if (sz < min_bytes) {
    stop(
      "Downloaded file is suspiciously small (", sz, " bytes < ",
      min_bytes, " threshold): ", file_path,
      "\n  Inspect the file — likely an error page or stub response."
    )
  }
  invisible(sz)
}

# Read an env var (loaded from .Renviron if R was started with project root
# as cwd). Returns NA if unset; callers decide whether to stop() or proceed.
get_env <- function(name) {
  v <- Sys.getenv(name, unset = NA)
  if (is.na(v) || nchar(v) == 0) NA_character_ else v
}

# Announce the start of a download script in a consistent format. Makes
# `make data` output readable when many scripts run sequentially.
announce <- function(slug, description) {
  cat(strrep("-", 72), "\n", sep = "")
  cat(glue::glue("[{slug}] {description}"), "\n", sep = "")
  cat(strrep("-", 72), "\n", sep = "")
}

# Mark a script's TODO sections in week 1 so the output of `make data` shows
# clearly what is real and what is still a stub.
note_stub <- function(what) {
  cat("  [WEEK-1 STUB] ", what, "\n", sep = "")
}
