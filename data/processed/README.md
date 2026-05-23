# `data/processed/`

Final analysis-ready datasets — outputs of the scripts in `scripts/03_join/`.

These are the files the analysis scripts in `scripts/04_analyze/` read. Each
file should correspond to a Lancet indicator or a cross-cutting denominator
table. Naming convention:

```
indicator{N}_{shortname}.rds      # one per Lancet indicator (1–6)
denominators_county_year.rds      # ACS population by county-year
geography_ms_counties.rds         # sf object with TIGER county polygons
```

Contents are gitignored. To populate, run `make analysis` from the repo root.
