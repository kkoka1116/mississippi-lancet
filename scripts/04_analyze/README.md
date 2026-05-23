# `scripts/04_analyze/`

One analysis script per Lancet indicator (1 through 6). Each script reads
from `data/processed/`, computes the indicator value (point estimate plus
margin of error or sensitivity range), and writes a small results file —
also to `data/processed/` — that the manuscript chunks read.

Each script sets `set.seed(PROJECT_SEED)` before any random operation.
