{% docs clean_text %}

# clean_text

Macro reutilizable para limpiar problemas de codificación en columnas de texto.

Se utiliza en modelos base o silver para estandarizar campos procedentes de bronze que pueden contener caracteres mal codificados o inconsistencias de texto.

## Funcionamiento

La macro recibe una columna de texto y aplica reglas de limpieza definidas en SQL.

## Ejemplo de uso

```sql
clean_text('NAME') AS NAME
```

En un modelo dbt se usaría con sintaxis Jinja.

{% enddocs %}