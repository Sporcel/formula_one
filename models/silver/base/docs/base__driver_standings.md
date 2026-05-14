{% docs base__driver_standings %}

# `base__driver_standings`

Modelo Silver Base que estandariza la información de clasificación acumulada de pilotos procedente de Bronze.

Este modelo parte de la tabla origen `source('kaggle_f1', 'driver_standings')` y genera una vista limpia con la posición, puntos y victorias acumuladas de cada piloto después de cada carrera.

## Objetivo

El objetivo de `base__driver_standings` es preparar la clasificación del campeonato de pilotos aplicando:

- renombrado de columnas al estándar del proyecto;
- conservación del grano original de la fuente;
- preparación de claves para relacionar carreras y pilotos;
- conservación de puntos, posición y victorias acumuladas;
- conservación de trazabilidad mediante `LOAD_TIMESTAMP`.

## Fuente principal

La fuente principal es:

```text
DEV_BRONZE_DB.KAGGLE_F1.DRIVER_STANDINGS
```

En dbt se referencia como:

```text
source('kaggle_f1', 'driver_standings')
```

## Lógica del modelo

El modelo se divide en dos bloques principales.

### 1. `source`

Lee la tabla Bronze original de clasificación de pilotos.

```text
source('kaggle_f1', 'driver_standings')
```

En esta fase no se transforma el dato.

### 2. `renamed`

Renombra las columnas originales para adaptarlas al estándar utilizado en Silver:

```sql
DRIVERSTANDINGSID AS DRIVER_STANDINGS_ID,
RACEID AS id_race,
DRIVERID AS ID_DRIVER,
POSITIONTEXT AS POSITION_TEXT
```

También conserva:

- `POINTS`;
- `POSITION`;
- `WINS`;
- `LOAD_TIMESTAMP`.

## Columnas resultantes

| Columna | Descripción |
|---|---|
| `DRIVER_STANDINGS_ID` | Identificador único del registro de clasificación de pilotos. Procede de `DRIVERSTANDINGSID`. |
| `id_race` | Identificador de la carrera tras la cual se calcula la clasificación. Permite relacionar con `base__races`. |
| `ID_DRIVER` | Identificador del piloto. Permite relacionar con `base__drivers`. |
| `POINTS` | Puntos acumulados del piloto en el campeonato hasta esa carrera. |
| `POSITION` | Posición acumulada del piloto en el campeonato. |
| `POSITION_TEXT` | Representación textual de la posición acumulada. |
| `WINS` | Número de victorias acumuladas del piloto hasta esa carrera. |
| `LOAD_TIMESTAMP` | Fecha y hora de carga del registro en Bronze. |

## Grano del modelo

El grano del modelo es:

```text
una fila por piloto y carrera
```

La clave primaria lógica es:

```text
DRIVER_STANDINGS_ID
```

Además, debería existir una única fila por combinación:

```text
id_race + ID_DRIVER
```

## Interpretación de los datos

Cada registro representa el estado de la clasificación de pilotos después de una carrera concreta.

Para una carrera determinada, cada piloto tendrá:

- puntos acumulados hasta esa ronda;
- posición en el campeonato;
- número de victorias acumuladas.

## Uso posterior

Este modelo se utiliza como base para:

- análisis de evolución del campeonato de pilotos;
- rankings de pilotos por temporada;
- análisis de puntos acumulados;
- comparación de rendimiento entre pilotos;
- evolución de posiciones por ronda;
- detección de líderes del campeonato;
- construcción de facts o modelos Gold de pilotos.

Se relaciona principalmente con:

- `base__races`, mediante `id_race`;
- `base__drivers`, mediante `ID_DRIVER`.

## Tests recomendados

Se recomienda validar:

- `DRIVER_STANDINGS_ID` no nulo;
- `DRIVER_STANDINGS_ID` único;
- `id_race` no nulo;
- `ID_DRIVER` no nulo;
- relación de `id_race` con `base__races`;
- relación de `ID_DRIVER` con `base__drivers`;
- ausencia de duplicados por `id_race + ID_DRIVER`.

## Consideraciones

Este modelo no recalcula la clasificación del campeonato. Conserva la clasificación acumulada recibida desde Bronze y la deja estandarizada para capas posteriores.

Los análisis finales, como campeón de pilotos, evolución por temporada o comparativas históricas, deben realizarse en `silver/core` o `gold`.

{% enddocs %}