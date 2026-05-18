{% docs races_time_cleaning %}

# races_time_cleaning

Test singular utilizado para validar la limpieza del campo `TIME` en el modelo `base__races`.

## Objetivo

Comprobar que el campo `TIME` de `base__races` queda preparado para visualización y no conserva valores nulos ni placeholders procedentes de bronze.

En la fuente original, `TIME` puede venir como `VARCHAR` con valores como:

```text
\N
NULL
N/A
cadena vacía
```

En la capa silver, estos valores se sustituyen por:

```text
No disponible
```

## Modelo validado

```text
models/silver/base/base__races.sql
```

## Lógica validada

En el modelo `base__races`, el campo `TIME` se construye con:

```sql
COALESCE(
    {{ clean_nulls('TIME') }},
    'No disponible'
) AS TIME
```

## Comportamiento esperado

| Valor en bronze | Valor esperado en silver |
|---|---|
| `13:00:00` | `13:00:00` |
| `\N` | `No disponible` |
| `NULL` | `No disponible` |
| cadena vacía | `No disponible` |

## Qué comprueba el test

El test falla si encuentra registros en `base__races` donde `TIME` sea:

- `NULL`;
- cadena vacía;
- `\N`;
- `NULL`;
- `null`;
- `N/A`;
- `NA`;
- `None`;
- `none`.

## Ejecución

```bash
dbt test --select races_time_cleaning
```

## Interpretación

Si el test pasa, significa que el campo `TIME` está correctamente preparado para visualización.

Si el test falla, significa que todavía existen valores no tratados en `base__races.TIME`.

{% enddocs %}