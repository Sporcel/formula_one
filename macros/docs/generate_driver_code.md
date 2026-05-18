{% docs generate_driver_code %}

# generate_driver_code

Macro utilizada para generar un código estandarizado de tres letras a partir del apellido de un piloto.

En el proyecto se utiliza principalmente en el modelo `base__drivers` para construir el campo `CODE` a partir de `SURNAME`, evitando depender del valor original cuando viene nulo, incompleto o con formatos inconsistentes.

## Objetivo

Generar un código limpio y homogéneo para cada piloto usando su apellido final, después de aplicar las correcciones manuales del seed `driver_name_corrections`.

La macro ayuda a evitar problemas derivados de:

- acentos;
- apóstrofes;
- espacios;
- guiones;
- caracteres especiales;
- diferencias de codificación;
- valores originales nulos o poco consistentes.

## Funcionamiento

La macro recibe una columna o expresión SQL y aplica las siguientes transformaciones:

1. Convierte el valor recibido a `VARCHAR`.
2. Sustituye caracteres acentuados por su equivalente sin acento.
3. Elimina caracteres que no sean letras.
4. Convierte el resultado a mayúsculas.
5. Devuelve las tres primeras letras.

## Ejemplo de uso

```sql
{{ generate_driver_code('SURNAME') }} AS CODE
```

En `base__drivers`, la macro se aplica sobre el campo `SURNAME` ya corregido y limpio.

## Ejemplos de resultado

| SURNAME original | CODE generado |
|---|---|
| `Räikkönen` | `RAI` |
| `Häkkinen` | `HAK` |
| `Pérez` | `PER` |
| `Rodríguez` | `ROD` |
| `Hülkenberg` | `HUL` |
| `d'Ambrosio` | `DAM` |
| `Gutiérrez` | `GUT` |
| `Étancelin` | `ETA` |
| `Mário de Araújo` | `MAR` |

## Uso dentro del modelo `base__drivers`

La macro se utiliza después de aplicar las correcciones de nombres:

```sql
{{ generate_driver_code('SURNAME') }} AS CODE
```

De esta forma, el código se genera a partir del apellido final del piloto, no necesariamente del valor original procedente de bronze.

## Consideraciones

Esta macro no modifica el apellido original.  
Solo genera un valor derivado para el campo `CODE`.

Si el apellido tiene menos de tres letras, el código generado tendrá menos de tres caracteres.  
Si el apellido es nulo, el resultado también será nulo o vacío dependiendo del comportamiento de la expresión SQL resultante.

## Salida esperada

La salida de la macro es un texto en mayúsculas de hasta tres letras, compuesto únicamente por caracteres alfabéticos sin acentos.

{% enddocs %}