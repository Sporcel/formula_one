{% docs base__races %}

# `base__races`

Modelo Silver Base que limpia y estandariza la información de carreras procedente de Bronze.

Este modelo parte de la tabla origen:

```sql
{{ source('kaggle_f1', 'races') }}
```

y genera una vista limpia con el calendario de Grandes Premios, temporadas, rondas, circuitos asociados, fechas y horas de carrera.

## Objetivo

El objetivo de `base__races` es preparar la tabla base de carreras aplicando:

- renombrado de columnas al estándar del proyecto;
- conservación del grano original de la tabla;
- limpieza del campo `TIME`;
- sustitución de horas no informadas por un valor legible;
- conservación de trazabilidad mediante `LOAD_TIMESTAMP`.

## Fuente principal

La fuente principal es:

```text
DEV_BRONZE_DB.KAGGLE_F1.RACES
```

En dbt se referencia como:

```sql
{{ source('kaggle_f1', 'races') }}
```

## Lógica del modelo

El modelo se divide en dos bloques principales.

### 1. `source`

Lee la tabla Bronze original de carreras:

```sql
FROM {{ source('kaggle_f1', 'races') }}
```

En esta fase no se aplica ninguna transformación.

### 2. `renamed`

Renombra y estandariza las columnas principales:

```sql
RACEID AS ID_RACE,
CIRCUITID AS ID_CIRCUIT
```

También conserva campos descriptivos como:

- `ROUND`;
- `NAME`;
- `DATE`;
- `URL`;
- `LOAD_TIMESTAMP`.

## Limpieza del campo `TIME`

El campo `TIME` representa la hora de inicio de la carrera.

En Bronze puede venir como texto válido, nulo o con valores no informados. Para estandarizarlo, se aplica:

```sql
COALESCE(
    {{ clean_nulls('TIME') }},
    'No disponible'
) AS TIME
```

La macro `clean_nulls` convierte valores no informativos a `NULL`.

Después, `COALESCE` sustituye esos `NULL` por:

```text
No disponible
```

Esto permite que el campo `TIME` sea útil para visualización sin perder claridad cuando la hora no está informada.

## Comportamiento esperado del campo `TIME`

| Valor en Bronze | Valor en Silver |
|---|---|
| `13:00:00` | `13:00:00` |
| `\N` | `No disponible` |
| `NULL` | `No disponible` |
| cadena vacía | `No disponible` |
| `N/A` | `No disponible` |

## Columnas resultantes

| Columna | Descripción |
|---|---|
| `ID_RACE` | Identificador único de la carrera. Procede de `RACEID`. |
| `ROUND` | Número de ronda dentro de la temporada. |
| `ID_CIRCUIT` | Identificador del circuito donde se disputa la carrera. |
| `NAME` | Nombre del Gran Premio. |
| `DATE` | Fecha de celebración de la carrera. |
| `TIME` | Hora de inicio de la carrera o `No disponible` si no está informada. |
| `LOAD_TIMESTAMP` | Fecha y hora de carga del registro en Bronze. |

## Grano del modelo

El grano del modelo es:

```text
una fila por carrera
```

La clave principal lógica es:

```text
ID_RACE
```


## Uso posterior

Este modelo se utiliza como base para:

- dimensiones de carreras;
- dimensiones de fecha;
- análisis por temporada;
- análisis por circuito;
- resultados de carrera;
- qualifying;
- rankings de victorias;
- análisis temporal de campeonatos.

Se relaciona principalmente con:

- `base__circuits`, mediante `ID_CIRCUIT`;
- `base__results`, mediante `ID_RACE`;
- `base__qualifying`, mediante `ID_RACE`;
- `base__lap_times`, mediante `ID_RACE`;
- `base__pitstops`, mediante `ID_RACE`.

## Tests recomendados

Se recomienda validar:

- `ID_RACE` no nulo;
- `ID_RACE` único;
- `ROUND` no nulo;
- `ID_CIRCUIT` no nulo;
- relación entre `ID_CIRCUIT` y `base__circuits`;
- unicidad de `YEAR + ROUND`;
- que `TIME` no quede nulo tras la limpieza.

## Consideraciones

En este modelo no se calcula ninguna métrica analítica. Su función es preparar el calendario de carreras en una estructura limpia y consistente.

Las transformaciones más analíticas, como dimensiones temporales o agregaciones por temporada, deben realizarse en `silver/core` o `gold`.

{% enddocs %}