# Codebook

One row is one person. 3,724,141 persons in 25 counties, 59 columns. Codes are text, so that the zeros at the start stay.

Columns with an IPUMS name follow the codes of IPUMS' Swedish censuses of 1880 to 1910. Where our meaning differs, the text below says so. The tables of codes show only the codes that occur. Columns that begin with `SRC_` hold the words of the source. Columns that begin with `Q_` say how sure we are.

## Identifiers and place

| Column | Type | What it is | Empty |
|---|---|---|---|
| `YEAR` | integer | Census year, 1860. The census describes the population on 31 December 1860 | |
| `PERSID` | text | Person, fixed: census, volume, image, page and row in the source. SE1860-A0056034-00007-W-01. It stays the same between versions unless the row itself moves | |
| `HHID` | text | Household, fixed: made from its first person's place in the source. Empty for persons on an alphabetical list (Q_HH 2), where nobody can say who lived together | 0.3% |
| `PERNUM` | integer | Person's number within the household, in the order of the source. Empty without HHID | 0.3% |
| `PERSONS` | integer | Number of persons in the household. Empty without HHID | 0.3% |
| `COUNTY` | code (text) | County in 1860, numbered as SE1880A_CNTYHXSE: 01 is the city of Stockholm, 02 the county around it, 03 Uppsala and so on | |
| `COUNTYNAME` | text | The county's name | |
| `PARISH` | text | Parish in 1860, the name used by the National Archives | |
| `PARSE` | code (text) | Parish code of IPUMS' Swedish censuses. The first two digits are a county that stays the same over time and can differ from COUNTY. Empty: the parish has no counterpart in 1880. Two parishes of 1860 can share a code where IPUMS counts them as one | 0.5% |
| `RESNAME` | text | Farm, village or address, where the source gives one | 96.4% |
| `PERWT` | number | Person weight: persons in the parish according to the printed census, divided by persons in this file who are not struck out. 1 for the whole city of Stockholm and wherever the print divides the parishes in another way than the source or differs by more than a quarter, 0 for persons with Q_STRUCK 1 | |

**COUNTY**

| Code | Meaning | Persons |
|---|---|---|
| 01 | Stockholms stad | 112,630 |
| 02 | Stockholms län | 121,655 |
| 03 | Uppsala län | 92,449 |
| 04 | Södermanlands län | 126,758 |
| 05 | Östergötlands län | 205,212 |
| 06 | Jönköpings län | 170,628 |
| 07 | Kronobergs län | 151,953 |
| 08 | Kalmar län | 125,541 |
| 09 | Gotlands län | 50,232 |
| 10 | Blekinge län | 117,836 |
| 11 | Kristianstads län | 209,171 |
| 12 | Malmöhus län | 284,029 |
| 13 | Hallands län | 119,539 |
| 14 | Göteborgs och Bohus län | 215,218 |
| 15 | Älvsborgs län | 269,343 |
| 16 | Skaraborgs län | 222,386 |
| 17 | Värmlands län | 246,979 |
| 18 | Örebro län | 151,336 |
| 19 | Västmanlands län | 103,339 |
| 20 | Kopparbergs län | 166,515 |
| 21 | Gävleborgs län | 135,703 |
| 22 | Västernorrlands län | 115,236 |
| 23 | Jämtlands län | 60,308 |
| 24 | Västerbottens län | 81,263 |
| 25 | Norrbottens län | 68,882 |

## Demography

| Column | Type | What it is | Empty |
|---|---|---|---|
| `SEX` | code (text) | 1 man, 2 woman, 9 unknown | |
| `AGE` | integer | Age on 31 December 1860: 1860 minus BIRTHYR. 999 unknown | |
| `BIRTHYR` | integer | Year of birth. 9999 unknown: nothing written, not readable, or a year that would make the person older than 100, or a son or daughter older than 90. SRC_YEAR then has what was read | |
| `MARST` | code (text) | 1 never married, 2 married, 3 divorced, 4 widowed, 9 unknown | |

**SEX**

| Code | Meaning | Persons |
|---|---|---|
| 1 | Male | 1,805,288 |
| 2 | Female | 1,914,224 |
| 9 | Unknown | 4,629 |

**MARST**

| Code | Meaning | Persons |
|---|---|---|
| 1 | Single/never married | 2,245,866 |
| 2 | Married/in union | 1,238,132 |
| 3 | Separated/divorced/spouse absent | 1,462 |
| 4 | Widowed | 221,096 |
| 9 | Unknown/missing | 17,585 |

## Family

| Column | Type | What it is | Empty |
|---|---|---|---|
| `RELATE` | code (text) | Relationship to the head, general: 1 head, 2 spouse, 3 child, 4 other relative, 5 non-relative, 9 unknown | |
| `RELATEH` | code (text) | Relationship to the head, detailed (codes of RELATEH). The census has no column for this. It comes from words in the row, such as hustru, son, piga, and from the order of the rows | |
| `RELSRC` | code (text) | Where RELATEH comes from: 1 words in the row, 2 first person of the household, 3 the order of the rows: an unmarried person of the right age directly after the couple or their other children, with no other last name and no occupation, taken to be their child, 4 the occupation: a maid or a journeyman in somebody else's household, 5 the person's own spouse or parent in the household: the wife of the head's son is a child-in-law, a maid's child a relative of an employee, 9 nothing says | |
| `SPLOC` | integer | PERNUM of the spouse, 0 if none is found | |
| `SPRULEH` | code (text) | How sure the spouse is: 1 the row next above or below, 2 further away in the household, 0 none | |
| `MOMLOC` | integer | PERNUM of the mother, 0 if none is found. Step-mothers are included when nothing tells them apart | |
| `POPLOC` | integer | PERNUM of the father, 0 if none is found. Step-fathers are included when nothing tells them apart | |
| `PARRULEH` | code (text) | How sure the parents are: 1 the child follows directly after them or their other children, 3 other persons stand between, 0 none | |

**RELATE**

| Code | Meaning | Persons |
|---|---|---|
| 1 | Head | 846,067 |
| 2 | Spouse/partner | 558,340 |
| 3 | Child | 1,463,960 |
| 4 | Other relative | 53,473 |
| 5 | Non-relative | 399,436 |
| 9 | Unknown | 402,865 |

**RELATEH**

| Code | Meaning | Persons |
|---|---|---|
| 0101 | Head/householder | 846,067 |
| 0201 | Spouse | 558,340 |
| 0301 | Child | 1,443,685 |
| 0302 | Adopted Child | 1 |
| 0303 | Stepchild | 7,525 |
| 0306 | Fostered child | 12,749 |
| 0401 | Child-in-law | 6,967 |
| 0402 | Step child-in-law | 60 |
| 0501 | Parent | 19,192 |
| 0502 | Stepparent | 232 |
| 0601 | Parent-in-law | 6,372 |
| 0701 | Sibling | 12,869 |
| 0702 | Step/half/adopted sibling | 80 |
| 0801 | Sibling-in-Law | 2,997 |
| 0802 | Step/half sibling-in-law | 1 |
| 0901 | Grandchild | 2,978 |
| 0904 | Grandchild-in-law | 6 |
| 1001 | Other relatives, n.s. | 249 |
| 1011 | Grandparent | 106 |
| 1021 | Aunt or uncle | 666 |
| 1022 | Aunt,uncle-in-law | 17 |
| 1031 | Nephew, niece | 671 |
| 1032 | Nephew/niece-in-law | 4 |
| 1041 | Cousin | 2 |
| 1051 | Great grandchild | 4 |
| 1201 | Roomers/boarders/lodgers | 19,846 |
| 1208 | Pauper staying with others at expense of municipality | 8,174 |
| 1211 | Servant | 348,430 |
| 1212 | Housekeeper | 2,145 |
| 1214 | Cook | 430 |
| 1215 | Nurse | 140 |
| 1217 | Other employees | 15,957 |
| 1219 | Relative of employee | 4,314 |
| 9999 | Unknown | 402,865 |

**RELSRC**

| Code | Meaning | Persons |
|---|---|---|
| 1 | Words in the row | 1,996,962 |
| 2 | First person of the household | 846,067 |
| 3 | Order of the rows | 398,886 |
| 4 | The occupation | 62,873 |
| 5 | Their own spouse or parent in the household | 16,488 |
| 9 | Nothing says | 402,865 |

**SPRULEH**

| Code | Meaning | Persons |
|---|---|---|
| 0 | None | 2,551,103 |
| 1 | The row next above or below | 1,172,258 |
| 2 | Further away in the household | 780 |

**PARRULEH**

| Code | Meaning | Persons |
|---|---|---|
| 0 | None | 2,294,404 |
| 1 | Directly after the parents or their other children | 1,383,311 |
| 3 | Other persons stand between | 46,426 |

## Names

| Column | Type | What it is | Empty |
|---|---|---|---|
| `NAMELAST` | text | Last name in full: Andersdr is written out as Andersdotter. Empty where the row has none | 32.5% |
| `NAMEFRST` | text | First name or initials. The form asks for initials only, and most clergymen kept to that | 1.0% |

## Occupation

| Column | Type | What it is | Empty |
|---|---|---|---|
| `OCC` | text | Occupation with abbreviations written out and the common words in modern Swedish spelling. A word that our lists lack mostly stays as it was read; what could not be taken for an occupation is only in SRC_REST or SRC_ROW. For persons under ten a grown person's occupation is left out when they are somebody's child. Several are kept apart by commas. In a country parish the word Egare (owner) alone is given as hemmansägare, owner of a farm; SRC_REST has the word as written | 66.7% |
| `OCCENG` | text | The same in English, from our own word list (occupation_english.csv). A word that the list lacks stays in Swedish next to one that it has; empty if it knows none of them. For reading, not for coding: use HISCO for that | 67.1% |
| `HISCO` | code (text) | Occupation, HISCO, by SwedPop's public word list and our additions to it. -1: a word that is not an occupation, such as inhyseshjon. Empty: nothing written, a word that the lists lack, or a child under ten, where the word most often belongs to somebody else. The first occupation counts | 67.3% |
| `OCCHISCO` | code (text) | The same in IPUMS' variant of HISCO, translated from HISCO by our own table (hisco_to_ipums.csv). 99999: no occupation or none that can be coded. Empty for children under ten, as HISCO | 67.0% |
| `OCRELATE` | code (text) | Whose occupation it is, codes of OCRELATE: 00 the person's own, 10 wife of, 11 widow of, 13 daughter of, 21 former. Bondeänka is 11 with the code for a farmer | 67.0% |
| `OCSTATUS` | code (text) | Position in the occupation, codes of OCSTATUS: 13 pauper, 14 owner, 15 leaseholder, 21 master, 22 journeyman, 23 apprentice, 33 labourer or servant, 99 not said | 67.0% |

**OCRELATE**

| Code | Meaning | Persons |
|---|---|---|
| 00 | The person's own | 1,163,842 |
| 10 | Wife | 1,245 |
| 11 | Widow | 23,371 |
| 12 | Son | 1,081 |
| 13 | Daughter | 1,949 |
| 21 | Former or retired | 37,807 |

**OCSTATUS**

| Code | Meaning | Persons |
|---|---|---|
| 13 | Pauper | 26,344 |
| 14 | Owner | 129,340 |
| 15 | Leaseholder | 22,323 |
| 21 | Master | 4,876 |
| 22 | Journeyman | 12,411 |
| 23 | Apprentice, learner | 10,458 |
| 33 | Labourer or servant | 425,348 |
| 99 | No occupation, unknown | 598,195 |

## Birthplace

| Column | Type | What it is | Empty |
|---|---|---|---|
| `BPLCOUNTRY` | text | Country of birth, in English and with the borders of today: Livland is Latvia | 0.8% |
| `BPLSE1` | code (text) | County of birth, codes of BPLSE1. The county that the source names, not today's. 01 is both the city of Stockholm and the county around it, as with IPUMS; in COUNTY they are two | 1.0% |
| `BPLSE2` | code (text) | Parish of birth, codes as in PARSE. Ends in 9999999 where only the county is known, or where IPUMS has no code for the parish in BPLPARISH | 1.0% |
| `BPLPARISH` | text | Parish of birth, name. In brackets, (Uppland): the source names a province and nothing more | 38.5% |
| `BPLRULE` | code (text) | Where the birthplace comes from: 1 written in the row, 2 ditto from the row above, 3 the cell is empty, which stands for the parish or the county according to how the clergyman filled in the form, 9 not understood | |

**BPLSE1**

| Code | Meaning | Persons |
|---|---|---|
| 01 | Stockholm | 172,225 |
| 03 | Uppsala | 96,664 |
| 04 | Södermanland | 133,480 |
| 05 | Östergötland | 208,764 |
| 06 | Jönköping | 178,640 |
| 07 | Kronoberg | 155,898 |
| 08 | Kalmar | 134,937 |
| 09 | Gotland | 48,541 |
| 10 | Blekinge | 113,529 |
| 11 | Kristianstad | 200,130 |
| 12 | Malmöhus | 282,870 |
| 13 | Halland | 118,292 |
| 14 | Göteborg och Bohus | 212,559 |
| 15 | Älvsborg | 271,554 |
| 16 | Skaraborg | 221,750 |
| 17 | Värmland | 251,646 |
| 18 | Örebro | 158,200 |
| 19 | Västmanland | 103,211 |
| 20 | Kopparberg | 170,488 |
| 21 | Gävleborg | 130,733 |
| 22 | Västernorrland | 112,168 |
| 23 | Jämtland | 58,185 |
| 24 | Västerbotten | 82,312 |
| 25 | Norrbotten | 68,573 |

**BPLRULE**

| Code | Meaning | Persons |
|---|---|---|
| 1 | Written in the row | 1,262,117 |
| 2 | Ditto | 1,173,961 |
| 3 | Empty cell, understood from how the parish filled in the form | 1,285,723 |
| 9 | Not understood | 2,340 |

## Health and remarks

| Column | Type | What it is | Empty |
|---|---|---|---|
| `SMALLPOX` | code (text) | 1 vaccinated, 2 has had smallpox, 9 unreadable, empty: nothing written | 17.6% |
| `REMARK` | text | Remarks, in Swedish. The common ones have one fixed form: Oäkta, Blind, Döv, Fattig, Frånvarande, and nationality where the clergyman wrote it: Finne, Lapp, Svensk. Rare remarks stay in their own words. Nothing here is a remark of ours. Several are kept apart by commas | 97.6% |
| `REMARKENG` | text | The same in English: Born out of wedlock, Blind, Deaf, Poor, Absent, Finn, Sami. What the list lacks stays in Swedish | 97.6% |

**SMALLPOX**

| Code | Meaning | Persons |
|---|---|---|
| 1 | Vaccinated | 2,453,169 |
| 2 | Has had smallpox | 233,725 |
| 9 | Unreadable | 383,584 |

## What the source says

| Column | Type | What it is | Empty |
|---|---|---|---|
| `SRC_ROW` | text | The name cell as the model read it, untouched. In the city of Stockholm the words before the name can include the ditto marks of the list | |
| `SRC_LAST` | text | Last name as written. SRC_LAST, SRC_FIRST and SRC_REST are the words of SRC_ROW sorted into three columns, with spelling and abbreviations kept. Where the model makes the same mistake every time (Enla for Enka, söder for söner) the letters are mended here, not in SRC_ROW | 32.6% |
| `SRC_FIRST` | text | First name as written | 1.0% |
| `SRC_REST` | text | What else the name cell says, as written: occupation, relationship, title | 20.1% |
| `SRC_YEAR` | text | Year of birth as written. Some wrote two digits | 0.1% |
| `SRC_BPL` | text | Birthplace as written | 34.5% |

## Quality marks

| Column | Type | What it is | Empty |
|---|---|---|---|
| `Q_ROW` | number | The model's own confidence in the row, 0 to 1. The scale is not the same in all counties. The limit that we have tried in every county is .99 | |
| `Q_SAFE` | integer | 1 if all of this holds: Q_ROW is .99 or more, the year of birth is known and Q_YEAR is 0, Q_SEX is 1, Q_NAME is 0 and Q_STRUCK is 0. See the README for how often such rows are right | |
| `Q_YEAR` | code (text) | 0 nothing against it, 1 digits hard to read, 2 cannot be right: married or widowed under 15, or under 13 with the occupation of a grown person, 9 no year of birth | |
| `Q_SEX` | integer | 1 if everything that tells the sex says the same: the tick for sex, the tick for civil status, which has one column for men and one for women, and the first name. 0 if they differ or one of the ticks could not be read. The form of the city of Stockholm has only the first tick | |
| `Q_HH` | code (text) | One value for the whole household. 1 its bounds are marked by a brace or a line, 0 they are inferred at one row or more, 2 the parish is listed alphabetically and households cannot be told, 3 four married women or more, so probably several households run together, empty: not judged | 0.0% |
| `Q_BPL` | integer | 1 if the birthplace could be placed without doubt, 0 if the word was read or placed with some doubt, if a ditto mark stands in a parish where such marks are often misread, or if an empty cell stands in a parish without a clear custom. With BPLRULE 3 a 1 means that the cell is surely empty and that the parish has a clear custom, not that anybody wrote the birthplace | |
| `Q_NAME` | integer | 1 if the name is not found with anyone in the census of 1880 and may be misread | |
| `Q_LAST80` | integer | 1 if the vowel of a last name in Jans-, Jons- or Jöns- was changed to the one that is common in the parish in the census of 1880. SRC_LAST has the name as it was read. Use SRC_LAST for these if you link to 1880 | |
| `Q_STRUCK` | integer | 1 if the person is struck out in the source: dead, moved, not found or entered twice. The printed census does not count them. Found by the ink over the tick marks and the year. In the city of Stockholm we looked at every sheet with long strokes, and the rows under the strokes are marked. A single person crossed out there is not | |

**Q_SAFE**

| Code | Meaning | Persons |
|---|---|---|
| 0 | No | 2,107,493 |
| 1 | Yes | 1,616,648 |

**Q_YEAR**

| Code | Meaning | Persons |
|---|---|---|
| 0 | Nothing against it | 3,417,784 |
| 1 | Digits hard to read | 286,439 |
| 2 | Cannot be right | 9,114 |
| 9 | No year of birth | 10,804 |

**Q_SEX**

| Code | Meaning | Persons |
|---|---|---|
| 0 | No | 116,180 |
| 1 | Yes | 3,607,961 |

**Q_HH**

| Code | Meaning | Persons |
|---|---|---|
| 0 | Inferred | 1,374,561 |
| 1 | Marked by a brace or a line | 2,326,604 |
| 2 | Parish listed alphabetically | 12,122 |
| 3 | Four married women or more | 9,157 |

**Q_BPL**

| Code | Meaning | Persons |
|---|---|---|
| 0 | No | 1,018,549 |
| 1 | Yes | 2,705,592 |

**Q_NAME**

| Code | Meaning | Persons |
|---|---|---|
| 0 | No | 3,600,116 |
| 1 | Yes | 124,025 |

**Q_LAST80**

| Code | Meaning | Persons |
|---|---|---|
| 0 | No | 3,710,150 |
| 1 | Yes | 13,991 |

**Q_STRUCK**

| Code | Meaning | Persons |
|---|---|---|
| 0 | No | 3,722,739 |
| 1 | Yes | 1,402 |

## The way back to the image

| Column | Type | What it is | Empty |
|---|---|---|---|
| `VOLUME` | text | Volume at the National Archives | |
| `IMAGE` | integer | Image in the volume | |
| `PAGE` | text | W whole image, L left page, R right page | |
| `ROW` | integer | Row on the page, counted from the top, the last part of PERSID. A form has 50 rows, and a number over 50 is a person written between two of them | |
| `URL` | text | The page at the National Archives | |

**PAGE**

| Code | Meaning | Persons |
|---|---|---|
| L | Left page | 1,063,538 |
| R | Right page | 1,102,128 |
| W | Whole image | 1,558,475 |
