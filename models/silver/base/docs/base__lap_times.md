{% docs base__lap_times %}

# `base__lap_times`

Modelo Silver Base que estandariza la información de tiempos por vuelta procedente de Bronze.

Este modelo parte de la tabla origen `source('kaggle_f1', 'laptimes')` y genera una vista limpia con el tiempo registrado por cada piloto en cada vuelta de carrera.

## Objetivo

El objetivo de `base__lap_times` es preparar los tiempos por vuelta aplicando:

- renombrado de columnas al estándar del proyecto;
- conservación del grano original de la fuente;
- preparación de claves para relacionar carreras y pilotos;
- conservación de posición en pista, tiempo de vuelta y milisegundos;
- conservación de trazabilidad mediante `LOAD_TIMESTAMP`.

## Fuente principal

La fuente principal es:

```text
DEV_BRONZE_DB.KAGGLE_F1.LAPTIMES
```

En dbt se referencia como:

```text
source('kaggle_f1', 'laptimes')
```

## Lógica del modelo

El modelo se divide en dos bloques principales.

### 1. `source`

Lee la tabla Bronze original de tiempos por vuelta.

```text
source('kaggle_f1', 'laptimes')
```

En esta fase no se transforma el dato.

### 2. `renamed`

Renombra las columnas originales para adaptarlas al estándar utilizado en Silver:

```sql
RACEID AS RACE_ID,
DRIVERID AS DRIVER_ID
```

También conserva:

- `LAP`;
- `POSITION`;
- `TIME`;
- `MILLISECONDS`;
- `LOAD_TIMESTAMP`.

## Columnas resultantes

| Columna | Descripción |
|---|---|
| `RACE_ID` | Identificador de la carrera. Permite relacionar con `base__races`. |
| `DRIVER_ID` | Identificador del piloto. Permite relacionar con `base__drivers`. |
| `LAP` | Número de vuelta dentro de la carrera. |
| `POSITION` | Posición del piloto al finalizar esa vuelta. |
| `TIME` | Tiempo de vuelta en formato texto. |
| `MILLISECONDS` | Tiempo de vuelta expresado en milisegundos. |
| `LOAD_TIMESTAMP` | Fecha y hora de carga del registro en Bronze. |

## Grano del modelo

El grano del modelo es:

```text
una fila por carrera, piloto y vuelta
```

La clave lógica compuesta es:

```text
RACE_ID + DRIVER_ID + LAP
```

Esta combinación debería identificar de forma única cada tiempo por vuelta.

## Interpretación de los datos

Cada fila representa el tiempo realizado por un piloto en una vuelta concreta de una carrera.

El campo `TIME` conserva la representación textual del tiempo, mientras que `MILLISECONDS` permite realizar cálculos numéricos y comparaciones de rendimiento.

Para análisis cuantitativos, se recomienda utilizar:

```text
MILLISECONDS
```

en lugar de `TIME`.

## Uso posterior

Este modelo se utiliza como base para:

- análisis de ritmo de carrera;
- cálculo de mejores vueltas por piloto;
- comparación de tiempos entre compañeros de equipo;
- análisis de consistencia por vuelta;
- detección de vueltas rápidas;
- evolución de posición en pista vuelta a vuelta;
- modelos Gold de rendimiento en carrera.

Se relaciona principalmente con:

- `base__races`, mediante `RACE_ID`;
- `base__drivers`, mediante `DRIVER_ID`.

## Tests recomendados

Se recomienda validar:

- `RACE_ID` no nulo;
- `DRIVER_ID` no nulo;
- `LAP` no nulo;
- `MILLISECONDS` no nulo cuando exista tiempo de vuelta;
- relación de `RACE_ID` con `base__races`;
- relación de `DRIVER_ID` con `base__drivers`;
- ausencia de duplicados por `RACE_ID + DRIVER_ID + LAP`.

## Consideraciones

Este modelo no calcula métricas agregadas. Conserva los tiempos por vuelta en formato base para que puedan ser utilizados posteriormente.

Las métricas como mejor vuelta, ritmo medio, degradación de neumáticos o consistencia deben calcularse en `silver/core` o `gold`.

{% enddocs %}