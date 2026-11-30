# Methods

## Design

A qualitative **comparative document analysis** (Bowen 2009) of two versions of the same policy text, combining **directed content analysis** (Hsieh & Shannon 2005) with an automated word-level comparison. The study asks how the June 2025 revision of the National CLAS Standards changed the 2013 enhanced standards, and what the changes mean for language access for migrants, refugees and other people with limited English proficiency, read through Levesque et al.'s (2013) framework of access to health care.

## Data

The National Standards for Culturally and Linguistically Appropriate Services in Health and Health Care, published by the HHS Office of Minority Health: the enhanced standards of 2013 and the revised standards of June 2025. They are the main U.S. federal framework for language assistance and cultural responsiveness in health care, and the two versions share a structure (a purpose statement and 15 standards under four themes), so each statement can be compared with its counterpart.

**Units.** 32 quoted units: the purpose statement and the 15 standards in each version, forming 16 pairs. Each is quoted exactly from the official PDFs.

**Automated comparison.** For each pair, `R/02_analysis.R` computes the longest common word sequence, prints a word-level diff (`results/diff.md`) and counts selected terms. These measures need no judgement and are a check on the human coding: a test fails if a "removed" code is applied where the word did not disappear, or missed where it did.

## Coding

Coding was **directed** (Hsieh & Shannon 2005): the categories come from an established framework, defined in [`codebook.md`](codebook.md) with a decision rule wherever two categories could both fit. Definitions were refined after a first reading of all units, before coding began.

**Coding.** The author (KB) coded every unit and recorded a one-line rationale for each code (`data/codes.csv`, columns `coder` and `rationale`). Numbers in the README are computed by `R/02_analysis.R` from the coded data; none were typed by hand.

**Reliability.** `R/03_reliability.R` draws all 16 pairs (both versions side by side) and writes them to `data/second_coder_sample.csv` with the codes removed. A second coder codes them from the codebook alone, without seeing `data/codes.csv`. The script then reports percent agreement and Cohen's kappa for each variable, and for each change code as present or absent and lists every disagreement for discussion. Kappa is computed in base R (`cohen_kappa()` in `R/functions.R`, tested against worked examples). Disagreements are resolved by discussion, and any definition that caused one is revised in the codebook and recoded across all units.

## Trustworthiness

Following Lincoln & Guba (1985):

* **Credibility.** Units are quoted exactly and checked against the official PDFs by `R/01_verify_quotes.R`. Codes are checked by a second coder.
* **Dependability.** The whole pipeline runs from one command (`Rscript run_all.R`), on every push in GitHub Actions. Tests check that every unit is coded once with a codebook value, that `unchanged` is coded exactly where the texts are identical, and that every removal code matches the words that disappeared.
* **Confirmability.** Every code carries a written rationale, so a reader can disagree with a specific decision. Changes to codes or definitions are committed to git with the reason.
* **Transferability.** The README and this file describe the document, its authors, date and purpose, so readers can judge how far the findings reach.

## Reflexivity

I come to language access from health informatics and AI for healthcare (PhD, Inje University, South Korea), and I am now based in Melbourne. Having lived, studied and worked in more than one country, I have a personal interest in how health systems serve people who arrive from elsewhere, and I approached the 2025 revision expecting it to matter for them. I am an outsider to U.S. policy and to the professions of interpreting and clinical care. To guard against reading my expectations into the comparison, the word-level diff and term counts are computed by code, the removal codes are tested against the words that actually changed, and a second coder codes all 16 pairs independently.

## Ethics

The study uses only publicly available government documents and involves no human participants or personal information. Research of this kind is usually exempt from ethics review, but check your institution's policy. The documents are works of the United States federal government and in the public domain in the United States (17 U.S.C. §105).

## Limitations

* **Text, not practice.** Changes in wording do not show changes in what organisations do; the CLAS Standards are voluntary, while some legal duties on language access come from elsewhere (for example Title VI of the Civil Rights Act and Section 1557 of the Affordable Care Act), which this study does not analyse.
* **No stated reasons.** The 2025 document does not explain its changes, so the study describes what changed and what that could mean, not why it changed.
* **Standards only.** The study compares the standards themselves. The 2013 Blueprint's longer guidance on each standard was read for context but not coded.
* **Counts are not weights.** A frequency shows how often the document does something, not how important each recommendation is. The qualitative reading in the README matters as much as the counts.
* **Interpretive coding.** Categories such as the access dimension of a standard and whether a rewording narrows its scope involve judgement. Second coding, written rationales and the published codebook make that judgement open to challenge; they do not remove it.
* **One coder so far.** The coding reported here is the author's. Until the independent second coding is complete, the codes reflect one reader's judgement, checked only against the written rationales and the codebook.

## References

* Bowen GA. Document analysis as a qualitative research method. *Qual Res J.* 2009;9(2):27–40.
* Hsieh HF, Shannon SE. Three approaches to qualitative content analysis. *Qual Health Res.* 2005;15(9):1277–1288.
* Lincoln YS, Guba EG. *Naturalistic Inquiry.* Sage; 1985.
* Landis JR, Koch GG. The measurement of observer agreement for categorical data. *Biometrics.* 1977;33(1):159–174.
* Levesque JF, Harris MF, Russell G. Patient-centred access to health care: conceptualising access at the interface of health systems and populations. *Int J Equity Health.* 2013;12:18.
* Office of Minority Health. *National Standards for Culturally and Linguistically Appropriate Services in Health and Health Care.* U.S. Department of Health and Human Services; 2013 and revised June 2025.
