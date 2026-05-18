{% docs silver_formula1__stg__drivers %}

Modelo staging de pilotos con nombres corregidos y código de piloto generado.

{% enddocs %}

{% docs silver_formula1__stg__drivers__id_driver %}

Identificador único del piloto.

{% enddocs %}

{% docs silver_formula1__stg__drivers__ref_driver %}

Referencia textual del piloto.

{% enddocs %}

{% docs silver_formula1__stg__drivers__number %}

Número del piloto.

{% enddocs %}

{% docs silver_formula1__stg__drivers__code %}

Código abreviado del piloto.

{% enddocs %}

{% docs silver_formula1__stg__drivers__forename %}

Nombre del piloto.

{% enddocs %}

{% docs silver_formula1__stg__drivers__surname %}

Apellido del piloto.

{% enddocs %}

{% docs silver_formula1__stg__drivers__dob %}

Fecha de nacimiento del piloto.

{% enddocs %}

{% docs silver_formula1__stg__drivers__nationality %}

Nacionalidad del piloto.

{% enddocs %}

{% docs silver_formula1__stg__drivers__load_timestamp %}

Fecha y hora de carga del registro en Bronze.

{% enddocs %}

{% docs silver_formula1__stg__drivers__country_of_residence %}

Residencia del piloto.

{% enddocs %}

{% docs silver_formula1__stg__circuits %}

Modelo staging de circuitos con limpieza de texto y altitud corregida.

{% enddocs %}

{% docs silver_formula1__stg__circuits__id_circuit %}

Identificador único del circuito.

{% enddocs %}

{% docs silver_formula1__stg__circuits__ref_circuit %}

Referencia textual del circuito.

{% enddocs %}

{% docs silver_formula1__stg__circuits__name %}

Nombre del circuito.

{% enddocs %}

{% docs silver_formula1__stg__circuits__location %}

Localización del circuito.

{% enddocs %}

{% docs silver_formula1__stg__circuits__country %}

País del circuito.

{% enddocs %}

{% docs silver_formula1__stg__circuits__latitude %}

Latitud del circuito.

{% enddocs %}

{% docs silver_formula1__stg__circuits__longitude %}

Longitud del circuito.

{% enddocs %}

{% docs silver_formula1__stg__circuits__altitude %}

Altitud del circuito, corregida desde el seed cuando falta en Bronze.

{% enddocs %}

{% docs silver_formula1__stg__circuits__load_timestamp %}

Fecha y hora de carga del registro en Bronze.

{% enddocs %}

{% docs silver_formula1__stg__status %}

Modelo staging de estados de carrera normalizados a partir del campo textual STATUS.

{% enddocs %}

{% docs silver_formula1__stg__status__id_status %}

Identificador hash MD5 generado a partir del texto normalizado del status.

{% enddocs %}

{% docs silver_formula1__stg__status__status %}

Estado final del piloto en carrera.

{% enddocs %}

{% docs silver_formula1__stg__races %}

Modelo staging de carreras de Fórmula 1.

{% enddocs %}

{% docs silver_formula1__stg__races__id_race %}

Identificador único de la carrera.

{% enddocs %}

{% docs silver_formula1__stg__races__round %}

Número de ronda dentro de la temporada.

{% enddocs %}

{% docs silver_formula1__stg__races__id_circuit %}

Identificador del circuito donde se celebra la carrera.

{% enddocs %}

{% docs silver_formula1__stg__races__name %}

Nombre del Gran Premio.

{% enddocs %}

{% docs silver_formula1__stg__races__date %}

Fecha de la carrera.

{% enddocs %}

{% docs silver_formula1__stg__races__time %}

Hora de celebración de la carrera.

{% enddocs %}

{% docs silver_formula1__stg__races__load_timestamp %}

Fecha y hora de carga del registro en Bronze.

{% enddocs %}

{% docs silver_formula1__stg__constructors %}

Modelo staging de constructores de Fórmula 1.

{% enddocs %}

{% docs silver_formula1__stg__constructors__id_constructor %}

Identificador único del constructor.

{% enddocs %}

{% docs silver_formula1__stg__constructors__ref_constructor %}

Referencia textual del constructor.

{% enddocs %}

{% docs silver_formula1__stg__constructors__name %}

Nombre del constructor.

{% enddocs %}

{% docs silver_formula1__stg__constructors__nationality %}

Nacionalidad del constructor.

{% enddocs %}

{% docs silver_formula1__stg__constructors__load_timestamp %}

Fecha y hora de carga del registro en Bronze.

{% enddocs %}

{% docs silver_formula1__stg__constructor_results %}

Modelo staging de resultados de constructores por carrera.

{% enddocs %}

{% docs silver_formula1__stg__constructor_results__id_constructor_results %}

Identificador único del resultado del constructor.

{% enddocs %}

{% docs silver_formula1__stg__constructor_results__id_race %}

Identificador de la carrera.

{% enddocs %}

{% docs silver_formula1__stg__constructor_results__id_constructor %}

Identificador del constructor.

{% enddocs %}

{% docs silver_formula1__stg__constructor_results__points %}

Puntos obtenidos por el constructor en la carrera.

{% enddocs %}

{% docs silver_formula1__stg__constructor_results__status %}

Estado asociado al resultado del constructor.

{% enddocs %}

{% docs silver_formula1__stg__constructor_results__load_timestamp %}

Fecha y hora de carga del registro en Bronze.

{% enddocs %}

{% docs silver_formula1__stg__qualifying %}

Modelo staging de resultados de clasificación por carrera y piloto.

{% enddocs %}

{% docs silver_formula1__stg__qualifying__id_qualify %}

Identificador único del registro de clasificación.

{% enddocs %}

{% docs silver_formula1__stg__qualifying__id_race %}

Identificador de la carrera.

{% enddocs %}

{% docs silver_formula1__stg__qualifying__id_driver %}

Identificador del piloto.

{% enddocs %}

{% docs silver_formula1__stg__qualifying__id_constructor %}

Identificador del constructor.

{% enddocs %}

{% docs silver_formula1__stg__qualifying__number %}

Número del piloto o monoplaza en clasificación.

{% enddocs %}

{% docs silver_formula1__stg__qualifying__position %}

Posición obtenida en clasificación.

{% enddocs %}

{% docs silver_formula1__stg__qualifying__q1 %}

Tiempo registrado en Q1.

{% enddocs %}

{% docs silver_formula1__stg__qualifying__q2 %}

Tiempo registrado en Q2.

{% enddocs %}

{% docs silver_formula1__stg__qualifying__q3 %}

Tiempo registrado en Q3.

{% enddocs %}

{% docs silver_formula1__stg__qualifying__load_timestamp %}

Fecha y hora de carga del registro en Bronze.

{% enddocs %}

{% docs silver_formula1__stg__driver_standings %}

Modelo staging de clasificación acumulada de pilotos por carrera.

{% enddocs %}

{% docs silver_formula1__stg__driver_standings__driver_standings_id %}

Identificador único del registro de clasificación de pilotos.

{% enddocs %}

{% docs silver_formula1__stg__driver_standings__id_race %}

Identificador de la carrera tras la que se calcula la clasificación.

{% enddocs %}

{% docs silver_formula1__stg__driver_standings__id_driver %}

Identificador del piloto.

{% enddocs %}

{% docs silver_formula1__stg__driver_standings__points %}

Puntos acumulados del piloto.

{% enddocs %}

{% docs silver_formula1__stg__driver_standings__position %}

Posición acumulada del piloto en el campeonato.

{% enddocs %}

{% docs silver_formula1__stg__driver_standings__position_text %}

Posición acumulada del piloto en formato texto.

{% enddocs %}

{% docs silver_formula1__stg__driver_standings__wins %}

Victorias acumuladas del piloto.

{% enddocs %}

{% docs silver_formula1__stg__driver_standings__load_timestamp %}

Fecha y hora de carga del registro en Bronze.

{% enddocs %}

{% docs silver_formula1__stg__constructors_standings %}

Modelo staging de clasificación acumulada de constructores por carrera.

{% enddocs %}

{% docs silver_formula1__stg__constructors_standings__id_constructor_standings %}

Identificador único del registro de clasificación del constructor.

{% enddocs %}

{% docs silver_formula1__stg__constructors_standings__id_race %}

Identificador de la carrera asociada a la clasificación del constructor.

{% enddocs %}

{% docs silver_formula1__stg__constructors_standings__id_constructor %}

Identificador del constructor o escudería.

{% enddocs %}

{% docs silver_formula1__stg__constructors_standings__points %}

Puntos acumulados del constructor hasta esa carrera.

{% enddocs %}

{% docs silver_formula1__stg__constructors_standings__position %}

Posición del constructor en la clasificación acumulada.

{% enddocs %}

{% docs silver_formula1__stg__constructors_standings__position_text %}

Posición del constructor en formato texto.

{% enddocs %}

{% docs silver_formula1__stg__constructors_standings__wins %}

Número de victorias acumuladas del constructor hasta esa carrera.

{% enddocs %}

{% docs silver_formula1__stg__constructors_standings__load_timestamp %}

Fecha y hora de carga del registro en Bronze.

{% enddocs %}

{% docs silver_formula1__stg__pitstops %}

Modelo staging de paradas en boxes por carrera y piloto.

{% enddocs %}

{% docs silver_formula1__stg__pitstops__id_race %}

Identificador de la carrera.

{% enddocs %}

{% docs silver_formula1__stg__pitstops__id_driver %}

Identificador del piloto.

{% enddocs %}

{% docs silver_formula1__stg__pitstops__stop %}

Número de parada del piloto en la carrera.

{% enddocs %}

{% docs silver_formula1__stg__pitstops__lap %}

Vuelta en la que se realiza la parada.

{% enddocs %}

{% docs silver_formula1__stg__pitstops__time %}

Hora o momento registrado de la parada.

{% enddocs %}

{% docs silver_formula1__stg__pitstops__duration %}

Duración de la parada en formato texto.

{% enddocs %}

{% docs silver_formula1__stg__pitstops__milliseconds %}

Duración de la parada en milisegundos.

{% enddocs %}

{% docs silver_formula1__stg__pitstops__load_timestamp %}

Fecha y hora de carga del registro en Bronze.

{% enddocs %}

{% docs silver_formula1__stg__lap_times %}

Modelo staging de tiempos por vuelta por carrera y piloto.

{% enddocs %}

{% docs silver_formula1__stg__lap_times__id_race %}

Identificador de la carrera.

{% enddocs %}

{% docs silver_formula1__stg__lap_times__id_driver %}

Identificador del piloto.

{% enddocs %}

{% docs silver_formula1__stg__lap_times__lap %}

Número de vuelta.

{% enddocs %}

{% docs silver_formula1__stg__lap_times__position %}

Posición del piloto en esa vuelta.

{% enddocs %}

{% docs silver_formula1__stg__lap_times__time %}

Tiempo de vuelta en formato texto.

{% enddocs %}

{% docs silver_formula1__stg__lap_times__milliseconds %}

Tiempo de vuelta en milisegundos.

{% enddocs %}

{% docs silver_formula1__stg__lap_times__load_timestamp %}

Fecha y hora de carga del registro en Bronze.

{% enddocs %}

{% docs silver_formula1__stg__results %}

Modelo Silver de resultados de carrera. Enriquece los resultados base con el identificador de estado normalizado desde stg__status.

{% enddocs %}

{% docs silver_formula1__stg__results__id_result %}

Identificador único del resultado.

{% enddocs %}

{% docs silver_formula1__stg__results__id_race %}

Identificador de la carrera asociada al resultado.

{% enddocs %}

{% docs silver_formula1__stg__results__id_driver %}

Identificador del piloto asociado al resultado.

{% enddocs %}

{% docs silver_formula1__stg__results__id_constructor %}

Identificador del constructor asociado al resultado.

{% enddocs %}

{% docs silver_formula1__stg__results__id_status %}

Identificador del estado final del resultado.

{% enddocs %}

{% docs silver_formula1__stg__results__number %}

Número del piloto o coche en la carrera.

{% enddocs %}

{% docs silver_formula1__stg__results__grid %}

Posición de salida en parrilla.

{% enddocs %}

{% docs silver_formula1__stg__results__position %}

Posición final del piloto.

{% enddocs %}

{% docs silver_formula1__stg__results__position_text %}

Representación textual de la posición final.

{% enddocs %}

{% docs silver_formula1__stg__results__position_order %}

Orden final de clasificación del piloto.

{% enddocs %}

{% docs silver_formula1__stg__results__points %}

Puntos obtenidos por el piloto en la carrera.

{% enddocs %}

{% docs silver_formula1__stg__results__laps %}

Número de vueltas completadas.

{% enddocs %}

{% docs silver_formula1__stg__results__time %}

Tiempo final registrado en formato textual.

{% enddocs %}

{% docs silver_formula1__stg__results__milliseconds %}

Tiempo final expresado en milisegundos.

{% enddocs %}

{% docs silver_formula1__stg__results__fastest_lap %}

Número de la vuelta rápida del piloto.

{% enddocs %}

{% docs silver_formula1__stg__results__rank %}

Ranking asociado a la vuelta rápida.

{% enddocs %}

{% docs silver_formula1__stg__results__fastest_lap_time %}

Tiempo de la vuelta rápida.

{% enddocs %}

{% docs silver_formula1__stg__results__fastest_lap_speed %}

Velocidad de la vuelta rápida.

{% enddocs %}

{% docs silver_formula1__stg__results__load_timestamp %}

Fecha y hora de carga del registro.

{% enddocs %}
