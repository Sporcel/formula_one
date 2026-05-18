# Formula 1 Project

Proyecto de ingeniería de datos y analítica basado en datos históricos de Fórmula 1.

## Objetivo

Construir un pipeline de datos por capas usando dbt, desde datos crudos en bronze hasta modelos limpios en silver y modelos analíticos en gold/marts.

## Arquitectura

El proyecto sigue una arquitectura por capas:

### Bronze

Capa de datos crudos. Los datos se cargan manteniendo la estructura original de la fuente.

### Silver

Capa de limpieza, estandarización y tipado. En esta capa se aplican reglas como:

- renombrado de columnas
- conversión de tipos
- limpieza de valores nulos representados como texto
- limpieza de problemas de codificación
- estandarización de nombres

### Gold / Marts

Capa analítica orientada a reporting y BI. Aquí se construirán dimensiones y tablas de hechos.

## Convenciones del proyecto

### Nombres de modelos

Los modelos base de silver siguen el patrón:

```text
base__nombre_tabla.sql