# Comparative Cryptoasset Regulation: Evidence from Selected Jurisdictions

## Research overview

Twenty-three documented observations across twelve jurisdictions describe selected regulatory functions, including market entry, institutional mandates, consumer protection and custody.

## Data sources and dictionary

The [source register](Data/Source%20Register.csv) identifies the sources and records their provenance. The evidence files contain selected extracts, not full provider datasets. `NA` denotes an unavailable value; zero retains its numeric meaning.

### [Regulatory Evidence.csv](Data/Raw/Regulatory%20Evidence.csv)

23 records.

| Field | Definition |
|---|---|
| jurisdiction | Jurisdiction |
| dimension | Regulatory function |
| authority | Authority |
| instrument or locator | Legal instrument or locator |
| evidence paraphrase | Paraphrased documentary evidence |
| source id | Source identifier |

### [Jurisdiction Scope.csv](Data/Raw/Jurisdiction%20Scope.csv)

12 records.

| Field | Definition |
|---|---|
| jurisdiction | Jurisdiction |
| region | Region |
| scope note | Territorial scope of included evidence |

### [Taxonomy.csv](Data/Raw/Taxonomy.csv)

9 records.

| Field | Definition |
|---|---|
| dimension | Regulatory function |
| definition | Definition |

## Analytical methodology

Classify each documented observation by regulatory function and jurisdiction; tabulate observed records and compare applicable instruments and activity-specific scope. Treat the EU as a supranational jurisdiction and Dubai evidence as territorially limited.

## Replication

Run from the repository root with R 4.2 or later. The analysis uses base R and reads the included data without network requests.

```sh
Rscript "Run Analysis.R"
```

The script checks source identifiers and data structure, writes processed extracts, and generates tables, figures, and session information. [Arithmetic Check.csv](Results/Tables/Arithmetic%20Check.csv) records direct calculations and counts separately from R-generated output. R execution is not independently verified in this release.

## Research limitations

The sources differ in legal force, detail and scope. Counts describe the selected evidence and cannot establish relative regulatory stringency, completeness or implementation. Classification is based on a single researcher in the manuscript.

## Attribution and reuse

See [CITATION.cff](CITATION.cff) for repository citation metadata and [References.bib](References.bib) for the manuscript bibliography and additional evidence sources. Research materials were developed with AI-assisted drafting and coding. Third-party data and source materials remain subject to their original terms. This package does not grant a new license; any existing repository license applies according to its stated scope.
