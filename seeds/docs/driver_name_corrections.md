{% docs driver_name_corrections %}

# driver_name_corrections

Seed de correcciones manuales para nombres y apellidos de pilotos.

Este seed se utiliza para corregir valores de `FORENAME` y `SURNAME` de la tabla `drivers` cuando la fuente original contiene problemas de codificación, caracteres dañados o nombres sin acentuación correcta.

La corrección se aplica en el modelo `base__drivers`, manteniendo la capa bronze sin modificar.

## Objetivo

Centralizar en un único archivo las correcciones manuales de nombres de pilotos para que sean:

- trazables;
- versionables;
- reutilizables;
- fáciles de revisar;
- independientes del SQL del modelo.

## Estructura del seed

| Columna | Descripción |
|---|---|
| `driver_id` | Identificador único del piloto en la fuente original. |
| `forename` | Nombre corregido del piloto. |
| `surname` | Apellido corregido del piloto. |

## Lógica de aplicación

El seed se une con la tabla `drivers` mediante `driver_id`.

Si existe una fila en `driver_name_corrections` para un piloto, se utilizan los valores corregidos del seed.

Si no existe corrección para ese piloto, se conserva el valor original de `drivers` tras aplicar la macro `clean_text`.

Ejemplo de lógica aplicada en `base__drivers`:

```sql
COALESCE(
    c.FORENAME,
    {{ clean_text('s.FORENAME') }}
) AS FORENAME
```

```sql
COALESCE(
    c.SURNAME,
    {{ clean_text('s.SURNAME') }}
) AS SURNAME
```

## Uso dentro del proyecto

Este seed se utiliza en:

```text
models/silver/base/base__drivers.sql
```

Permite corregir los nombres antes de construir capas posteriores como dimensiones, facts o modelos gold.

## Reglas de calidad

El seed debe cumplir las siguientes reglas:

- `driver_id` no puede ser nulo.
- `driver_id` debe ser único.
- `forename` no puede ser nulo.
- `surname` no puede ser nulo.

Estas reglas se definen en `seeds/schema.yml`.

## Carga del seed

Para cargar o recargar el seed:

```bash
dbt seed --select driver_name_corrections
```

Si se modifica el CSV y se quiere forzar la recarga:

```bash
dbt seed --select driver_name_corrections --full-refresh
```

Para ejecutar los tests asociados:

```bash
dbt test --select driver_name_corrections
```

## Consideraciones

Este seed no añade pilotos nuevos ni elimina registros existentes.  
Solo proporciona valores corregidos para sustituir `FORENAME` y `SURNAME` en la capa silver cuando el `driver_id` coincide.

{% enddocs %}