# Instrucciones para los asistentes de FPE 23206

Repositorio de la asignatura **23206 Fundamentos de la Probabilidad y de la Estadística** (UIB, 2.º del Grado en Matemáticas y dobles grados GMI2 y GMT5, 2.º semestre 2026-27). Profesor: Ricardo Alberich.

## Enfoque de la asignatura

Es la primera asignatura del grado dedicada al análisis de datos. El objetivo es que los estudiantes sepan **dirigir y evaluar a la IA** en problemas difíciles. Por eso todo el material sigue cuatro criterios:

1. De lo general a lo particular, y también al revés: se enuncia el resultado general y se aplica a casos de uso concretos, o se parte de un caso para llegar a lo general.
2. Leer y verificar código antes que memorizar sintaxis. Los ejemplos clave se ven en R y en Python.
3. Comprobar siempre la simulación con la teoría, y la teoría con una simulación.
4. Ejercicios de «revisa a la IA», con razonamientos o código con errores que hay que encontrar (competencia RA14).

## Normas de trabajo

- Todo en español, sin anglicismos y a un nivel accesible, con la formalización propia de un grado en Matemáticas.
- Nadie entra en Moodle ni toca datos de estudiantes. El profesor sube los materiales.
- **El repositorio es público.** Nunca se suben soluciones, controles reales, notas ni datos de estudiantes (ver `.gitignore`).
- No se borra ni se sobrescribe nada sin copia de seguridad, y no se crean duplicados: cada cosa se corrige en un solo sitio. Los datos están solo en `datos/`.
- Los cambios se proponen en una rama con una solicitud de cambios (pull request) y el profesor los aprueba. Solo las erratas claras se corrigen directamente.
- No se quita contenido de los originales. Lo que excede el nivel de la guía se marca como «ampliación».
- Python puro, sin pasar variables de R. Semilla fija en toda simulación. «SE» para el error estándar.
- Probabilidades, cuantiles y p-valores se calculan con R (o Python), sin tablas. Regla del p-valor: si p < 0.05 se rechaza; si 0.05 ≤ p < 0,1, zona de penumbra y conviene ampliar el estudio; si p ≥ 0.1 no se rechaza.
- **Citar siempre lo que no es del profesor.** Todo lo que se tome de un libro, apuntes, web o código de otros autores (una idea, un ejemplo, un ejercicio, una figura, un fragmento de código) se cita en el lugar donde se usa, con su entrada en `references.bib`. Los textos con licencia que prohíbe alterarlos (por ejemplo Corberán y Montes) no se copian: se citan y se enlazan.
- Toda práctica, taller y proyecto acaba con el apartado «Declaración de uso de IA» (herramienta y versión, finalidad y parte del trabajo), según la opción 2 de la guía docente.

## Estructura

| Carpeta | Contenido | Responsable |
|---|---|---|
| raíz (`*.qmd`, `_quarto.yml`) | Libro Quarto, publicado en https://ricuib.github.io/FPE/ | FPE Libro (`_quarto.yml`: FPE Coordinación) |
| `datos/` | Fuente única de datos, con inventario en `LEEME.md` | FPE Coordinación |
| `codigo/r/`, `codigo/python/` | Funciones auxiliares | FPE Libro |
| `problemas/` | Enunciados por tema | FPE Problemas |
| `practicas/P1` a `P7` | Prácticas con ordenador | FPE Prácticas y evaluación |
| `talleres/`, `proyecto/` | Talleres, cuestionarios y proyecto guiado | FPE Prácticas y evaluación |
| `manual_r/`, `manual_python/` | Manuales paralelos al libro | FPE Libro |

Cada carpeta tiene un único responsable y nadie edita la de otro. El asistente FPE Revisor solo revisa y propone.

## Fuentes

Fuente principal de los temas: el libro de MAT3 del profesor, https://ricuib.github.io/notas_clase_probabilidad/ (solo lectura; su repositorio es privado y no se toca). Correspondencia: tema 2 de FPE con los temas 0 y 1 de MAT3; tema 3 con el tema 2; tema 4 con el tema 3 (I y II); tema 5 con el tema 4; tema 6 con la introducción a la inferencia y el muestreo; cierre de inferencia con los temas 2, 3, 4.1 y 4.2 de la parte 2.

## Compilar y publicar

Ver `README.md`. El libro solo compila los archivos listados en `project.render` de `_quarto.yml`; las carpetas de material no forman parte del libro.
