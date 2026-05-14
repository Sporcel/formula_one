{% docs base__constructor_standings %}

# `base__constructor_standings`

Modelo Silver Base que estandariza la información de clasificación acumulada de constructores procedente de Bronze.

Este modelo parte de la tabla origen `source('kaggle_f1', 'constructor_standings')` y genera una vista limpia con la posición, puntos y victorias acumuladas de cada constructor después de cada carrera.

## Objetivo

El objetivo de `base__constructor_standings` es preparar la clasificación del campeonato de constructores aplicando:

- renombrado de columnas al estándar del proyecto;
- conservación del grano original de la fuente;
- preparación de claves para relacionar carreras y constructores;
- conservación de puntos, posición y victorias acumuladas;
- conservación de trazabilidad mediante `LOAD_TIMESTAMP`.

## Fuente principal

La fuente principal es:

```text
DEV_BRONZE_DB.KAGGLE_F1.CONSTRUCTOR_STANDINGS
```

En dbt se referencia como:

```text
source('kaggle_f1', 'constructor_standings')
```

## Lógica del modelo

El modelo se divide en dos bloques principales.

### 1. `source`

Lee la tabla Bronze original de clasificación de constructores.

```text
source('kaggle_f1', 'constructor_standings')
```

En esta fase no se transforma el dato.

### 2. `renamed`

Renombra las columnas originales para adaptarlas al estándar utilizado en Silver:

```sql
CONSTRUCTORSTANDINGSID AS ID_CONSTRUCTOR_STANDINGS,
RACEID AS id_race,
CONSTRUCTORID AS ID_CONSTRUCTOR,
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
| `ID_CONSTRUCTOR_STANDINGS` | Identificador único del registro de clasificación de constructores. Procede de `CONSTRUCTORSTANDINGSID`. |
| `id_race` | Identificador de la carrera tras la cual se calcula la clasificación. Permite relacionar con `base__races`. |
| `ID_CONSTRUCTOR` | Identificador del constructor. Permite relacionar con `base__constructors`. |
| `POINTS` | Puntos acumulados del constructor en el campeonato hasta esa carrera. |
| `POSITION` | Posición acumulada del constructor en el campeonato. |
| `POSITION_TEXT` | Representación textual de la posición acumulada. |
| `WINS` | Número de victorias acumuladas del constructor hasta esa carrera. |
| `LOAD_TIMESTAMP` | Fecha y hora de carga del registro en Bronze. |

## Grano del modelo

El grano del modelo es:

```text
una fila por constructor y carrera
```

La clave primaria lógica es:

```text
ID_CONSTRUCTOR_STANDINGS
```

Además, debería existir una única fila por combinación:

```text
id_race + ID_CONSTRUCTOR
```

## Interpretación de los datos

Cada registro representa el estado de la clasificación de constructores después de una carrera concreta.

Por ejemplo, para una carrera determinada, cada constructor tendrá:

- puntos acumulados hasta esa ronda;
- posición en el campeonato;
- número de victorias acumuladas.

## Uso posterior

Este modelo se utiliza como base para:

- análisis de evolución del campeonato de constructores;
- rankings de constructores por temporada;
- análisis de puntos acumulados;
- comparación de rendimiento entre escuderías;
- evolución de posiciones por ronda;
- construcción de facts o modelos Gold de constructores.

Se relaciona principalmente con:

- `base__races`, mediante `id_race`;
- `base__constructors`, mediante `ID_CONSTRUCTOR`.

## Tests recomendados

Se recomienda validar:

- `ID_CONSTRUCTOR_STANDINGS` no nulo;
- `ID_CONSTRUCTOR_STANDINGS` único;
- `id_race` no nulo;
- `ID_CONSTRUCTOR` no nulo;
- relación de `id_race` con `base__races`;
- relación de `ID_CONSTRUCTOR` con `base__constructors`;
- ausencia de duplicados por `id_race + ID_CONSTRUCTOR`.

## Consideraciones

Este modelo no calcula de nuevo la clasificación. Conserva la clasificación acumulada recibida desde Bronze y la deja estandarizada para capas posteriores.

Los análisis finales, como campeón de constructores, evolución por temporada o comparativas históricas, deben realizarse en `silver/core` o `gold`.

{% enddocs %}