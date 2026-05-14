{% docs base__results %}

# `base__results`

Modelo Silver Base que estandariza la información de resultados de carrera procedente de Bronze.

Este modelo parte de la tabla origen:

```sql
{{ source('kaggle_f1', 'results') }}
```

y genera una vista limpia con los resultados de cada piloto en cada Gran Premio.

## Objetivo

El objetivo de `base__results` es preparar los resultados de carrera para análisis posteriores, aplicando principalmente:

- renombrado de columnas al estándar del proyecto;
- conservación del grano original de la fuente;
- preparación de claves para relacionar carreras, pilotos, constructores y estados;
- exposición de métricas básicas de carrera como posición, puntos, vueltas y tiempos;
- conservación de trazabilidad mediante `LOAD_TIMESTAMP`.

## Fuente principal

La fuente principal es:

```text
DEV_BRONZE_DB.KAGGLE_F1.RESULTS
```

En dbt se referencia como:

```sql
{{ source('kaggle_f1', 'results') }}
```

## Lógica del modelo

El modelo se divide en dos bloques principales.

### 1. `source`

Lee la tabla Bronze original de resultados:

```sql
FROM {{ source('kaggle_f1', 'results') }}
```

En esta fase no se transforma el dato.

### 2. `renamed`

Renombra las columnas originales para adaptarlas al estándar utilizado en Silver.

Ejemplos:

```sql
RESULTID AS ID_RESULT,
RACEID AS id_race,
DRIVERID AS ID_DRIVER,
CONSTRUCTORID AS ID_CONSTRUCTOR,
POSITIONTEXT AS POSITION_TEXT,
POSITIONORDER AS POSITION_ORDER,
FASTESTLAP AS FASTEST_LAP,
FASTESTLAPTIME AS FASTEST_LAP_TIME,
FASTESTLAPSPEED AS FASTEST_LAP_SPEED,
STATUSID AS ID_STATUS
```

Este modelo no aplica métricas agregadas ni reglas analíticas avanzadas. Su objetivo es dejar la tabla preparada para joins y análisis posteriores.

## Grano del modelo

El grano del modelo es:

```text
una fila por piloto y carrera
```

La clave primaria lógica es:

```text
ID_RESULT
```

Además, para controlar duplicados, debería existir una única fila por combinación:

```text
id_race + ID_DRIVER
```

## Columnas resultantes

| Columna | Descripción |
|---|---|
| `ID_RESULT` | Identificador único del resultado. Procede de `RESULTID`. |
| `id_race` | Identificador de la carrera. Permite relacionar con `base__races`. |
| `ID_DRIVER` | Identificador del piloto. Permite relacionar con `base__drivers`. |
| `ID_CONSTRUCTOR` | Identificador del constructor o escudería. Permite relacionar con `base__constructors`. |
| `NUMBER` | Número del coche/piloto en la carrera. |
| `GRID` | Posición de salida en parrilla. |
| `POSITION` | Posición final registrada cuando está disponible. |
| `POSITION_TEXT` | Representación textual de la posición. Puede contener valores numéricos o códigos como retirado/no clasificado. |
| `POSITION_ORDER` | Posición final ordenable utilizada para rankings de carrera. |
| `POINTS` | Puntos obtenidos por el piloto en la carrera. |
| `LAPS` | Número de vueltas completadas. |
| `TIME` | Tiempo final, diferencia con el ganador o valor informativo según la fuente. |
| `MILLISECONDS` | Tiempo total en milisegundos cuando está disponible. |
| `FASTEST_LAP` | Número de la vuelta rápida del piloto. |
| `RANK` | Ranking de vuelta rápida dentro de la carrera. |
| `FASTEST_LAP_TIME` | Tiempo de la vuelta rápida del piloto. |
| `FASTEST_LAP_SPEED` | Velocidad media de la vuelta rápida. |
| `ID_STATUS` | Identificador del estado final del piloto en la carrera. Relaciona con `base__status`. |
| `LOAD_TIMESTAMP` | Fecha y hora de carga del registro en Bronze. |

## Campos de posición

Este modelo mantiene tres campos relacionados con la posición:

### `POSITION`

Representa la posición final cuando la fuente la informa como valor numérico.

### `POSITION_TEXT`

Representa la posición como texto. Puede contener:

- valores numéricos como `1`, `2`, `3`;
- códigos como `R`, `D`, `W` u otros valores no numéricos.

### `POSITION_ORDER`

Representa la posición final ordenable y es el campo recomendado para rankings cuando está correctamente informado.

Ejemplo de uso:

```sql
WHERE POSITION_ORDER = 1
```

para obtener el ganador de cada carrera.

Si `POSITION_ORDER` no está disponible en algún registro, puede ser necesario derivarlo desde `POSITION` o `POSITION_TEXT` cuando estos sean numéricos.

## Uso posterior

Este modelo se utiliza como base para:

- rankings de victorias;
- clasificación de pilotos por carrera;
- análisis de puntos;
- análisis de rendimiento por constructor;
- cálculo de podiums;
- métricas de vueltas rápidas;
- construcción de tablas de hechos en Gold;
- validación de integridad entre carreras, pilotos y constructores.

Se relaciona principalmente con:

- `base__races`, mediante `id_race`;
- `base__drivers`, mediante `ID_DRIVER`;
- `base__constructors`, mediante `ID_CONSTRUCTOR`;
- `base__status`, mediante `ID_STATUS`.

## Tests recomendados

Se recomienda validar:

- `ID_RESULT` no nulo;
- `ID_RESULT` único;
- `id_race` no nulo;
- `ID_DRIVER` no nulo;
- `ID_CONSTRUCTOR` no nulo;
- relación de `id_race` con `base__races`;
- relación de `ID_DRIVER` con `base__drivers`;
- relación de `ID_CONSTRUCTOR` con `base__constructors`;
- relación de `ID_STATUS` con `base__status`;
- ausencia de duplicados por `id_race + ID_DRIVER`.

## Consideraciones

Este modelo no calcula métricas finales, sino que prepara el dato de resultados para capas posteriores.

Las métricas como número de victorias, podiums, puntos por temporada o ranking histórico deben calcularse en `silver/core` o `gold`.

{% enddocs %}