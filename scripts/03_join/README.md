# `scripts/03_join/`

Join logic. Combines the interim files produced by `scripts/02_clean/` into
the analysis-ready tables in `data/processed/`. The dominant join key is
county-FIPS-by-year; secondary keys include hospital provider ID (CCN), NPI,
and IRS EIN.
