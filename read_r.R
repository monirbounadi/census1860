# The Swedish census of 1860: puts the counties you name together.
#   source("read_r.R")
#   d <- folk1860(c("uppsala", "gotland"))      folk1860() reads every county there is
#   table(coded(d, "RELATE"))                   the codes with their meaning
library(arrow)
folk1860 <- function(counties = NULL, columns = NULL, dir = "data") {
  if (is.null(counties)) counties <- sub("\\.parquet$", "", list.files(dir, "\\.parquet$"))
  one <- function(s) {
    f <- file.path(dir, paste0(s, ".parquet"))
    as.data.frame(if (is.null(columns)) read_parquet(f) else read_parquet(f, col_select = tidyselect::all_of(columns)))
  }
  do.call(rbind, lapply(counties, one))
}
coded <- function(d, column) factor(d[[column]], levels = names(meaning[[column]]), labels = make.unique(unname(meaning[[column]])))
meaning <- list(
  COUNTY = c("01" = "Stockholms stad", "02" = "Stockholms län", "03" = "Uppsala län", "04" = "Södermanlands län", "05" = "Östergötlands län", "06" = "Jönköpings län", "07" = "Kronobergs län", "08" = "Kalmar län", "09" = "Gotlands län", "10" = "Blekinge län", "11" = "Kristianstads län", "12" = "Malmöhus län", "13" = "Hallands län", "14" = "Göteborgs och Bohus län", "15" = "Älvsborgs län", "16" = "Skaraborgs län", "17" = "Värmlands län", "18" = "Örebro län", "19" = "Västmanlands län", "20" = "Kopparbergs län", "21" = "Gävleborgs län", "22" = "Västernorrlands län", "23" = "Jämtlands län", "24" = "Västerbottens län", "25" = "Norrbottens län"),
  SEX = c("1" = "Male", "2" = "Female", "9" = "Unknown"),
  MARST = c("1" = "Single/never married", "2" = "Married/in union", "3" = "Separated/divorced/spouse absent", "4" = "Widowed", "9" = "Unknown/missing"),
  RELATE = c("1" = "Head", "2" = "Spouse/partner", "3" = "Child", "4" = "Other relative", "5" = "Non-relative", "9" = "Unknown"),
  RELATEH = c("0101" = "Head/householder", "0201" = "Spouse", "0301" = "Child", "0302" = "Adopted Child", "0303" = "Stepchild", "0306" = "Fostered child", "0401" = "Child-in-law", "0402" = "Step child-in-law", "0501" = "Parent", "0502" = "Stepparent", "0601" = "Parent-in-law", "0701" = "Sibling", "0702" = "Step/half/adopted sibling", "0801" = "Sibling-in-Law", "0802" = "Step/half sibling-in-law", "0901" = "Grandchild", "0904" = "Grandchild-in-law", "1001" = "Other relatives, n.s.", "1011" = "Grandparent", "1021" = "Aunt or uncle", "1022" = "Aunt,uncle-in-law", "1031" = "Nephew, niece", "1032" = "Nephew/niece-in-law", "1041" = "Cousin", "1051" = "Great grandchild", "1201" = "Roomers/boarders/lodgers", "1208" = "Pauper staying with others at expense of municipality", "1211" = "Servant", "1212" = "Housekeeper", "1214" = "Cook", "1215" = "Nurse", "1217" = "Other employees", "1219" = "Relative of employee", "9999" = "Unknown"),
  RELSRC = c("1" = "Words in the row", "2" = "First person of the household", "3" = "Order of the rows", "4" = "The occupation", "5" = "Their own spouse or parent in the household", "9" = "Nothing says"),
  SPRULEH = c("0" = "None", "1" = "The row next above or below", "2" = "Further away in the household"),
  PARRULEH = c("0" = "None", "1" = "Directly after the parents or their other children", "3" = "Other persons stand between"),
  OCRELATE = c("00" = "The person's own", "10" = "Wife", "11" = "Widow", "12" = "Son", "13" = "Daughter", "21" = "Former or retired"),
  OCSTATUS = c("13" = "Pauper", "14" = "Owner", "15" = "Leaseholder", "21" = "Master", "22" = "Journeyman", "23" = "Apprentice, learner", "33" = "Labourer or servant", "99" = "No occupation, unknown"),
  BPLSE1 = c("01" = "Stockholm", "03" = "Uppsala", "04" = "Södermanland", "05" = "Östergötland", "06" = "Jönköping", "07" = "Kronoberg", "08" = "Kalmar", "09" = "Gotland", "10" = "Blekinge", "11" = "Kristianstad", "12" = "Malmöhus", "13" = "Halland", "14" = "Göteborg och Bohus", "15" = "Älvsborg", "16" = "Skaraborg", "17" = "Värmland", "18" = "Örebro", "19" = "Västmanland", "20" = "Kopparberg", "21" = "Gävleborg", "22" = "Västernorrland", "23" = "Jämtland", "24" = "Västerbotten", "25" = "Norrbotten"),
  BPLRULE = c("1" = "Written in the row", "2" = "Ditto", "3" = "Empty cell, understood from how the parish filled in the form", "9" = "Not understood"),
  SMALLPOX = c("1" = "Vaccinated", "2" = "Has had smallpox", "9" = "Unreadable"),
  Q_SAFE = c("0" = "No", "1" = "Yes"),
  Q_YEAR = c("0" = "Nothing against it", "1" = "Digits hard to read", "2" = "Cannot be right", "9" = "No year of birth"),
  Q_SEX = c("0" = "No", "1" = "Yes"),
  Q_HH = c("0" = "Inferred", "1" = "Marked by a brace or a line", "2" = "Parish listed alphabetically", "3" = "Four married women or more"),
  Q_BPL = c("0" = "No", "1" = "Yes"),
  Q_NAME = c("0" = "No", "1" = "Yes"),
  Q_LAST80 = c("0" = "No", "1" = "Yes"),
  Q_STRUCK = c("0" = "No", "1" = "Yes"),
  PAGE = c("L" = "Left page", "R" = "Right page", "W" = "Whole image")
)
