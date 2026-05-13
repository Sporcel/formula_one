{% docs kaggle_f1_source %}

# Source `kaggle_f1`

El source `kaggle_f1` representa las tablas en bruto cargadas en la capa **Bronze** del proyecto.

Estas tablas contienen datos históricos de Fórmula 1 procedentes originalmente del dataset Kaggle/Ergast y ampliados posteriormente con datos nuevos de temporadas recientes. La capa Bronze conserva la estructura de origen con una transformación mínima, manteniendo los nombres de columnas originales y añadiendo el campo `load_timestamp` para registrar el momento de carga.

## Ubicación

```text
database: DEV_BRONZE_DB
source: kaggle_f1
```

En dbt, las tablas se consumen mediante la función `source`:

```sql
{{ source('kaggle_f1', 'races') }}
```

Ejemplo de uso en un modelo base:

```sql
WITH source AS (

    SELECT *
    FROM {{ source('kaggle_f1', 'drivers') }}

)

SELECT * FROM source
```

## Objetivo de Bronze

La capa Bronze sirve como punto de entrada de los datos al proyecto.

Sus principales objetivos son:

- conservar los datos originales cargados desde los CSV;
- mantener trazabilidad de la ingesta mediante `load_timestamp`;
- servir como origen para los modelos `base__` de la capa Silver;
- permitir validaciones iniciales sobre datos brutos;
- evitar modificar directamente la lógica de negocio en la capa de origen.

## Tablas incluidas

El source contiene las siguientes tablas:

| Tabla | Descripción |
|---|---|
| `circuits` | Circuitos donde se disputan Grandes Premios de Fórmula 1. |
| `constructors` | Constructores o escuderías participantes. |
| `drivers` | Pilotos de Fórmula 1. |
| `races` | Calendario de carreras por temporada y ronda. |
| `results` | Resultados de pilotos por carrera. |
| `qualifying` | Resultados de clasificación por carrera y piloto. |
| `laptimes` | Tiempos por vuelta de cada piloto en carrera. |
| `pitstops` | Paradas en boxes realizadas durante las carreras. |
| `driver_standings` | Clasificación acumulada de pilotos tras cada carrera. |
| `constructor_standings` | Clasificación acumulada de constructores tras cada carrera. |
| `constructor_results` | Resultados de constructores por carrera. |
| `seasons` | Temporadas de Fórmula 1. |
| `status` | Estados de finalización de carrera. |

## Ampliación de datos

El dataset original ha sido ampliado con datos más recientes para poder analizar temporadas posteriores.

Se han preparado y cargado manualmente nuevos CSV para:

- circuitos nuevos;
- constructores nuevos;
- pilotos nuevos;
- carreras recientes;
- resultados de carrera;
- resultados de clasificación;
- estados de carrera adicionales.

Para la ampliación 2019–2025 se han utilizado datos obtenidos desde una API pública compatible con Ergast/Jolpica y posteriormente adaptados a los identificadores internos del proyecto.

## Reglas generales

Las tablas Bronze siguen estas reglas:

- los nombres de columnas se mantienen próximos a la fuente original;
- los identificadores originales se conservan como claves numéricas;
- los campos de texto pueden contener valores sin limpiar;
- algunos valores nulos pueden venir representados como texto, por ejemplo `\N`, `NULL`, cadena vacía o similares;
- la limpieza y estandarización se realiza posteriormente en la capa Silver;
- `load_timestamp` indica el momento de carga del registro.

## Uso en Silver

Los modelos de la capa Silver consumen estas tablas mediante `source()`.

Ejemplo:

```sql
FROM {{ source('kaggle_f1', 'results') }}
```

En Silver se aplican transformaciones como:

- renombrado de columnas a formato más homogéneo;
- limpieza de nulos representados como texto;
- corrección de caracteres especiales;
- generación de claves auxiliares;
- normalización de campos para análisis posterior.

## Consideraciones de calidad

Antes de utilizar los datos en modelos analíticos, se recomienda validar:

- unicidad de claves primarias;
- existencia de claves relacionadas;
- duplicados por grano de tabla;
- valores nulos inesperados;
- integridad entre `results`, `races`, `drivers`, `constructors` y `status`;
- coherencia de temporadas, rondas y circuitos.

## Limitaciones

La capa Bronze no garantiza que los datos estén completamente limpios. Su función es conservar los datos ingeridos y servir como punto inicial para las transformaciones posteriores.

Las reglas de negocio, limpieza avanzada y enriquecimiento deben aplicarse en Silver o Gold.

{% enddocs %}