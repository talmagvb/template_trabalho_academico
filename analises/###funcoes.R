# Formata número com vírgula decimal
fmt <- function(x, digitos = 2) {
  format(round(x, digitos), nsmall = digitos, decimal.mark = ",", big.mark = ".")
}

# Transforma c("a","b","c") em "a, b e c"
lista_pt <- function(x) {
  x <- as.character(x)
  n <- length(x)
  if (n == 1) return(x)
  paste(paste(x[-n], collapse = ", "), "e", x[n])
}

# Formata p-valor
fmt_p <- function(p) {
  if (p < 0.001) "< 0,001" else paste("=", fmt(p, 3))
}
