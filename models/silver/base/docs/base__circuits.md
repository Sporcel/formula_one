{% docs base__circuits %}

# `base__circuits`

Modelo Silver Base que limpia, estandariza y enriquece la información de circuitos procedente de Bronze.

Este modelo parte de la tabla origen `source('kaggle_f1', 'circuits')` y genera una vista limpia con información geográfica de los circuitos de Fórmula 1.

## Objetivo

El objetivo de `base__circuits` es preparar la información de circuitos aplicando:

- renombrado de columnas al estándar del proyecto;
- limpieza de textos en nombre, localización y país;
- estandarización de campos geográficos;
- enriquecimiento de la altitud mediante seed;
- conservación de trazabilidad mediante `LOAD_TIMESTAMP`.

## Fuente principal

La fuente principal es:

```text
DEV_BRONZE_DB.KAGGLE_F1.CIRCUITS
```

En dbt se referencia como:

```text
source('kaggle_f1', 'circuits')
```

## Seed utilizado

Este modelo utiliza el seed:

```text
ref('circuits_altitude')
```

El seed `circuits_altitude` contiene valores de altitud para circuitos donde la fuente Bronze no dispone de este dato.

## Lógica del modelo

El modelo se divide en cuatro bloques principales.

### 1. `source`

Lee la tabla Bronze original de circuitos:

```text
source('kaggle_f1', 'circuits')
```

En esta fase no se transforma el dato.

### 2. `renamed`

Renombra las columnas originales y les da nombres más descriptivos:

```sql
CIRCUITID AS id_circuit,
CIRCUITREF AS ref_circuit,
LAT AS latitude,
LNG AS longitude,
ALT AS altitude
```

También conserva:

- `NAME`;
- `LOCATION`;
- `COUNTRY`;
- `LOAD_TIMESTAMP`.

### 3. `altitude_seed`

Carga el seed `circuits_altitude` con los campos necesarios para completar altitudes faltantes:

```sql
SELECT
    id_circuit,
    alt AS seed_altitude
FROM ref('circuits_altitude')
```

Este seed permite completar el campo `altitude` cuando viene nulo en Bronze.

### 4. `cleaned`

Aplica limpieza y enriquecimiento final.

Los campos de texto se limpian con la macro `clean_text`:

```text
clean_text('r.name') AS name
clean_text('r.location') AS location
clean_text('r.country') AS country
```

La altitud se completa con:

```sql
COALESCE(
    r.altitude,
    a.seed_altitude
) AS altitude
```

La regla es:

1. Si Bronze trae `altitude`, se conserva ese valor.
2. Si Bronze no trae `altitude`, se usa el valor del seed `circuits_altitude`.

## Columnas resultantes

| Columna | Descripción |
|---|---|
| `id_circuit` | Identificador único del circuito. Procede de `CIRCUITID`. |
| `ref_circuit` | Referencia textual del circuito en la fuente original. |
| `name` | Nombre del circuito limpio mediante `clean_text`. |
| `location` | Ciudad o localización del circuito limpia mediante `clean_text`. |
| `country` | País del circuito limpio mediante `clean_text`. |
| `latitude` | Latitud geográfica del circuito. |
| `longitude` | Longitud geográfica del circuito. |
| `altitude` | Altitud del circuito. Se toma de Bronze o del seed `circuits_altitude` si falta. |
| `load_timestamp` | Fecha y hora de carga del registro en Bronze. |

## Grano del modelo

El grano del modelo es:

```text
una fila por circuito
```

La clave principal lógica es:

```text
id_circuit
```

También se espera que `ref_circuit` sea único.

## Reglas aplicadas

### Limpieza de texto

Los campos `name`, `location` y `country` se limpian mediante la macro:

```text
clean_text(...)
```

Esto permite corregir problemas de codificación y caracteres especiales procedentes de la fuente original.

### Enriquecimiento de altitud

La altitud se completa con el seed `circuits_altitude` cuando el dato de Bronze está vacío.

Esto permite disponer de un campo geográfico más completo para análisis posteriores.

## Uso posterior

Este modelo se utiliza como base para:

- dimensiones de circuitos;
- análisis por país;
- análisis geográfico;
- relación con carreras mediante `id_circuit`;
- construcción de localizaciones en `silver/core`;
- visualización de circuitos en mapas;
- análisis de rendimiento según altitud o localización.

Se relaciona principalmente con:

- `base__races`, mediante `id_circuit`.

## Tests recomendados

Se recomienda validar:

- `id_circuit` no nulo;
- `id_circuit` único;
- `ref_circuit` no nulo;
- `ref_circuit` único;
- `name` no nulo;
- `country` no nulo;
- relación posterior entre `base__races.ID_CIRCUIT` y `base__circuits.id_circuit`.

## Consideraciones

Este modelo no calcula métricas analíticas. Su función es preparar una vista limpia y enriquecida de circuitos para capas posteriores.

Las dimensiones geográficas o agrupaciones por país deberían construirse en `silver/core` o `gold`.

{% enddocs %}