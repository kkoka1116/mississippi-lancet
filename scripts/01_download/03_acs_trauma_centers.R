#!/usr/bin/env Rscript
# -----------------------------------------------------------------------------
# 03_acs_trauma_centers.R — ACS verified trauma centers (Level I/II) in MS.
#
# Source: American College of Surgeons, Committee on Trauma — VRC Program
# URL:    https://www.facs.org/quality-programs/trauma/tqp/center-programs/vrc/
# Feeds:  Lancet Indicator 1 (access — Level I/II as Bellwether-proxy sites).
#
# ACS publishes the verified-center list via a search UI with no documented
# download endpoint. The intended approach is to inspect the search page's
# XHR calls and pull the underlying JSON, filtering to Mississippi.
#
# WEEK 1 STATUS: stub. Writes a schema-only CSV. Endpoint identification is
# a week 2 task that requires browser inspection of the live page.
# -----------------------------------------------------------------------------

source(file.path("scripts", "01_download", "_helpers.R"))

SLUG       <- "acs_trauma"
SOURCE_URL <- "https://www.facs.org/quality-programs/trauma/tqp/center-programs/vrc/"
OUT_CSV    <- file.path(raw_dir_for(SLUG), "ms_trauma_centers.csv")

announce(SLUG, "ACS verified trauma centers, filtered to Mississippi")

schema <- data.frame(
  hospital_name        = character(),
  city                 = character(),
  state                = character(),
  verification_level   = character(),  # I, II, III, IV
  adult_or_pediatric   = character(),
  verification_expires = as.Date(character()),
  stringsAsFactors     = FALSE
)
write.csv(schema, OUT_CSV, row.names = FALSE)
log_download(SLUG, SOURCE_URL, OUT_CSV,
             notes = "WEEK-1 STUB: schema-only placeholder")

note_stub("Identify the XHR endpoint behind the ACS verified-center search.")
note_stub("Implement paginated fetch + filter to state == 'MS'.")
note_stub("Sanity check: MS should return roughly 5–10 verified centers.")

cat("[", SLUG, "] done.\n", sep = "")
