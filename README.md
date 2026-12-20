# Fundamentos de la Probabilidad y de la Estadística (23206, UIB)

Apuntes de la asignatura **23206 Fundamentos de la Probabilidad y de la Estadística**
(Grado en Matemáticas y dobles grados GMI2/GMT5, Universitat de les Illes Balears, curso 2026-27).
Autor: Ricardo Alberich.

> 🚧 **Libro en construcción.** El contenido cambia cada semana y puede contener errores.

📖 **Versión web:** <https://ricuib.github.io/FPE/>

## Cómo compilar

Necesitas [Quarto](https://quarto.org), R (con knitr) y, para el PDF, una distribución de LaTeX (por ejemplo TinyTeX).

```bash
quarto render            # HTML y PDF
quarto render --to html  # solo HTML
quarto render --to pdf   # solo PDF
```

La salida se genera en la carpeta `_book/`.

## Manuales de R y de Python

Las carpetas `manual_r/` y `manual_python/` son dos libros Quarto independientes, con el mismo índice que el libro. Se compilan dentro de `_book/`, para publicarse en la misma web:

```bash
quarto render manual_r        # -> _book/manual-r/   (necesita tidyverse y palmerpenguins)
quarto render manual_python   # -> _book/manual-python/ (necesita numpy, pandas, matplotlib, scipy y jupyter)
```

## Cómo actualizar la web

Desde esta carpeta, y **en este orden** (al compilar el libro entero se vacía `_book/`, así que los manuales se compilan después):

```bash
quarto render                 # libro, HTML y PDF
quarto render manual_r
quarto render manual_python
bash codigo/publicar_material.sh   # prácticas, talleres, problemas, proyecto y planificación
quarto publish gh-pages --no-render --no-prompt --no-browser
```

El último comando publica el contenido de `_book/` en la rama `gh-pages`, que es la que sirve GitHub Pages. El libro queda en https://ricuib.github.io/FPE/, los manuales en `/manual-r/` y `/manual-python/`, y el material del curso en `/material/` (enlazado desde la página «Material del curso» del libro).
