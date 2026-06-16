Ejercicios de Subqueries
Usa EYTraining (extendida).
1. Trae los jugadores cuyo salario sea mayor al promedio de todos los salarios. Muestra nombre y salario, ordenado de mayor a menor.
2. Trae el jugador (o jugadores) con el salario máximo de toda la base. Usa subquery con MAX, no ORDER BY ... LIMIT 1.
3. Trae los nombres de los jugadores que pertenecen a equipos de la Premier League. Hazlo con subquery (sin JOIN).
4. Trae los nombres de los equipos que no tienen jugadores asignados. Hazlo con subquery (sin LEFT JOIN).
5. Trae los nombres de equipos cuyo promedio de salario de jugadores supere los 130,000.
6. Para cada jugador, muestra: nombre, salario, y una columna diferencia_vs_promedio que sea su salario menos el promedio general de salarios.
7. Trae los jugadores cuyo salario sea igual al salario máximo de su equipo. Pista: subquery correlacionada (la interna referencia la externa).
8. Reto: trae los nombres de los jugadores cuyo salario sea mayor al promedio de su propio equipo (no al promedio global). Subquery correlacionada con AVG.
