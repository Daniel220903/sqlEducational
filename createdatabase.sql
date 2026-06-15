-- ============================================================
-- SCHEMA EXTENDIDO: Liga de fútbol europea para práctica SQL
-- Tablas: teams, coaches, players, matches, goals, transfers
-- ============================================================

DROP TABLE IF EXISTS transfers CASCADE;
DROP TABLE IF EXISTS goals CASCADE;
DROP TABLE IF EXISTS matches CASCADE;
DROP TABLE IF EXISTS players CASCADE;
DROP TABLE IF EXISTS coaches CASCADE;
DROP TABLE IF EXISTS teams CASCADE;

CREATE TABLE teams (
    id            SERIAL PRIMARY KEY,
    name          VARCHAR(100) NOT NULL,
    city          VARCHAR(100),
    country       VARCHAR(50),
    league        VARCHAR(50),
    founded_year  INT,
    stadium       VARCHAR(100),
    budget        NUMERIC(15,2)
);

CREATE TABLE coaches (
    id           SERIAL PRIMARY KEY,
    name         VARCHAR(100) NOT NULL,
    nationality  VARCHAR(50),
    team_id      INT REFERENCES teams(id),
    hire_date    DATE,
    salary       NUMERIC(10,2),
    titles_won   INT DEFAULT 0
);

CREATE TABLE players (
    id             SERIAL PRIMARY KEY,
    name           VARCHAR(100) NOT NULL,
    position       VARCHAR(30),
    team_id        INT REFERENCES teams(id),
    birth_date     DATE,
    nationality    VARCHAR(50),
    jersey_number  INT,
    salary         NUMERIC(10,2),
    market_value   NUMERIC(12,2),
    height_cm      INT,
    mentor_id      INT REFERENCES players(id),
    contract_until DATE
);

CREATE TABLE matches (
    id            SERIAL PRIMARY KEY,
    home_team_id  INT REFERENCES teams(id),
    away_team_id  INT REFERENCES teams(id),
    match_date    TIMESTAMP,
    home_score    INT,
    away_score    INT,
    stadium       VARCHAR(100),
    attendance    INT,
    competition   VARCHAR(50)
);

CREATE TABLE goals (
    id            SERIAL PRIMARY KEY,
    match_id      INT REFERENCES matches(id),
    player_id     INT REFERENCES players(id),
    minute        INT,
    goal_type     VARCHAR(30),
    assist_player_id INT REFERENCES players(id)
);

CREATE TABLE transfers (
    id              SERIAL PRIMARY KEY,
    player_id       INT REFERENCES players(id),
    from_team_id    INT REFERENCES teams(id),
    to_team_id      INT REFERENCES teams(id),
    transfer_date   DATE,
    transfer_fee    NUMERIC(12,2),
    transfer_type   VARCHAR(30)
);

-- ============================================================
-- TEAMS (15 equipos de varias ligas europeas)
-- ============================================================
INSERT INTO teams (name, city, country, league, founded_year, stadium, budget) VALUES
-- La Liga (España)
('Real Madrid',     'Madrid',    'Spain',   'La Liga',     1902, 'Santiago Bernabéu',     800000000),
('FC Barcelona',    'Barcelona', 'Spain',   'La Liga',     1899, 'Camp Nou',              750000000),
('Atlético Madrid', 'Madrid',    'Spain',   'La Liga',     1903, 'Metropolitano',         400000000),
('Sevilla FC',      'Sevilla',   'Spain',   'La Liga',     1890, 'Ramón Sánchez-Pizjuán', 180000000),
('Valencia CF',     'Valencia',  'Spain',   'La Liga',     1919, 'Mestalla',              150000000),
('Real Betis',      'Sevilla',   'Spain',   'La Liga',     1907, 'Benito Villamarín',     130000000),
-- Premier League (Inglaterra)
('Manchester City', 'Manchester','England', 'Premier',     1880, 'Etihad Stadium',        900000000),
('Liverpool FC',    'Liverpool', 'England', 'Premier',     1892, 'Anfield',               700000000),
('Arsenal FC',      'London',    'England', 'Premier',     1886, 'Emirates Stadium',      550000000),
-- Bundesliga (Alemania)
('Bayern Munich',   'Munich',    'Germany', 'Bundesliga',  1900, 'Allianz Arena',         800000000),
('Borussia Dortmund','Dortmund', 'Germany', 'Bundesliga',  1909, 'Signal Iduna Park',     350000000),
-- Serie A (Italia)
('Juventus',        'Turin',     'Italy',   'Serie A',     1897, 'Allianz Stadium',       450000000),
('AC Milan',        'Milan',     'Italy',   'Serie A',     1899, 'San Siro',              380000000),
-- Ligue 1 (Francia)
('Paris SG',        'Paris',     'France',  'Ligue 1',     1970, 'Parc des Princes',      700000000),
-- Equipo "fantasma" sin actividad: no tendrá jugadores ni partidos
('Olympique Lyon',  'Lyon',      'France',  'Ligue 1',     1950, 'Groupama Stadium',      NULL);

-- ============================================================
-- COACHES (uno por equipo, dos sin equipo)
-- ============================================================
INSERT INTO coaches (name, nationality, team_id, hire_date, salary, titles_won) VALUES
('Carlo Ancelotti',  'Italy',       1,    '2021-06-01', 12000000, 5),
('Xavi Hernández',   'Spain',       2,    '2021-11-08',  8000000, 2),
('Diego Simeone',    'Argentina',   3,    '2011-12-23', 20000000, 8),
('Quique Sánchez',   'Spain',       4,    '2023-10-09',  3000000, 0),
('Rubén Baraja',     'Spain',       5,    '2023-02-26',  1500000, 0),
('Manuel Pellegrini','Chile',       6,    '2020-07-15',  4500000, 1),
('Pep Guardiola',    'Spain',       7,    '2016-07-01', 25000000, 15),
('Jürgen Klopp',     'Germany',     8,    '2015-10-08', 18000000, 8),
('Mikel Arteta',     'Spain',       9,    '2019-12-20',  9000000, 2),
('Thomas Tuchel',    'Germany',    10,    '2023-03-25', 15000000, 3),
('Edin Terzić',      'Germany',    11,    '2022-05-22',  3500000, 0),
('Massimiliano A.',  'Italy',      12,    '2021-05-28',  7000000, 5),
('Stefano Pioli',    'Italy',      13,    '2019-10-09',  4500000, 1),
('Luis Enrique',     'Spain',      14,    '2023-07-05', 11000000, 3),
-- Coaches sin equipo (desempleados/agentes libres)
('José Mourinho',    'Portugal',  NULL,   NULL,         NULL,     25),
('Antonio Conte',    'Italy',     NULL,   NULL,         NULL,     5);

-- ============================================================
-- PLAYERS (60+ jugadores con varios datos sucios intencionales)
-- ============================================================
INSERT INTO players (name, position, team_id, birth_date, nationality, jersey_number, salary, market_value, height_cm, contract_until) VALUES
-- Real Madrid (1) - 8 jugadores
('Vinicius Jr',        'Forward',    1, '2000-07-12', 'Brazil',    7,  200000, 150000000, 176, '2027-06-30'),
('Jude Bellingham',    'Midfielder', 1, '2003-06-29', 'England',   5,  180000, 180000000, 186, '2029-06-30'),
('Luka Modrić',        'Midfielder', 1, '1985-09-09', 'Croatia',  10,  150000,  10000000, 172, '2025-06-30'),
('Thibaut Courtois',   'Goalkeeper', 1, '1992-05-11', 'Belgium',   1,  130000,  40000000, 199, '2026-06-30'),
('Antonio Rüdiger',    'Defender',   1, '1993-03-03', 'Germany',  22,  110000,  30000000, 190, '2026-06-30'),
('Toni Kroos',         'Midfielder', 1, '1990-01-04', 'Germany',   8,  145000,  20000000, 183, '2025-06-30'),
('Eduardo Camavinga',  'Midfielder', 1, '2002-11-10', 'France',  12,  120000,  60000000, 182, '2029-06-30'),
('Dani Carvajal',      'Defender',   1, '1992-01-11', 'Spain',     2,  100000,  15000000, 173, '2025-06-30'),
-- FC Barcelona (2) - 8 jugadores
('Robert Lewandowski', 'Forward',    2, '1988-08-21', 'Poland',    9,  200000,  20000000, 184, '2026-06-30'),
('Pedri',              'Midfielder', 2, '2002-11-25', 'Spain',     8,  120000, 100000000, 174, '2026-06-30'),
('Gavi',               'Midfielder', 2, '2004-08-05', 'Spain',     6,   90000,  90000000, 173, '2026-06-30'),
('Marc ter Stegen',    'Goalkeeper', 2, '1992-04-30', 'Germany',   1,  140000,  35000000, 187, '2028-06-30'),
('Lamine Yamal',       'Forward',    2, '2007-07-13', 'Spain',    19,   70000, 200000000, 180, '2026-06-30'),
('Ronald Araujo',      'Defender',   2, '1999-03-07', 'Uruguay',   4,  110000,  70000000, 188, '2026-06-30'),
('Frenkie de Jong',    'Midfielder', 2, '1997-05-12', 'Netherlands',21, 135000, 50000000, 180, '2026-06-30'),
('Raphinha',           'Forward',    2, '1996-12-14', 'Brazil',   11,  130000,  60000000, 176, '2027-06-30'),
-- Atlético Madrid (3) - 5 jugadores
('Antoine Griezmann',  'Forward',    3, '1991-03-21', 'France',    8,  160000,  35000000, 176, '2026-06-30'),
('Jan Oblak',          'Goalkeeper', 3, '1993-01-07', 'Slovenia', 13,  130000,  30000000, 188, '2028-06-30'),
('Koke',               'Midfielder', 3, '1992-01-08', 'Spain',     6,  100000,  10000000, 176, '2025-06-30'),
('Álvaro Morata',      'Forward',    3, '1992-10-23', 'Spain',    19,  120000,  20000000, 189, '2026-06-30'),
('Pablo Barrios',      'Midfielder', 3, '2003-06-15', 'Spain',     8,   45000,  20000000, 185, '2027-06-30'),
-- Sevilla (4) - 3 jugadores
('Lucas Ocampos',      'Forward',    4, '1994-07-12', 'Argentina', 5,   60000,  10000000, 187, '2025-06-30'),
('Ivan Rakitić',       'Midfielder', 4, '1988-03-10', 'Croatia',  10,   70000,   3000000, 184, '2025-06-30'),
('Youssef En-Nesyri',  'Forward',    4, '1997-06-01', 'Morocco',  15,   80000,  18000000, 189, '2026-06-30'),
-- Valencia (5) - 3 jugadores
('Hugo Duro',          'Forward',    5, '1999-11-10', 'Spain',     9,   40000,   8000000, 181, '2027-06-30'),
('Pepelu',             'Midfielder', 5, '1998-08-11', 'Spain',     6,   35000,  10000000, 182, '2027-06-30'),
('Mouctar Diakhaby',   'Defender',   5, '1996-12-19', 'France',    4,   45000,   6000000, 192, '2026-06-30'),
-- Real Betis (6) - 2 jugadores
('Isco',               'Midfielder', 6, '1992-04-21', 'Spain',    22,   80000,  10000000, 176, '2027-06-30'),
('Nabil Fekir',        'Midfielder', 6, '1993-07-18', 'France',    8,   70000,   8000000, 173, '2025-06-30'),
-- Manchester City (7) - 6 jugadores
('Erling Haaland',     'Forward',    7, '2000-07-21', 'Norway',    9,  250000, 180000000, 194, '2027-06-30'),
('Kevin De Bruyne',    'Midfielder', 7, '1991-06-28', 'Belgium',  17,  220000,  40000000, 181, '2025-06-30'),
('Rodri',              'Midfielder', 7, '1996-06-22', 'Spain',    16,  180000, 110000000, 191, '2027-06-30'),
('Phil Foden',         'Midfielder', 7, '2000-05-28', 'England',  47,  170000, 130000000, 171, '2027-06-30'),
('Ederson',            'Goalkeeper', 7, '1993-08-17', 'Brazil',   31,  140000,  30000000, 188, '2026-06-30'),
('Bernardo Silva',     'Midfielder', 7, '1994-08-10', 'Portugal', 20,  155000,  60000000, 173, '2026-06-30'),
-- Liverpool (8) - 5 jugadores
('Mohamed Salah',      'Forward',    8, '1992-06-15', 'Egypt',    11,  230000,  60000000, 175, '2025-06-30'),
('Virgil van Dijk',    'Defender',   8, '1991-07-08', 'Netherlands',4, 180000,  25000000, 193, '2025-06-30'),
('Alisson Becker',     'Goalkeeper', 8, '1992-10-02', 'Brazil',    1,  150000,  35000000, 191, '2027-06-30'),
('Trent Alexander-A.', 'Defender',   8, '1998-10-07', 'England',  66,  170000,  80000000, 175, '2025-06-30'),
('Darwin Núñez',       'Forward',    8, '1999-06-24', 'Uruguay',   9,  140000,  60000000, 187, '2028-06-30'),
-- Arsenal (9) - 4 jugadores
('Bukayo Saka',        'Forward',    9, '2001-09-05', 'England',   7,  180000, 130000000, 178, '2027-06-30'),
('Martin Ødegaard',    'Midfielder', 9, '1998-12-17', 'Norway',    8,  150000,  90000000, 178, '2028-06-30'),
('Declan Rice',        'Midfielder', 9, '1999-01-14', 'England',  41,  160000, 100000000, 185, '2028-06-30'),
('William Saliba',     'Defender',   9, '2001-03-24', 'France',    2,  130000,  80000000, 192, '2027-06-30'),
-- Bayern Munich (10) - 5 jugadores
('Harry Kane',         'Forward',   10, '1993-07-28', 'England',   9,  200000, 100000000, 188, '2027-06-30'),
('Joshua Kimmich',     'Midfielder',10, '1995-02-08', 'Germany',   6,  170000,  60000000, 177, '2025-06-30'),
('Jamal Musiala',      'Midfielder',10, '2003-02-26', 'Germany',  42,  140000, 130000000, 184, '2026-06-30'),
('Manuel Neuer',       'Goalkeeper',10, '1986-03-27', 'Germany',   1,  150000,  10000000, 193, '2025-06-30'),
('Leroy Sané',         'Forward',   10, '1996-01-11', 'Germany',  10,  150000,  60000000, 183, '2025-06-30'),
-- Borussia Dortmund (11) - 3 jugadores
('Marco Reus',         'Midfielder',11, '1989-05-31', 'Germany',  11,   80000,   8000000, 180, '2025-06-30'),
('Mats Hummels',       'Defender',  11, '1988-12-16', 'Germany',  15,   75000,   5000000, 191, '2025-06-30'),
('Karim Adeyemi',      'Forward',   11, '2002-01-18', 'Germany',  27,   55000,  35000000, 180, '2027-06-30'),
-- Juventus (12) - 3 jugadores
('Dušan Vlahović',     'Forward',   12, '2000-01-28', 'Serbia',    9,  130000,  70000000, 190, '2026-06-30'),
('Federico Chiesa',    'Forward',   12, '1997-10-25', 'Italy',     7,  120000,  40000000, 175, '2025-06-30'),
('Manuel Locatelli',   'Midfielder',12, '1998-01-08', 'Italy',     5,  100000,  35000000, 185, '2028-06-30'),
-- AC Milan (13) - 3 jugadores
('Rafael Leão',        'Forward',   13, '1999-06-10', 'Portugal', 10,  140000,  90000000, 188, '2028-06-30'),
('Theo Hernández',     'Defender',  13, '1997-10-06', 'France',   19,  110000,  55000000, 184, '2026-06-30'),
('Mike Maignan',       'Goalkeeper',13, '1995-07-03', 'France',   16,  100000,  35000000, 191, '2026-06-30'),
-- Paris SG (14) - 4 jugadores
('Kylian Mbappé',      'Forward',   14, '1998-12-20', 'France',    7,  300000, 180000000, 178, '2025-06-30'),
('Ousmane Dembélé',    'Forward',   14, '1997-05-15', 'France',   10,  140000,  50000000, 178, '2028-06-30'),
('Marquinhos',         'Defender',  14, '1994-05-14', 'Brazil',    5,  140000,  35000000, 183, '2028-06-30'),
('Vitinha',            'Midfielder',14, '2000-02-13', 'Portugal', 17,  100000,  50000000, 172, '2027-06-30'),
-- Free agents (jugadores sin equipo): 3 jugadores
('Mario Hermoso',      'Defender',  NULL, '1995-06-18', 'Spain',   NULL, NULL,  15000000, 184, NULL),
('Sergio Rico',        'Goalkeeper',NULL, '1993-09-01', 'Spain',   NULL, NULL,   2000000, 195, NULL),
('Eden Hazard',        'Forward',   NULL, '1991-01-07', 'Belgium', NULL, NULL,   5000000, 175, NULL);

-- Mentores (relación self-reference)
UPDATE players SET mentor_id = 3  WHERE id IN (1, 2, 7);    -- Vinicius, Bellingham, Camavinga → Modrić
UPDATE players SET mentor_id = 9  WHERE id IN (10, 11, 13); -- Pedri, Gavi, Yamal → Lewandowski
UPDATE players SET mentor_id = 17 WHERE id IN (20, 21);     -- Morata, Barrios → Griezmann
UPDATE players SET mentor_id = 30 WHERE id IN (32, 33);     -- Rodri, Foden → De Bruyne
UPDATE players SET mentor_id = 36 WHERE id = 40;            -- Núñez → Salah
UPDATE players SET mentor_id = 47 WHERE id IN (48, 49);     -- Kimmich, Musiala → Kane
UPDATE players SET mentor_id = 56 WHERE id IN (57, 58);     -- Dembélé, Marquinhos → Mbappé

-- ============================================================
-- MATCHES (30 partidos en varios años para EXTRACT y análisis temporal)
-- ============================================================
INSERT INTO matches (home_team_id, away_team_id, match_date, home_score, away_score, stadium, attendance, competition) VALUES
-- 2023
( 1,  2, '2023-09-15 21:00:00', 2, 1, 'Santiago Bernabéu',     78000, 'La Liga'),
( 3,  4, '2023-10-22 18:30:00', 1, 1, 'Metropolitano',         62000, 'La Liga'),
( 7,  8, '2023-11-25 17:30:00', 1, 1, 'Etihad Stadium',        55000, 'Premier'),
(10, 11, '2023-12-09 18:30:00', 4, 0, 'Allianz Arena',         75000, 'Bundesliga'),
-- 2024
( 2,  5, '2024-02-10 16:15:00', 3, 0, 'Camp Nou',              80000, 'La Liga'),
( 9,  7, '2024-03-31 16:30:00', 0, 0, 'Emirates Stadium',      60000, 'Premier'),
( 1,  6, '2024-04-21 21:00:00', 4, 2, 'Santiago Bernabéu',     78000, 'La Liga'),
(12, 13, '2024-04-27 20:45:00', 2, 1, 'Allianz Stadium',       40000, 'Serie A'),
( 8,  9, '2024-05-23 20:00:00', 3, 2, 'Anfield',               53000, 'Premier'),
( 4,  1, '2024-11-09 14:00:00', 0, 2, 'Ramón Sánchez-Pizjuán', 42000, 'La Liga'),
(14, 13, '2024-11-23 21:00:00', 2, 1, 'Parc des Princes',      47000, 'Champions'),
( 7, 10, '2024-12-15 17:30:00', 2, 2, 'Etihad Stadium',        55000, 'Champions'),
-- 2025
( 3,  2, '2025-01-12 21:00:00', 2, 2, 'Metropolitano',         62000, 'La Liga'),
( 5,  2, '2025-03-15 18:30:00', 1, 3, 'Mestalla',              45000, 'La Liga'),
( 8, 14, '2025-03-22 20:00:00', 1, 3, 'Anfield',               53000, 'Champions'),
(10, 12, '2025-04-08 18:30:00', 3, 1, 'Allianz Arena',         75000, 'Champions'),
( 9, 13, '2025-04-15 20:45:00', 2, 0, 'Emirates Stadium',      60000, 'Champions'),
( 1, 14, '2025-05-07 21:00:00', 1, 2, 'Santiago Bernabéu',     78000, 'Champions'),
( 1,  3, '2025-09-20 21:00:00', 1, 1, 'Santiago Bernabéu',     78000, 'La Liga'),
( 7,  8, '2025-10-12 17:30:00', 2, 1, 'Etihad Stadium',        55000, 'Premier'),
( 2, 12, '2025-10-29 21:00:00', 2, 2, 'Camp Nou',              80000, 'Champions'),
(11, 10, '2025-11-08 18:30:00', 1, 2, 'Signal Iduna Park',     81000, 'Bundesliga'),
( 6,  4, '2025-12-08 16:15:00', 2, 1, 'Benito Villamarín',     50000, 'La Liga'),
(13,  9, '2025-12-17 20:45:00', 1, 1, 'San Siro',              70000, 'Champions'),
-- 2026
( 2,  1, '2026-02-15 21:00:00', 2, 0, 'Camp Nou',              80000, 'La Liga'),
(14,  7, '2026-02-28 21:00:00', 0, 1, 'Parc des Princes',      47000, 'Champions'),
( 8, 10, '2026-03-14 17:30:00', 3, 2, 'Anfield',               53000, 'Champions'),
( 9, 11, '2026-04-02 20:00:00', 4, 1, 'Emirates Stadium',      60000, 'Champions'),
(12,  3, '2026-04-22 20:45:00', 0, 0, 'Allianz Stadium',       40000, 'Champions'),
( 1,  7, '2026-05-15 21:00:00', 3, 3, 'Santiago Bernabéu',     78000, 'Champions');

-- ============================================================
-- GOALS (~80 goles consistentes con los marcadores)
-- ============================================================
INSERT INTO goals (match_id, player_id, minute, goal_type, assist_player_id) VALUES
-- Match 1: RM 2-1 Barça
(1, 1,  23, 'open_play', 2),
(1, 2,  67, 'header',    3),
(1, 9,  89, 'penalty',   NULL),
-- Match 2: Atl 1-1 Sevilla
(2, 17, 34, 'free_kick', NULL),
(2, 22, 78, 'open_play', NULL),
-- Match 3: Man City 1-1 Liverpool
(3, 29, 45, 'open_play', 30),
(3, 36, 72, 'penalty',   NULL),
-- Match 4: Bayern 4-0 Dortmund
(4, 47, 12, 'open_play', 48),
(4, 49, 30, 'header',    47),
(4, 47, 55, 'open_play', NULL),
(4, 51, 78, 'open_play', 49),
-- Match 5: Barça 3-0 Valencia
(5, 9,  12, 'open_play', NULL),
(5, 10, 45, 'open_play', 11),
(5, 13, 88, 'open_play', NULL),
-- Match 6: Arsenal 0-0 Man City (sin goles)
-- Match 7: RM 4-2 Betis
(7, 1,  10, 'open_play', 2),
(7, 2,  25, 'open_play', NULL),
(7, 1,  50, 'penalty',   NULL),
(7, 3,  80, 'open_play', NULL),
(7, 28, 33, 'header',    NULL),
(7, 27, 70, 'penalty',   NULL),
-- Match 8: Juve 2-1 Milan
(8, 53, 22, 'open_play', NULL),
(8, 54, 60, 'header',    NULL),
(8, 56, 88, 'open_play', NULL),
-- Match 9: Liverpool 3-2 Arsenal
(9, 36, 15, 'open_play', NULL),
(9, 36, 38, 'penalty',   NULL),
(9, 40, 75, 'header',    NULL),
(9, 42, 22, 'open_play', NULL),
(9, 43, 80, 'open_play', NULL),
-- Match 10: Sevilla 0-2 RM
(10, 1,  40, 'open_play', NULL),
(10, 2,  75, 'open_play', NULL),
-- Match 11: PSG 2-1 Milan
(11, 57, 30, 'open_play', NULL),
(11, 57, 65, 'penalty',   NULL),
(11, 56, 88, 'header',    NULL),
-- Match 12: Man City 2-2 Bayern
(12, 29, 20, 'open_play', NULL),
(12, 32, 75, 'open_play', NULL),
(12, 47, 35, 'header',    NULL),
(12, 49, 80, 'open_play', NULL),
-- Match 13: Atl 2-2 Barça
(13, 17, 15, 'open_play', NULL),
(13, 19, 60, 'open_play', NULL),
(13, 9,  30, 'header',    NULL),
(13, 11, 88, 'open_play', NULL),
-- Match 14: Valencia 1-3 Barça
(14, 25, 25, 'open_play', NULL),
(14, 9,  40, 'open_play', NULL),
(14, 13, 65, 'open_play', NULL),
(14, 10, 81, 'free_kick', NULL),
-- Match 15: Liverpool 1-3 PSG
(15, 36, 20, 'open_play', NULL),
(15, 57, 35, 'open_play', NULL),
(15, 57, 60, 'open_play', NULL),
(15, 56, 80, 'open_play', NULL),
-- Match 16: Bayern 3-1 Juve
(16, 47, 25, 'open_play', NULL),
(16, 49, 50, 'open_play', NULL),
(16, 47, 75, 'penalty',   NULL),
(16, 53, 88, 'header',    NULL),
-- Match 17: Arsenal 2-0 Milan
(17, 42, 30, 'open_play', NULL),
(17, 43, 70, 'open_play', NULL),
-- Match 18: RM 1-2 PSG
(18, 1,  20, 'open_play', NULL),
(18, 57, 45, 'open_play', NULL),
(18, 57, 80, 'penalty',   NULL),
-- Match 19: RM 1-1 Atl
(19, 2,  55, 'open_play', NULL),
(19, 17, 72, 'penalty',   NULL),
-- Match 20: Man City 2-1 Liverpool
(20, 29, 22, 'open_play', NULL),
(20, 32, 70, 'open_play', NULL),
(20, 36, 88, 'open_play', NULL),
-- Match 21: Barça 2-2 Juve
(21, 9,  25, 'open_play', NULL),
(21, 10, 60, 'open_play', NULL),
(21, 53, 40, 'open_play', NULL),
(21, 54, 80, 'header',    NULL),
-- Match 22: Dortmund 1-2 Bayern
(22, 51, 35, 'open_play', NULL),
(22, 47, 60, 'open_play', NULL),
(22, 49, 88, 'open_play', NULL),
-- Match 23: Betis 2-1 Sevilla
(23, 27, 22, 'open_play', NULL),
(23, 28, 75, 'free_kick', NULL),
(23, 23, 88, 'open_play', NULL),
-- Match 24: Milan 1-1 Arsenal
(24, 54, 30, 'open_play', NULL),
(24, 42, 80, 'penalty',   NULL),
-- Match 25: Barça 2-0 RM
(25, 9,  33, 'header',    NULL),
(25, 10, 71, 'open_play', NULL),
-- Match 26: PSG 0-1 Man City
(26, 29, 60, 'open_play', NULL),
-- Match 27: Liverpool 3-2 Bayern
(27, 36, 15, 'open_play', NULL),
(27, 40, 50, 'open_play', NULL),
(27, 36, 85, 'penalty',   NULL),
(27, 47, 30, 'open_play', NULL),
(27, 49, 75, 'header',    NULL),
-- Match 28: Arsenal 4-1 Dortmund
(28, 42, 20, 'open_play', NULL),
(28, 43, 40, 'open_play', NULL),
(28, 42, 65, 'penalty',   NULL),
(28, 44, 85, 'header',    NULL),
(28, 51, 78, 'open_play', NULL),
-- Match 29: Juve 0-0 Atl (sin goles)
-- Match 30: RM 3-3 Man City
(30, 1,  18, 'open_play', NULL),
(30, 2,  40, 'open_play', NULL),
(30, 1,  88, 'penalty',   NULL),
(30, 29, 30, 'open_play', NULL),
(30, 32, 65, 'open_play', NULL),
(30, 33, 80, 'open_play', NULL);

-- ============================================================
-- TRANSFERS (15 transferencias entre equipos)
-- Útil para JOINs múltiples y subqueries
-- ============================================================
INSERT INTO transfers (player_id, from_team_id, to_team_id, transfer_date, transfer_fee, transfer_type) VALUES
( 9,  10,  2, '2022-07-01',  50000000, 'permanent'),    -- Lewandowski Bayern → Barça
( 2,  11,  1, '2023-06-14', 103000000, 'permanent'),    -- Bellingham Dortmund → RM
(47,   9, 10, '2023-08-12', 100000000, 'permanent'),    -- Kane Arsenal → Bayern (ficticio)
(29,  11,  7, '2022-07-01',  60000000, 'permanent'),    -- Haaland Dortmund → ManCity
(56,   1, 14, '2017-08-31', 180000000, 'permanent'),    -- Mbappé Monaco-RM-PSG (simplificado)
( 7,   8,  1, '2021-08-31',  30000000, 'permanent'),    -- Camavinga Liverpool → RM (ficticio)
(40,   2,  8, '2022-06-13',  85000000, 'permanent'),    -- Darwin Núñez Barça → Liverpool
(53,   4, 12, '2022-01-28',  80000000, 'permanent'),    -- Vlahović Sevilla → Juve (ficticio)
(54,  10, 12, '2020-09-14',  35000000, 'permanent'),    -- Chiesa Bayern → Juve (ficticio)
(43,   8,  9, '2023-07-15', 105000000, 'permanent'),    -- Rice Liverpool → Arsenal (ficticio)
(36,   2,  8, '2017-06-22',  42000000, 'permanent'),    -- Salah Barça → Liverpool (ficticio)
(45,  13, 13, '2021-07-01',         0, 'free'),         -- transfer libre
(17,   2,  3, '2014-07-28',  30000000, 'permanent'),    -- Griezmann Barça → Atl
(35,   2,  9, '2024-07-15',  65000000, 'loan'),         -- Ronald cesión Barça → Arsenal (ficticio)
(60,   4,  1, '2025-01-15',   8000000, 'permanent');    -- Hugo Duro Sevilla → RM (ficticio)
