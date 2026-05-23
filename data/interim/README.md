# `data/interim/`

Cleaned intermediate files — outputs of the scripts in `scripts/02_clean/`.

These are intermediate products: each raw source has been parsed, type-coerced,
column-renamed, and filtered to Mississippi, but joins across sources have not
yet happened. They exist so the cleaning step and the join step can be
rerun independently.

Contents are gitignored. To populate, run `make clean-data` from the repo root.
