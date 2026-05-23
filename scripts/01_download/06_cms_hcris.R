#!/usr/bin/env Rscript
# -----------------------------------------------------------------------------
# 06_cms_hcris.R — CMS Medicare Cost Reports (HCRIS), hospital form HOSP10.
#
# Source: Centers for Medicare & Medicaid Services
# URL:    https://www.cms.gov/data-research/statistics-trends-and-reports/cost-reports
# Feeds:  Lancet Indicator 3 (OR minutes as volume continuous denom);
#         Indicator 5 (uncompensated care from G-3 worksheet).
#
# HCRIS distributes quarterly ZIPs per fiscal year per provider type. For
# hospitals post-2010 the form is HOSP10. Each ZIP contains numeric, alpha,
# and report tables that must be joined on report record number — see the
# HCRIS Quick Reference docs.
#
# WEEK 1 STATUS: stub. Real download requires picking a fiscal year and
# stitching together the multi-CSV bundle. Week 2 work.
# -----------------------------------------------------------------------------

source(file.path("scripts", "01_download", "_helpers.R"))

SLUG       <- "cms_hcris"
SOURCE_URL <- "https://www.cms.gov/data-research/statistics-trends-and-reports/cost-reports"
OUT_ZIP    <- file.path(raw_dir_for(SLUG), "hosp10_latest.zip")

announce(SLUG, "CMS HCRIS hospital cost reports (HOSP10)")

note_stub("Pick most recent FY with a stable extract; document the choice in the log.")
note_stub("Download the HOSP10 quarterly extract ZIP for that FY.")
note_stub("Parse worksheet S-3 (OR minutes, beds, discharges) and G-3 (revenue/expense).")
note_stub("Subset to MS provider IDs from the provider master table.")

file.create(OUT_ZIP)
log_download(SLUG, SOURCE_URL, OUT_ZIP,
             notes = "WEEK-1 STUB: empty placeholder")

cat("[", SLUG, "] done.\n", sep = "")
