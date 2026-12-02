# Endometrial cancer, Los Angeles: one case, one control

A Fieldwork worked example, for teaching: a matched case-control study of endometrial cancer and oestrogen use, as
Breslow and Day published it and the R package `Epi` carries it. Each of 63 cases is matched to one control by date of
birth, marital status and residence.

| File | What it holds |
| --- | --- |
| `data/bdendo11.csv` | 126 women, 63 matched sets of one case and one control, 13 columns: the set, case or control, gall bladder disease, hypertension, obesity, oestrogen use, its duration and dose, other drugs, age |
| `data/bdendo11_dictionary.csv` | Each column described: the package's words, and Breslow and Day's where the package gives none, each with its source |
| `source/bdendo11.rda` | The package's data file as distributed in `Epi` 2.66 |
| `fieldwork-project.json.gz` | The Fieldwork project: *Did more cases than their matched controls use oestrogen?* |
| `scripts/convert.R` | Reads the `.rda` and writes the CSV, changing no value |
| `NOTICE.txt`, `provenance.json` | Where the data come from, their terms, and what was done |

**Terms.** The data are GPL-2, as the `Epi` package distributes them (`licenses/GPL-2.txt`): share-alike, so they are
kept apart from data under other licences. `LICENSE` (CC0) covers this repository's own files, not the data.

**What the columns mean.** The package does not describe `est`, nor what the levels of `dur` and `cest` stand for.
Breslow and Day do: `est` is any oestrogen use; `dur` is the duration of conjugated oestrogen use (none, 1-11, 12-47,
48-95, 96 months or more); `cest` its daily dose (none, 0.1-0.299, 0.3-0.625, 0.626 mg or more). `duration` stops at
96, which means 96 months or more.

**Limits.** This is the 1:1 subset of a study that matched four controls to each case; which control was kept is the
package's choice. The original paper (Mack and others, 1976) is closed; the example rests on the published data.

**The workflow.** *Did more cases than their matched controls use oestrogen?* reads the 126 women, declares a
matched case-control study, and puts them in Fieldwork's Two-by-two with `est` as the exposure, `d` as case or control
and `set` as the matched set. Of the 63 pairs, 27 both used oestrogen, 4 neither, 29 only the case and 3 only the
control:

| Estimate | Value | 95% interval | Method |
| --- | --- | --- | --- |
| odds ratio, matched pairs | 9.67 | 3.00 to 49.59 | exact, discordant pairs |

The crude odds ratio, ignoring the pairs, is 8.80. McNemar's test sits under the estimates, in the closed *Statistical
tests*. R gives the same exact interval (`binom.test` on 29 of 32) and, by conditional logistic regression, the same
odds ratio, 9.67.

Sources: Breslow NE, Day NE. *Statistical Methods in Cancer Research, Volume I: The Analysis of Case-Control Studies.*
IARC Scientific Publications No. 32, 1980, free from IARC. Carstensen B, Plummer M, Laara E, Hills M. `Epi`: statistical
analysis in epidemiology, R package version 2.66, CRAN.
