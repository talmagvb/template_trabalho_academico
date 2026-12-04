install.packages(c("palmerpenguins", "tidyverse", "here"))
library(palmerpenguins)
library(readr)
library(here)

dir.create(here("dados_brutos"), showWarnings = FALSE)
write_csv(penguins, here("dados_brutos", "penguins.csv"))
