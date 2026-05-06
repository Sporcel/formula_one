{% docs clean_nulls %}

# clean_nulls

Macro reutilizable para limpiar valores nulos representados como texto en columnas procedentes de bronze.

Esta macro convierte valores placeholder de nulos en `NULL` reales y aplica `TRIM` al resto de valores.

## Valores que convierte a NULL

La macro transforma en `NULL` los siguientes valores:

- `NULL` real
- cadena vacía `''`
- `\N`
- `NULL`
- `null`
- `N/A`
- `NA`
- `None`
- `none`

## Funcionamiento

La macro recibe una columna o expresión SQL, la convierte a `VARCHAR`, elimina espacios en blanco al inicio y al final, y comprueba si el resultado coincide con alguno de los placeholders definidos.

Si coincide, devuelve `NULL`.

Si no coincide, devuelve el valor limpio con `TRIM`.

## Ejemplo de uso

```sql
{{ clean_nulls('TIME') }} AS TIME