#Juliana

if(require(tidyverse) == F) install.packages("tidyverse"); require(tidyverse)
if(require(ggrepel) == F) install.packages("ggrepel"); require(ggrepel)
if(require(readxl) == F) install.packages("readxl"); require(readxl)
if(require(here) == F) install.packages("here"); require(here)


setwd(here("Prova"))


banco_rds <- readRDS("banco 1.RDS")

meu_banco <- read_xlsx("banco 2.xlsx")


banco_rds <- banco_rds |> left_join(meu_banco)


glimpse(banco_rds)

## Rows: 19,205
## Columns: 18
## Entrevista: 19,205
## Variáveis 18


head(banco_rds)
tail(banco_rds)

## Primeiras linhas: Argentina
## Últimas linhas: Venezuela

unique(banco_rds$pais)
## Países: 17

Brasil <- banco_rds |> 
  filter(pais=="Brasil")
head("Brasil")

## Entrevistas no Brail: 1204

Jovens <- banco_rds |> 
  filter(edad < 29)

## Tem 5415 linhas

banco_rds <- banco_rds |> mutate(confianca_media = (trust_congress + trust_jud + trust_elec + trust_pres)
                                 
                                 