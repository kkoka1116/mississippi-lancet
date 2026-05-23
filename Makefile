# =============================================================================
# Makefile — Mississippi Lancet
#
# Orchestrates the full pipeline from raw download through manuscript render.
# Each target is idempotent; rerunning the whole pipeline is just `make all`.
#
# Conventions:
#   - R scripts are invoked with `Rscript` (no --vanilla) so the project
#     .Rprofile runs and renv autoloads the project library. We do skip the
#     user environment file via `R_ENVIRON_USER=` so per-user environment
#     overrides don't leak into the pipeline.
#   - Targets are phony unless they produce a single named artifact.
#   - `make all` must run end-to-end on a freshly cloned repo after
#     `make setup`. If it doesn't, that's a reproducibility bug.
# =============================================================================

# Empty R_ENVIRON_USER prevents ~/.Renviron from being read; the project
# .Renviron (which holds CENSUS_API_KEY etc.) IS read regardless.
RSCRIPT := R_ENVIRON_USER= Rscript
QUARTO  := quarto

# Discover scripts dynamically so a new download script is picked up without
# editing the Makefile. Sorted so execution order is deterministic.
DOWNLOAD_SCRIPTS := $(sort $(wildcard scripts/01_download/*.R))
CLEAN_SCRIPTS    := $(sort $(wildcard scripts/02_clean/*.R))
JOIN_SCRIPTS     := $(sort $(wildcard scripts/03_join/*.R))
ANALYSIS_SCRIPTS := $(sort $(wildcard scripts/04_analyze/*.R))
VIZ_SCRIPTS      := $(sort $(wildcard scripts/05_visualize/*.R))

.PHONY: all setup data clean-data join analysis visualize manuscript clean help

help:
	@echo "Targets:"
	@echo "  setup         Install R packages from renv.lock (run once after clone)"
	@echo "  data          Run every download script in scripts/01_download/"
	@echo "  clean-data    Run every cleaning script in scripts/02_clean/"
	@echo "  join          Run every join script in scripts/03_join/"
	@echo "  analysis      Run every analysis script in scripts/04_analyze/"
	@echo "  visualize     Run every visualization script in scripts/05_visualize/"
	@echo "  manuscript    Render manuscript/manuscript.qmd to outputs/final.pdf"
	@echo "  all           data -> clean-data -> join -> analysis -> visualize -> manuscript"
	@echo "  clean         Remove generated outputs (NOT raw data)"

# One-time bootstrap. Idempotent — safe to rerun.
setup:
	$(RSCRIPT) scripts/00_setup_renv.R

data: $(DOWNLOAD_SCRIPTS)
	@for script in $(DOWNLOAD_SCRIPTS); do \
	  echo "==> $$script"; \
	  $(RSCRIPT) $$script || exit 1; \
	done

clean-data: data
	@if [ -z "$(CLEAN_SCRIPTS)" ]; then \
	  echo "No cleaning scripts yet (scripts/02_clean/ empty) — skipping."; \
	else \
	  for script in $(CLEAN_SCRIPTS); do \
	    echo "==> $$script"; \
	    $(RSCRIPT) $$script || exit 1; \
	  done; \
	fi

join: clean-data
	@if [ -z "$(JOIN_SCRIPTS)" ]; then \
	  echo "No join scripts yet (scripts/03_join/ empty) — skipping."; \
	else \
	  for script in $(JOIN_SCRIPTS); do \
	    echo "==> $$script"; \
	    $(RSCRIPT) $$script || exit 1; \
	  done; \
	fi

analysis: join
	@if [ -z "$(ANALYSIS_SCRIPTS)" ]; then \
	  echo "No analysis scripts yet (scripts/04_analyze/ empty) — skipping."; \
	else \
	  for script in $(ANALYSIS_SCRIPTS); do \
	    echo "==> $$script"; \
	    $(RSCRIPT) $$script || exit 1; \
	  done; \
	fi

visualize: analysis
	@if [ -z "$(VIZ_SCRIPTS)" ]; then \
	  echo "No visualization scripts yet (scripts/05_visualize/ empty) — skipping."; \
	else \
	  for script in $(VIZ_SCRIPTS); do \
	    echo "==> $$script"; \
	    $(RSCRIPT) $$script || exit 1; \
	  done; \
	fi

manuscript: visualize
	$(QUARTO) render manuscript/manuscript.qmd
	@# Quarto writes to outputs/manuscript.pdf because of _quarto.yml's
	@# output-dir setting. Rename to the canonical filename the README
	@# advertises and that PGSSC will look for.
	@if [ -f outputs/manuscript.pdf ]; then \
	  mv outputs/manuscript.pdf outputs/final.pdf; \
	  echo "==> outputs/final.pdf"; \
	fi

all: manuscript

clean:
	rm -rf outputs/*.pdf outputs/*.tex outputs/*.log outputs/*.aux
	rm -rf manuscript/.quarto manuscript/manuscript_files manuscript/manuscript_cache
	rm -rf .quarto
	@echo "Removed generated outputs. Raw data in data/ untouched."
