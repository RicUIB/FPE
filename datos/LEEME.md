# Datos

Fuente única de los conjuntos de datos de la asignatura. El libro, los manuales, los problemas y las prácticas leen los datos de aquí; no se copian a otras carpetas.

Formato preferido: CSV en UTF-8, con separador coma y punto decimal.

## Inventario

| Archivo | Origen | Licencia | Se usa en |
|---|---|---|---|
| `primos_hasta_1e6.csv` | Propio: criba de Eratóstenes (`codigo/r/generar_datos.R`). Columnas: `n` (índice), `primo`, `hueco` (distancia al siguiente primo; vacío en el último), `resto6` | Del profesor | Capítulo 1, práctica P2 |
| `pinguinos_palmer.csv` | Paquete `palmerpenguins` de R [Horst, Hill y Gorman, 2020], exportado con `codigo/r/generar_datos.R`. 344 pingüinos de tres especies del archipiélago Palmer (Antártida) | CC0 | Prácticas P1 y P2, manuales |

Cada vez que se añade un archivo, se completa una fila de esta tabla. Aquí no se guardan nunca datos de estudiantes.
