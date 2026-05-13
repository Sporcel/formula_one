{% docs base__drivers %}

# `base__drivers`

Modelo Silver Base que limpia, estandariza y enriquece la información de pilotos procedente de Bronze.

Este modelo parte de la tabla origen:

```sql
{{ source('kaggle_f1', 'drivers') }}
```

y genera una vista limpia para ser utilizada por modelos posteriores de `silver/core` y `gold`.

## Objetivo

El objetivo de `base__drivers` es preparar la dimensión base de pilotos aplicando:

- renombrado de columnas al estándar del proyecto;
- limpieza de caracteres especiales en nombres y apellidos;
- correcciones manuales mediante seed;
- generación automática del código de piloto;
- conservación de trazabilidad mediante `LOAD_TIMESTAMP`.

## Fuente principal

La fuente principal es:

```text
DEV_BRONZE_DB.KAGGLE_F1.DRIVERS
```

En dbt se referencia como:

```sql
{{ source('kaggle_f1', 'drivers') }}
```

## Seed utilizado

Este modelo utiliza el seed:

```sql
{{ ref('driver_name_corrections') }}
```

El seed contiene correcciones manuales para pilotos cuyos nombres o apellidos presentan problemas de codificación, acentuación o escritura en la fuente original.

Ejemplos de casos corregibles:

- caracteres mal codificados;
- nombres con acentos perdidos;
- apellidos con símbolos incorrectos;
- errores de importación desde la fuente original.

## Lógica del modelo

El modelo se divide en cuatro bloques principales.

### 1. `source`

Lee la tabla Bronze original de pilotos:

```sql
FROM {{ source('kaggle_f1', 'drivers') }}
```

En esta fase no se transforma el dato.

### 2. `driver_name_corrections`

Carga el seed de correcciones manuales y renombra sus campos para diferenciarlos de los originales:

```sql
CAST(DRIVER_ID AS NUMBER) AS DRIVER_ID,
FORENAME AS CORRECT_FORENAME,
SURNAME AS CORRECT_SURNAME
```

La conversión a `NUMBER` asegura que el cruce con `DRIVERID` sea consistente.

### 3. `cleaned`

Aplica la lógica de corrección y limpieza.

Para `FORENAME`:

```sql
COALESCE(
    c.CORRECT_FORENAME,
    {{ clean_text('s.FORENAME') }}
) AS FORENAME
```

Para `SURNAME`:

```sql
COALESCE(
    c.CORRECT_SURNAME,
    {{ clean_text('s.SURNAME') }}
) AS SURNAME
```

La regla es:

1. Si existe una corrección manual en el seed, se usa esa corrección.
2. Si no existe corrección, se usa el valor original limpiado con `clean_text`.

Esto permite priorizar correcciones controladas sin perder la limpieza automática.

### 4. `renamed`

Genera la salida final del modelo.

En esta fase se crea el campo:

```sql
{{ generate_driver_code('SURNAME') }} AS CODE
```

El código de piloto se genera a partir del apellido limpio/corregido, eliminando caracteres especiales y tomando las letras necesarias para construir un código estándar de tres caracteres.

## Columnas resultantes

| Columna | Descripción |
|---|---|
| `DRIVER_ID` | Identificador único del piloto. Procede de `DRIVERID`. |
| `DRIVER_REF` | Referencia textual del piloto en la fuente original. |
| `NUMBER` | Número de carrera del piloto, cuando está disponible. |
| `CODE` | Código de tres letras generado a partir del apellido limpio/corregido. |
| `FORENAME` | Nombre del piloto limpio y corregido. |
| `SURNAME` | Apellido del piloto limpio y corregido. |
| `DOB` | Fecha de nacimiento del piloto. Se mantiene con el formato recibido desde Bronze. |
| `NATIONALITY` | Nacionalidad del piloto. |
| `URL` | URL de referencia del piloto. |
| `LOAD_TIMESTAMP` | Fecha y hora de carga del registro en Bronze. |

## Reglas aplicadas

### Corrección manual de nombres

El seed `driver_name_corrections` tiene prioridad sobre el valor original.

Esto permite corregir casos donde la limpieza automática no es suficiente.

### Limpieza automática

Cuando no existe corrección manual, se aplica la macro:

```sql
{{ clean_text('s.FORENAME') }}
{{ clean_text('s.SURNAME') }}
```

Esta macro se encarga de normalizar texto y corregir problemas habituales de codificación.

### Generación de código

El campo `CODE` se genera mediante:

```sql
{{ generate_driver_code('SURNAME') }}
```

La generación se hace después de aplicar correcciones y limpieza, para que el código se derive siempre del apellido final correcto.

## Grano del modelo

El grano del modelo es:

```text
una fila por piloto
```

La clave principal lógica es:

```text
DRIVER_ID
```

## Uso posterior

Este modelo se utiliza como base para:

- dimensiones de pilotos;
- análisis de resultados por piloto;
- rankings de victorias;
- análisis de qualifying;
- análisis de ritmo de carrera;
- joins con `base__results`, `base__qualifying`, `base__lap_times`, `base__pitstops` y `base__driver_standings`.

## Tests recomendados

Se recomienda validar:

- `DRIVER_ID` no nulo;
- `DRIVER_ID` único;
- `DRIVER_REF` no nulo;
- `FORENAME` no nulo;
- `SURNAME` no nulo;
- `CODE` no nulo para pilotos con apellido informado.

## Consideraciones

Este modelo no calcula métricas analíticas. Su función es preparar una vista limpia y consistente de pilotos para capas posteriores.

La lógica de negocio avanzada debe aplicarse en `silver/core` o `gold`.

{% enddocs %}