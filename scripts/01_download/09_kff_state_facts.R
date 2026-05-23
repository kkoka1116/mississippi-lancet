#!/usr/bin/env Rscript
# -----------------------------------------------------------------------------
# 09_kff_state_facts.R — KFF State Health Facts: Mississippi tables.
#
# Source: Kaiser Family Foundation
# URL:    https://www.kff.org/statedata/
# Feeds:  Lancet Indicator 5 (insurance-distribution denominator);
#         Indicator 6 (insurance-mix weighting).
#
# KFF compiles tables from federal sources. Each indicator we care about has
# its own URL; we maintain that list as a small YAML at
# scripts/01_download/_kff_indicators.yml in week 2. Where KFF offers a CSV
# download button, we use it; otherwise we parse the HTML table.
#
# WEEK 1 STATUS: stub. Writes a placeholder for each anticipated indicator.
# -----------------------------------------------------------------------------

source(file.path("scripts", "01_download", "_helpers.R"))

SLUG       <- "kff"
SOURCE_URL <- "https://www.kff.org/statedata/"
RAW_DIR    <- raw_dir_for(SLUG)

announce(SLUG, "KFF State Health Facts (Mississippi-specific tables)")

# Anticipated indicators we'll pull in week 2. Listed here so the directory
# layout and naming convention are visible from week 1.
anticipated <- c(
  "insurance_coverage_distribution",
  "medicaid_coverage_policies",
  "uninsured_rate"
)

for (ind in anticipated) {
  fp <- file.path(RAW_DIR, paste0(ind, ".csv"))
  file.create(fp)
  log_download(SLUG, SOURCE_URL, fp,
               notes = paste0("WEEK-1 STUB: ", ind, " placeholder"))
}

note_stub("Build _kff_indicators.yml mapping indicator slug to KFF URL.")
note_stub("Prefer KFF's CSV download button; HTML scrape only where no CSV is offered.")

cat("[", SLUG, "] done.\n", sep = "")
