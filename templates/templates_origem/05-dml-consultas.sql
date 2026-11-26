-- Passo 8 — Carga de teste e consultas
-- Rode depois de 04-ddl.sql.
--   psql -d tech_trivia -v ON_ERROR_STOP=1 -f 05-dml-consultas.sql

BEGIN;

INSERT INTO pergunta (codigo, enunciado, pontuacao) VALUES
 (1,  'Qual linguagem de programação é executada nativamente pelos navegadores web?', 1),
 (2,  'O que significa a sigla HTML?', 1),
 (3,  'Qual comando SQL é usado para consultar dados de uma tabela?', 1),
 (4,  'Em CSS, qual propriedade altera a cor do texto de um elemento?', 1),
 (5,  'Qual é o resultado de typeof null em JavaScript?', 1),
 (6,  'Qual estrutura de dados segue o princípio LIFO (último a entrar, primeiro a sair)?', 1),
 (7,  'Quem é considerada a primeira pessoa programadora da história?', 1),
 (8,  'Qual método HTTP é normalmente usado para enviar os dados de um formulário ao servidor?', 1),
 (9,  'Em JavaScript, qual operador compara valor e tipo ao mesmo tempo?', 1),
 (10, 'Qual é a complexidade de tempo da busca binária em um vetor ordenado?', 1);

INSERT INTO resposta (codigo, cod_pergunta, texto, correta) VALUES
 (1,  1, 'Java',       FALSE),
 (2,  1, 'Python',     FALSE),
 (3,  1, 'JavaScript', TRUE),
 (4,  1, 'C#',         FALSE),
 (5,  2, 'HyperText Markup Language',             TRUE),
 (6,  2, 'High Tech Modern Language',             FALSE),
 (7,  2, 'Hyperlink and Text Management Language', FALSE),
 (8,  2, 'Home Tool Markup Language',             FALSE),
 (9,  3, 'INSERT', FALSE),
 (10, 3, 'UPDATE', FALSE),
 (11, 3, 'SELECT', TRUE),
 (12, 3, 'DELETE', FALSE),
 (13, 4, 'background-color', FALSE),
 (14, 4, 'color',            TRUE),
 (15, 4, 'font-style',       FALSE),
 (16, 4, 'text-color',       FALSE),
 (17, 5, '"null"',      FALSE),
 (18, 5, '"undefined"', FALSE),
 (19, 5, '"object"',    TRUE),
 (20, 5, '"number"',    FALSE),
 (21, 6, 'Fila',   FALSE),
 (22, 6, 'Pilha',  TRUE),
 (23, 6, 'Árvore', FALSE),
 (24, 6, 'Grafo',  FALSE),
 (25, 7, 'Alan Turing',      FALSE),
 (26, 7, 'Ada Lovelace',     TRUE),
 (27, 7, 'Grace Hopper',     FALSE),
 (28, 7, 'Charles Babbage',  FALSE),
 (29, 8, 'GET',     FALSE),
 (30, 8, 'POST',    TRUE),
 (31, 8, 'HEAD',    FALSE),
 (32, 8, 'OPTIONS', FALSE),
 (33, 9, '==',  FALSE),
 (34, 9, '=',   FALSE),
 (35, 9, '===', TRUE),
 (36, 9, '!=',  FALSE),
 (37, 10, 'O(n)',     FALSE),
 (38, 10, 'O(n²)',    FALSE),
 (39, 10, 'O(log n)', TRUE),
 (40, 10, 'O(1)',     FALSE);

INSERT INTO partida (codigo, nome, ponto) VALUES
 (1, 'Ana',   9),
 (2, 'Bruno', 7),
 (3, 'Carla', 10),
 (4, 'Diego', 5),
 (5, 'Elisa', 7);

INSERT INTO ranking (cod_partida, cod_pergunta, pontos) VALUES
 (1, 1, 1), (1, 2, 1), (1, 3, 1), (1, 4, 1), (1, 5, 1),
 (1, 6, 1), (1, 7, 0), (1, 8, 1), (1, 9, 1), (1, 10, 1),
 (2, 1, 1), (2, 2, 1), (2, 3, 0), (2, 4, 1), (2, 5, 1),
 (2, 6, 1), (2, 7, 0), (2, 8, 1), (2, 9, 0), (2, 10, 1),
 (3, 1, 1), (3, 2, 1), (3, 3, 1), (3, 4, 1), (3, 5, 1),
 (3, 6, 1), (3, 7, 1), (3, 8, 1), (3, 9, 1), (3, 10, 1),
 (4, 1, 1), (4, 2, 0), (4, 3, 1), (4, 4, 0), (4, 5, 1),
 (4, 6, 0), (4, 7, 1), (4, 8, 0), (4, 9, 1), (4, 10, 0),
 (5, 1, 0), (5, 2, 1), (5, 3, 1), (5, 4, 1), (5, 5, 0),
 (5, 6, 1), (5, 7, 1), (5, 8, 1), (5, 9, 0), (5, 10, 1);

SELECT setval(pg_get_serial_sequence('pergunta', 'codigo'), (SELECT MAX(codigo) FROM pergunta));
SELECT setval(pg_get_serial_sequence('resposta', 'codigo'), (SELECT MAX(codigo) FROM resposta));
SELECT setval(pg_get_serial_sequence('partida',  'codigo'), (SELECT MAX(codigo) FROM partida));

COMMIT;

-- RA01. Perguntas com as suas alternativas, para montar o quiz.
-- Resultado: 40 linhas, 4 alternativas para cada uma das 10 perguntas.
--   1 | Qual linguagem de programação é executada nativamente pelos navegadores web? | 1 | Java
--   1 | Qual linguagem de programação é executada nativamente pelos navegadores web? | 2 | Python
--   1 | Qual linguagem de programação é executada nativamente pelos navegadores web? | 3 | JavaScript
--   1 | Qual linguagem de programação é executada nativamente pelos navegadores web? | 4 | C#
--   ...
--   10 | Qual é a complexidade de tempo da busca binária em um vetor ordenado? | 40 | O(1)
SELECT p.codigo AS cod_pergunta, p.enunciado, r.codigo AS cod_resposta, r.texto
FROM pergunta p
JOIN resposta r ON r.cod_pergunta = p.codigo
ORDER BY p.codigo, r.codigo;

-- RA02. Dada a pergunta e a alternativa escolhida, se acertou.
-- Resultado:
--   alternativa correta: 3 | 11 | SELECT | t
--   alternativa errada:  3 | 9  | INSERT | f
SELECT r.cod_pergunta, r.codigo AS cod_resposta, r.texto, r.correta AS acertou
FROM resposta r
WHERE r.cod_pergunta = 3 AND r.codigo = 11;

SELECT r.cod_pergunta, r.codigo AS cod_resposta, r.texto, r.correta AS acertou
FROM resposta r
WHERE r.cod_pergunta = 3 AND r.codigo = 9;

-- RA03. Partida registrada com o nome, os pontos e os pontos de cada pergunta.
-- Resultado: 10 linhas.
--   2 | Bruno | 7 | 1 | 1
--   2 | Bruno | 7 | 2 | 1
--   2 | Bruno | 7 | 3 | 0
--   2 | Bruno | 7 | 4 | 1
--   2 | Bruno | 7 | 5 | 1
--   2 | Bruno | 7 | 6 | 1
--   2 | Bruno | 7 | 7 | 0
--   2 | Bruno | 7 | 8 | 1
--   2 | Bruno | 7 | 9 | 0
--   2 | Bruno | 7 | 10 | 1
SELECT pa.codigo, pa.nome, pa.ponto, rk.cod_pergunta, rk.pontos
FROM partida pa
JOIN ranking rk ON rk.cod_partida = pa.codigo
WHERE pa.codigo = 2
ORDER BY rk.cod_pergunta;

-- RA04. Ranking com as 10 maiores pontuações, empate para quem jogou primeiro.
-- Resultado:
--   1 | Carla | 10
--   2 | Ana   | 9
--   3 | Bruno | 7
--   4 | Elisa | 7
--   5 | Diego | 5
SELECT ROW_NUMBER() OVER (ORDER BY pa.ponto DESC, pa.codigo ASC) AS posicao,
       pa.nome,
       pa.ponto
FROM partida pa
ORDER BY pa.ponto DESC, pa.codigo ASC
LIMIT 10;

-- RA05. Total de pontos possível no quiz.
-- Resultado: 10
SELECT SUM(pontuacao) AS total_possivel
FROM pergunta;