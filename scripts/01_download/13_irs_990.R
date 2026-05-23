#!/usr/bin/env Rscript
# -----------------------------------------------------------------------------
# 13_irs_990.R — IRS Form 990 filings for MS nonprofit hospitals.
#
# Source: IRS Form 990 e-File data via ProPublica Nonprofit Explorer
# URL:    https://projects.propublica.org/nonprofits/
# Feeds:  Lancet Indicator 5 (charity care / safety net) and Indicator 6
#         (catastrophic expenditure context).
#
# ProPublica exposes a documented API at /nonprofits/api/v2/. We pull the
# most recent filing per EIN. The EIN list lives at
# scripts/01_download/_ms_hospital_eins.yml — built in week 2 by
# cross-referencing the AHRF hospital roster against ProPublica search
# results for Mississippi.
#
# WEEK 1 STATUS: stub. EIN list is empty so the script does no real work,
# but exercises the directory creation and logging path.
# -----------------------------------------------------------------------------

source(file.path("scripts", "01_download", "_helpers.R"))

SLUG       <- "irs_990"
SOURCE_URL <- "https://projects.propublica.org/nonprofits/api/v2"
RAW_DIR    <- raw_dir_for(SLUG)

announce(SLUG, "IRS Form 990 filings for MS nonprofit hospitals (via ProPublica)")

# Week 2 will populate this with real EINs.
ms_hospital_eins <- character(0)

if (length(ms_hospital_eins) == 0L) {
  note_stub("EIN list is empty — week 2 will build _ms_hospital_eins.yml.")
  note_stub("Cross-reference AHRF nonprofit hospitals against ProPublica search to assemble EINs.")
  placeholder <- file.path(RAW_DIR, "_eins_pending.txt")
  writeLines("WEEK-1 STUB: see scripts/01_download/13_irs_990.R for plan.",
             placeholder)
  log_download(SLUG, SOURCE_URL, placeholder,
               notes = "WEEK-1 STUB: EIN list pending")
  cat("[", SLUG, "] done (stub).\n", sep = "")
  quit(save = "no", status = 0L)
}

# When the EIN list is populated, fetch one organization summary per EIN.
# Kept as a sketch here for week 2 implementation:
#   for (ein in ms_hospital_eins) {
#     url <- paste0(SOURCE_URL, "/organizations/", ein, ".json")
#     out <- file.path(RAW_DIR, paste0(ein, ".json"))
#     download.file(url, destfile = out, mode = "wb", quiet = TRUE)
#     assert_downloaded(out, min_bytes = 200L)
#     log_download(SLUG, url, out, notes = paste0("ein=", ein))
#   }

cat("[", SLUG, "] done.\n", sep = "")
