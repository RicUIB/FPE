# Genera los archivos de datos/ que no vienen de una fuente externa
# o que se exportan desde un paquete de R. Ejecutar desde la raíz del repositorio.

# Primos hasta 10^6 con la criba de Eratóstenes (datos propios)
N <- 1e6
es <- rep(TRUE, N); es[1] <- FALSE
for (k in 2:floor(sqrt(N))) if (es[k]) es[seq(k * k, N, by = k)] <- FALSE
p <- which(es)
d <- data.frame(n = seq_along(p), primo = p, hueco = c(diff(p), NA), resto6 = p %% 6)
write.csv(d, "datos/primos_hasta_1e6.csv", row.names = FALSE, na = "")

# Pingüinos de Palmer (Horst, Hill y Gorman, 2020; licencia CC0)
library(palmerpenguins)
write.csv(penguins, "datos/pinguinos_palmer.csv", row.names = FALSE, na = "")
