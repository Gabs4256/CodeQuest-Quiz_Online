# Passos 5 e 6 — Modelo lógico, normalização e dicionário

Marco M2. A entrega do passo 5 é o modelo lógico: o desenho em `entregas/03-logico.pdf` (ou `.png`) e este texto em `entregas/03-logico.md`.

O desenho parte do modelo conceitual e mostra tabelas, colunas, chave primária e chaves estrangeiras. Não é outro DER. Pode ser feito no brModelo (modelo lógico) ou no Visual Paradigm Online. Se a normalização achar violação, corrijam o desenho e o texto.

## 5. Modelo lógico

| Relacionamento no DER | Cardinalidade | Vira | Onde fica a FK ou a tabela associativa |
| --- | --- | --- | --- |
| Pergunta possui Alternativa | 1:N | FK no lado N | `resposta.cod_pergunta` referencia `pergunta.codigo` |
| Partida responde Pergunta | N:N | Tabela associativa | `ranking`, com `ranking.cod_partida` referenciando `partida.codigo` e `ranking.cod_pergunta` referenciando `pergunta.codigo` |

N:N vira tabela associativa. 1:N vira chave estrangeira no lado N.

As entidades do conceitual viram as tabelas `pergunta`, `resposta` (a entidade Alternativa) e `partida`. O relacionamento "possui" é 1:N, então a chave estrangeira fica no lado N: cada linha de `resposta` guarda `cod_pergunta`, e a pergunta não guarda lista de alternativas. Por isso uma pergunta pode ganhar ou perder alternativas sem mudar a estrutura de `pergunta` (RD05).

O relacionamento "responde" é N:N, então vira a tabela associativa `ranking`, com uma FK para cada lado. O atributo `pontos`, que era do relacionamento, vira coluna de `ranking`. O par `(cod_partida, cod_pergunta)` recebe `UNIQUE`, para que a mesma pergunta não seja registrada duas vezes na mesma partida (RD08).

### Normalização

Dependências no formato `determinante → dependente`, com o requisito que sustenta.

| ID | Dependência | Requisito |
| --- | --- | --- |
| DF1 | `pergunta.codigo → enunciado, pontuacao` | RD01: cada pergunta tem um enunciado e um valor em pontos. |
| DF2 | `resposta.codigo → cod_pergunta, texto, correta` | RD02 e RD03: cada alternativa pertence a uma pergunta, tem um texto e diz se é a correta. |
| DF3 | `partida.codigo → nome, ponto` | RD06: cada partida guarda o nome do jogador e o total de pontos feitos. |
| DF4 | `ranking.codigo → cod_partida, cod_pergunta, pontos` | RD07: cada registro guarda a partida, a pergunta e os pontos ganhos nela. |
| DF5 | `ranking.(cod_partida, cod_pergunta) → codigo, pontos` | RD07 e RD08: cada pergunta aparece uma vez por partida, então o par é chave candidata e determina os pontos. |

| Forma | Por que o esquema atende | Tabela em que isso aparece |
| --- | --- | --- |
| 1FN | Todos os valores são atômicos: `enunciado` e `texto` guardam um só texto, `correta` um só valor lógico, `nome` um só nome, `ponto`, `pontuacao` e `pontos` um só número. As alternativas não ficam numa lista nem em colunas fixas dentro da pergunta: cada uma é uma linha de `resposta`. | `pergunta`, `resposta`, `partida` e `ranking` |
| 2FN | As chaves primárias são simples (`codigo`) nas quatro tabelas, então não há dependência parcial da PK. Em `ranking` existe a chave candidata composta `(cod_partida, cod_pergunta)`, e o único atributo não chave, `pontos`, depende do par inteiro: o mesmo jogador ganha pontos diferentes em perguntas diferentes, e a mesma pergunta dá pontos diferentes em partidas diferentes. Não há dependência parcial. | `ranking` |
| 3FN | Nenhum atributo não chave determina outro. Em `resposta`, `texto` e `correta` dependem só da alternativa, e os dados da pergunta ficam em `pergunta`, com `resposta` guardando só a FK. Em `ranking`, os dados da partida e da pergunta ficam nas suas tabelas, e `ranking` guarda só as FKs e os pontos. Não há dependência transitiva. | `resposta` e `ranking` |

Se alguma forma falhar: o que mudou neste dicionário.

Nenhuma forma falhou, então não houve mudança neste dicionário. Uma observação: `partida.ponto` é a soma de `ranking.pontos` daquela partida. É um valor calculado e guardado de propósito, para o ranking ser lido direto da tabela `partida`. Não é dependência transitiva dentro de `partida`, mas é uma redundância que o aplicativo mantém igual à soma ao gravar a partida.

## 6. Dicionário de dados

Repitam o bloco para cada tabela. A descrição diz o que a coluna guarda, em uma linha.

### Tabela: pergunta

| Coluna | Tipo e tamanho | Nulo | Restrição | Descrição |
| --- | --- | --- | --- | --- |
| codigo | serial | NOT NULL | PK | Identificador da pergunta. |
| enunciado | varchar(255) | NOT NULL | — | Texto da pergunta exibido ao jogador. |
| pontuacao | integer | NULL | — | Pontos que a pergunta vale para quem acertar. |

### Tabela: resposta

| Coluna | Tipo e tamanho | Nulo | Restrição | Descrição |
| --- | --- | --- | --- | --- |
| codigo | serial | NOT NULL | PK | Identificador da alternativa. |
| cod_pergunta | integer | NOT NULL | FK → pergunta.codigo | Pergunta a que a alternativa pertence. |
| texto | varchar(255) | NULL | — | Texto da alternativa exibido ao jogador. |
| correta | boolean | NOT NULL | — | Indica se a alternativa é a resposta certa da pergunta. |

### Tabela: partida

| Coluna | Tipo e tamanho | Nulo | Restrição | Descrição |
| --- | --- | --- | --- | --- |
| codigo | serial | NOT NULL | PK | Identificador da partida. |
| nome | varchar(50) | NOT NULL | — | Nome informado pelo jogador ao iniciar a partida. |
| ponto | integer | NULL | — | Total de pontos feitos pelo jogador na partida. |

### Tabela: ranking

| Coluna | Tipo e tamanho | Nulo | Restrição | Descrição |
| --- | --- | --- | --- | --- |
| codigo | serial | NOT NULL | PK | Identificador do registro. |
| cod_partida | integer | NOT NULL | FK → partida.codigo; UNIQUE (cod_partida, cod_pergunta) | Partida em que a pergunta foi respondida. |
| cod_pergunta | integer | NOT NULL | FK → pergunta.codigo; UNIQUE (cod_partida, cod_pergunta) | Pergunta respondida na partida. |
| pontos | integer | NOT NULL | — | Pontos ganhos na pergunta: o valor dela se acertou, 0 se errou. |

---