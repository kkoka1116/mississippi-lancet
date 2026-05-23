#!/usr/bin/env Rscript
# -----------------------------------------------------------------------------
# 04_cms_care_compare.R — CMS Care Compare (Hospital Compare) quarterly data.
#
# Source: Centers for Medicare & Medicaid Services
# URL:    https://data.cms.gov/provider-data/
# Feeds:  Lancet Indicator 3 (volume denominators); Indicator 4 (mortality).
#
# CMS publishes the full quarterly Care Compare archive as a single ZIP plus
# individual datasets via Socrata. We pull the latest archive ZIP, then in
# the cleaning step extract only the measure files we need (PSI-04, PSI-90,
# post-op mortality, readmission, star rating).
#
# WEEK 1 STATUS: stub. The archive URL embeds a date stamp that changes per
# release; week 2 will add the small bit of HTML parsing needed to discover
# the current archive URL from the provider-data landing page.
# -----------------------------------------------------------------------------

source(file.path("scripts", "01_download", "_helpers.R"))

SLUG       <- "cms_care_compare"
SOURCE_URL <- "https://data.cms.gov/provider-data/"
OUT_ZIP    <- file.path(raw_dir_for(SLUG), "hospitals_archive.zip")

announce(SLUG, "CMS Care Compare quarterly archive")

note_stub("Resolve the current archive URL by scraping the provider-data page.")
note_stub("Optional: set CMS_APP_TOKEN in .Renviron to lift rate limits.")
note_stub("Extract only the measure CSVs the analysis touches, not the full archive.")

token <- get_env("CMS_APP_TOKEN")
if (is.na(token)) {
  cat("  CMS_APP_TOKEN not set — proceeding without app token (lower rate limit).\n")
}

# No real fetch in week 1; emit an empty file so the log entry has something
# to record, then move on.
file.create(OUT_ZIP)
log_download(SLUG, SOURCE_URL, OUT_ZIP,
             notes = "WEEK-1 STUB: empty placeholder; replace with archive ZIP fetch")

cat("[", SLUG, "] done.\n", sep = "")
