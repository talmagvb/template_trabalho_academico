library(tidyverse)
library(here)

source(here("analises", "###funcoes.R"))

# --- Leitura -----------------------------------------------------------
dados <- read_csv(here("dados_brutos", "penguins.csv"), show_col_types = FALSE) |>
  rename(
    especie      = species,
    ilha         = island,
    comp_bico    = bill_length_mm,
    prof_bico    = bill_depth_mm,
    comp_nadad   = flipper_length_mm,
    massa        = body_mass_g,
    sexo         = sex,
    ano          = year
  )

# --- Valores para a METODOLOGIA ---------------------------------------
especies    <- sort(unique(dados$especie))
ilhas       <- sort(unique(dados$ilha))
n_especies  <- length(especies)
n_ilhas     <- length(ilhas)

variaveis <- c("comprimento do bico", "profundidade do bico",
               "comprimento da nadadeira", "massa corporal")
n_variaveis <- length(variaveis)

# --- Valores para os RESULTADOS ---------------------------------------
n_total <- nrow(dados)

tab_especie <- dados |>
  group_by(especie) |>
  summarise(
    n           = n(),
    massa_media = mean(massa, na.rm = TRUE),
    massa_dp    = sd(massa, na.rm = TRUE),
    .groups = "drop"
  ) |>
  arrange(desc(massa_media))

# Espécie com maior massa média (primeira linha, pois ordenamos)
especie_maior       <- tab_especie$especie[1]
massa_media_maior   <- tab_especie$massa_media[1]
massa_dp_maior      <- tab_especie$massa_dp[1]
especie_menor       <- tab_especie$especie[nrow(tab_especie)]
massa_media_menor   <- tab_especie$massa_media[nrow(tab_especie)]

# --- Teste estatístico: ANOVA de massa por espécie ---------------------
modelo  <- aov(massa ~ especie, data = dados)
resumo  <- summary(modelo)[[1]]

f_valor   <- resumo[["F value"]][1]
gl_entre  <- resumo[["Df"]][1]
gl_dentro <- resumo[["Df"]][2]
p_anova   <- resumo[["Pr(>F)"]][1]
