#!/usr/bin/env Rscript
# -----------------------------------------------------------------------------
# 07_cdc_wonder.R — CDC WONDER natality (cleft) and mortality queries for MS.
#
# Source: Centers for Disease Control and Prevention
# URL:    https://wonder.cdc.gov
# Feeds:  Lancet Indicator 1 (cleft unmet need numerator); Indicators 4 & 5
#         cross-cutting mortality denominators.
#
# WONDER accepts an XML POST describing the query. We issue two queries:
#   (a) Mississippi natality with congenital-anomaly = cleft lip / palate
#   (b) Mississippi county-year all-cause mortality, surgical subgroup
#
# The XML body is held in scripts/01_download/_wonder/<query>.xml — kept
# version-controlled because reproducing the analysis requires not just the
# response but also the exact query issued.
#
# WEEK 1 STATUS: stub. Establishes the directory and writes a placeholder
# response. The XML query bodies are drafted in week 2 against the WONDER
# documentation.
# -----------------------------------------------------------------------------

source(file.path("scripts", "01_download", "_helpers.R"))

SLUG       <- "cdc_wonder"
SOURCE_URL <- "https://wonder.cdc.gov"
NAT_OUT    <- file.path(raw_dir_for(SLUG), "ms_natality_cleft.tsv")
MORT_OUT   <- file.path(raw_dir_for(SLUG), "ms_mortality.tsv")

announce(SLUG, "CDC WONDER natality (cleft) and mortality (MS)")

note_stub("Draft the natality query XML (state=MS, congenital anomaly filter, by county-year).")
note_stub("Draft the mortality query XML (state=MS, ICD-10 surgical subgroup, by county-year).")
note_stub("Implement httr::POST to https://wonder.cdc.gov/controller/datarequest with the XML body.")
note_stub("Cell suppression at counts < 10 will hide many MS rural counties — flag in cleaning.")

file.create(NAT_OUT)
file.create(MORT_OUT)
log_download(SLUG, SOURCE_URL, NAT_OUT,  notes = "WEEK-1 STUB: empty natality placeholder")
log_download(SLUG, SOURCE_URL, MORT_OUT, notes = "WEEK-1 STUB: empty mortality placeholder")

cat("[", SLUG, "] done.\n", sep = "")
