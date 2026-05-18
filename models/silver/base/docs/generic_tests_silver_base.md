{% docs generic_tests_silver_base %}

# Tests genéricos en Silver Base

Este documento describe los tests genéricos aplicados sobre los modelos de la capa `silver/base`.

Los tests genéricos se definen en archivos `.yml` y permiten validar reglas básicas de calidad de datos sin escribir SQL personalizado.

En este proyecto se utilizan principalmente para comprobar:

- claves primarias;
- campos obligatorios;
- relaciones entre modelos;
- integridad referencial;
- consistencia mínima de los modelos base.

## Ubicación

Los tests genéricos de la capa silver base se definen en:

```text
models/silver/base/_base__models.yml
```

Los modelos SQL correspondientes están en:

```text
models/silver/base/
```

## Tests utilizados

### `not_null`

Comprueba que una columna no tenga valores nulos.

Ejemplo:

```yaml
- name: ID_DRIVER
  tests:
    - not_null
```

Se utiliza en columnas que deben estar siempre informadas, como identificadores principales o claves necesarias para unir modelos.

Ejemplos en el proyecto:

```text
ID_DRIVER
id_race
ID_CONSTRUCTOR
ID_RESULT
ID_STATUS
```

## `unique`

Comprueba que los valores de una columna no estén duplicados.

Ejemplo:

```yaml
- name: ID_DRIVER
  tests:
    - unique
```

Se utiliza principalmente en claves primarias de modelos base.

Ejemplos en el proyecto:

```text
base__drivers.ID_DRIVER
base__constructors.ID_CONSTRUCTOR
base__circuits.id_circuit
base__races.id_race
base__results.ID_RESULT
```

## `relationships`

Comprueba que los valores de una columna existan en otra tabla o modelo.

Sirve para validar integridad referencial entre modelos.

Ejemplo:

```yaml
- name: id_race
  tests:
    - relationships:
        arguments:
          to: ref('base__races')
          field: id_race
```

Este test asegura que todos los `id_race` de una tabla dependiente existan en `base__races`.

Ejemplos en el proyecto:

```text
base__results.id_race → base__races.id_race
base__results.ID_DRIVER → base__drivers.ID_DRIVER
base__results.ID_CONSTRUCTOR → base__constructors.ID_CONSTRUCTOR
base__qualifying.id_race → base__races.id_race
base__pitstops.ID_DRIVER → base__drivers.ID_DRIVER
```

## Criterio aplicado

No todos los campos deben tener `not_null`.

En datos históricos de Fórmula 1 existen columnas que pueden estar incompletas, especialmente en temporadas antiguas.

Por ejemplo, campos como estos pueden contener nulos:

```text
DOB
NUMBER
URL
TIME
FASTEST_LAP_TIME
FASTEST_LAP_SPEED
```

Por ese motivo, los tests `not_null` se aplican principalmente sobre:

- identificadores;
- claves de relación;
- campos necesarios para el modelo analítico;
- columnas que deberían venir siempre informadas según el grano de la tabla.

## Modelos cubiertos

Los tests genéricos se han definido para los modelos base de silver:

```text
base__circuits
base__constructors
base__drivers
base__races
base__seasons
base__status
base__results
base__qualifying
base__lap_times
base__pitstops
base__driver_standings
base__constructors_standings
base__constructor_results
```

## Ejecución

Para ejecutar todos los tests genéricos de la capa silver base:

```bash
dbt test --select path:models/silver/base
```

Para ejecutar los tests de un modelo concreto:

```bash
dbt test --select base__drivers
```

Para ejecutar modelos y tests juntos:

```bash
dbt build --select path:models/silver/base
```

## Interpretación de resultados

Si un test pasa, significa que no se han encontrado registros que incumplan la regla.

Si un test falla, dbt devuelve el número de filas problemáticas.

Ejemplo:

```text
not_null_base__drivers_DOB failed
```

Esto significa que existen registros en `base__drivers` donde `DOB` es nulo.

En ese caso hay que decidir si:

- el dato debería completarse;
- el test es demasiado restrictivo;
- la columna puede aceptar nulos por naturaleza.

## Buenas prácticas aplicadas

En este proyecto se sigue este criterio:

- usar `unique` y `not_null` en claves primarias;
- usar `relationships` en claves foráneas;
- evitar `not_null` en campos históricos que pueden no estar completos;
- documentar en YAML cada modelo y columna importante;
- ejecutar tests antes de construir capas posteriores como `core` o `gold`.

## Objetivo

El objetivo de estos tests no es corregir los datos automáticamente, sino detectar problemas de calidad antes de que los modelos silver se utilicen para construir dimensiones, hechos y modelos analíticos en gold.

{% enddocs %}