# The Swedish Census of 1860

In December 1860 the parish clergy listed everyone in Sweden, 3,859,728 persons. The lists have been photographed, but few of them have been transcribed. This is a machine reading of them.

**Version 0.1.0 has 3,724,141 persons in 846,526 households, 96% of the population. It covers all 24 counties and the city of Stockholm.** The south of Kalmar län with Öland and the towns of Östergötlands län are missing, since the National Archives have not put those images online. See [What could not be read](#what-could-not-be-read).

Nobody has proofread the file. Between 72% and 89% of the rows have last name, first names and birth year right, depending on the county. Read [How accurate is it?](#how-accurate-is-it) and [What it should not be used for](#what-it-should-not-be-used-for) before you use it.

## What you get

| File | What it is |
|---|---|
| `data/<county>.parquet`, `data/<county>.csv.zip` | One row per person, 59 columns. The two formats hold the same data |
| [`CODEBOOK.md`](CODEBOOK.md) | Every column, every code, and how many persons have it |
| `occupation_english.csv` | The 1,385 words behind `OCCENG`. 99% of the persons with an occupation have it all in English |
| `hisco_to_ipums.csv` | Our translation from `HISCO` to `OCCHISCO` |
| `read_stata.do`, `read_r.R` | Put the counties together and give the codes their meaning |
| `validation/sample.csv` | 2,929 random rows with the right answer beside ours |
| `validation/county.csv` | Share right per county and variable |
| `validation/error_rates.csv` | Wrong characters and wrong words (CER and WER) per county and field |
| `validation/ticks.csv` | 200 random rows checked for sex, civil status, smallpox, birthplace and occupation |
| `validation/parish.csv` | Persons, sexes, civil status and households per parish, in the printed census and in this file |
| `validation/coverage.csv` | Every parish of the printed census: people in print and here, and the reason where people are missing |
| `validation/unread.csv` | People with something unclear in the row, per county: name, birth year, sex, marital status, birthplace, smallpox |
| `validation/birthplace_ditto.csv` | Parishes where a ditto mark for the birthplace is often misread |
| `validation/missing.csv` | Share of persons without a value, per county and variable |

Names of columns and codes follow IPUMS' Swedish censuses of 1880, 1890, 1900 and 1910, so that 1860 can be appended to them. The words of the source stand beside the codes, in the columns that begin with `SRC_`. `OCCENG`, `REMARKENG` and `BPLCOUNTRY` give occupations, remarks and countries in English. Every person has a link to the page at the National Archives.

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

## How to cite

Name the version, since the readings improve between versions. `CITATION.cff` has the reference in a form that most programs can read. Cite the source too: Riksarkivet, Folkräkningen 1860, SE/RA/420401/03/H 1 A. `PERSID` points to volume, image and row there.

The data are licensed under [CC BY 4.0](LICENSE): use them for anything, as long as you say where they come from.

## What the source has

The lists are extracts from the church examination registers, made on a printed form as of 31 December 1860. The form asks for household, sex, name, occupation, estate, nationality and disabilities, year and place of birth, civil status, and smallpox: vaccinated or had it.

Three things in the form matter for what you can do with it:

- **First names.** The form says "initials only", and 61% of the persons have no more than that. Such a name counts as right when the initials are right.
- **Place of birth.** The form says "only county or town". Many clergymen wrote the parish anyway, and many left the cell empty for people born in the parish or the county. `BPLRULE` tells which.
- **Households.** The first column is for households, and most clergymen drew a brace there. Nothing in the form says who is whose wife, child or servant. We take that from words in the row and from the order of the rows, and `RELSRC` tells which.

## How accurate is it?

We drew random rows from each county. A reader who saw the picture and not our reading wrote down what it said. Where the two differed, a judge decided, and in all counties but Västmanland a stronger judge then went through the disputed rows once more. **The readers and the judges were AI models, not people:** Claude Sonnet read and judged, Claude Opus was the stronger judge. In Jämtland and on northern Gotland we compared with transcriptions that people had made before.

| County | Persons | Households | Rows drawn | Last name | First names | Birth year | All three | 95% interval | Parishes within 1% of the print | Relationship unknown |
|---|---|---|---|---|---|---|---|---|---|---|
| Stockholms stad \* | 112,630 | 30,846 | 190 | 84% | 91% | 97% | 77% | 71% to 83% |  | 22% |
| Stockholms län | 121,655 | 29,176 | 268 | 92% | 93% | 99% | 85% | 80% to 89% | 98% | 8% |
| Uppsala län | 92,449 | 22,466 | 264 | 94% | 97% | 97% | 87% | 83% to 91% | 97% | 8% |
| Södermanlands län | 126,758 | 29,895 | 91 | 95% | 94% | 98% | 87% | 80% to 93% | 99% | 8% |
| Östergötlands län \* | 205,212 | 48,240 | 95 | 86% | 86% | 100% | 76% | 68% to 84% | 88% | 9% |
| Jönköpings län \* | 170,628 | 40,081 | 94 | 84% | 93% | 96% | 79% | 70% to 86% | 95% | 8% |
| Kronobergs län \* | 151,953 | 35,830 | 96 | 91% | 94% | 97% | 81% | 74% to 88% | 95% | 8% |
| Kalmar län \* | 125,541 | 28,985 | 94 | 82% | 90% | 93% | 72% | 63% to 80% | 92% | 9% |
| Gotlands län | 50,232 | 11,436 | 479 |  |  |  | 88% |  | 96% | 8% |
| Blekinge län \* | 117,836 | 30,428 | 95 | 80% | 93% | 95% | 77% | 69% to 85% | 97% | 12% |
| Kristianstads län \* | 209,171 | 50,224 | 95 | 88% | 92% | 97% | 79% | 71% to 86% | 93% | 11% |
| Malmöhus län \* | 284,029 | 64,093 | 91 | 90% | 93% | 98% | 82% | 73% to 88% | 96% | 12% |
| Hallands län | 119,539 | 24,932 | 274 | 93% | 95% | 98% | 87% | 82% to 90% | 96% | 12% |
| Göteborgs och Bohus län | 215,218 | 44,924 | 89 | 93% | 90% | 99% | 85% | 77% to 91% | 96% | 20% |
| Älvsborgs län | 269,343 | 59,336 | 93 | 86% | 95% | 100% | 86% | 79% to 92% | 90% | 11% |
| Skaraborgs län | 222,386 | 49,696 | 86 | 93% | 96% | 99% | 89% | 82% to 94% | 94% | 8% |
| Värmlands län | 246,979 | 50,484 | 91 | 93% | 94% | 98% | 85% | 77% to 91% | 87% | 13% |
| Örebro län \* | 151,336 | 34,324 | 92 | 87% | 90% | 92% | 79% | 70% to 86% | 94% | 8% |
| Västmanlands län \* | 103,339 | 25,272 | 267 | 83% | 93% | 96% | 78% | 73% to 83% | 95% | 8% |
| Kopparbergs län | 166,515 | 33,969 | 93 | 94% | 94% | 96% | 86% | 79% to 92% | 95% | 12% |
| Gävleborgs län | 135,703 | 31,786 | 95 | 96% | 95% | 98% | 88% | 82% to 94% | 89% | 8% |
| Västernorrlands län \* | 115,236 | 27,065 | 93 | 86% | 96% | 96% | 82% | 74% to 89% | 62% | 8% |
| Jämtlands län | 60,308 | 12,946 | 541 |  |  |  | 87% | 82% to 92% | 78% | 13% |
| Västerbottens län \* | 81,263 | 16,411 | 90 | 89% | 82% | 94% | 75% | 66% to 83% | 97% | 11% |
| Norrbottens län \* | 68,882 | 13,681 | 93 | 79% | 97% | 96% | 83% | 75% to 90% | 73% | 10% |

\* Less than 85% of the rows have all three right. Use the names here with care.

- **What counts as right.** Every first name and initial must be there and stand in the right column, so P. A. for P. L. is an error, and so is a last name where the source has none. Spelling is left aside: Carlsson and Karlsson are the same name. Letter for letter, 76% of the sample is right.
- **"All three"** means last name, first names and birth year in the same row. It says nothing about occupation, birthplace or household.
- **Errors that the readers share with the file.** We read 201 rows once more where reader and file had agreed. Both were wrong in 7 of them. "All three", its interval and the figure for letter for letter have been lowered for that.

The same rows measured character by character and word by word, as papers on handwriting recognition do:

| | CER | WER | Characters | Words |
|---|---|---|---|---|
| Whole row | 5.1% (4.7% to 5.5%) | 11.0% (10.4% to 11.6%) | 49,375 | 12,187 |
| Last name | 2.9% (2.5% to 3.3%) | 14.7% (13.0% to 16.6%) | 15,373 | 1,927 |
| First names | 3.9% (3.3% to 4.6%) | 6.0% (5.3% to 6.8%) | 10,388 | 4,176 |
| Occupation, family word and the rest | 8.1% (7.3% to 8.9%) | 21.6% (20.1% to 23.2%) | 17,774 | 3,164 |
| Year of birth, last two digits | 1.6% (1.3% to 1.9%) | 2.9% (2.3% to 3.6%) | 5,840 | 2,920 |

CER is the share of characters, and WER the share of words, that must be changed, added or taken away to get from our text to the right one. Case, punctuation and the order of the words are left aside, and the year counts as its last two digits. Every difference in spelling is an error here, so Karlsson for Carlsson is one wrong character and one wrong word. The right text is the same as in the table above, so it was read by AI too. `validation/error_rates.csv` has every county, and also the text as the model read it, before our corrections.

These figures can still be somewhat too good, for several reasons. We wrote rules after looking at errors, some of them in these rows. In 812 rows the stronger judge saw our reading among the proposals, without knowing whose it was. AI models may misread the same hands in the same way. In Jämtland the reading model was trained on other pages of the same transcription. On Gotland the comparison covers three parishes in the north, against a typescript of 1933 that an AI model read for us. The rows are in `validation/sample.csv`, with links, and anyone can check them.

Sex and civil status are tick marks. The census office printed sums for every parish, and we never used them to decide a tick. The table leaves out the city of Stockholm, where the print divides people in another way, and persons who are struck out:

| | Printed | In this file | Difference | Parishes within 2% (or 2 persons) |
|---|---|---|---|---|
| Persons | 3,747,337 | 3,610,450 | -3.7% | 92% |
| Men | 1,822,806 | 1,757,573 | -3.6% | 89% |
| Women | 1,924,384 | 1,858,634 | -3.4% | 89% |
| Unmarried | 2,265,908 | 2,170,416 | -4.2% | 87% |
| Married | 1,254,566 | 1,210,635 | -3.5% | 86% |
| Widowed | 224,752 | 213,806 | -4.9% | 85% |

We also drew 200 rows at random from 5 counties and gave them to a reader who did not see our answer. A second one, who was not told which answer was ours, judged the differences. These were AI models too:

| | Rows | Right |
|---|---|---|
| Sex | 200 | 99% |
| Civil status | 200 | 98% |
| Smallpox mark | 163 | 93% |
| Place of birth, as written | 200 | 88% |
| Occupation and family word, as written | 200 | 81% |

We have not measured how often `HISCO` or `RELATE` is right. They can be no better than the words that they build on, in the last line of the table.

Some parishes differ because the print divides them in another way than the clergy did. The best example is Falun: 1,267 people in the parish of Stora Kopparberg lived in the town, and the print counts them there. `PARISH` follows the clergyman's extract. The same goes for Kvikkjokk and Jokkmokk, and for Frostviken and its Sami parish. Read the two together there.

Clergymen also crossed people out: dead, moved away, not found, or entered twice. The print leaves them out. In the town of Göteborg this is about one row in thirty, elsewhere hardly any. 1,402 such persons stay in the file with `Q_STRUCK` 1 and `PERWT` 0, so weighted counts leave them out. In 55 such rows that we looked at, the mark was right in 50.

**An empty birthplace** is filled in by rule: the home county, or the home parish where the clergyman left the cell empty for those born there. 35% of the persons have their birthplace from this rule, most in Västerbottens län (79%), Norrbottens län (73%), Västernorrlands län (54%). The rule comes from people who can be found again in 1880. We drew it from half of the pages and tried it on the other half, 246,304 people in all. The county was right for 96%. Where the rule gives a parish, it was right for 90%. The test only has people who stayed close enough to be found, so it is likely to flatter the rule. `BPLRULE` 3 marks these rows.

**A ditto mark for the birthplace** can be misread. In 52 parishes most people with such a mark, who can be found again in 1880, were born at home and not where the mark sends them. That concerns 3,753 persons. They have `Q_BPL` 0, and `validation/birthplace_ditto.csv` lists the parishes.

**Households.** The number of households is no test of our work. A brace in the margin is often hard to see, so we let the printed number of households decide how faint a brace may be in each parish. Without that help we find 1% fewer households than the print in all, and only 30% of the parishes come within 2%. Use `Q_HH` if households matter to you. 12,122 persons in and around the town of Göteborg stand on alphabetical lists. Nobody can say who lived with whom there, so they have no household. No column marks institutions: 34,408 persons live in households of 20 or more. Some of those are hospitals, poorhouses and barracks, others are several households whose braces we did not see.

Four things to keep in mind:

1. **Errors in names are not random.** Faint ink, crowded pages and difficult hands gather in some parishes. Rows where `Q_ROW` is .99 or more are 47% of the file, and 90% of them have all three right. Below that it is 75%. `Q_SAFE` adds other checks: it is 1 for 43% of the file, where 91% of the rows are right, against 75% of the others. See if your result holds in the better part.
2. **A wrong birth year is mostly wrong by one digit** (92% of the wrong ones in the sample). It is then off by 1 to 9 years, or by exactly 10, 20 or 30.
3. **The relationship to the head is unknown for 11%** (`RELATE` 9), from 8% to 22%. For 398,886 children it comes from the order of the rows and not from a word. Tried on rows that do have the word, that rule is right in 99.0%.
4. **Linking.** Wrong names lower the match rate and raise the share of false matches. `validation/sample.csv` lets you measure how much for your own rules.

If a variable from this file stands on the right-hand side of a regression, its errors bias the estimate. The validation sample is there so that you can correct for it.

## What it should not be used for

- **Migration between parishes, without a look at `BPLRULE`.** Where the birthplace is filled in by rule, people look as if they never moved. Drop `BPLRULE` 3, or show that your result does not hang on it.
- **Fathers' and sons' occupations within households.** Clergymen seldom wrote what a son at home did: only 4% of the 183,397 sons aged 15 or more have a coded occupation. Link to 1880 instead.
- **Vaccination rates where the column was left empty.** `SMALLPOX` is empty or unreadable for 28% of the persons, most in Göteborgs och Bohus län (54%), Kopparbergs län (48%). An empty cell does not mean that nobody was vaccinated.
- **A single person's record as evidence.** Follow `URL` and read the page.

## What could not be read

### People who are missing

The printed census has 2,570 lines with parishes and parts of parishes, and 2,492 of them have people in this file. We compared every line with the print. Where a parish is 35 people short or more, `validation/coverage.csv` says why:

| Why | Parishes | People short of the print |
|---|---|---|
| The pictures are not online | 60 | 128,280 |
| The lists were gone before the volumes were filmed in 1959 | 1 | 4,539 |
| One or more pages are not on the film | 47 | 4,010 |
| On the pictures, but not read yet | 51 | 4,904 |
| Looked for in the lists and not found | 5 | 1,392 |
| Stands under another parish in this file | 23 | 5,967 |
| The print draws the border between two parishes elsewhere | 3 | 479 |
| The printed number cannot be right | 2 | 266 |

- The volumes without pictures are part of southern Kalmar county with Öland, and the towns of Östergötland.
- In 1861 the statistical office wrote the number of pages on the first page of most lists. That is how we know that a page is not on the film.
- About 750 rows are left out because the year could be read but no letter of the name. The next version will have them.
- A page that was photographed twice is counted once, and so is a person whom the clergyman entered twice on the same list.
- **The city of Stockholm** differs from the counties. The lists follow streets and houses, so `PARISH` is where a person lived, while the print counts people where they were registered. That is why `PERWT` is 1 for the whole city. The file has 112,630 persons in the city. The print has 116,972 who were present and 112,391 who were registered there. The units below are more than a tenth short of the print. The first lists of Katarina were gone before the volumes were filmed in 1959. Most soldiers stand under Hedvig Eleonora, and the prison on Långholmen under Maria Magdalena. The hospital at Danviken, the north prison, the county jail, the poorhouse at Sabbatsberg and the widows' home were not found:

| Unit | Printed | In this file |
|---|---|---|
| Katarina | 17,102 | 12,557 |
| Danviks hospital | 777 | 16 |
| Södra straff- och arbetsfängelset | 722 | 0 |
| Svea livgardes församling | 966 | 465 |
| Livgardets till häst församling | 548 | 66 |
| Andra livgardets församling | 978 | 499 |
| Svea artilleriregementes församling | 1,164 | 778 |
| Norra straff- och arbetsfängelset | 322 | 0 |
| Sabbatsbergs fattighus | 177 | 0 |
| Sappörkårens församling | 134 | 5 |
| Borgerskapets änkehus | 84 | 0 |
| Stockholms läns cellfängelse | 48 | 0 |

- Some parishes have no counterpart in IPUMS' list and lack `PARSE`.

### People who are here, with something unclear

These people are in the file, but a word or a mark in their row could not be read with certainty. The variables below mark them, so that you can leave them out. `validation/unread.csv` has the counts for each county.

| In the row | Variable | People | Share |
|---|---|---|---|
| Name may be misread | `Q_NAME` = 1 | 124,025 | 3.3% |
| Birth year is hard to read | `Q_YEAR` = 1 | 286,439 | 7.7% |
| Birth year cannot be right for a married or working person | `Q_YEAR` = 2 | 9,114 | 0.2% |
| Birth year is missing or unreadable | `BIRTHYR` = 9999 | 10,804 | 0.3% |
| Sex is unclear | `SEX` = 9 | 4,629 | 0.1% |
| Marital status is unclear | `MARST` = 9 | 17,585 | 0.5% |
| Birthplace is not understood | `BPLRULE` = 9 | 2,340 | under 0.1% |
| Smallpox mark is unreadable | `SMALLPOX` = 9 | 383,584 | 10.3% |

An empty value means that nothing is written in the source. It does not mean that something could not be read.

## How it was made

The page pictures come from the National Archives of Sweden. Each page was cut into rows along its printed lines. The rows were read by Swedish Lion, the National Archives' own open model for old Swedish handwriting, which we trained further on this census. Tick marks were measured as ink, without a model. Rules then write out ditto marks and abbreviations, sort the words into names, occupations and remarks, and place the birthplaces. `SRC_ROW`, `SRC_YEAR` and `SRC_BPL` hold the reading as it came from the model. In `SRC_LAST`, `SRC_FIRST` and `SRC_REST` the same words are sorted, and misreadings that come back in the same way every time are fixed. A last name that at most two people in the country bear is mostly a misreading. Where a relative in the same household has nearly the same name, the row gets that name (3,843 rows). `SRC_ROW` keeps the first reading.

**Where the 1880 census comes in.** We took word lists from it: which words are first names, which are last names, which names women have. It also told us what each parish meant by an empty birthplace. And it decided the vowel in last names that were read as Jons-, Jans- or Jöns-: 13,991 names have another vowel in `NAMELAST` than in `SRC_LAST`, and `Q_LAST80` marks them. Some of the rows that the model learned from were picked because the same person stands in the same parish in 1880. No row was filled in with that person's own record of 1880. **If you link to 1880, use `SRC_LAST` where `Q_LAST80` is 1, and leave out `BPLRULE` 3**, or part of the agreement that you find will be our doing.

Occupations are coded with SwedPop's public list for HISCO. Our own translation from HISCO to the codes IPUMS uses is in `OCCHISCO`.

## Other sources

[SwedPop](https://swedpop.se/doi-for-swedpop-4-0/) has the censuses of 1880, 1890, 1900 and 1910 for the whole country, transcribed by people. Its version 4.0 does not list 1860. The [National Archives](https://sok.riksarkivet.se/folkrakningar) have a transcription of 1860 for Jämtland, made by people. Where such a transcription exists, use it. It is not copied here: Jämtland in this file is our own machine reading.

## Found an error?

Open an issue with the `PERSID` of the row. We fix the rule or the reading behind it, so that the same error disappears everywhere.
