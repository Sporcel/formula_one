{% docs base__pitstops %}

# `base__pitstops`

Modelo Silver Base que estandariza la información de paradas en boxes procedente de Bronze.

Este modelo parte de la tabla origen `source('kaggle_f1', 'pitstops')` y genera una vista limpia con las paradas realizadas por cada piloto durante una carrera.

## Objetivo

El objetivo de `base__pitstops` es preparar los datos de paradas en boxes aplicando:

- renombrado de columnas al estándar del proyecto;
- conservación del grano original de la fuente;
- preparación de claves para relacionar carreras y pilotos;
- conservación de la vuelta de parada, número de parada, hora, duración y milisegundos;
- conservación de trazabilidad mediante `LOAD_TIMESTAMP`.

## Fuente principal

La fuente principal es:

```text
DEV_BRONZE_DB.KAGGLE_F1.PITSTOPS
```

En dbt se referencia como:

```text
source('kaggle_f1', 'pitstops')
```

## Lógica del modelo

El modelo se divide en dos bloques principales.

### 1. `source`

Lee la tabla Bronze original de paradas en boxes.

```text
source('kaggle_f1', 'pitstops')
```

En esta fase no se transforma el dato.

### 2. `renamed`

Renombra las columnas originales para adaptarlas al estándar utilizado en Silver:

```sql
RACEID AS RACE_ID,
DRIVERID AS DRIVER_ID
```

También conserva:

- `STOP`;
- `LAP`;
- `TIME`;
- `DURATION`;
- `MILLISECONDS`;
- `LOAD_TIMESTAMP`.

## Columnas resultantes

| Columna | Descripción |
|---|---|
| `RACE_ID` | Identificador de la carrera. Permite relacionar con `base__races`. |
| `DRIVER_ID` | Identificador del piloto. Permite relacionar con `base__drivers`. |
| `STOP` | Número de parada del piloto dentro de la carrera. |
| `LAP` | Vuelta en la que se realiza la parada. |
| `TIME` | Hora o momento registrado de la parada en boxes. |
| `DURATION` | Duración de la parada en formato texto. |
| `MILLISECONDS` | Duración de la parada expresada en milisegundos. |
| `LOAD_TIMESTAMP` | Fecha y hora de carga del registro en Bronze. |

## Grano del modelo

El grano del modelo es:

```text
una fila por carrera, piloto y número de parada
```

La clave lógica compuesta es:

```text
RACE_ID + DRIVER_ID + STOP
```

Esta combinación debería identificar de forma única cada parada en boxes.

## Interpretación de los datos

Cada fila representa una parada en boxes realizada por un piloto durante una carrera.

El campo `DURATION` conserva la representación textual de la duración, mientras que `MILLISECONDS` permite realizar cálculos numéricos y comparaciones de rendimiento.

Para análisis cuantitativos, se recomienda utilizar:

```text
MILLISECONDS
```

en lugar de `DURATION`.

## Uso posterior

Este modelo se utiliza como base para:

- análisis de estrategia de carrera;
- cálculo de número de paradas por piloto;
- comparación de duración de paradas entre constructores;
- análisis de vueltas de parada;
- detección de paradas lentas o rápidas;
- modelos Gold de estrategia y rendimiento en carrera.

Se relaciona principalmente con:

- `base__races`, mediante `RACE_ID`;
- `base__drivers`, mediante `DRIVER_ID`.

## Tests recomendados

Se recomienda validar:

- `RACE_ID` no nulo;
- `DRIVER_ID` no nulo;
- `STOP` no nulo;
- `LAP` no nulo;
- relación de `RACE_ID` con `base__races`;
- relación de `DRIVER_ID` con `base__drivers`;
- ausencia de duplicados por `RACE_ID + DRIVER_ID + STOP`.

## Consideraciones

Este modelo no calcula métricas agregadas. Conserva las paradas en boxes en formato base para que puedan ser utilizadas posteriormente.

Las métricas como duración media de parada, estrategia por carrera, número de paradas por piloto o comparación entre equipos deben calcularse en `silver/core` o `gold`.

{% enddocs %}