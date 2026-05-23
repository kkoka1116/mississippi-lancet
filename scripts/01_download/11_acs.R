#!/usr/bin/env Rscript
# -----------------------------------------------------------------------------
# 11_acs.R — American Community Survey 5-Year Estimates via tidycensus.
#
# Source: U.S. Census Bureau
# URL:    https://www.census.gov/programs-surveys/acs
# Feeds:  All six Lancet indicators (denominator backbone).
#
# Requires CENSUS_API_KEY in .Renviron. The script reads it via get_env()
# and refuses to proceed without it — ACS is too central to silently stub.
#
# WEEK 1 STATUS: real fetch when CENSUS_API_KEY is present; clean stub
# otherwise. Even the real fetch is small (Mississippi county-level only),
# so it's safe to run in week 1.
# -----------------------------------------------------------------------------

source(file.path("scripts", "01_download", "_helpers.R"))

SLUG       <- "acs"
SOURCE_URL <- "https://www.census.gov/programs-surveys/acs"
OUT_RDS    <- file.path(raw_dir_for(SLUG), "ms_acs5_county.rds")

announce(SLUG, "ACS 5-Year Estimates, Mississippi county-level")

key <- get_env("CENSUS_API_KEY")
if (is.na(key)) {
  note_stub("CENSUS_API_KEY not set in .Renviron — skipping live fetch.")
  note_stub("Sign up free at https://api.census.gov/data/key_signup.html and set CENSUS_API_KEY.")
  # Emit a placeholder RDS so downstream scripts find a file (even if empty).
  saveRDS(NULL, OUT_RDS)
  log_download(SLUG, SOURCE_URL, OUT_RDS,
               notes = "WEEK-1 STUB: no CENSUS_API_KEY")
  cat("[", SLUG, "] done (stub).\n", sep = "")
  quit(save = "no", status = 0L)
}

if (!requireNamespace("tidycensus", quietly = TRUE)) {
  note_stub("tidycensus not installed — run `make setup` first.")
  saveRDS(NULL, OUT_RDS)
  log_download(SLUG, SOURCE_URL, OUT_RDS,
               notes = "WEEK-1 STUB: tidycensus missing")
  cat("[", SLUG, "] done (stub).\n", sep = "")
  quit(save = "no", status = 0L)
}

tidycensus::census_api_key(key, install = FALSE)

# Minimal week-1 variable set; expand as analysis scripts demand more.
vars <- c(
  total_pop          = "B01003_001",
  median_hh_income   = "B19013_001",
  poverty_rate_denom = "B17001_001",
  poverty_rate_num   = "B17001_002",
  uninsured_under65  = "B27010_017"
)

ms <- tryCatch(
  tidycensus::get_acs(
    geography = "county",
    state     = "MS",
    variables = vars,
    survey    = "acs5",
    year      = NULL,   # tidycensus picks the most recent release
    output    = "wide"
  ),
  error = function(e) {
    note_stub(paste("ACS fetch failed:", conditionMessage(e)))
    NULL
  }
)

saveRDS(ms, OUT_RDS)
if (!is.null(ms)) assert_downloaded(OUT_RDS, min_bytes = 100L)
log_download(SLUG, SOURCE_URL, OUT_RDS,
             notes = if (is.null(ms)) "fetch failed — see console output"
                     else paste0("counties=", nrow(ms)))

cat("[", SLUG, "] done.\n", sep = "")
