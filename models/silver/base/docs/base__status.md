{% docs base__status %}

# `base__status`

Modelo Silver Base que estandariza la información de estados de finalización de carrera procedente de Bronze.

Este modelo parte de la tabla origen `source('kaggle_f1', 'status')` y genera una vista limpia con los posibles estados asociados al resultado de un piloto en una carrera.

## Objetivo

El objetivo de `base__status` es preparar una tabla de referencia para interpretar el campo `ID_STATUS` de `base__results`.

Cada estado describe la situación final de un piloto en una carrera, por ejemplo:

- finalizado;
- accidente;
- problema mecánico;
- abandono;
- no clasificado;
- no empezó la carrera;
- otros estados específicos.

## Fuente principal

La fuente principal es:

```text
DEV_BRONZE_DB.KAGGLE_F1.STATUS
```

En dbt se referencia como:

```text
source('kaggle_f1', 'status')
```

## Lógica del modelo

El modelo se divide en dos bloques principales.

### 1. `source`

Lee la tabla Bronze original de estados:

```text
source('kaggle_f1', 'status')
```

En esta fase no se transforma el dato.

### 2. `renamed`

Renombra las columnas originales para adaptarlas al estándar utilizado en Silver:

```sql
STATUSID AS ID_STATUS
```

También conserva:

- `STATUS`;
- `LOAD_TIMESTAMP`.

## Columnas resultantes

| Columna | Descripción |
|---|---|
| `ID_STATUS` | Identificador único del estado de finalización de carrera. Procede de `STATUSID`. |
| `STATUS` | Descripción del estado final del piloto en una carrera. |
| `LOAD_TIMESTAMP` | Fecha y hora de carga del registro en Bronze. |

## Grano del modelo

El grano del modelo es:

```text
una fila por estado de finalización
```

La clave principal lógica es:

```text
ID_STATUS
```

También se espera que `STATUS` represente una descripción única o casi única del estado.

## Uso posterior

Este modelo se utiliza principalmente para enriquecer `base__results`.

La relación principal es:

```text
base__results.ID_STATUS → base__status.ID_STATUS
```

Esto permite convertir un identificador numérico en una descripción interpretable para análisis y reporting.

## Tests recomendados

Se recomienda validar:

- `ID_STATUS` no nulo;
- `ID_STATUS` único;
- `STATUS` no nulo;
- relación desde `base__results.ID_STATUS` hacia `base__status.ID_STATUS`.

## Consideraciones

Este modelo no calcula métricas analíticas. Es una tabla auxiliar o de referencia utilizada para interpretar los resultados de carrera.

Si en futuras ingestas aparecen nuevos estados de carrera, deben añadirse primero en Bronze y después quedarán disponibles en este modelo Silver.

{% enddocs %}