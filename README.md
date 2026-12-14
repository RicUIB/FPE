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

## Cómo actualizar la web

Desde esta carpeta:

```bash
quarto publish gh-pages --no-prompt --no-browser
```

Este comando vuelve a compilar el libro y lo publica en la rama `gh-pages`, que es la que sirve GitHub Pages.
