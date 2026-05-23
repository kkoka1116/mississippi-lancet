#!/usr/bin/env Rscript
# -----------------------------------------------------------------------------
# 12_tiger_shapefiles.R — TIGER/Line shapefiles for Mississippi.
#
# Source: U.S. Census Bureau Geography Division
# URL:    https://www.census.gov/geographies/mapping-files/
# Feeds:  Lancet Indicator 1 (drive-time analysis) and every map figure.
#
# Uses the tigris R package which wraps the Census downloads and caches
# locally. We pin a single vintage year per release of this repo.
#
# WEEK 1 STATUS: real fetch when tigris is installed; clean stub otherwise.
# County polygons for one state are tiny (< 1 MB) so this is safe in week 1.
# -----------------------------------------------------------------------------

source(file.path("scripts", "01_download", "_helpers.R"))

SLUG       <- "tiger"
SOURCE_URL <- "https://www.census.gov/geographies/mapping-files/"
OUT_RDS    <- file.path(raw_dir_for(SLUG), "ms_counties_sf.rds")

# Pin the TIGER vintage. Bump deliberately when re-running.
TIGER_YEAR <- 2023L

announce(SLUG, paste0("TIGER/Line MS county polygons (vintage ", TIGER_YEAR, ")"))

if (!requireNamespace("tigris", quietly = TRUE)) {
  note_stub("tigris not installed — run `make setup` first.")
  saveRDS(NULL, OUT_RDS)
  log_download(SLUG, SOURCE_URL, OUT_RDS,
               notes = "WEEK-1 STUB: tigris missing")
  cat("[", SLUG, "] done (stub).\n", sep = "")
  quit(save = "no", status = 0L)
}

# tigris prints progress bars and a verbose message; quiet it down.
options(tigris_use_cache = TRUE)

ms_counties <- tryCatch(
  suppressMessages(tigris::counties(state = "MS", year = TIGER_YEAR,
                                    cb = TRUE, progress_bar = FALSE)),
  error = function(e) {
    note_stub(paste("tigris fetch failed:", conditionMessage(e)))
    NULL
  }
)

saveRDS(ms_counties, OUT_RDS)
if (!is.null(ms_counties)) {
  assert_downloaded(OUT_RDS, min_bytes = 1000L)
  # MS has 82 counties — sanity check the row count.
  if (nrow(ms_counties) != 82L) {
    warning("Expected 82 MS counties; got ", nrow(ms_counties),
            ". Check TIGER vintage and cb=TRUE flag.")
  }
}
log_download(SLUG, SOURCE_URL, OUT_RDS,
             notes = paste0("vintage=", TIGER_YEAR,
                            ", counties=",
                            if (is.null(ms_counties)) "NA" else nrow(ms_counties)))

cat("[", SLUG, "] done.\n", sep = "")
