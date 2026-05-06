{% docs clean_text %}

## Macro `clean_text`

La macro `clean_text` limpia columnas de texto que presentan problemas comunes de codificación, especialmente caracteres mal interpretados al cargar archivos CSV.

Esta macro está pensada para corregir casos típicos de *mojibake*, es decir, textos que originalmente tenían caracteres especiales pero fueron leídos con un encoding incorrecto.

### Problema que resuelve

Al cargar datos desde CSV pueden aparecer valores como:

| Valor original cargado | Valor esperado |
|---|---|
| `AutÃ³dromo` | `Autódromo` |
| `JosÃ©` | `José` |
| `SÃ£o` | `São` |
| `NÃ¼rburgring` | `Nürburgring` |
| `â€“` | `–` |
| `â€™` | `’` |

La macro aplica una lista de reemplazos comunes para convertir esos caracteres corruptos en su equivalente correcto.

### Uso

La macro recibe como parámetro el nombre de una columna y devuelve una expresión SQL limpia.

```sql
{{ clean_text('name') }} AS name
{{ clean_text('location') }} AS location
{{ clean_text('country') }} AS country