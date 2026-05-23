#!/usr/bin/env Rscript
# -----------------------------------------------------------------------------
# 08_meps.R — MEPS Household Component Full-Year Consolidated Data File.
#
# Source: Agency for Healthcare Research and Quality
# URL:    https://meps.ahrq.gov
# Feeds:  Lancet Indicator 5 (impoverishing expenditure); Indicator 6
#         (catastrophic expenditure).
#
# AHRQ distributes the Full-Year Consolidated File in SAS, Stata, and ASCII.
# We use the ASCII file plus the SAS format dictionary, parsing the
# dictionary to build column specs. State identifiers are suppressed on the
# public-use file, so Mississippi-specific estimates require post-strata
# weighting against ACS demographics — that is a methodology choice, not a
# data choice, and lives in scripts/04_analyze/.
#
# WEEK 1 STATUS: stub. URL discovery and dictionary parsing are week 2 work.
# -----------------------------------------------------------------------------

source(file.path("scripts", "01_download", "_helpers.R"))

SLUG       <- "meps"
SOURCE_URL <- "https://meps.ahrq.gov"
OUT_RAW    <- file.path(raw_dir_for(SLUG), "h_consolidated.dat")
OUT_DICT   <- file.path(raw_dir_for(SLUG), "h_consolidated.sas")

announce(SLUG, "MEPS Household Component Full-Year Consolidated File")

note_stub("Resolve current year's file URLs from the MEPS data files page.")
note_stub("Download both the ASCII data file and the SAS format dictionary.")
note_stub("Parse the SAS dictionary to a fixed-width readr column spec.")

file.create(OUT_RAW)
file.create(OUT_DICT)
log_download(SLUG, SOURCE_URL, OUT_RAW,  notes = "WEEK-1 STUB: empty placeholder")
log_download(SLUG, SOURCE_URL, OUT_DICT, notes = "WEEK-1 STUB: empty placeholder")

cat("[", SLUG, "] done.\n", sep = "")
