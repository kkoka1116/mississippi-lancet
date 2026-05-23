#!/usr/bin/env Rscript
# -----------------------------------------------------------------------------
# 10_ms_medicaid.R — Mississippi Division of Medicaid policies and fee schedules.
#
# Source: Mississippi Division of Medicaid
# URL:    https://medicaid.ms.gov
# Feeds:  Lancet Indicator 5 (financial protection: what Medicaid covers);
#         Indicator 6 (catastrophic-expenditure context).
#
# The Division publishes provider manuals as PDFs and fee schedules as
# Excel files. The set of documents we want is listed in
# scripts/01_download/_mdom_documents.yml (drafted in week 2). For each
# document we save the original plus a parsed text/CSV form for the
# downstream analysis.
#
# WEEK 1 STATUS: stub. Establishes directory; document inventory deferred.
# -----------------------------------------------------------------------------

source(file.path("scripts", "01_download", "_helpers.R"))

SLUG       <- "ms_medicaid"
SOURCE_URL <- "https://medicaid.ms.gov"
RAW_DIR    <- raw_dir_for(SLUG)

announce(SLUG, "Mississippi Division of Medicaid policies and fee schedules")

note_stub("Build _mdom_documents.yml listing provider manuals + fee-schedule URLs.")
note_stub("Fetch each PDF/Excel; store original alongside parsed text/CSV form.")
note_stub("PDF parsing for multi-column fee schedules is fragile — use tabulizr or pdftools+manual layout rules.")

# Placeholder so the log lands somewhere.
placeholder <- file.path(RAW_DIR, "_inventory.txt")
writeLines("WEEK-1 STUB: see scripts/01_download/10_ms_medicaid.R for plan.",
           placeholder)
log_download(SLUG, SOURCE_URL, placeholder,
             notes = "WEEK-1 STUB: inventory placeholder")

cat("[", SLUG, "] done.\n", sep = "")
