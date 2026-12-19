# Código auxiliar

Funciones reutilizables que usan el libro, los manuales y las prácticas.

- `r/`: funciones en R. Cada archivo se carga con `source()` desde la raíz del proyecto.
- `python/`: funciones en Python puro (numpy, pandas, scipy, matplotlib). No se pasan variables de R a Python: cada lenguaje calcula lo suyo.

Normas: semilla fija en toda simulación (`set.seed()` en R y `numpy.random.default_rng(semilla)` en Python), comentarios en español y nombres de funciones en español sin tildes.
