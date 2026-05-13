{% docs base__seasons %}

# `base__seasons`

Modelo Silver Base que expone la información de temporadas de Fórmula 1 procedente de Bronze.

Este modelo parte de la tabla origen `source('kaggle_f1', 'seasons')` y conserva la información básica de cada temporada.

## Objetivo

El objetivo de `base__seasons` es disponer de una vista base de temporadas para poder relacionar carreras, resultados y análisis históricos por año.

En este modelo no se aplican transformaciones complejas. Se conserva la estructura original de la fuente.

## Fuente principal

La fuente principal es:

```text
DEV_BRONZE_DB.KAGGLE_F1.SEASONS
```

En dbt se referencia como:

```text
source('kaggle_f1', 'seasons')
```

## Lógica del modelo

El modelo se divide en un único bloque principal.

### 1. `source`

Lee la tabla Bronze original de temporadas:

```text
source('kaggle_f1', 'seasons')
```

Después se selecciona todo el contenido de la fuente:

```sql
SELECT * FROM source
```

## Columnas resultantes

| Columna | Descripción |
|---|---|
| `YEAR` | Año de la temporada de Fórmula 1. |
| `URL` | URL de referencia de la temporada. |
| `LOAD_TIMESTAMP` | Fecha y hora de carga del registro en Bronze. |

## Grano del modelo

El grano del modelo es:

```text
una fila por temporada
```

La clave principal lógica es:

```text
YEAR
```

## Uso posterior

Este modelo se utiliza como base para:

- análisis por temporada;
- relación con carreras mediante el campo `YEAR`;
- construcción de dimensiones temporales;
- filtros de temporada en modelos Gold;
- análisis histórico de campeonatos.

Se relaciona principalmente con:

- `base__races`, mediante `YEAR`.

## Tests recomendados

Se recomienda validar:

- `YEAR` no nulo;
- `YEAR` único;
- `URL` como campo informativo;
- coherencia entre `base__races.YEAR` y `base__seasons.YEAR`.

## Consideraciones

Este modelo no aplica reglas de negocio ni cálculos analíticos. Su función es exponer la información de temporadas para que pueda ser reutilizada por capas posteriores.

{% enddocs %}