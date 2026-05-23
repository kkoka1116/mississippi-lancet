#!/usr/bin/env Rscript
# -----------------------------------------------------------------------------
# 01_hrsa_ahrf.R — HRSA Area Health Resources File (AHRF) download.
#
# Source: U.S. Health Resources and Services Administration
# URL:    https://data.hrsa.gov/topics/health-workforce/ahrf
# License: Public domain.
# Feeds:  Lancet Indicator 2 (workforce density); Indicator 3 (volume denom).
#
# The AHRF county-level file is published as a fixed-width ASCII file with
# a separate codebook describing column positions. Both must be downloaded.
# Full file is ~500 MB and contains tens of thousands of variables;
# subsetting to Mississippi happens in scripts/02_clean/.
#
# WEEK 1 STATUS: stub. Pulls the AHRF landing page to confirm reachability
# and writes a placeholder file so downstream scripts can be wired. Replace
# the placeholder download with the real fixed-width file in week 2 once we
# have the correct vintage URL (HRSA's CDN paths include a build hash that
# changes per release, so we cannot hard-code one).
# -----------------------------------------------------------------------------

source(file.path("scripts", "01_download", "_helpers.R"))

SLUG        <- "ahrf"
SOURCE_URL  <- "https://data.hrsa.gov/topics/health-workforce/ahrf"
LANDING_TXT <- file.path(raw_dir_for(SLUG), "ahrf_landing.html")

announce(SLUG, "HRSA Area Health Resources File (county-level)")

# Confirm reachability via the landing page. Real download swaps this for
# the fixed-width file pull.
tryCatch(
  download.file(SOURCE_URL, destfile = LANDING_TXT, mode = "wb", quiet = TRUE),
  error = function(e) {
    note_stub(paste("Landing page unreachable:", conditionMessage(e)))
  }
)

if (file.exists(LANDING_TXT)) {
  assert_downloaded(LANDING_TXT, min_bytes = 100L)
  log_download(SLUG, SOURCE_URL, LANDING_TXT,
               notes = "WEEK-1 STUB: landing page only")
}

note_stub("Replace landing-page fetch with fixed-width county-level AHRF pull.")
note_stub("Resolve the current vintage URL by parsing the HRSA download page.")
note_stub("Verify with checksum once HRSA publishes one (they currently do not).")

cat("[", SLUG, "] done.\n", sep = "")
