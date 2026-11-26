# Passo 4 — Modelo conceitual

Marco M1. A entrega deste passo é o modelo conceitual: o desenho em `entregas/02-conceitual.pdf` (ou `.png`) e as tabelas abaixo.

É um DER na notação de Chen, no brModelo ou no Visual Paradigm Online. Entidades, atributos, relacionamentos e cardinalidades. Ainda não aparecem tabela, chave estrangeira nem tipo de coluna: isso é o modelo lógico, no passo 5.

## Entidades

| Entidade | Atributos | Identificador | Requisito |
| --- | --- | --- | --- |
| Pergunta | codigo, enunciado, pontuacao | codigo | RD01 |
| Resposta | codigo, texto, correta | codigo | RD02, RD03, RD04 |
| Partida | codigo, nome, ponto | codigo | RD06 |

- `pontuacao` é o valor em pontos que a pergunta dá a quem acertar (RD01).
- `correta` diz se a alternativa é a resposta certa da pergunta (RD03). A regra de ter exatamente uma correta por pergunta (RD04) é garantida pela carga e pelo aplicativo, e a estrutura não a impede.
- `nome` é o nome que o jogador informa ao iniciar a partida, e `ponto` é o total de pontos que ele fez (RD06).
- A alternativa é uma entidade própria, e não um grupo de colunas dentro da pergunta. Por isso a pergunta pode ter mais ou menos de quatro alternativas sem mudar a sua estrutura (RD05).

## Relacionamentos

| Relacionamento | Cardinalidade | Justificativa | Requisito |
| --- | --- | --- | --- |
| Pergunta **possui** Resposta | Uma pergunta possui (1,N) Respostas; uma Resposta pertence a (1,1) pergunta | Cada pergunta tem uma ou várias alternativas, hoje quatro. Cada Resposta pertence a exatamente uma pergunta. Então o relacionamento é múltiplo do lado da pergunta e obrigatório e único do lado da Resposta. | RD02, RD05 |
| Partida **responde** Pergunta (atributo do relacionamento: `pontos`) | Uma partida responde (1,N) perguntas; uma pergunta é respondida em (0,N) partidas | Em cada partida o jogador responde uma ou várias perguntas, e a mesma pergunta pode ser respondida em nenhuma ou em várias partidas. Para cada par partida e pergunta fica registrado quantos pontos o jogador ganhou, por isso `pontos` é atributo do relacionamento, e não da partida nem da pergunta. A mesma pergunta aparece uma só vez em cada partida. | RD07, RD08 |

O diagrama e esta tabela descrevem o mesmo modelo. Toda entidade do desenho está na tabela, e todo relacionamento da tabela está no desenho.

---
