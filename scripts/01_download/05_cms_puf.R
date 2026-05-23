#!/usr/bin/env Rscript
# -----------------------------------------------------------------------------
# 05_cms_puf.R — CMS Medicare Provider Utilization and Payment Data (PUF).
#
# Source: Centers for Medicare & Medicaid Services
# URL:    https://data.cms.gov/provider-summary-by-type-of-service
# Feeds:  Lancet Indicator 3 (surgical volume — Medicare FFS slice).
#
# Each annual release has its own Socrata dataset ID. The script in week 2
# will read a small YAML config mapping release year to dataset ID and pull
# the most recent, streaming-filtered to Mississippi NPIs (full national
# file is 2–4 GB and we never want to persist it).
#
# WEEK 1 STATUS: stub. Establishes the directory and logs the source.
# -----------------------------------------------------------------------------

source(file.path("scripts", "01_download", "_helpers.R"))

SLUG       <- "cms_puf"
SOURCE_URL <- "https://data.cms.gov/provider-summary-by-type-of-service"
OUT_PARQUET <- file.path(raw_dir_for(SLUG), "ms_providers_services.parquet")

announce(SLUG, "CMS Provider Utilization and Payment Data (MS subset)")

note_stub("Build year-to-dataset-ID YAML config.")
note_stub("Implement streaming Socrata pull with $where=nppes_provider_state='MS'.")
note_stub("Write to parquet rather than CSV — files are large and the read-only access pattern is columnar.")

# Placeholder so the log has a target.
file.create(OUT_PARQUET)
log_download(SLUG, SOURCE_URL, OUT_PARQUET,
             notes = "WEEK-1 STUB: empty placeholder")

cat("[", SLUG, "] done.\n", sep = "")
