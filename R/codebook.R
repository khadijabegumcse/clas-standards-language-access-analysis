# Allowed values for each coded variable (definitions in codebook.md).
# levesque_* follow the five supply-side dimensions of access in Levesque, Harris & Russell (2013),
# plus organisational_enabler for standards about the organisation itself.
allowed <- list(
  levesque_primary = c("approachability", "acceptability", "availability_accommodation", "affordability",
                       "appropriateness", "organisational_enabler", "not_applicable"),
  levesque_secondary = c("", "approachability", "acceptability", "availability_accommodation", "affordability",
                         "appropriateness", "organisational_enabler"))
change_codes <- c("unchanged", "rewording", "equity_language_removed", "diversity_language_removed",
                  "preference_language_removed", "english_named", "digital_added", "capacity_building_added",
                  "interpreter_quality_strengthened", "scope_narrowed")
# Codes that remove the equity, diversity or patient-preference framing of a standard.
framing_removed <- c("equity_language_removed", "diversity_language_removed", "preference_language_removed")
# Terms counted in each version (regular expressions on lower-case text, word-initial).
terms <- c("equity / equitable" = "\\bequit", "diverse / diversity" = "\\bdivers", "preferred" = "\\bpreferred\\b",
           "disparities" = "\\bdisparit", "culturally and linguistically" = "\\bculturally and linguistically\\b",
           "English" = "\\benglish\\b", "digital" = "\\bdigital\\b", "training / train" = "\\btrain",
           "certification" = "\\bcertification\\b", "community" = "\\bcommunity\\b")
