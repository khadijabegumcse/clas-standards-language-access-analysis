# Codebook

**Units of analysis.** The purpose statement and each of the 15 National Standards for Culturally and Linguistically Appropriate Services (CLAS) in Health and Health Care, in two versions: the enhanced standards of 2013 and the revision of June 2025 (HHS Office of Minority Health). There are 32 quoted units, forming 16 pairs. Each pair is coded once.

---

## 1. `levesque_primary` and `levesque_secondary`: which dimension of access the standard acts on

Levesque, Harris & Russell (2013) describe five supply-side dimensions of access to health care. One more value covers standards about the organisation itself.

| Value | Definition | Example |
|---|---|---|
| `approachability` | People can find out that a service exists and that they can use it. | Std 6: inform people that language assistance is available |
| `acceptability` | Cultural and social fit between services and the people using them. | Std 1: care responsive to cultural health beliefs |
| `availability_accommodation` | Services and the means to use them can be reached in time (including language assistance). | Std 5: offer language assistance to facilitate timely access |
| `affordability` | People can pay for the service, including indirect costs. | Std 5 (secondary): "at no cost to them" |
| `appropriateness` | Fit between the service and need, including its technical and interpersonal quality. | Std 7: competence of interpreters |
| `organisational_enabler` | Governance, policy, data, assessment or accountability inside the organisation, which works on access only indirectly. | Std 9: goals, policies and management accountability |
| `not_applicable` | The purpose statement. | |

Code the 2013 and 2025 texts together: if the revision moved a standard to another dimension, record the 2025 dimension and say so in the rationale. `levesque_secondary` is optional; leave it blank unless a second dimension is explicit in the text.

## 2. `change_codes`: what changed between 2013 and 2025

Several codes may apply; separate them with `;`. Code only what the words show. Do not code reasons for the change; the documents give none.

| Code | Apply when |
|---|---|
| `unchanged` | The two texts are identical. Use alone. |
| `rewording` | Wording changed in a way that the other codes do not capture and that does not obviously change meaning. |
| `equity_language_removed` | "Equity" or "equitable" is in 2013 and not in 2025. |
| `diversity_language_removed` | "Diverse" or "diversity" is in 2013 and not in 2025. |
| `preference_language_removed` | "Preferred" (as in preferred language) is in 2013 and not in 2025. |
| `english_named` | 2025 names English where 2013 did not. |
| `digital_added` | 2025 adds "digital". |
| `capacity_building_added` | 2025 adds an obligation to equip or resource people. |
| `interpreter_quality_strengthened` | 2025 adds a requirement or expectation about interpreter training, certification or the avoidance of untrained interpreters. |
| `scope_narrowed` | 2025 drops an object of the standard (for example "policies" or "services") so that the standard covers less. |

The three `*_removed` codes are checked against the text by an automated test (`tests/testthat/test-data.R`), so a coder cannot apply them where the words did not in fact disappear, or miss them where they did.

## Automated measures (no coding judgement)

* **Word-level diff** of each pair (`results/diff.md`), from the longest common word sequence.
* **Words kept**: the length of that sequence divided by the length of the longer text.
* **Term counts** for the terms listed in `R/codebook.R`.

---

## Process

1. Read both documents in full, including the 2013 Blueprint's guidance on each standard.
2. First-pass coding of all 16 pairs with a rationale each.
3. Independent second coding of all 16 pairs (`R/03_reliability.R` writes the sheet with both versions side by side).
4. Agreement per variable and per change code (Cohen's kappa), discussion, codebook revision, recoding.
5. Audit trail in git.

## References

* Levesque JF, Harris MF, Russell G. Patient-centred access to health care: conceptualising access at the interface of health systems and populations. *Int J Equity Health.* 2013;12:18.
* U.S. Department of Health and Human Services, Office of Minority Health. *National Standards for Culturally and Linguistically Appropriate Services in Health and Health Care: A Blueprint for Advancing and Sustaining CLAS Policy and Practice.* 2013.
