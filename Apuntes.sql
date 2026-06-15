-- ============================================================
-- GUÍA DE REFERENCIA SQL (PostgreSQL)
-- Autor: Daniel Villalobos
-- Última actualización: 2026-06-10
-- ============================================================


-- ============================================================
-- 1. ORDEN LÓGICO DE EJECUCIÓN
-- ============================================================
-- Aunque se ESCRIBE en este orden:
--   SELECT → FROM → WHERE → GROUP BY → HAVING → ORDER BY → LIMIT
-- Se EJECUTA en este orden:
--   1. FROM      → ¿De qué tabla saco datos?
--   2. WHERE     → ¿Qué filas descarto ANTES de agrupar?
--   3. GROUP BY  → ¿Agrupo algo en cubetas?
--   4. HAVING    → ¿Descarto grupos enteros DESPUÉS de agrupar?
--   5. SELECT    → ¿Qué columnas y cálculos quiero ver?
--   6. ORDER BY  → ¿Cómo ordeno el resultado?
--   7. LIMIT     → ¿Cuántas filas finales me quedo?
--
-- Consecuencias prácticas:
--   - WHERE no puede usar agregaciones (COUNT, SUM): aún no existen.
--   - HAVING sí puede usar agregaciones (se ejecuta después de GROUP BY).
--   - Los alias del SELECT no son visibles en WHERE, pero SÍ en ORDER BY.
--   - LIMIT sin ORDER BY puede devolver filas distintas cada vez.
-- ============================================================


-- ============================================================
-- 2. DISTINCT
-- ============================================================
-- Elimina filas duplicadas. Aplica sobre el CONJUNTO de columnas
-- del SELECT, no solo sobre la primera.

-- Valores únicos de una columna
SELECT DISTINCT nationality FROM players;

-- Valores únicos del par (nationality, team_id): cada combinación cuenta como única
SELECT DISTINCT nationality, team_id FROM players;

-- DISTINCT con NULL:
--   - SELECT DISTINCT col → muestra NULL como UNA fila más
--   - COUNT(DISTINCT col) → IGNORA los NULL completamente
-- Por eso ambas queries dan números diferentes si hay NULLs en la columna.


-- ============================================================
-- 3. DISTINCT ON (exclusivo de PostgreSQL)
-- ============================================================
-- Devuelve una fila por cada valor único de las columnas del ON,
-- permitiendo arrastrar otras columnas de la fila "ganadora".
-- El ganador se decide por el ORDER BY.
--
-- REGLA CRÍTICA: el ORDER BY DEBE empezar con las columnas del ON,
-- y después viene el criterio para elegir al ganador.

-- Futbolista mejor pagado por equipo
SELECT DISTINCT ON (team_id) team_id, name, salary
FROM players
WHERE salary IS NOT NULL
ORDER BY team_id, salary DESC;

-- Producto más barato por categoría
SELECT DISTINCT ON (category_id) category_id, name, price
FROM products
ORDER BY category_id, price ASC;

-- IMPORTANTE: el ORDER BY del DISTINCT ON NO es para "presentar"
-- el resultado, es para DECIDIR quién gana de cada grupo.
-- Para ordenar el resultado de forma diferente, envuelve en subquery:
SELECT * FROM (
    SELECT DISTINCT ON (category_id) category_id, name, price
    FROM products
    ORDER BY category_id, price ASC
) sub
ORDER BY price ASC;


-- ============================================================
-- 4. AGGREGATE FUNCTIONS
-- ============================================================
-- Funciones que toman MUCHAS FILAS y las colapsan en UN solo valor.
-- Sin GROUP BY: toda la tabla = 1 cubeta = 1 fila de resultado.
-- Con GROUP BY: 1 cubeta por valor único = N filas de resultado.

-- Las 5 más usadas:
--   COUNT  → cuenta filas
--   SUM    → suma valores
--   AVG    → promedia valores
--   MAX    → valor más grande
--   MIN    → valor más pequeño

-- Ejemplo combinado: resumen de salarios
SELECT
    MAX(salary)              AS richest,
    MIN(salary)              AS poorest,
    COUNT(id)                AS total,
    ROUND(AVG(salary), 2)    AS sueldo_promedio,
    SUM(salary)              AS suma_sueldos,
    MAX(birth_date)          AS eldest
FROM players;

-- REGLA: si en el SELECT hay una función de agregación,
-- las demás columnas deben estar en GROUP BY o también ser agregaciones.
-- Esto FALLA:
--   SELECT COUNT(DISTINCT brand), name FROM products;
-- Porque name tiene N valores y COUNT colapsa todo en 1 fila.

-- Aggregate vs escalar (diferencia clave):
--   AGGREGATE (SUM, AVG, etc.) → muchas filas in, una fila out
--   ESCALAR (ROUND, UPPER, EXTRACT) → una fila in, una fila out


-- ============================================================
-- 5. COUNT (variantes importantes)
-- ============================================================
-- COUNT(*)            → cuenta TODAS las filas (incluye NULLs)
-- COUNT(col)          → cuenta filas donde col NO es NULL
-- COUNT(DISTINCT col) → cuenta valores únicos no nulos de col

SELECT COUNT(*) FROM players;
SELECT COUNT(DISTINCT team_id) FROM players;
SELECT COUNT(DISTINCT player_id) FROM goals WHERE goal_type = 'penalty';

-- IMPORTANTE en LEFT JOINs:
--   COUNT(*) → cuenta 1 incluso si la fila derecha es NULL (no recomendado)
--   COUNT(tabla_derecha.id) → cuenta 0 cuando no hay match (correcto)


-- ============================================================
-- 6. GROUP BY
-- ============================================================
-- Arma "cubetas" de filas según las columnas indicadas y aplica
-- las funciones de agregación DENTRO de cada cubeta.
-- Una fila de resultado = una cubeta.

-- Nacionalidades distintas por equipo
SELECT team_id, COUNT(DISTINCT nationality) AS nacionalidades
FROM players
WHERE team_id IS NOT NULL
GROUP BY team_id
ORDER BY nacionalidades DESC;

-- Promedio de salario por nacionalidad y posición
SELECT nationality, position, ROUND(AVG(salary), 2) AS sueldo_promedio
FROM players 
WHERE salary IS NOT NULL 
GROUP BY nationality, position 
ORDER BY nationality;

-- Sin GROUP BY toda la tabla = 1 cubeta = 1 fila de resultado
-- Con GROUP BY col → N cubetas = N filas de resultado


-- ============================================================
-- 7. HAVING (filtrar grupos)
-- ============================================================
-- HAVING es como WHERE, pero para filtrar GRUPOS en vez de filas.
-- Se usa DESPUÉS de GROUP BY.
--
-- WHERE  → filtra FILAS antes de agrupar (no puede usar agregaciones)
-- HAVING → filtra GRUPOS después de agrupar (sí puede usar agregaciones)

-- Equipos con más de 3 jugadores
SELECT team_id, COUNT(id) AS total_jugadores
FROM players
GROUP BY team_id
HAVING COUNT(id) > 3;

-- Nacionalidades con salario total > 200k
SELECT nationality, SUM(salary) AS total
FROM players
WHERE salary IS NOT NULL
GROUP BY nationality
HAVING SUM(salary) > 200000
ORDER BY total DESC;

-- REGLA MENTAL:
--   ¿La condición usa una función de agregación? → HAVING
--   ¿No? → WHERE


-- ============================================================
-- 8. ORDER BY
-- ============================================================
-- Se ejecuta al final. Acepta múltiples columnas con prioridad.

-- Primero por equipo, luego por salario (ambos descendente)
SELECT name, salary, team_id 
FROM players 
ORDER BY team_id DESC, salary DESC;

-- ORDER BY con NULLs:
--   ASC default  → NULLs al FINAL
--   DESC default → NULLs al PRINCIPIO  ← causa de bugs en DISTINCT ON
-- Para controlar:
--   ORDER BY col DESC NULLS LAST
--   ORDER BY col ASC NULLS FIRST


-- ============================================================
-- 9. LIMIT
-- ============================================================
-- Recorta el resultado a N filas. Va siempre al final.
-- Si no hay ORDER BY, el motor elige las filas arbitrariamente.

SELECT * FROM players ORDER BY salary DESC LIMIT 5;


-- ============================================================
-- 10. BETWEEN
-- ============================================================
-- Rango INCLUSIVO en ambos extremos. Equivale a: col >= X AND col <= Y

-- ✅ Úsalo con números enteros, decimales, y DATE (sin hora)
SELECT * FROM products WHERE price BETWEEN 100 AND 1000;

-- ❌ NO LO USES con TIMESTAMP. Una fecha sin hora se interpreta
-- como 00:00:00, así que BETWEEN '2024-01-01' AND '2024-12-31'
-- deja fuera los registros del 31/12 después de medianoche.
--
-- Mejor patrón para fechas:
--   col >= 'inicio' AND col < 'fin+1'
SELECT * FROM orders 
WHERE order_date >= '2024-01-01' AND order_date < '2025-01-01';


-- ============================================================
-- 11. IN / NOT IN
-- ============================================================
-- Pertenencia (o no) a un conjunto. Más legible que muchos OR.

SELECT * FROM products WHERE brand IN ('Apple', 'Nike');
SELECT * FROM products WHERE brand NOT IN ('Nike');


-- ============================================================
-- 12. LIKE / ILIKE
-- ============================================================
-- Pattern matching con texto.
--   LIKE  → case-sensitive (distingue mayúsculas)
--   ILIKE → case-insensitive (solo PostgreSQL)
--
-- Comodines:
--   %  → cero o más caracteres
--   _  → exactamente UN carácter

-- Empieza con M (mayúscula)
SELECT * FROM products WHERE name LIKE 'M%';

-- Termina en 'jeans' (cualquier caso)
SELECT * FROM products WHERE name ILIKE '%jeans';

-- Contiene 'pro' en cualquier parte (cualquier caso)
SELECT * FROM products WHERE name ILIKE '%pro%';

-- Un carácter desconocido al inicio (matchea Cheryl, Sherri, etc.)
-- WHERE name LIKE '_her%'


-- ============================================================
-- 13. JOINS: panorama general
-- ============================================================
-- Combinan tablas HORIZONTALMENTE (filas con más columnas).
-- A diferencia de UNION que combina VERTICALMENTE.
--
-- Tipos y qué conservan:
--   INNER JOIN       → solo filas con match en ambas tablas
--   LEFT JOIN        → todas las filas de la izquierda + matches de la derecha
--   RIGHT JOIN       → todas las filas de la derecha + matches de la izquierda (raro)
--   FULL OUTER JOIN  → todas las filas de ambas, con NULLs donde no hay match
--   SELF JOIN        → joinear una tabla consigo misma (con dos aliases)
--
-- Sintaxis general:
--   SELECT cols
--   FROM tabla_a a
--   [TIPO] JOIN tabla_b b ON a.col = b.col;
--
-- Nota: en PostgreSQL "JOIN" sin prefijo = "INNER JOIN".


-- ============================================================
-- 14. INNER JOIN
-- ============================================================
-- Solo trae filas donde AMBAS tablas tienen correspondencia.

-- Jugadores con el nombre de su equipo (solo los que tienen equipo)
SELECT p.name AS player, t.name AS team
FROM players p
INNER JOIN teams t ON t.id = p.team_id;

-- Joinear 3 tablas: jugadores con goles y partidos
SELECT p.name, g.minute, g.goal_type, DATE(m.match_date) AS fecha
FROM players p
INNER JOIN goals   g ON g.player_id = p.id
INNER JOIN matches m ON m.id = g.match_id;

-- DOBLE JOIN a la MISMA tabla (con dos aliases distintos):
-- útil cuando una tabla tiene 2 FKs apuntando a la misma tabla destino.
SELECT 
    m.stadium,
    home_team.name AS local,
    away_team.name AS visitante,
    CONCAT(m.home_score, ' - ', m.away_score) AS resultado
FROM matches m
INNER JOIN teams home_team ON m.home_team_id = home_team.id
INNER JOIN teams away_team ON m.away_team_id = away_team.id
WHERE m.stadium = 'Camp Nou';


-- ============================================================
-- 15. LEFT JOIN (y patrón de huérfanos)
-- ============================================================
-- Trae TODAS las filas de la tabla izquierda, tengan o no match.
-- Donde no hay match, las columnas de la derecha salen como NULL.
--
-- PREGUNTA CLAVE: "¿Cuál es mi tabla principal?" → esa va a la izquierda.

-- Todos los jugadores con su equipo (free agents salen con team = NULL)
SELECT p.name AS player, t.name AS team
FROM players p
LEFT JOIN teams t ON t.id = p.team_id;

-- PATRÓN ESTRELLA: detectar huérfanos (filas que no tienen correspondencia)
-- "Trae todos los X que NO tienen Y"
SELECT p.name
FROM players p
LEFT JOIN teams t ON t.id = p.team_id
WHERE t.id IS NULL;
-- Útil para: clientes sin pedidos, productos no vendidos, equipos sin jugadores, etc.

-- TRAMPA COMÚN: filtrar columnas de la tabla derecha en WHERE convierte
-- el LEFT JOIN en un INNER JOIN silenciosamente.
-- Para evitarlo, pon ese filtro en el ON, no en el WHERE:
SELECT p.name, t.name
FROM players p
LEFT JOIN teams t ON t.id = p.team_id AND t.country = 'Spain';


-- ============================================================
-- 16. FULL OUTER JOIN
-- ============================================================
-- Trae TODAS las filas de AMBAS tablas, con NULL donde falte el match.
-- Es la unión de LEFT JOIN + RIGHT JOIN.
--
-- Uso principal: detectar HUECOS en ambas direcciones (auditorías,
-- reconciliaciones entre sistemas, migraciones).

-- Todo combinado (intersección + huérfanos de ambos lados)
SELECT p.name AS player, t.name AS team
FROM players p
FULL OUTER JOIN teams t ON p.team_id = t.id;

-- PATRÓN DE GAPS: solo los huérfanos de ambos lados
SELECT p.name AS jugador_sin_equipo, t.name AS equipo_sin_jugadores
FROM players p
FULL OUTER JOIN teams t ON p.team_id = t.id
WHERE p.id IS NULL OR t.id IS NULL;

-- También funciona joinear por columnas de texto, no solo por id:
SELECT m.stadium AS estadio_match, t.stadium AS estadio_equipo
FROM teams t
FULL OUTER JOIN matches m ON m.stadium = t.stadium
WHERE m.id IS NULL OR t.id IS NULL;

-- TRAMPA: filtrar en WHERE columnas de cualquier lado con = elimina
-- los huérfanos de ese lado y arruina el comportamiento OUTER.


-- ============================================================
-- 17. SELF JOIN (joinear una tabla consigo misma)
-- ============================================================
-- Cuando una tabla tiene una FK que apunta a sí misma (jerarquías,
-- relaciones internas), se joinea consigo misma con DOS ALIASES.

-- Cada jugador con el nombre de su mentor (mentor_id apunta a players.id)
SELECT 
    p.name AS player,
    mentor.name AS mentor_name
FROM players p
LEFT JOIN players mentor ON p.mentor_id = mentor.id;

-- Usa LEFT JOIN si los que NO tienen mentor también deben aparecer.
-- Usa INNER JOIN si solo quieres los que SÍ tienen mentor.


-- ============================================================
-- 18. RIGHT JOIN (mencionar, evitar usar)
-- ============================================================
-- Espejo de LEFT JOIN: conserva todas las filas de la tabla DERECHA.
-- En producción casi nadie lo usa: se reescribe como LEFT JOIN
-- intercambiando las tablas.
--
-- Estas dos queries dan EL MISMO resultado:
--   SELECT * FROM a RIGHT JOIN b ON a.id = b.id;
--   SELECT * FROM b LEFT JOIN a ON a.id = b.id;
--
-- Reconócelo en código ajeno, pero úsalo solo si tienes razón fuerte.


-- ============================================================
-- 19. COALESCE
-- ============================================================
-- Devuelve el primer argumento NO NULL de la lista.
-- Si todos son NULL, devuelve NULL.

SELECT COALESCE(NULL, 'hola', 'mundo');   -- 'hola'
SELECT COALESCE(NULL, NULL, 'tercero');   -- 'tercero'

-- Usos típicos:
--   1. Valor por defecto cuando una columna puede ser NULL.
--   2. Unificar columnas después de OUTER JOINs.
--   3. Blindar operaciones aritméticas contra NULLs.
--   4. Cadenas de fallback en textos.

-- Valor por defecto
SELECT name, COALESCE(salary, 0) AS salary FROM players;

-- Unificar después de FULL OUTER JOIN
SELECT COALESCE(p.name, t.name) AS entidad
FROM players p
FULL OUTER JOIN teams t ON p.team_id = t.id;

-- Blindar suma contra NULLs
SELECT COALESCE(salary, 0) + COALESCE(bonus, 0) AS total FROM players;


-- ============================================================
-- 20. UNION / UNION ALL
-- ============================================================
-- Combinan resultados VERTICALMENTE (apilan filas, no columnas).
-- Requieren misma cantidad de columnas y tipos compatibles.
-- Los alias se toman de la primera query.
--
-- UNION     → elimina duplicados (más lento)
-- UNION ALL → mantiene duplicados (más rápido, USAR POR DEFECTO)

-- Lista combinada con etiqueta de origen
SELECT name, 'Player' AS rol FROM players
UNION ALL
SELECT name, 'Coach' AS rol FROM coaches
ORDER BY rol, name;

-- Deduplicar nacionalidades de ambas tablas
SELECT nationality FROM players
UNION
SELECT nationality FROM coaches;

-- ORDER BY va al FINAL, aplicado al resultado combinado.

-- Diferencia entre UNION y JOIN:
--   UNION → combina VERTICALMENTE (más filas, misma estructura)
--   JOIN  → combina HORIZONTALMENTE (mismas filas, más columnas)


-- ============================================================
-- 21. CONCATENAR TEXTO
-- ============================================================
-- En PostgreSQL hay dos formas:

-- Operador || (estándar SQL)
SELECT home_score || ' - ' || away_score AS resultado FROM matches;
-- Con NULL: cualquier NULL hace que TODO el resultado sea NULL.

-- Función CONCAT() (más robusta con NULLs)
SELECT CONCAT(home_score, ' - ', away_score) AS resultado FROM matches;
-- Con NULL: ignora los NULL y concatena el resto.

-- NOTA: el operador + es para SUMA aritmética en PostgreSQL,
-- NO sirve para concatenar (eso es SQL Server).


-- ============================================================
-- 22. FECHAS Y TIMESTAMPS
-- ============================================================

-- Funciones básicas de fecha/hora actual:
SELECT NOW();             -- timestamp actual con timezone
SELECT CURRENT_DATE;      -- solo fecha actual
SELECT CURRENT_TIME;      -- solo hora actual
SELECT TIMEOFDAY();       -- timestamp en texto (con timezone)
SHOW TIMEZONE;            -- timezone actual del servidor

-- EXTRACT: saca subcomponentes de una fecha (YEAR, MONTH, DAY, etc.)
SELECT EXTRACT(YEAR FROM order_date) AS año FROM orders;
SELECT * FROM orders WHERE EXTRACT(YEAR FROM order_date) = 2025;

-- Partes disponibles:
--   YEAR, MONTH, DAY, HOUR, MINUTE, QUARTER, WEEK
--   DOW (día semana 0=domingo), ISODOW (1=lunes,7=domingo), DOY (día del año)

-- AGE: calcula diferencia entre fechas. Devuelve INTERVAL (years/months/days).
SELECT name, AGE(birth_date) FROM players;            -- edad hasta hoy
SELECT AGE('2026-06-15', '2000-07-12');               -- diferencia entre 2 fechas

-- Para obtener solo años (entero):
SELECT name, EXTRACT(YEAR FROM AGE(birth_date)) AS edad FROM players;

-- IMPORTANTE: distinguir
--   EXTRACT(YEAR FROM birth_date)         → año de nacimiento (2000)
--   EXTRACT(YEAR FROM AGE(birth_date))    → edad cumplida (25)

-- TO_CHAR: convierte fechas o números a TEXTO FORMATEADO.
SELECT TO_CHAR(order_date, 'YYYY-MM-DD');     -- '2024-01-15'
SELECT TO_CHAR(order_date, 'DD/MM/YYYY');     -- '15/01/2024'
SELECT TO_CHAR(order_date, 'Month YYYY');     -- 'January 2024'
SELECT TO_CHAR(price, '$999,999.99');         -- '$2,499.00'

-- USO CON FECHAS (recordatorio):
--   Para rangos contiguos (todo un año/mes) → usa >= y 
--     order_date >= '2025-01-01' AND order_date < '2026-01-01'
--   Para patrones recurrentes (cualquier marzo, lunes) → usa EXTRACT
--     EXTRACT(MONTH FROM order_date) = 3
--   LIKE con fechas casteadas a texto → desaconsejado (no usa índices).
