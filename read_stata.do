* The Swedish census of 1860: puts the counties you name together, with labels on the codes.
* Run it from the folder that holds data/.
*     do read_stata.do                      every county there is
*     do read_stata.do uppsala gotland      these two
* PARSE, BPLSE2, HISCO and OCCHISCO stay text, because zeros at the start belong to the code.
version 14
clear
local want `0'
if `"`want'"' == "" local want : dir "data" files "*.csv.zip"
tempfile all
local first 1
foreach c of local want {
    local c = subinstr("`c'", ".csv.zip", "", .)
    quietly unzipfile "data/`c'.csv.zip", replace
    import delimited using "`c'.csv", varnames(1) case(preserve) encoding("utf-8") stringcols(_all) bindquote(strict) clear
    erase "`c'.csv"
    quietly destring YEAR PERNUM PERSONS COUNTY PERWT SEX AGE BIRTHYR MARST RELATE RELATEH RELSRC SPLOC SPRULEH MOMLOC POPLOC PARRULEH OCRELATE OCSTATUS BPLSE1 BPLRULE SMALLPOX Q_ROW Q_SAFE Q_YEAR Q_SEX Q_HH Q_BPL Q_NAME Q_LAST80 Q_STRUCK IMAGE ROW, replace
    quietly compress
    if !`first' append using "`all'"
    quietly save "`all'", replace
    local first 0
}
label variable YEAR "Census year, 1860"
label variable PERSID "Person, fixed: census, volume, image, page and row in the source"
label variable HHID "Household, fixed: made from its first person's place in the source"
label variable PERNUM "Person's number within the household, in the order of the source"
label variable PERSONS "Number of persons in the household"
label variable COUNTY "County in 1860"
label variable COUNTYNAME "The county's name"
label variable PARISH "Parish in 1860, the name used by the National Archives"
label variable PARSE "Parish code, IPUMS"
label variable RESNAME "Farm, village or address, where the source gives one"
label variable PERWT "Person weight (printed census / this file)"
label variable SEX "Sex"
label variable AGE "Age on 31 December 1860"
label variable BIRTHYR "Year of birth"
label variable MARST "Civil status"
label variable RELATE "Relationship to the head, general"
label variable RELATEH "Relationship to the head, detailed"
label variable RELSRC "Where RELATEH comes from"
label variable SPLOC "PERNUM of the spouse, 0 if none is found"
label variable SPRULEH "How sure the spouse is"
label variable MOMLOC "PERNUM of the mother, 0 if none is found"
label variable POPLOC "PERNUM of the father, 0 if none is found"
label variable PARRULEH "How sure the parents are"
label variable NAMELAST "Last name in full"
label variable NAMEFRST "First name or initials"
label variable OCC "Occupation with abbreviations written out and the common words in modern .."
label variable OCCENG "The same in English, from our own word list (occupation_english.csv)"
label variable HISCO "Occupation, HISCO"
label variable OCCHISCO "Occupation, IPUMS' variant of HISCO"
label variable OCRELATE "Whose occupation it is"
label variable OCSTATUS "Position in the occupation"
label variable BPLCOUNTRY "Country of birth, in English and with the borders of today: Livland is Latvia"
label variable BPLSE1 "County of birth, codes of BPLSE1"
label variable BPLSE2 "Parish of birth, codes as in PARSE"
label variable BPLPARISH "Parish of birth, name"
label variable BPLRULE "Where the birthplace comes from"
label variable SMALLPOX "Smallpox"
label variable REMARK "Remarks in fixed words, Swedish"
label variable REMARKENG "The same in English: Born out of wedlock, Blind, Deaf, Poor, Absent, Finn, Sami"
label variable SRC_ROW "The name cell as the model read it, untouched"
label variable SRC_LAST "Last name as written"
label variable SRC_FIRST "First name as written"
label variable SRC_REST "The rest of the name cell, as written"
label variable SRC_YEAR "Year of birth as written"
label variable SRC_BPL "Birthplace as written"
label variable Q_ROW "The model's own confidence in the row, 0 to 1"
label variable Q_SAFE "1 confident reading and nothing against it"
label variable Q_YEAR "Doubt about the year of birth"
label variable Q_SEX "1 tick marks and first name agree on the sex"
label variable Q_HH "How the household's bounds are known"
label variable Q_BPL "1 birthplace placed without doubt"
label variable Q_NAME "1 name found with nobody in 1880"
label variable Q_LAST80 "1 vowel of Jans-, Jons-, Jöns- taken from 1880"
label variable Q_STRUCK "1 if the person is struck out in the source: dead, moved, not found or .."
label variable VOLUME "Volume at the National Archives"
label variable IMAGE "Image in the volume"
label variable PAGE "Page: W whole image, L left, R right"
label variable ROW "Row on the page"
label variable URL "The page at the National Archives"
label define COUNTY_ 1 "Stockholms stad" 2 "Stockholms län" 3 "Uppsala län" 4 "Södermanlands län" 5 "Östergötlands län" 6 "Jönköpings län" 7 "Kronobergs län" 8 "Kalmar län" 9 "Gotlands län" 10 "Blekinge län" 11 "Kristianstads län" 12 "Malmöhus län" 13 "Hallands län" 14 "Göteborgs och Bohus län" 15 "Älvsborgs län" 16 "Skaraborgs län" 17 "Värmlands län" 18 "Örebro län" 19 "Västmanlands län" 20 "Kopparbergs län" 21 "Gävleborgs län" 22 "Västernorrlands län" 23 "Jämtlands län" 24 "Västerbottens län" 25 "Norrbottens län"
label values COUNTY COUNTY_
label define SEX_ 1 "Male" 2 "Female" 9 "Unknown"
label values SEX SEX_
label define MARST_ 1 "Single/never married" 2 "Married/in union" 3 "Separated/divorced/spouse absent" 4 "Widowed" 9 "Unknown/missing"
label values MARST MARST_
label define RELATE_ 1 "Head" 2 "Spouse/partner" 3 "Child" 4 "Other relative" 5 "Non-relative" 9 "Unknown"
label values RELATE RELATE_
label define RELATEH_ 101 "Head/householder" 201 "Spouse" 301 "Child" 302 "Adopted Child" 303 "Stepchild" 306 "Fostered child" 401 "Child-in-law" 402 "Step child-in-law" 501 "Parent" 502 "Stepparent" 601 "Parent-in-law" 701 "Sibling" 702 "Step/half/adopted sibling" 801 "Sibling-in-Law" 802 "Step/half sibling-in-law" 901 "Grandchild" 904 "Grandchild-in-law" 1001 "Other relatives, n.s." 1011 "Grandparent" 1021 "Aunt or uncle" 1022 "Aunt,uncle-in-law" 1031 "Nephew, niece" 1032 "Nephew/niece-in-law" 1041 "Cousin" 1051 "Great grandchild" 1201 "Roomers/boarders/lodgers" 1208 "Pauper staying with others at expense of municipality" 1211 "Servant" 1212 "Housekeeper" 1214 "Cook" 1215 "Nurse" 1217 "Other employees" 1219 "Relative of employee" 9999 "Unknown"
label values RELATEH RELATEH_
label define RELSRC_ 1 "Words in the row" 2 "First person of the household" 3 "Order of the rows" 4 "The occupation" 5 "Their own spouse or parent in the household" 9 "Nothing says"
label values RELSRC RELSRC_
label define SPRULEH_ 0 "None" 1 "The row next above or below" 2 "Further away in the household"
label values SPRULEH SPRULEH_
label define PARRULEH_ 0 "None" 1 "Directly after the parents or their other children" 3 "Other persons stand between"
label values PARRULEH PARRULEH_
label define OCRELATE_ 0 "The person's own" 10 "Wife" 11 "Widow" 12 "Son" 13 "Daughter" 21 "Former or retired"
label values OCRELATE OCRELATE_
label define OCSTATUS_ 13 "Pauper" 14 "Owner" 15 "Leaseholder" 21 "Master" 22 "Journeyman" 23 "Apprentice, learner" 33 "Labourer or servant" 99 "No occupation, unknown"
label values OCSTATUS OCSTATUS_
label define BPLSE1_ 1 "Stockholm" 3 "Uppsala" 4 "Södermanland" 5 "Östergötland" 6 "Jönköping" 7 "Kronoberg" 8 "Kalmar" 9 "Gotland" 10 "Blekinge" 11 "Kristianstad" 12 "Malmöhus" 13 "Halland" 14 "Göteborg och Bohus" 15 "Älvsborg" 16 "Skaraborg" 17 "Värmland" 18 "Örebro" 19 "Västmanland" 20 "Kopparberg" 21 "Gävleborg" 22 "Västernorrland" 23 "Jämtland" 24 "Västerbotten" 25 "Norrbotten"
label values BPLSE1 BPLSE1_
label define BPLRULE_ 1 "Written in the row" 2 "Ditto" 3 "Empty cell, understood from how the parish filled in the form" 9 "Not understood"
label values BPLRULE BPLRULE_
label define SMALLPOX_ 1 "Vaccinated" 2 "Has had smallpox" 9 "Unreadable"
label values SMALLPOX SMALLPOX_
label define Q_SAFE_ 0 "No" 1 "Yes"
label values Q_SAFE Q_SAFE_
label define Q_YEAR_ 0 "Nothing against it" 1 "Digits hard to read" 2 "Cannot be right" 9 "No year of birth"
label values Q_YEAR Q_YEAR_
label define Q_SEX_ 0 "No" 1 "Yes"
label values Q_SEX Q_SEX_
label define Q_HH_ 0 "Inferred" 1 "Marked by a brace or a line" 2 "Parish listed alphabetically" 3 "Four married women or more"
label values Q_HH Q_HH_
label define Q_BPL_ 0 "No" 1 "Yes"
label values Q_BPL Q_BPL_
label define Q_NAME_ 0 "No" 1 "Yes"
label values Q_NAME Q_NAME_
label define Q_LAST80_ 0 "No" 1 "Yes"
label values Q_LAST80 Q_LAST80_
label define Q_STRUCK_ 0 "No" 1 "Yes"
label values Q_STRUCK Q_STRUCK_
order PERSID HHID PERNUM
sort HHID PERNUM
label data "Swedish census of 1860, machine reading"
describe, short
