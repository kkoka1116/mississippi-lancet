# `scripts/02_clean/`

One cleaning script per data source. Inputs come from `data/raw/<slug>/`;
outputs are written to `data/interim/`. Cleaning steps include parsing,
column renaming, type coercion, light validation, and filtering to
Mississippi where the source is national.

No joins happen here. Joins live in `scripts/03_join/`.

Filenames mirror the download-script numbering: `01_ahrf.R`, `02_acpa.R`,
and so on, so it's obvious which raw source each cleaning script consumes.
