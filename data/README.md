# Data sources

This document is the inventory of every dataset the manuscript draws on. It
exists for two audiences. The first is a future analyst — possibly the
present author six months from now — who needs to know, without reading any
code, where each number in the manuscript came from. The second is PGSSC,
which will read this document alongside the manuscript and needs enough
provenance to assess the credibility of the analysis.

Each entry below answers the same set of questions in the same order so the
document is scannable: what is it, where is it from, how was it acquired,
what does it cover, what version are we using, what variables matter, which
Lancet indicators it feeds, and what its limitations are. The BibTeX entry
at the end of each section is the form that lands in
`manuscript/references.bib` when the source is cited in prose.

A note on snapshots. Every source below is pulled at a specific point in
time and the version is recorded. When the analysis is rerun in the future,
the download scripts pull the *current* version of each source, not the
historical snapshot used here. Reproducing the published numbers exactly
requires either the cached `data/raw/` from this run or the historical
version of the upstream file — for most sources we have neither guarantee.
The `version` field below is therefore a record of what *this* run used, not
a promise that the data is immutable.

---

## 1. HRSA Area Health Resources File (AHRF)

**Source.** U.S. Health Resources and Services Administration, Bureau of
Health Workforce. https://data.hrsa.gov/topics/health-workforce/ahrf

**License.** Public domain (U.S. federal government work).

**Acquisition method.** Flat-file download. HRSA publishes the AHRF as a
single ASCII fixed-width file with a separate SAS-style codebook describing
column positions and labels. The download script pulls both the data file
and the codebook.

**File format.** Fixed-width text plus a separate codebook in PDF and ASCII.

**File size.** Approximately 500 MB uncompressed (national, all counties,
all years), ~150 MB compressed.

**Coverage.** Geographic: all U.S. counties. Temporal: most variables
extend back to 1990 with annual updates; some series are decennial.

**Version / date of the snapshot used.** AHRF 2023–2024 release. Downloaded
on the date `make data` is run; recorded in `data/raw/ahrf/_download.log`.

**Key variables we will use.** State and county FIPS codes; counts of
active patient-care physicians by specialty (general surgery,
anesthesiology, obstetrics & gynecology); hospital counts; population
denominators (used as a cross-check against ACS).

**Lancet indicators it feeds.** Indicator 2 (specialist surgical workforce
density) is the primary use. Indicator 3 (surgical volume) uses AHRF
hospital counts as a denominator.

**Known limitations.** The file is enormous — tens of thousands of
variables, only a few of which we need; cleaning is a subset operation,
not a transformation. Specialty taxonomy has changed over time and the
codebook must be consulted for each variable used. Self-reported by
physicians via the AMA Physician Masterfile, with known under-coverage
for non-AMA-member specialists.

**BibTeX.**

```bibtex
@misc{hrsa_ahrf,
  author       = {{U.S. Health Resources and Services Administration}},
  title        = {Area Health Resources Files (AHRF)},
  year         = {2024},
  howpublished = {\url{https://data.hrsa.gov/topics/health-workforce/ahrf}},
  note         = {National county-level health workforce and resources file}
}
```

---

## 2. ACPA-approved cleft and craniofacial teams

**Source.** American Cleft Palate-Craniofacial Association. https://acpa-cpf.org

**License.** ACPA's public team directory is published for patient-finding
purposes. We treat the listing as facts (names of approved teams and their
locations), not as protected expression; cite ACPA as the source.

**Acquisition method.** Web scrape of the public team finder, with a
manually compiled fallback. The directory is JavaScript-rendered, so the
download script uses an HTTP fetch of the underlying JSON endpoint where
possible and falls back to a maintained CSV checked into
`scripts/01_download/02_acpa_teams_fallback.csv` if the endpoint changes.

**File format.** JSON from the live endpoint; CSV fallback.

**File size.** Tens of kilobytes — there are roughly 200 approved teams
nationwide.

**Coverage.** Geographic: all U.S. (plus a handful internationally).
Temporal: a single current snapshot; ACPA does not publish historical
versions.

**Version / date of the snapshot used.** Snapshot date recorded in
`data/raw/acpa/_download.log`.

**Key variables we will use.** Team name, institution, city, state,
approval level (approved team vs. cleft-only team), services offered.

**Lancet indicators it feeds.** Indicator 1 (access to timely essential
surgery — cleft repair is one of the LCoGS bellwether procedures by
extension via the WHO essential-surgery list). Indicator 2
(specialist workforce — count of Mississippi-based cleft teams as a
proxy for the subspecialist workforce).

**Known limitations.** No claim that an ACPA-approved team is the only
provider of cleft care in a region; some hospitals provide cleft surgery
without team approval. Single point-in-time observation, so no trend
analysis is possible. The list is also a credentialing artifact, not a
volume measure — it tells us a team exists, not how many cases it does.

**BibTeX.**

```bibtex
@misc{acpa_teams,
  author       = {{American Cleft Palate-Craniofacial Association}},
  title        = {ACPA-Approved Cleft and Craniofacial Teams},
  year         = {2026},
  howpublished = {\url{https://acpa-cpf.org}},
  note         = {Public team directory, scraped snapshot}
}
```

---

## 3. American College of Surgeons verified trauma centers

**Source.** American College of Surgeons, Committee on Trauma — Verification,
Review, and Consultation Program.
https://www.facs.org/quality-programs/trauma/tqp/center-programs/vrc/

**License.** ACS publishes the verified-center list publicly. We cite ACS
as the source and treat the listing as factual.

**Acquisition method.** Web scrape of the public verified-center search
results, filtered to Mississippi. ACS does not publish a download endpoint,
so the script paginates the search UI's underlying calls.

**File format.** HTML pages parsed into a CSV.

**File size.** Trivially small — Mississippi has fewer than ten verified
centers.

**Coverage.** Geographic: U.S. The script filters to Mississippi. Temporal:
single current snapshot; ACS does not publish historical lists, only press
releases announcing new verifications.

**Version / date of the snapshot used.** Snapshot date recorded in
`data/raw/acs_trauma/_download.log`.

**Key variables we will use.** Hospital name, city, verification level
(I, II, III, IV; we care about I and II for the LCoGS access analysis),
adult vs. pediatric, verification expiration date.

**Lancet indicators it feeds.** Indicator 1 (access to timely essential
surgery — Level I/II trauma centers are the highest-acuity surgical
facilities and a reasonable proxy for the Bellwether-procedure-capable
sites that LCoGS uses).

**Known limitations.** Trauma verification is not surgical capability —
some non-verified hospitals do major surgery, and verification status can
lapse between the snapshot date and the analysis date. Pediatric and adult
designations sometimes overlap and must be reconciled by hand.

**BibTeX.**

```bibtex
@misc{acs_trauma_centers,
  author       = {{American College of Surgeons}},
  title        = {Verified Trauma Centers},
  year         = {2026},
  howpublished = {\url{https://www.facs.org/quality-programs/trauma/tqp/center-programs/vrc/}},
  note         = {Committee on Trauma Verification, Review, and Consultation Program}
}
```

---

## 4. CMS Care Compare (Hospital Compare)

**Source.** Centers for Medicare & Medicaid Services. https://data.cms.gov/provider-data/

**License.** Public domain.

**Acquisition method.** Programmatic download via the Socrata Open Data API
on data.cms.gov. CMS publishes quarterly snapshots; the script pulls the
most recent quarterly archive. A Socrata app token is optional but raises
the per-IP rate limit substantially.

**File format.** CSV (one file per measure set), distributed inside a
single ZIP archive.

**File size.** The full quarterly archive is approximately 300 MB
uncompressed.

**Coverage.** Geographic: all U.S. hospitals reporting to CMS — we filter
to Mississippi by state code during cleaning. Temporal: rolling three-year
window depending on measure.

**Version / date of the snapshot used.** Most recent quarterly snapshot
as of the download date. CMS uses a YYYY-MM naming convention for snapshots.

**Key variables we will use.** Hospital Compare measure values for surgical
complications, post-operative mortality (PSI-90, PSI-04), readmissions
following major surgery, and the overall hospital star rating.

**Lancet indicators it feeds.** Indicator 3 (volume — implicit through the
hospital-level measure denominators) and Indicator 4 (perioperative
mortality — directly via the relevant Patient Safety Indicators).

**Known limitations.** Measure definitions change between CMS releases;
side-by-side comparison across years requires reading the CMS measure
methodology document for each release. Small-volume hospitals are
suppressed for many measures, which selectively removes Mississippi rural
hospitals from the denominator.

**BibTeX.**

```bibtex
@misc{cms_care_compare,
  author       = {{Centers for Medicare and Medicaid Services}},
  title        = {Care Compare: Hospital Quality Data},
  year         = {2026},
  howpublished = {\url{https://data.cms.gov/provider-data/}},
  note         = {Quarterly snapshot accessed via Socrata API}
}
```

---

## 5. CMS Provider Utilization and Payment Data (PUF)

**Source.** Centers for Medicare & Medicaid Services. https://data.cms.gov/provider-summary-by-type-of-service

**License.** Public domain.

**Acquisition method.** Programmatic download via the data.cms.gov Socrata
API. Each annual release has its own dataset ID; the script reads a config
file that maps release year to dataset ID.

**File format.** CSV.

**File size.** Approximately 2–4 GB per year, national. The script
streams-and-filters to Mississippi NPIs to avoid persisting the national
file.

**Coverage.** Geographic: all Medicare fee-for-service providers
nationwide; we filter to Mississippi. Temporal: annual releases, two years
in arrears (CY 2022 was released in mid-2024, etc.).

**Version / date of the snapshot used.** Most recent annual release
available at download time, recorded in `data/raw/cms_puf/_download.log`.

**Key variables we will use.** Provider NPI, provider state, HCPCS
procedure code, count of beneficiaries, count of services. We aggregate by
HCPCS family to construct procedure-volume estimates.

**Lancet indicators it feeds.** Indicator 3 (surgical volume — Medicare
share of state surgical activity, with explicit caveats about non-Medicare
populations).

**Known limitations.** Medicare FFS only — excludes Medicare Advantage,
Medicaid, commercial, and uninsured volume. Suppression at the
beneficiary-count < 11 threshold biases against rural and low-volume
providers, which are exactly the providers most interesting for a
Mississippi access analysis.

**BibTeX.**

```bibtex
@misc{cms_puf,
  author       = {{Centers for Medicare and Medicaid Services}},
  title        = {Medicare Physician and Other Practitioners by Provider and Service},
  year         = {2024},
  howpublished = {\url{https://data.cms.gov/provider-summary-by-type-of-service}},
  note         = {Annual public-use file, accessed via Socrata API}
}
```

---

## 6. CMS Medicare Cost Reports (HCRIS)

**Source.** Centers for Medicare & Medicaid Services, Healthcare Cost
Report Information System.
https://www.cms.gov/data-research/statistics-trends-and-reports/cost-reports

**License.** Public domain.

**Acquisition method.** Flat-file download of the HCRIS quarterly extract
ZIPs. CMS distributes one ZIP per fiscal year per provider type
(hospitals are HOSP10 for the post-2010 form). The script downloads the
hospital extracts for the most recent fiscal year and extracts the relevant
worksheets.

**File format.** A bundle of CSVs (Numeric, Alpha, Report tables) that
must be joined on report record number. The structure is idiosyncratic —
see the HCRIS Quick Reference documentation.

**File size.** Approximately 200–400 MB per fiscal year per extract.

**Coverage.** Geographic: every Medicare-certified U.S. hospital. We filter
to Mississippi during cleaning by joining to the provider's state.
Temporal: fiscal years from 1995 forward.

**Version / date of the snapshot used.** Most recent fiscal year for which
a stable extract exists at download time, recorded in the download log.

**Key variables we will use.** Worksheet S-3 (operating-room minutes,
hospital beds, discharges); Worksheet G-3 (revenue and expense); the
provider master table for hospital name, address, and ownership type.

**Lancet indicators it feeds.** Indicator 3 (volume — surgical operating-
room minutes as a continuous denominator) and Indicator 5 (financial
protection — uncompensated-care reporting from G-3 and the supporting
schedules).

**Known limitations.** Cost reports are submitted by the hospital and
audited by CMS but the audit process introduces a multi-year lag. Variable
quality of self-reported worksheets, especially for hospitals near the
critical-access threshold where there are reporting incentives. The
data model is opaque and parsing it correctly requires multiple
joins on numeric record IDs.

**BibTeX.**

```bibtex
@misc{cms_hcris,
  author       = {{Centers for Medicare and Medicaid Services}},
  title        = {Healthcare Cost Report Information System (HCRIS) Hospital Cost Reports},
  year         = {2024},
  howpublished = {\url{https://www.cms.gov/data-research/statistics-trends-and-reports/cost-reports}},
  note         = {HOSP10 quarterly extracts}
}
```

---

## 7. CDC WONDER natality and mortality

**Source.** Centers for Disease Control and Prevention, WONDER online
database. https://wonder.cdc.gov

**License.** Public domain. CDC suppresses cells with counts under 10 for
confidentiality.

**Acquisition method.** Programmatic POST to the WONDER query endpoint
with an XML body specifying the dataset, year range, geographic
disaggregation, and filters. The script encapsulates the query for
(a) Mississippi natality by county with cleft-lip / cleft-palate as a
congenital anomaly filter, and (b) all-cause and surgical-related county
mortality.

**File format.** Tab-delimited text returned in the HTTP response body.

**File size.** A few hundred kilobytes per query.

**Coverage.** Geographic: all U.S. counties; we filter to Mississippi.
Temporal: natality from 2003 forward; mortality from 1999 forward.

**Version / date of the snapshot used.** Query date recorded in the
download log along with the exact XML body submitted.

**Key variables we will use.** Cleft-lip / cleft-palate live births per
year per county (numerator for Indicator 1 unmet-need calculations);
all-cause mortality denominators by county-year (population at risk
calculations).

**Lancet indicators it feeds.** Indicator 1 (unmet cleft need) and
cross-cutting denominator work for Indicators 4 and 5.

**Known limitations.** Cell suppression at counts < 10 hides exactly the
rural Mississippi counties most relevant for an access analysis. Cleft
diagnosis on the birth certificate is incomplete; underreporting is
estimated at 10–20% in published validation work. WONDER's HTTP interface
is loosely documented and changes without notice.

**BibTeX.**

```bibtex
@misc{cdc_wonder,
  author       = {{Centers for Disease Control and Prevention}},
  title        = {{CDC WONDER: Wide-ranging Online Data for Epidemiologic Research}},
  year         = {2026},
  howpublished = {\url{https://wonder.cdc.gov}},
  note         = {Natality and mortality queries with congenital-anomaly filters}
}
```

---

## 8. MEPS Household Component

**Source.** Agency for Healthcare Research and Quality, Medical Expenditure
Panel Survey. https://meps.ahrq.gov

**License.** Public-use files are public domain. Restricted-use files
require a Data Center application; we use only public-use files.

**Acquisition method.** Flat-file download of the annual Full-Year
Consolidated Data File. AHRQ distributes the file in SAS, Stata, and ASCII
formats; the script pulls the ASCII version and a SAS-format dictionary,
parsing the dictionary to build column specs.

**File format.** Fixed-width ASCII with a separate format file.

**File size.** Approximately 200 MB per year uncompressed.

**Coverage.** Geographic: national household survey; state-level
identifiers are suppressed on the public-use file for most years. We can
estimate national parameters and apply Mississippi-specific demographic
adjustments via the ACS — see the methodology section of the manuscript
for the explicit approach. Temporal: annual files from 1996 forward.

**Version / date of the snapshot used.** Most recent Full-Year
Consolidated File available at download time.

**Key variables we will use.** Total medical expenditure, out-of-pocket
expenditure, surgical expenditure subsets, household income, insurance
coverage by month, demographic identifiers for the post-stratification.

**Lancet indicators it feeds.** Indicator 5 (impoverishing expenditure)
and Indicator 6 (catastrophic expenditure).

**Known limitations.** No state identifier on the public-use file is the
binding constraint — Mississippi-specific estimates require modeling, not
direct measurement. Survey is household-based and underrepresents
institutionalized populations. Surgical episodes are identified by
event-level files (Hospital Inpatient, Outpatient) that must be joined
on person and round identifiers.

**BibTeX.**

```bibtex
@misc{meps_hc,
  author       = {{Agency for Healthcare Research and Quality}},
  title        = {{Medical Expenditure Panel Survey (MEPS) Household Component, Full-Year Consolidated Data File}},
  year         = {2024},
  howpublished = {\url{https://meps.ahrq.gov}},
  note         = {Public-use file}
}
```

---

## 9. KFF State Health Facts

**Source.** Kaiser Family Foundation (KFF) State Health Facts.
https://www.kff.org/statedata/

**License.** KFF compiles tables from public-domain federal sources and
attaches its own methodology notes. Per KFF's terms, factual data may be
reused with citation. We treat the underlying numbers as facts and cite
KFF for the compilation.

**Acquisition method.** Web scrape of the Mississippi state page tables.
Each indicator KFF publishes has its own URL; the script reads a YAML
config listing the indicator URLs we use and fetches each as a CSV
download where KFF offers one, parsing the HTML table otherwise.

**File format.** CSV from KFF download buttons; HTML parsed to CSV
otherwise.

**File size.** Trivially small per indicator (~10 KB each).

**Coverage.** Geographic: Mississippi-specific cells from national tables.
Temporal: most KFF tables show the most recent year only; some show
multi-year series.

**Version / date of the snapshot used.** Snapshot date recorded per
indicator in the download log; KFF updates pages as upstream sources
update, so the snapshot is the only authoritative version.

**Key variables we will use.** Insurance distribution (Medicaid,
Medicare, employer, individual market, uninsured); Medicaid coverage
policies; KFF's compilation of state Medicaid eligibility rules.

**Lancet indicators it feeds.** Indicator 5 (financial protection —
denominator structure) and Indicator 6 (catastrophic expenditure —
insurance-mix weighting).

**Known limitations.** KFF is a compilation; for any cell where the
manuscript leans heavily on the number, the underlying federal source
should be cited rather than KFF. Web scraping is brittle — page structure
changes break the script silently unless the validation step in the
download script catches the schema drift.

**BibTeX.**

```bibtex
@misc{kff_state_facts,
  author       = {{Kaiser Family Foundation}},
  title        = {State Health Facts: Mississippi},
  year         = {2026},
  howpublished = {\url{https://www.kff.org/statedata/}},
  note         = {Mississippi state page, scraped snapshot}
}
```

---

## 10. Mississippi Division of Medicaid policies and fee schedules

**Source.** Mississippi Division of Medicaid. https://medicaid.ms.gov

**License.** State-government publication; treated as public domain.

**Acquisition method.** Targeted download of published PDF policy
documents and fee-schedule Excel files. The Division publishes provider
manuals by service category and updates fee schedules quarterly. The script
fetches the documents listed in `scripts/01_download/10_mdom_documents.yml`
and stores the originals plus parsed-to-text versions.

**File format.** PDF (policy manuals); Excel (fee schedules).

**File size.** A few megabytes per document; tens of documents in scope.

**Coverage.** Geographic: Mississippi only. Temporal: current published
versions; the Division does not maintain a public archive of superseded
versions, so historical analysis is not possible without a third-party
archive.

**Version / date of the snapshot used.** Document publication date and
download date recorded per file in the download log.

**Key variables we will use.** Coverage rules for surgical episodes (prior
authorization requirements, covered procedure lists); fee-schedule
reimbursement rates for surgical CPT codes used in the financial-protection
analysis.

**Lancet indicators it feeds.** Indicator 5 (financial protection — what
Medicaid covers for surgical care defines the residual household
expenditure) and Indicator 6 (catastrophic expenditure).

**Known limitations.** PDF parsing is fragile, especially for the
multi-column fee-schedule layouts. Policy interpretation requires human
review — the script extracts text, but assertions about what a policy
*means* belong in the manuscript text with explicit citation to the page
of the source PDF.

**BibTeX.**

```bibtex
@misc{ms_medicaid,
  author       = {{Mississippi Division of Medicaid}},
  title        = {Provider Manuals and Fee Schedules},
  year         = {2026},
  howpublished = {\url{https://medicaid.ms.gov}},
  note         = {Current published manuals and quarterly fee schedules}
}
```

---

## 11. American Community Survey 5-Year Estimates

**Source.** U.S. Census Bureau, American Community Survey.
https://www.census.gov/programs-surveys/acs

**License.** Public domain.

**Acquisition method.** Programmatic via the `tidycensus` R package, which
wraps the Census Bureau's data API. Requires a free API key set in
`.Renviron` as `CENSUS_API_KEY`.

**File format.** Native R objects from `tidycensus::get_acs()`.

**File size.** A few megabytes for the Mississippi county-level pulls we
need.

**Coverage.** Geographic: county-level for the variables we use; tract-level
where we need finer denominators for Indicator 1 access analyses. Temporal:
the 5-year estimate ending in the most recent year released; tidycensus
exposes one release at a time.

**Version / date of the snapshot used.** ACS 5-year ending year recorded
in the download log; whichever release is current at download time.

**Key variables we will use.** Total population by age and sex
(denominators for all per-capita Lancet indicators), median household
income (financial-protection analysis), poverty rate, insurance coverage
detail (used as a cross-check on KFF), commute-time distributions
(secondary input to drive-time analysis), urban/rural classification
(stratification variable for results).

**Lancet indicators it feeds.** All six — ACS provides the denominator
backbone for the per-capita and per-household calculations across the
indicator set.

**Known limitations.** 5-year estimates smooth over the period and
attenuate genuine annual change. Margins of error on small counties
are substantial and propagate into rate estimates; the analysis should
report MOEs alongside point estimates for any small-county result.

**BibTeX.**

```bibtex
@misc{acs_5yr,
  author       = {{U.S. Census Bureau}},
  title        = {American Community Survey 5-Year Estimates},
  year         = {2026},
  howpublished = {\url{https://www.census.gov/programs-surveys/acs}},
  note         = {Accessed via the tidycensus R package and the Census Data API}
}
```

---

## 12. TIGER/Line shapefiles

**Source.** U.S. Census Bureau Geography Division.
https://www.census.gov/geographies/mapping-files/

**License.** Public domain.

**Acquisition method.** Programmatic via the `tigris` R package, which
wraps the TIGER/Line download endpoints and caches downloads locally.

**File format.** Shapefile (zipped bundle of .shp, .shx, .dbf, .prj),
returned as an `sf` object by tigris.

**File size.** A few megabytes for Mississippi county and tract layers.

**Coverage.** Geographic: U.S. We download only Mississippi county (and
tract, for finer access analysis) layers. Temporal: a vintage year per
release; we pin a single vintage in the download script and document it.

**Version / date of the snapshot used.** TIGER/Line vintage year recorded
in the download log.

**Key variables we will use.** County polygons, county FIPS codes,
INTPTLAT / INTPTLON centroids (used as origin/destination points in the
drive-time analysis until we substitute population-weighted centroids
in week 2).

**Lancet indicators it feeds.** Indicator 1 (drive-time / two-hour access
analysis) and every map figure in the manuscript.

**Known limitations.** TIGER boundaries are administrative, not
population-weighted — using the geometric centroid as the population origin
overstates rural access. We address this in week 2 by computing
population-weighted centroids from the ACS block-group population layer
intersected with the county polygons.

**BibTeX.**

```bibtex
@misc{tiger_line,
  author       = {{U.S. Census Bureau}},
  title        = {TIGER/Line Shapefiles},
  year         = {2026},
  howpublished = {\url{https://www.census.gov/geographies/mapping-files/}},
  note         = {Accessed via the tigris R package}
}
```

---

## 13. IRS Form 990 filings (Mississippi nonprofit hospitals)

**Source.** Internal Revenue Service Form 990 e-File data, surfaced via
ProPublica Nonprofit Explorer. https://projects.propublica.org/nonprofits/

**License.** Form 990 filings are public records; ProPublica redistributes
them under fair use as a research resource. We cite the IRS as the
original source and ProPublica for the access mechanism.

**Acquisition method.** Programmatic via the ProPublica Nonprofit Explorer
API. The script reads a YAML list of Mississippi nonprofit-hospital EINs,
fetches the most recent Form 990 PDF and JSON summary per organization, and
caches them locally. The EIN list is maintained in
`scripts/01_download/13_mississippi_hospital_eins.yml`.

**File format.** JSON summaries from the ProPublica API; original Form
990 PDFs for human verification of any number used in the manuscript.

**File size.** Tens of megabytes total — a few MB per hospital.

**Coverage.** Geographic: Mississippi nonprofit hospitals only (for-profit
and government hospitals do not file Form 990). Temporal: ProPublica
typically lags filing by 12–18 months; the script pulls the most recent
filing per EIN.

**Version / date of the snapshot used.** Per-EIN filing year recorded in
the download log; will vary across hospitals because filings are not
synchronized to a single fiscal year.

**Key variables we will use.** Charity-care expense (Schedule H, Part I),
financial-assistance policy disclosures (Schedule H, Part V), bad-debt
expense, total operating revenue and expenses, executive compensation
(Schedule J), for context on community-benefit reporting against
operating margin.

**Lancet indicators it feeds.** Indicator 5 (financial protection — the
charity-care figures characterize the institutional safety net for
uninsured surgical patients) and Indicator 6 (catastrophic expenditure
context).

**Known limitations.** Schedule H definitions are loose enough that
hospitals exercise meaningful discretion in classifying charity care vs.
bad debt vs. uncompensated care. The lag between fiscal year and ProPublica
availability means the most recent year is usually two filings behind real
time. For-profit hospitals (HCA-owned facilities in Mississippi) and the
University of Mississippi Medical Center (governmental) do not file Form
990 and must be analyzed via other sources.

**BibTeX.**

```bibtex
@misc{irs_990_propublica,
  author       = {{Internal Revenue Service} and {ProPublica}},
  title        = {Form 990 Filings, accessed via Nonprofit Explorer},
  year         = {2026},
  howpublished = {\url{https://projects.propublica.org/nonprofits/}},
  note         = {Most recent filings per Mississippi nonprofit hospital EIN}
}
```
