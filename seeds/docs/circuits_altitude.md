{% docs circuits_altitude %}

# circuits_altitude

Seed auxiliar utilizado para completar la altitud de los circuitos de Fórmula 1.

Este archivo contiene una relación entre cada circuito y su altitud asociada. Se utiliza como tabla de apoyo para enriquecer la información de `BASE__CIRCUITS` en la capa silver.

## Estructura del seed

| Columna | Descripción |
|---|---|
| `id_circuit` | Identificador único del circuito. |
| `alt` | Altitud del circuito. |

## Uso dentro del proyecto

Este seed puede utilizarse en el modelo `base__circuits` para sustituir, completar o validar el campo de altitud original procedente de bronze.

```sql
LEFT JOIN {{ ref('circuits_altitude') }} altitude
    ON circuits.id_circuit = altitude.id_circuit
```

## Reglas de calidad

- `id_circuit` no debe ser nulo.
- `id_circuit` debe ser único.


{% enddocs %}