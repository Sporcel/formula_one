{% docs base__constructor_results %}

# `base__constructor_results`

Modelo Silver Base que estandariza la información de resultados de constructores procedente de Bronze.

Este modelo parte de la tabla origen `source('kaggle_f1', 'constructor_results')` y genera una vista limpia con los puntos obtenidos por cada constructor en cada carrera.

## Objetivo

El objetivo de `base__constructor_results` es preparar los resultados de constructores aplicando:

- renombrado de columnas al estándar del proyecto;
- conservación del grano original de la fuente;
- preparación de claves para relacionar carreras y constructores;
- conservación de los puntos obtenidos por constructor;
- conservación de trazabilidad mediante `LOAD_TIMESTAMP`.

## Fuente principal

La fuente principal es:

```text
DEV_BRONZE_DB.KAGGLE_F1.CONSTRUCTOR_RESULTS
```

En dbt se referencia como:

```text
source('kaggle_f1', 'constructor_results')
```

## Lógica del modelo

El modelo se divide en dos bloques principales.

### 1. `source`

Lee la tabla Bronze original de resultados de constructores.

```text
source('kaggle_f1', 'constructor_results')
```

En esta fase no se transforma el dato.

### 2. `renamed`

Renombra las columnas originales para adaptarlas al estándar utilizado en Silver:

```sql
CONSTRUCTORRESULTSID AS ID_CONSTRUCTOR_RESULTS,
RACEID AS id_race,
CONSTRUCTORID AS ID_CONSTRUCTOR
```

También conserva:

- `POINTS`;
- `LOAD_TIMESTAMP`.

## Columnas resultantes

| Columna | Descripción |
|---|---|
| `ID_CONSTRUCTOR_RESULTS` | Identificador único del resultado del constructor. Procede de `CONSTRUCTORRESULTSID`. |
| `id_race` | Identificador de la carrera. Permite relacionar con `base__races`. |
| `ID_CONSTRUCTOR` | Identificador del constructor. Permite relacionar con `base__constructors`. |
| `POINTS` | Puntos obtenidos por el constructor en la carrera. |
| `LOAD_TIMESTAMP` | Fecha y hora de carga del registro en Bronze. |

## Grano del modelo

El grano del modelo es:

```text
una fila por constructor y carrera
```

La clave primaria lógica es:

```text
ID_CONSTRUCTOR_RESULTS
```

Además, debería existir una única fila por combinación:

```text
id_race + ID_CONSTRUCTOR
```

## Uso posterior

Este modelo se utiliza como base para:

- análisis de puntos por constructor;
- análisis de rendimiento de escuderías por carrera;
- métricas agregadas por temporada;
- construcción de facts o modelos Gold de constructores;
- validación de resultados de constructor frente a resultados de pilotos.

Se relaciona principalmente con:

- `base__races`, mediante `id_race`;
- `base__constructors`, mediante `ID_CONSTRUCTOR`.

## Tests recomendados

Se recomienda validar:

- `ID_CONSTRUCTOR_RESULTS` no nulo;
- `ID_CONSTRUCTOR_RESULTS` único;
- `id_race` no nulo;
- `ID_CONSTRUCTOR` no nulo;
- relación de `id_race` con `base__races`;
- relación de `ID_CONSTRUCTOR` con `base__constructors`;
- ausencia de duplicados por `id_race + ID_CONSTRUCTOR`.

## Consideraciones

Este modelo no incluye el campo `STATUS`, ya que se decidió eliminarlo por aportar poca información útil para el análisis.

Las métricas finales de constructores, como puntos acumulados, victorias o rankings por temporada, deben calcularse en `silver/core` o `gold`.

{% enddocs %}