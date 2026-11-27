# Comparative Cryptoasset Regulation: Evidence from Selected Jurisdictions

Twenty-three documented observations across twelve jurisdictions describe selected regulatory functions, including market entry, institutional mandates, consumer protection and custody.

## Working paper

[Read the working paper (Word)](Working%20Paper.docx).

## Research materials

| Resource | Description |
|---|---|
| [Research Documentation](Research%20Documentation.md) | Sources, variable definitions, methods and limitations |
| [Data](Data/Raw/) | Included evidence extracts |
| [Source Register](Data/Source%20Register.csv) | Source identifiers, links and provenance |
| [Run Analysis.R](Run%20Analysis.R) | Local descriptive analysis and validation |
| [Arithmetic Check](Results/Tables/Arithmetic%20Check.csv) | Direct calculations and counts |
| [References.bib](References.bib) | Manuscript bibliography and additional evidence sources |
| [CITATION.cff](CITATION.cff) | Citation metadata |

## Reproduction

Requires R 4.2 or later; no contributed packages are needed. Run from the repository root:

```sh
Rscript "Run Analysis.R"
```

The GitHub Actions workflow runs the same script and uploads its results. Runtime verification has not been completed in this release; included arithmetic checks are independent of R execution.

## Scope and reuse

The sources differ in legal force, detail and scope. Counts describe the selected evidence and cannot establish relative regulatory stringency, completeness or implementation. Classification is based on a single researcher in the manuscript.

Third-party materials retain their source terms. See [Research Documentation](Research%20Documentation.md) for attribution and reuse information.
