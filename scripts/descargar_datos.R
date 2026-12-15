
# Descarga de fuentes crudas: API Banco Mundial + scraping Wikipedia
library(jsonlite)
library(rvest)
library(readr)

dir.create("data/raw", recursive = TRUE, showWarnings = FALSE)

# 1. API Banco Mundial: tasa de finalizacion primaria femenina (2022-2023)
url_bm <- "https://api.worldbank.org/v2/country/all/indicator/SE.PRM.CMPT.FE.ZS?format=json&date=2022:2023&per_page=10000"
raw_bm <- fromJSON(url_bm, flatten = TRUE)
write_json(raw_bm, "data/raw/banco_mundial_api.json", pretty = TRUE)

# 2. Scraping Wikipedia: poblacion por pais (ONU)
url_wiki <- "https://en.wikipedia.org/wiki/List_of_countries_and_dependencies_by_population_(United_Nations)"
pagina <- read_html(url_wiki)
tablas <- html_nodes(pagina, "table") %>% html_table(fill = TRUE)
write_csv(tablas[[1]], "data/raw/wikipedia_poblacion.csv")

cat("Descarga completa. Archivos guardados en data/raw/\n")
