#-------------------------------------------------------------------------------
# BAMF Integration Course Finder with Interactive Leaflet Map
#-------------------------------------------------------------------------------

#— 0. Load only the packages we actually need ----------------------------------
library(dplyr)    # data manipulation
library(tidyr)    # unnest_wider()
library(sf)       # spatial operations
library(httr)     # GET(), accept_json()
library(tidyverse)

#— I. Read precomputed grid & build coord list ---------------------------------
# adjust this path to wherever you saved your RDS file 
path <- "C:/Users/khalil/OneDrive - DeZIM-Institut e.V/01_Projekte/12_Scrape_BAMF"

# Enter Search coordinates
coords <- matrix(
  c(
    383871.075066598, 5270420.05625528,
    452871.075066598, 5270420.05625528,
    521871.075066598, 5270420.05625528,
    590871.075066598, 5270420.05625528,
    659871.075066598, 5270420.05625528,
    728871.075066598, 5270420.05625528,
    797871.075066598, 5270420.05625528,
    383871.075066598, 5339420.05625528,
    452871.075066598, 5339420.05625528,
    521871.075066598, 5339420.05625528,
    590871.075066598, 5339420.05625528,
    659871.075066598, 5339420.05625528,
    728871.075066598, 5339420.05625528,
    797871.075066598, 5339420.05625528,
    866871.075066598, 5339420.05625528,
    314871.075066598, 5408420.05625528,
    383871.075066598, 5408420.05625528,
    452871.075066598, 5408420.05625528,
    521871.075066598, 5408420.05625528,
    590871.075066598, 5408420.05625528,
    659871.075066598, 5408420.05625528,
    728871.075066598, 5408420.05625528,
    797871.075066598, 5408420.05625528,
    866871.075066598, 5408420.05625528,
    314871.075066598, 5477420.05625528,
    383871.075066598, 5477420.05625528,
    452871.075066598, 5477420.05625528,
    521871.075066598, 5477420.05625528,
    590871.075066598, 5477420.05625528,
    659871.075066598, 5477420.05625528,
    728871.075066598, 5477420.05625528,
    797871.075066598, 5477420.05625528,
    314871.075066598, 5546420.05625528,
    383871.075066598, 5546420.05625528,
    452871.075066598, 5546420.05625528,
    521871.075066598, 5546420.05625528,
    590871.075066598, 5546420.05625528,
    659871.075066598, 5546420.05625528,
    728871.075066598, 5546420.05625528,
    797871.075066598, 5546420.05625528,
    314871.075066598, 5615420.05625528,
    383871.075066598, 5615420.05625528,
    452871.075066598, 5615420.05625528,
    521871.075066598, 5615420.05625528,
    590871.075066598, 5615420.05625528,
    659871.075066598, 5615420.05625528,
    728871.075066598, 5615420.05625528,
    797871.075066598, 5615420.05625528,
    866871.075066598, 5615420.05625528,
    935871.075066598, 5615420.05625528,
    314871.075066598, 5684420.05625528,
    383871.075066598, 5684420.05625528,
    452871.075066598, 5684420.05625528,
    521871.075066598, 5684420.05625528,
    590871.075066598, 5684420.05625528,
    659871.075066598, 5684420.05625528,
    728871.075066598, 5684420.05625528,
    797871.075066598, 5684420.05625528,
    866871.075066598, 5684420.05625528,
    935871.075066598, 5684420.05625528,
    314871.075066598, 5753420.05625528,
    383871.075066598, 5753420.05625528,
    452871.075066598, 5753420.05625528,
    521871.075066598, 5753420.05625528,
    590871.075066598, 5753420.05625528,
    659871.075066598, 5753420.05625528,
    728871.075066598, 5753420.05625528,
    797871.075066598, 5753420.05625528,
    866871.075066598, 5753420.05625528,
    935871.075066598, 5753420.05625528,
    314871.075066598, 5822420.05625528,
    383871.075066598, 5822420.05625528,
    452871.075066598, 5822420.05625528,
    521871.075066598, 5822420.05625528,
    590871.075066598, 5822420.05625528,
    659871.075066598, 5822420.05625528,
    728871.075066598, 5822420.05625528,
    797871.075066598, 5822420.05625528,
    866871.075066598, 5822420.05625528,
    935871.075066598, 5822420.05625528,
    383871.075066598, 5891420.05625528,
    452871.075066598, 5891420.05625528,
    521871.075066598, 5891420.05625528,
    590871.075066598, 5891420.05625528,
    659871.075066598, 5891420.05625528,
    728871.075066598, 5891420.05625528,
    797871.075066598, 5891420.05625528,
    866871.075066598, 5891420.05625528,
    314871.075066598, 5960420.05625528,
    383871.075066598, 5960420.05625528,
    452871.075066598, 5960420.05625528,
    521871.075066598, 5960420.05625528,
    590871.075066598, 5960420.05625528,
    659871.075066598, 5960420.05625528,
    728871.075066598, 5960420.05625528,
    797871.075066598, 5960420.05625528,
    866871.075066598, 5960420.05625528,
    383871.075066598, 6029420.05625528,
    452871.075066598, 6029420.05625528,
    521871.075066598, 6029420.05625528,
    590871.075066598, 6029420.05625528,
    659871.075066598, 6029420.05625528,
    728871.075066598, 6029420.05625528,
    797871.075066598, 6029420.05625528,
    866871.075066598, 6029420.05625528,
    452871.075066598, 6098420.05625528,
    521871.075066598, 6098420.05625528,
    590871.075066598, 6098420.05625528,
    797871.075066598, 6098420.05625528
  ),
  ncol = 2,
  byrow = TRUE
) %>% as_tibble()

coord_list <- paste0(coords$V1, ",", coords$V2)

#— II. Scrape course listings ---------------------------------------------
endpoint    <- "https://bamf-navi.bamf.de/atlas-backend/kurse"
course_list <- vector("list", length(coord_list))
versuche    <- integer(length(coord_list))  # Anzahl Versuche je Koordinate (1 = ohne Retry)
start_zeit  <- Sys.time()

# Der BAMF-Server sperrt (Stand Nov. 2026) nach ca. 22 schnellen Anfragen für
# ca. 30 s und antwortet dann mit HTTP 406 + HTML-Fehlerseite statt JSON.
# Diese Funktion erkennt das, wartet und versucht es erneut. Klappt es auch
# nach max_versuche nicht, bricht das Skript mit klarer Meldung ab
# (=> GitHub-Workflow schlägt fehl und die Fehler-Mail wird ausgelöst).
get_kurse <- function(coord, max_versuche = 5, wartezeit = 60) {
  for (versuch in seq_len(max_versuche)) {
    res <- tryCatch(
      GET(endpoint, query = list(coord = coord), accept_json(), timeout(60)),
      error = function(e) e
    )
    if (!inherits(res, "error") &&
        status_code(res) == 200 &&
        http_type(res) == "application/json") {
      return(list(daten = content(res, as = "parsed"), versuche = versuch))
    }
    grund <- if (inherits(res, "error")) {
      conditionMessage(res)
    } else {
      sprintf("HTTP %s (%s)", status_code(res), http_type(res))
    }
    message(sprintf("  Problem bei coord=%s: %s (Versuch %d/%d)",
                    coord, grund, versuch, max_versuche))
    if (versuch < max_versuche) {
      message(sprintf("  Warte %d s ...", wartezeit))
      Sys.sleep(wartezeit)
    }
  }
  stop(sprintf("BAMF-Server liefert nach %d Versuchen keine Daten (coord=%s): %s",
               max_versuche, coord, grund))
}

for (i in seq_along(coord_list)) {
  antwort     <- get_kurse(coord_list[i])
  versuche[i] <- antwort$versuche

  course_list[[i]] <- bind_rows(antwort$daten) %>%
    mutate(
      loop  = i,
      coord = coord_list[i])

  message(sprintf("Listing %d/%d (%.1f%%)",
                  i, length(coord_list), i/length(coord_list)*100))

  Sys.sleep(3)  # Pause von 3 Sekunden zwischen den Anfragen (Server-Limit)
}



# bind into one data.frame
df_raw <- bind_rows(course_list)

#— III. Unnest offerings & dedupe -------------------------------------------
df <- df_raw %>%
  unnest_wider(angebot) %>%
  group_by(id) %>%
  mutate(count = n()) %>%
  ungroup() %>%
  distinct(id, .keep_all = TRUE) %>%
  arrange(id)  %>%
  mutate(scraping_time = Sys.time())

#— V. Course statistics ----------------------------------------------------
as_tibble(df)

# define your mapping
levels_kursart <- c(1, 4, 5, 6, 7, 8, 21, 13, 9, 19, 23)
labels_kursart <- c(
  "Allgemeiner Integrationskurs",
  "Integrationskurs mit Alphabetisierung",
  "Gehörlosenkurs",
  "Elternintegrationskurs",
  "Frauenintegrationskurs",
  "Förderkurs",
  "Blindenkurs",
  "Sonstiger spezieller Kurs",
  "Intensivkurs",
  "Zweitschriftlernerkurs",
  "Geringliteralisiertenkurs"
)

levels_zeit <- c(1, 2, 3, 4, 6, 7)
labels_zeit <- c(
  "Vormittags",
  "Nachmittags",
  "Vormittags/nachmittags",
  "Abends",
  "Nachmittags/abends",
  "Wechselnd je nach Wochentag"
)

# recode as factor
df <- df %>%
  mutate(
    kursartId = factor(
      kursartId,
      levels = levels_kursart,
      labels = labels_kursart
    ),
    unterrichtszeitenId = factor(
      unterrichtszeitenId,
      levels = levels_zeit,
      labels = labels_zeit
    )
  )

as_tibble(df[,10:11])

# Base R
df <- df %>%
  mutate(
    beginn = as.Date(beginn, format = "%d.%m.%y"),
    ende   = as.Date(ende,   format = "%d.%m.%y")
  )

# Reduce
df <- df %>% select(-adrZusatz, -count, -zusatzKompas, -zusatzVergabe)

# Save
df %>% write_rds(paste0("bamf_courses_", format(Sys.time(), "%Y-%m-%d_%H-%M-%S"), ".rds"))

#— VI. Lauf protokollieren (Grundlage für den wöchentlichen Mail-Bericht) ---
lauf <- tibble(
  zeitpunkt_utc         = format(Sys.time(), "%Y-%m-%d %H:%M:%S", tz = "UTC"),
  anfragen              = length(coord_list),
  retries               = sum(versuche - 1L),
  koordinaten_mit_retry = sum(versuche > 1L),
  max_versuche          = max(versuche),
  kurse                 = nrow(df),
  dauer_min             = round(as.numeric(difftime(Sys.time(), start_zeit, units = "mins")), 1)
)
log_datei <- "scrape_log.csv"
write_csv(lauf, log_datei, append = file.exists(log_datei), col_names = !file.exists(log_datei))
message(sprintf("Fertig: %d Kurse, %d Retries (%d Koordinaten betroffen), %.1f min",
                lauf$kurse, lauf$retries, lauf$koordinaten_mit_retry, lauf$dauer_min))
