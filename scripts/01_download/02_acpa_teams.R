#!/usr/bin/env Rscript
# -----------------------------------------------------------------------------
# 02_acpa_teams.R — ACPA-approved cleft and craniofacial team directory.
#
# Source: American Cleft Palate-Craniofacial Association
# URL:    https://acpa-cpf.org
# Feeds:  Lancet Indicator 1 (access — cleft as WHO essential surgery);
#         Indicator 2 (subspecialist workforce proxy).
#
# The ACPA team finder is JavaScript-rendered. The intended approach is to
# call the underlying JSON endpoint that the finder hits in the browser; if
# that endpoint shape changes, we fall back to a checked-in CSV maintained
# by hand. Both paths produce the same column schema.
#
# WEEK 1 STATUS: stub. Writes an empty schema CSV so the cleaning step can
# be wired. Discovering the actual JSON endpoint URL is a week 2 task that
# requires a browser inspection — not something the script can do
# autonomously.
# -----------------------------------------------------------------------------

source(file.path("scripts", "01_download", "_helpers.R"))

SLUG       <- "acpa"
SOURCE_URL <- "https://acpa-cpf.org"
OUT_CSV    <- file.path(raw_dir_for(SLUG), "acpa_teams.csv")

announce(SLUG, "ACPA-approved cleft and craniofacial teams")

# Write an empty schema-only CSV so the cleaning step has something to read.
schema <- data.frame(
  team_name        = character(),
  institution      = character(),
  city             = character(),
  state            = character(),
  approval_level   = character(),
  services_offered = character(),
  stringsAsFactors = FALSE
)
write.csv(schema, OUT_CSV, row.names = FALSE)
log_download(SLUG, SOURCE_URL, OUT_CSV,
             notes = "WEEK-1 STUB: schema-only placeholder")

note_stub("Identify the JSON endpoint behind the team finder (browser DevTools).")
note_stub("Implement the JSON pull plus the maintained-CSV fallback path.")

cat("[", SLUG, "] done.\n", sep = "")
