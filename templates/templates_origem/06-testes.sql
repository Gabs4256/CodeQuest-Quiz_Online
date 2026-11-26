-- Passo 9 — Testes das regras de negócio
-- Rode depois da carga. Cada bloco deve falhar.
--   psql -d tech_trivia -f 06-testes.sql

-- Regra: pergunta sem enunciado não entra.
-- Resultado: ERROR:  null value in column "enunciado" of relation "pergunta" violates not-null constraint
INSERT INTO pergunta (enunciado, pontuacao) VALUES (NULL, 1);

-- Regra: resposta precisa apontar para uma pergunta que existe.
-- Resultado: ERROR:  insert or update on table "resposta" violates foreign key constraint "fk_resposta_pergunta"
INSERT INTO resposta (cod_pergunta, texto, correta) VALUES (999, 'Teste', FALSE);

-- Regra: resposta precisa dizer se é correta ou não.
-- Resultado: ERROR:  null value in column "correta" of relation "resposta" violates not-null constraint
INSERT INTO resposta (cod_pergunta, texto, correta) VALUES (1, 'Teste', NULL);

-- Regra: partida sem nome de jogador não entra.
-- Resultado: ERROR:  null value in column "nome" of relation "partida" violates not-null constraint
INSERT INTO partida (nome, ponto) VALUES (NULL, 0);

-- Regra: a mesma pergunta não é registrada duas vezes na mesma partida.
-- Resultado: ERROR:  duplicate key value violates unique constraint "uq_ranking_partida_pergunta"
INSERT INTO ranking (cod_partida, cod_pergunta, pontos) VALUES (1, 1, 1);

-- Regra: ranking precisa de uma partida que existe.
-- Resultado: ERROR:  insert or update on table "ranking" violates foreign key constraint "fk_ranking_partida"
INSERT INTO ranking (cod_partida, cod_pergunta, pontos) VALUES (999, 1, 1);

-- Regra: ranking precisa de uma pergunta que existe.
-- Resultado: ERROR:  insert or update on table "ranking" violates foreign key constraint "fk_ranking_pergunta"
INSERT INTO ranking (cod_partida, cod_pergunta, pontos) VALUES (1, 999, 0);

-- Regra: não dá para apagar uma pergunta que já tem respostas.
-- Resultado: ERROR:  update or delete on table "pergunta" violates foreign key constraint "fk_resposta_pergunta" on table "resposta"
DELETE FROM pergunta WHERE codigo = 1;