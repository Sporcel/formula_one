{% docs base__qualifying %}

# `base__qualifying`

Modelo Silver Base que limpia y estandariza la información de clasificación procedente de Bronze.

Este modelo parte de la tabla origen:

```sql
{{ source('kaggle_f1', 'qualifying') }}
```

y genera una vista limpia con los resultados de clasificación de cada piloto por carrera.

## Objetivo

El objetivo de `base__qualifying` es preparar los datos de clasificación aplicando:

- renombrado de columnas al estándar del proyecto;
- limpieza de valores nulos representados como texto;
- conservación de los tiempos `Q1`, `Q2` y `Q3` como texto limpio;
- preparación de claves para relacionar carreras, pilotos y constructores;
- conservación de trazabilidad mediante `LOAD_TIMESTAMP`.

## Fuente principal

La fuente principal es:

```text
DEV_BRONZE_DB.KAGGLE_F1.QUALIFYING
```

En dbt se referencia como:

```sql
{{ source('kaggle_f1', 'qualifying') }}
```

## Lógica del modelo

El modelo se divide en dos bloques principales.

### 1. `source`

Lee la tabla Bronze original de clasificación:

```sql
FROM {{ source('kaggle_f1', 'qualifying') }}
```

En esta fase no se transforma el dato.

### 2. `renamed`

Renombra las columnas originales al estándar de Silver:

```sql
QUALIFYID AS ID_QUALIFY,
RACEID AS id_race,
DRIVERID AS ID_DRIVER,
CONSTRUCTORID AS ID_CONSTRUCTOR
```

También mantiene columnas propias de la sesión de clasificación:

- `NUMBER`;
- `POSITION`;
- `Q1`;
- `Q2`;
- `Q3`;
- `LOAD_TIMESTAMP`.

## Limpieza de `Q1`, `Q2` y `Q3`

Los campos `Q1`, `Q2` y `Q3` contienen tiempos de clasificación en formato texto, por ejemplo:

```text
1:17.638
1:18.062
```

Estos campos se limpian con la macro:

```sql
{{ clean_nulls('Q1') }} AS Q1,
{{ clean_nulls('Q2') }} AS Q2,
{{ clean_nulls('Q3') }} AS Q3
```

La macro convierte valores no informativos en `NULL`.

Ejemplos:

| Valor en Bronze | Valor en Silver |
|---|---|
| `1:17.638` | `1:17.638` |
| `\N` | `NULL` |
| cadena vacía | `NULL` |
| `NULL` | `NULL` |
| `N/A` | `NULL` |

## Interpretación de tiempos nulos

En clasificación, que un piloto no tenga `Q2` o `Q3` no siempre significa error.

Normalmente significa que el piloto no pasó a la siguiente fase de clasificación.

Ejemplo:

| Q1 | Q2 | Q3 | Interpretación |
|---|---|---|---|
| informado | `NULL` | `NULL` | Eliminado en Q1 |
| informado | informado | `NULL` | Eliminado en Q2 |
| informado | informado | informado | Llegó a Q3 |

Por este motivo, `Q1`, `Q2` y `Q3` no deben rellenarse con valores artificiales como `0` o `No disponible` si se van a usar para cálculos posteriores.

## Columnas resultantes

| Columna | Descripción |
|---|---|
| `ID_QUALIFY` | Identificador único del registro de clasificación. Procede de `QUALIFYID`. |
| `id_race` | Identificador de la carrera. Permite relacionar con `base__races`. |
| `ID_DRIVER` | Identificador del piloto. Permite relacionar con `base__drivers`. |
| `ID_CONSTRUCTOR` | Identificador del constructor. Permite relacionar con `base__constructors`. |
| `NUMBER` | Número del coche o piloto en la sesión. |
| `POSITION` | Posición obtenida en clasificación. |
| `Q1` | Tiempo registrado en la primera sesión de clasificación. |
| `Q2` | Tiempo registrado en la segunda sesión de clasificación, si el piloto participa en ella. |
| `Q3` | Tiempo registrado en la tercera sesión de clasificación, si el piloto participa en ella. |
| `LOAD_TIMESTAMP` | Fecha y hora de carga del registro en Bronze. |

## Grano del modelo

El grano del modelo es:

```text
una fila por piloto y carrera en sesión de clasificación
```

La clave primaria lógica es:

```text
ID_QUALIFY
```

Además, debería existir una única fila por combinación:

```text
id_race + ID_DRIVER
```

## Uso posterior

Este modelo se utiliza como base para:

- análisis de clasificación;
- cálculo de poles;
- análisis de pilotos que pasan a Q2 o Q3;
- comparación de tiempos por sesión;
- construcción de métricas de rendimiento en qualifying;
- modelos `silver/core` que conviertan los tiempos a milisegundos;
- rankings de mejores vueltas de clasificación.

Se relaciona principalmente con:

- `base__races`, mediante `id_race`;
- `base__drivers`, mediante `ID_DRIVER`;
- `base__constructors`, mediante `ID_CONSTRUCTOR`.

## Consideraciones para cálculos posteriores

En `silver/base`, los tiempos `Q1`, `Q2` y `Q3` se mantienen como texto limpio.

Para comparar tiempos o calcular rankings, se recomienda crear un modelo posterior en `silver/core` o `gold` que convierta esos valores a milisegundos.

Además, para analizar la mejor clasificación completa, solo deberían considerarse registros donde:

```text
Q1 IS NOT NULL
Q2 IS NOT NULL
Q3 IS NOT NULL
```

ya que si falta alguna sesión significa que el piloto no llegó a esa fase.

## Tests recomendados

Se recomienda validar:

- `ID_QUALIFY` no nulo;
- `ID_QUALIFY` único;
- `id_race` no nulo;
- `ID_DRIVER` no nulo;
- `ID_CONSTRUCTOR` no nulo;
- relación de `id_race` con `base__races`;
- relación de `ID_DRIVER` con `base__drivers`;
- relación de `ID_CONSTRUCTOR` con `base__constructors`;
- ausencia de duplicados por `id_race + ID_DRIVER`.

No se recomienda aplicar `not_null` a `Q1`, `Q2` o `Q3`, porque su ausencia puede representar una eliminación en una fase previa de clasificación.

## Consideraciones

Este modelo no calcula métricas finales. Su función es limpiar y preparar la información de clasificación para que pueda ser utilizada en modelos analíticos posteriores.

{% enddocs %}