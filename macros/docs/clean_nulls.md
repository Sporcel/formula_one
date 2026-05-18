{% docs clean_nulls %}

# clean_nulls

Macro reutilizable para convertir valores nulos representados como texto en `NULL` reales.

Esta macro se utiliza principalmente en modelos base o silver para limpiar columnas procedentes de bronze que contienen valores nulos representados como cadenas de texto.

## Valores convertidos a NULL

La macro convierte a `NULL` los siguientes valores:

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

La macro recibe el nombre de una columna o expresión SQL, convierte el valor a `VARCHAR`, elimina espacios al inicio y al final con `TRIM`, y comprueba si el resultado coincide con alguno de los valores definidos como nulos.

Si coincide, devuelve `NULL`.

Si no coincide, devuelve el valor limpio.

## Ejemplo de uso

```sql
TRY_TO_TIME(clean_nulls('TIME')) AS TIME
```

En un modelo dbt se usaría con sintaxis Jinja.

## Resultado esperado

| Valor original | Resultado |
|---|---|
| `\N` | `NULL` |
| `''` | `NULL` |
| `NULL` | `NULL` |
| `13:00:00` | `13:00:00` |
| `  Monaco GP  ` | `Monaco GP` |

## Conversión de tipos

El resultado de esta macro es `VARCHAR` o `NULL`.

Si se necesita otro tipo de dato, se debe aplicar la conversión fuera de la macro.

Ejemplos:

```sql
TRY_TO_TIME(...) AS TIME
TRY_TO_DATE(...) AS DATE
TRY_TO_NUMBER(...) AS POSITION
```

{% enddocs %}