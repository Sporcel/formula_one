{% docs unit_and_singular_tests %}

# Tests específicos en Silver Base

Este documento describe los tests específicos creados para validar lógica de transformación en la capa `silver/base`.

Además de los tests genéricos definidos en YAML (`not_null`, `unique`, `relationships`), se han añadido tests para comprobar reglas concretas de negocio y limpieza.

## Ubicación

Los tests unitarios se definen en:

```text
models/silver/base/_base__unit_tests.yml
```

Los tests singulares se definen en:

```text
tests/
```

## Unit test: `test_drivers_name_corrections_and_code`

Este unit test valida el modelo:

```text
base__drivers
```

### Objetivo

Comprobar que el modelo aplica correctamente:

- las correcciones manuales del seed `driver_name_corrections`;
- la limpieza de nombres mediante `clean_text`;
- la generación del campo `CODE` mediante la macro `generate_driver_code`.

### Lógica validada

El modelo `base__drivers` sigue esta lógica:

1. Lee los datos originales desde el source `drivers`.
2. Cruza con el seed `driver_name_corrections` mediante `ID_DRIVER`.
3. Si existe corrección manual, utiliza el `forename` y `surname` del seed.
4. Si no existe corrección, mantiene el valor original limpiado con `clean_text`.
5. Genera el campo `CODE` a partir del `SURNAME` final.

### Casos probados

| Caso | Resultado esperado |
|---|---|
| Piloto con apellido corregido `Räikkönen` | `CODE = RAI` |
| Piloto con apellido corregido `Pérez` | `CODE = PER` |
| Piloto sin corrección en seed, `Hamilton` | `CODE = HAM` |

### Ejecución

```bash
dbt test --select test_drivers_name_corrections_and_code
```

## Test singular: `races_time_cleaning`

Este test valida el modelo:

```text
base__races
```

### Objetivo

Comprobar que el campo `TIME` queda preparado para visualización, sin valores nulos ni placeholders procedentes de bronze.

En la fuente original, `TIME` venía como `VARCHAR` y podía contener valores como:

```text
\N
NULL
N/A
cadena vacía
```

En silver se decidió mantener `TIME` como texto de visualización y sustituir los valores no informados por:

```text
No disponible
```

### Lógica validada

En `base__races`, el campo `TIME` se construye con:

```sql
COALESCE(
    {{ clean_nulls('TIME') }},
    'No disponible'
) AS TIME
```

Esto significa:

| Valor original | Valor en silver |
|---|---|
| `13:00:00` | `13:00:00` |
| `\N` | `No disponible` |
| `NULL` | `No disponible` |
| cadena vacía | `No disponible` |

### Qué comprueba el test

El test falla si en `base__races.TIME` queda alguno de estos casos:

- `NULL`;
- cadena vacía;
- `\N`;
- `NULL`;
- `N/A`;
- `NA`;
- `None`;
- `none`.

### Ejecución

```bash
dbt test --select races_time_cleaning
```

## Diferencia entre ambos tipos de test

### Unit test

El unit test usa datos ficticios definidos en YAML y comprueba que la transformación devuelve exactamente el resultado esperado.

Se usa para validar lógica concreta antes de depender de los datos reales.

Ejemplo:

```text
test_drivers_name_corrections_and_code
```

### Test singular

El test singular es una consulta SQL personalizada que se ejecuta sobre los datos reales del modelo.

Si la consulta devuelve filas, el test falla.

Ejemplo:

```text
races_time_cleaning
```

## Comandos útiles

Ejecutar el unit test de drivers:

```bash
dbt test --select test_drivers_name_corrections_and_code
```

Ejecutar el test singular de races:

```bash
dbt test --select races_time_cleaning
```

Ejecutar todos los tests de silver base:

```bash
dbt test --select path:models/silver/base
```

Ejecutar todos los tests del proyecto:

```bash
dbt test
```

Ejecutar modelos y tests juntos:

```bash
dbt build --select path:models/silver/base
```

## Criterio aplicado

Los unit tests se utilizan solo cuando existe lógica de transformación relevante.

En este proyecto se han priorizado:

- correcciones manuales mediante seeds;
- generación de campos derivados;
- limpieza de valores nulos representados como texto;
- reglas que podrían romperse si se modifica una macro o un modelo.

No se crean unit tests para modelos que únicamente renombran columnas, ya que en esos casos son suficientes los tests genéricos definidos en YAML.

{% enddocs %}