# The Swedish Census of 1860

3,724,141 persons in 846,526 households, 96% of the population. AI read them from the National Archives' photographs. Version 0.1.0.

Search: [www.monirbounadi.com/census1860](https://www.monirbounadi.com/census1860/)

**Nobody has proofread the file.** Every row has a link to the picture (`URL`). Look there before you rely on a single person.

## Use it

`data/` has one file per county, as parquet and as csv, with 59 columns. Names and codes follow IPUMS' Swedish censuses of 1880 to 1910. [`CODEBOOK.md`](CODEBOOK.md) explains them.

```python
import pandas as pd
d = pd.read_parquet("data/uppsala.parquet")
d[d.RELATE == "1"].OCC.value_counts().head()
```

```r
source("read_r.R")
d <- folk1860(c("uppsala", "gotland"))
table(coded(d, "RELATE"))
```

```stata
do read_stata.do uppsala gotland
tabulate RELATE
```

## How accurate is it?

Rows with last name, first names and birth year all right, spelling aside:

| County | Persons | Right | 95% interval |
|---|---|---|---|
| Skaraborgs län | 222,386 | 89% | 82% to 94% |
| Gävleborgs län | 135,703 | 88% | 82% to 94% |
| Hallands län | 119,539 | 87% | 82% to 90% |
| Södermanlands län | 126,758 | 87% | 80% to 93% |
| Uppsala län | 92,449 | 87% | 83% to 91% |
| Kopparbergs län | 166,515 | 86% | 79% to 92% |
| Älvsborgs län | 269,343 | 86% | 79% to 92% |
| Göteborgs och Bohus län | 215,218 | 85% | 77% to 91% |
| Stockholms län | 121,655 | 85% | 80% to 89% |
| Värmlands län | 246,979 | 85% | 77% to 91% |
| Jämtlands län | 60,308 | 84% | 79% to 89% |
| Norrbottens län | 68,882 | 83% | 75% to 90% |
| Malmöhus län | 284,029 | 82% | 73% to 88% |
| Västernorrlands län | 115,236 | 82% | 74% to 89% |
| Kronobergs län | 151,953 | 81% | 74% to 88% |
| Jönköpings län | 170,628 | 79% | 70% to 86% |
| Kristianstads län | 209,171 | 79% | 71% to 86% |
| Örebro län | 151,336 | 79% | 70% to 86% |
| Västmanlands län | 103,339 | 78% | 73% to 83% |
| Blekinge län | 117,836 | 77% | 69% to 85% |
| Gotlands län | 50,232 | 77% | 71% to 82% |
| Stockholms stad | 112,630 | 77% | 71% to 83% |
| Östergötlands län | 205,212 | 76% | 68% to 84% |
| Västerbottens län | 81,263 | 75% | 66% to 83% |
| Kalmar län | 125,541 | 72% | 63% to 80% |

In Jämtland and on northern Gotland we compared with transcriptions made by people. In the other counties, AI models checked random rows against the picture. More in [`METHODS.md`](METHODS.md#how-accurate-is-it).

## What is missing

The file is 135,587 people short of the printed census. For most of them (128,280) the pictures are not online: southern Kalmar län with Öland, and the towns of Östergötland. `validation/coverage.csv` gives the reason for each parish.

## Before you use it

- **Linking to 1880:** use `SRC_LAST` where `Q_LAST80` is 1, and leave out `BPLRULE` 3.
- **Migration:** leave out `BPLRULE` 3. Those birthplaces are filled in by rule.
- **Counts:** weight by `PERWT`. It is 0 for people who are crossed out in the list.

## Cite

Bounadi, Monir (2026). *The Swedish Census of 1860*, version 0.1.0. https://github.com/monirbounadi/census1860

Source: Riksarkivet, Folkräkningen 1860, SE/RA/420401/03/H 1 A.

Free to use under [CC BY 4.0](LICENSE). Found an error? Open an issue with the `PERSID` of the row.
