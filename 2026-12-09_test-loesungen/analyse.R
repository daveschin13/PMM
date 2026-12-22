# Praxistest PMM, Aufgabe 1: Teiglinge in der Bäckerei
library(tidyverse)

# Einlesen: Trennzeichen ";" und Dezimalkomma -> read_csv2()
teiglinge <- read_csv2("daten/teiglinge.csv")

# Kontrolle: erste Gewichte mit der Datei vergleichen (79,3 79,3 79,9 79,8 ...)
print(head(teiglinge))

# Neue Spalte is_ok (ohne Gewicht bleibt NA)
teiglinge <- teiglinge |>
  mutate(is_ok = if_else(gewicht_g >= 78.5 & gewicht_g <= 81.5,
                         "in_Toleranz", "ausserhalb"))

# Kreuztabelle Backlinie x is_ok (table() lässt NA weg)
tab <- table(teiglinge$linie, teiglinge$is_ok)
print(tab)

# Chi-Quadrat-Test
test <- chisq.test(tab)
print(test)
