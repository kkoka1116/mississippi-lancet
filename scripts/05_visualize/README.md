# `scripts/05_visualize/`

Map and chart generation. Each script produces a single named figure that
the manuscript embeds via `knitr::include_graphics()` (figures generated
here) or that the manuscript regenerates inline (figures whose source is a
short ggplot expression).

Output: `figures/<short-name>.pdf` and `.png`. PDFs are for the LaTeX
embed; PNGs are for the GitHub README and slide deck reuse.
