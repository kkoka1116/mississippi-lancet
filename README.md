# Mississippi Lancet

A reproducible application of the Lancet Commission on Global Surgery (LCoGS)
six-indicator framework to the state of Mississippi. The framework was
designed to benchmark surgical, obstetric, and anesthesia care in low- and
middle-income countries; this project asks whether applying it at the U.S.
subnational level surfaces structural gaps that domestic measurement
frameworks do not.

## Thesis

Mississippi is the poorest state in the U.S. and consistently ranks at the
bottom of national health-outcome tables. Domestic surgical-quality
measurement (CMS, AHRQ) tells us which Mississippi *hospitals* underperform;
it does not tell us whether Mississippi as a *system* meets the access,
workforce, volume, mortality, and financial-protection benchmarks that the
global-surgery community uses to characterize an inadequate surgical
ecosystem. This project applies the LCoGS indicators to Mississippi as if
it were a country, and reports where the gaps lie.

## Reproducing the analysis

This repo is designed to rerun end-to-end from a clean clone with three
commands. Total runtime on a 2024 M-series MacBook is estimated at
~45 minutes once data is downloaded; the download itself is the long pole
and depends on network speed and rate limits.

```bash
git clone https://github.com/kkoka1116/mississippi-lancet.git
cd mississippi-lancet

# 1. Restore the R environment from renv.lock.
#    First time only — afterwards renv autoloads on R startup.
Rscript -e 'renv::restore()'

# 2. Provide API credentials. Copy the example and fill in your keys.
cp .Renviron.example .Renviron
# then edit .Renviron — see "Required credentials" below

# 3. Run the pipeline.
make all
```

The final manuscript is written to `outputs/final.pdf`.

## Prerequisites

| Tool      | Version tested | Install                                                                  |
| --------- | -------------- | ------------------------------------------------------------------------ |
| R         | 4.3 or later   | https://cran.r-project.org/                                              |
| Quarto    | 1.4 or later   | https://quarto.org/docs/get-started/                                     |
| LaTeX     | TinyTeX or MacTeX | `quarto install tinytex` (recommended) or https://www.tug.org/mactex/ |
| Make      | GNU Make 3.81+ | Preinstalled on macOS and most Linux distributions                       |
| Docker    | Engine 24+     | https://docs.docker.com/get-docker/ (only needed for Indicator 1, week 2) |

The R package set is pinned in `renv.lock`. The OSRM Docker image is only
required for the drive-time analysis in Indicator 1 and is set up in
week 2 of the project; the rest of the pipeline runs without it.

## Required credentials

The pipeline pulls from one API that requires a free key:

- **Census API key** — free, instant signup at
  https://api.census.gov/data/key_signup.html. Used by `tidycensus` for ACS
  pulls. Set `CENSUS_API_KEY` in `.Renviron`.

All other data sources are anonymous public-domain downloads. See
`.Renviron.example` for the full list of expected variables and where to
get optional tokens that raise rate limits.

## Repository layout

```
mississippi-lancet/
├── README.md            ← you are here
├── LICENSE              ← MIT
├── Makefile             ← orchestration: `make all` runs the full pipeline
├── _quarto.yml          ← Quarto project config (PDF via LaTeX)
├── renv.lock            ← R package versions, committed
├── .Renviron.example    ← template for API keys, copy to .Renviron locally
│
├── data/                ← all datasets; contents gitignored
│   ├── README.md          ← data-source inventory (read this second after the manuscript)
│   ├── raw/               ← original downloads, never modified by hand
│   ├── interim/           ← cleaned, MS-filtered, pre-join
│   └── processed/         ← final analysis-ready files
│
├── scripts/             ← all analysis code, numbered by pipeline stage
│   ├── 00_setup_renv.R    ← one-time bootstrap (see Reproducing above)
│   ├── 01_download/       ← one script per data source
│   ├── 02_clean/          ← one script per source: parse, type, MS-filter
│   ├── 03_join/           ← cross-source joins onto county-year keys
│   ├── 04_analyze/        ← one script per Lancet indicator
│   └── 05_visualize/      ← maps, charts, tables for the manuscript
│
├── figures/             ← generated figures (gitignored except final/)
│
├── manuscript/
│   ├── manuscript.qmd     ← the Quarto source
│   ├── references.bib     ← bibliography
│   ├── _extensions/       ← Quarto extensions (if added)
│   └── styles/            ← custom LaTeX template (if added)
│
└── outputs/
    └── final.pdf          ← rendered manuscript (gitignored during dev)
```

## Project status

This is week 1 of the project: the scaffolding sprint. Download scripts
exist as runnable skeletons; the analysis itself lands in weeks 2 through 4.
A live status checklist is in this README's git history.

### Week 1 verification status

The scaffolding was assembled on a machine without R, Quarto, or LaTeX
installed locally, so the pipeline has been verified statically (file
layout, Makefile parses, scripts source the shared helpers) but **not yet
executed end-to-end**. To complete the week 1 sanity check, on a machine
with R + Quarto + LaTeX installed:

```bash
make setup     # installs the R package stack, snapshots renv.lock
make all       # should produce outputs/final.pdf with placeholder sections
```

If `make setup` succeeds, commit the resulting `renv.lock`. If `make all`
renders a PDF, the week 1 deliverables are complete.

## Affiliation

Conducted in collaboration with the Program in Global Surgery and Social
Change (PGSSC) at Harvard Medical School / Boston Children's Hospital.
