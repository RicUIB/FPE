#!/usr/bin/env bash
# Compila el material del curso (planificación, prácticas, talleres, problemas y
# proyecto) en HTML y en PDF, dentro de _book/material/.
# Ejecutar desde la raíz del repositorio DESPUÉS de `quarto render` del libro
# (que vacía _book/) y antes de `quarto publish gh-pages --no-render`.
set -euo pipefail
dest=_book/material
mkdir -p "$dest"/{practicas,talleres,problemas,proyecto}

compila () {  # compila $1 y deja los resultados en $2
  local f=$1 d=$2 dir base
  dir=$(dirname "$f"); base=$(basename "$f" .qmd)
  quarto render "$f" --to html   # MathJax se carga desde su CDN al abrir la página
  quarto render "$f" --to pdf
  rm -rf "$d/${base}_files"
  mv "$dir/$base.html" "$dir/$base.pdf" "$d/"
  if [ -d "$dir/${base}_files" ]; then mv "$dir/${base}_files" "$d/"; fi
}

for f in practicas/P*/*.qmd;          do compila "$f" "$dest/practicas"; done
for f in talleres/taller*.qmd;        do compila "$f" "$dest/talleres";  done
for f in problemas/tema*/*.qmd;       do compila "$f" "$dest/problemas"; done
compila proyecto/proyecto_guiado.qmd "$dest/proyecto"

# La planificación es un .md en la raíz (dentro del proyecto del libro).
quarto pandoc PLANIFICACION.md -s -M lang=es -M title="Planificación de FPE 23206" -o "$dest/PLANIFICACION.html"
quarto pandoc PLANIFICACION.md -s -M lang=es -V geometry:margin=2cm --pdf-engine=xelatex -H _unicode_latex.tex -o "$dest/PLANIFICACION.pdf"
