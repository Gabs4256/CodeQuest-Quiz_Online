-- Passo 7 — Modelo físico
-- Equipe:
-- PostgreSQL. Por que este SGBD:
-- Contrato com Aplicativos para Web: os nomes abaixo são os acordados.
-- Banco vazio:
--   createdb tech_trivia
--   psql -d tech_trivia -v ON_ERROR_STOP=1 -f 04-ddl.sql
-- Só esquema e domínio fixo (idiomas, alternativas).
-- Categorias, publicadores, fontes e perguntas ficam no passo 8.

BEGIN;

-- TODO: CREATE TABLE, na ordem em que as FK permitem.
-- PK id_<tabela>. Nomes em português, minúsculos, sem acento, singular.
-- PK, FK, NOT NULL, UNIQUE e CHECK declarados aqui, como no dicionário.

-- TODO: INSERT do domínio fixo.

COMMIT;

CREATE TABLE partida (
    codigo SERIAL,
    nome VARCHAR(50) NOT NULL,
    ponto INTEGER,
    CONSTRAINT pk_partida PRIMARY KEY (codigo)
);

CREATE TABLE pergunta(
	codigo SERIAL,
	enunciado VARCHAR(255) NOT NULL,
	pontuacao INTEGER,
	CONSTRAINT pk_pergunta PRIMARY KEY (codigo)
);

CREATE TABLE resposta(
	codigo SERIAL,
	cod_pergunta INTEGER NOT NULL,
	texto VARCHAR(255),
	correta BOOLEAN NOT NULL,
	CONSTRAINT pk_resposta PRIMARY KEY(codigo),
	CONSTRAINT fk_resposta_pergunta FOREIGN KEY (cod_pergunta)
		REFERENCES pergunta(codigo)
);

CREATE TABLE ranking(
	codigo SERIAL,
	cod_partida INT NOT NULL,
	cod_pergunta INT NOT NULL,
	pontos INT NOT NULL,
	CONSTRAINT pk_ranking PRIMARY KEY (codigo),
	CONSTRAINT fk_ranking_partida FOREIGN KEY (cod_partida)
		REFERENCES partida (codigo),
	CONSTRAINT fk_ranking_pergunta FOREIGN KEY (cod_pergunta)
		REFERENCES pergunta (codigo),
	CONSTRAINT uq_ranking_partida_pergunta UNIQUE (cod_partida, cod_pergunta)
);
/* CRIAÇÃO DAS TABELAS DOS BANCOS, NELAS CONTEM ATRIBUTOS, CONSTRAINS E SEUS RELACIONAMENTOS, TABELA QUE GERAM N - N FORAM CRIADAS TABELAS ASSOCIATIVAS PARA NAO VIRAR UM 1-N */


