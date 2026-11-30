# From "health equity" to "health": how the 2025 revision rewrote the National CLAS Standards

[![analysis](https://github.com/khadijabegumcse/clas-standards-language-access-analysis/actions/workflows/analysis.yml/badge.svg)](https://github.com/khadijabegumcse/clas-standards-language-access-analysis/actions/workflows/analysis.yml)
![R](https://img.shields.io/badge/R-%E2%89%A54.1-276DC3)
![topic](https://img.shields.io/badge/topic-migrant%20%26%20refugee%20health-c2410c)

A comparative document analysis of the National Standards for Culturally and Linguistically Appropriate Services (CLAS) in Health and Health Care, the main U.S. federal framework for language assistance and cultural responsiveness in health care. The study compares the 2013 enhanced standards with the June 2025 revision, statement by statement, and reads the changes through Levesque et al.'s (2013) framework of access to health care, with a focus on what they mean for migrants, refugees and people with limited English proficiency.

> **Status: comparison complete; second coding of the interpretive codes in progress.** The word-level comparison and term counts are computed by code and need no judgement. The access-dimension and change codes are being second-coded (see [METHODS.md](METHODS.md#coding)).

## Research questions

1. Which standards changed between 2013 and 2025, and how much?
2. What happened to the language of equity, diversity and patient preference?
3. What changed in the standards on communication and language assistance (Standards 5–8)?
4. Which dimensions of access do the changed standards act on?

## Findings

Every number here is computed by `R/02_analysis.R` and written to [`results/summary.md`](results/summary.md). The word-by-word comparison of every statement is in [`results/diff.md`](results/diff.md).

* **Most statements changed.** 13 of 16 statements (the purpose statement and Standards 1–15) were reworded; Standards 5, 9 and 15 are unchanged.
* **Equity, diversity and preference wording was removed throughout.** "Equity" or "equitable" appears 4 times in 2013 and not at all in 2025; "diverse" or "diversity" 3 times and 0; "preferred" (as in preferred language) twice and 0. Seven statements lost such wording, including the purpose statement, which moved from advancing **health equity** to promoting **health**.
* **Language assistance: three of four standards changed, in different directions.** The right to free language assistance (Standard 5) is unchanged. Interpreter quality is *strengthened*: Standard 7 now expects "training and certification, when available" and says untrained interpreters and minors should be "avoided and discouraged". Standard 6 now tells people about language assistance "in English and other languages that serve their linguistic needs" instead of "in their preferred language", and Standard 8 replaces "multimedia" with "digital" materials.
* **Some standards narrowed.** Community partnership (Standard 13) moved from co-designing "policies, practices, and services" to "practices and impact", and workforce training (Standard 4) no longer mentions policies. The requirement for a "culturally and linguistically diverse" workforce (Standard 3) was replaced by a workforce "that respond to the digital, cultural and language needs of the population".

<p align="center"><img src="figures/words_kept_by_standard.png" width="88%" alt="Lollipop chart of the share of 2013 words kept in 2025, per standard"></p>

**Reading the findings.** For people with limited English proficiency, the core entitlement (free, timely language assistance) survives, and the push for trained, certified interpreters is a real gain. But the shift from a person's *preferred* language to "English and other languages", and the removal of equity as the standards' purpose, change who the standards centre. In access terms (Levesque et al. 2013), approachability and acceptability lose some of their person-centred framing, while appropriateness, through interpreter competence, gains. The [companion protocol](protocol/) proposes asking patients, interpreters and clinicians how interpreter-mediated care works in practice.

## Reproduce

Requirements: R ≥ 4.1 with `dplyr`, `tidyr`, `ggplot2` and `testthat`; `pdftotext` for quote checking.

```bash
git clone https://github.com/khadijabegumcse/clas-standards-language-access-analysis.git
cd clas-standards-language-access-analysis
Rscript -e 'install.packages(c("dplyr", "tidyr", "ggplot2", "testthat"))'
Rscript run_all.R
```

| Step | Command | Output |
|---|---|---|
| Download both versions | `Rscript R/00_download_sources.R` | `sources/CLAS2013.pdf`, `sources/CLAS2025.pdf` |
| Check every quote | `Rscript R/01_verify_quotes.R` | `results/quote_verification.csv` |
| Compare and analyse | `Rscript R/02_analysis.R` | `results/diff.md`, `results/*.csv`, `results/summary.md`, `figures/*.png` |
| Second coding and agreement | `Rscript R/03_reliability.R` | `data/second_coder_sample.csv` (both versions side by side), then `results/reliability.csv` |
| Tests | `Rscript tests/testthat.R` | |

## Repository structure

```
data/
  units.csv                 32 units: purpose statement and Standards 1-15, in 2013 and 2025, quoted exactly
  codes.csv                 access dimension and change codes per standard, with rationale
  sources.csv               the two source documents and their URLs
  second_coder_sample.csv   all 16 pairs for the independent second coder
codebook.md                 definitions and decision rules
METHODS.md                  design, coding, reliability, reflexivity, limitations
R/                          download, quote check, comparison, reliability, shared functions (incl. word diff)
results/  figures/          written by the code
protocol/                   proposed qualitative study of interpreter-mediated care (not yet approved)
tests/testthat/             tests, including that change codes match the words that changed
```

## Citation

See [`CITATION.cff`](CITATION.cff). Please also cite the source documents:

> Office of Minority Health. *National Standards for Culturally and Linguistically Appropriate Services in Health and Health Care.* U.S. Department of Health and Human Services; 2013, revised June 2025.

## Author

**Khadija Begum** · [Website](https://khadijabegumcse.github.io) · [Google Scholar](https://scholar.google.com/citations?user=4aLxbt0AAAAJ&hl=en) · [LinkedIn](https://www.linkedin.com/in/khadija-b-7b8233324/)

Questions and comments are welcome through the repository's Issues.

## Licence

Code: MIT ([LICENSE](LICENSE)). Codebook, codes, results and protocol materials: CC BY 4.0. The source documents are U.S. federal government works in the public domain in the United States.
