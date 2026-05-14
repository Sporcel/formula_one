{% docs base__constructors %}

# `base__constructors`

Modelo Silver Base que estandariza la información de constructores procedente de Bronze.

Este modelo parte de la tabla origen:

```sql
{{ source('kaggle_f1', 'constructors') }}
```

y genera una vista limpia con los constructores o escuderías participantes en Fórmula 1.

## Objetivo

El objetivo de `base__constructors` es preparar la información de constructores aplicando:

- renombrado de columnas al estándar del proyecto;
- conservación del grano original de la fuente;
- preparación de claves para relaciones con resultados, clasificación y standings;
- conservación de trazabilidad mediante `LOAD_TIMESTAMP`.

## Fuente principal

La fuente principal es:

```text
DEV_BRONZE_DB.KAGGLE_F1.CONSTRUCTORS
```

En dbt se referencia como:

```sql
{{ source('kaggle_f1', 'constructors') }}
```

## Lógica del modelo

El modelo se divide en dos bloques principales.

### 1. `source`

Lee la tabla Bronze original de constructores:

```sql
FROM {{ source('kaggle_f1', 'constructors') }}
```

En esta fase no se aplica ninguna transformación.

### 2. `renamed`

Renombra las columnas originales para adaptarlas al estándar utilizado en Silver:

```sql
CONSTRUCTORID AS ID_CONSTRUCTOR,
CONSTRUCTORREF AS REF_CONSTRUCTOR
```

También conserva:

- `NAME`;
- `NATIONALITY`;
- `URL`;
- `LOAD_TIMESTAMP`.

## Columnas resultantes

| Columna | Descripción |
|---|---|
| `ID_CONSTRUCTOR` | Identificador único del constructor. Procede de `CONSTRUCTORID`. |
| `REF_CONSTRUCTOR` | Referencia textual única del constructor en la fuente original. |
| `NAME` | Nombre del constructor o escudería. |
| `NATIONALITY` | Nacionalidad asociada al constructor. |
| `LOAD_TIMESTAMP` | Fecha y hora de carga del registro en Bronze. |

## Grano del modelo

El grano del modelo es:

```text
una fila por constructor
```

La clave principal lógica es:

```text
ID_CONSTRUCTOR
```

También se espera que `REF_CONSTRUCTOR` sea único.

## Uso posterior

Este modelo se utiliza como base para:

- dimensiones de constructores;
- análisis de resultados por escudería;
- análisis de puntos por constructor;
- clasificación de constructores;
- análisis de victorias por equipo;
- relación con resultados de carrera;
- relación con datos de qualifying.

Se relaciona principalmente con:

- `base__results`, mediante `ID_CONSTRUCTOR`;
- `base__qualifying`, mediante `ID_CONSTRUCTOR`;
- `base__constructor_results`, mediante `ID_CONSTRUCTOR`;
- `base__constructors_standings`, mediante `ID_CONSTRUCTOR`.

## Tests recomendados

Se recomienda validar:

- `ID_CONSTRUCTOR` no nulo;
- `ID_CONSTRUCTOR` único;
- `REF_CONSTRUCTOR` no nulo;
- `REF_CONSTRUCTOR` único;
- `NAME` no nulo;
- `NATIONALITY` no nulo.

## Consideraciones

Este modelo no calcula métricas ni aplica reglas de negocio avanzadas. Su función es estandarizar la tabla de constructores para que pueda utilizarse de forma consistente en Silver Core y Gold.

Las métricas por constructor, como victorias, puntos acumulados o rendimiento por temporada, deben calcularse en capas posteriores.

{% enddocs %}