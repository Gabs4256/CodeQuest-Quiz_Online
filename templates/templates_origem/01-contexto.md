# Passos 1 a 3 — Contexto, minimundo e requisitos

Marco M1. Copiem para `entregas/01-contexto.md`.

## 1. Introdução e contexto

Em um parágrafo: o que é o Tech Trivia e qual o objetivo deste banco:
    O CodeQuest é o Tech Trivia da nossa equipe: um quiz online de perguntas sobre tecnologia e programação, em que o jogador informa um nome, responde às perguntas escolhendo uma entre quatro alternativas e, no fim, vê sua pontuação e o ranking. O objetivo deste banco é guardar as perguntas e suas alternativas, registrar cada partida com o nome do jogador e os pontos feitos, e guardar o resultado de cada pergunta respondida na partida.

Escopo. Listem só o que o banco faz e o que fica de fora.

## O banco faz
- Guarda as perguntas, cada uma com enunciado e o valor em pontos.
- Guarda as alternativas de cada pergunta e marca qual é a correta.
- Registra cada partida com o nome do jogador e o total de pontos feitos.
- Guarda, para cada partida, os pontos obtidos em cada pergunta respondida
- Fornece os dados do ranking das maiores pontuações.

## O banco não faz
- Não guarda senha, sessão nem conta de usuário: o nome vale só para a partida.
- Não separa as perguntas por categoria, nível de dificuldade ou idioma.
- Não guarda fonte ou referência das perguntas.
- Não controla tempo de resposta nem limite de erros.
- Não gera perguntas sozinho e não tem tela própria: as telas ficam no aplicativo de Web.


Usuários. Quem usa o sistema e o que cada um faz com os dados. Não criem tabela de usuário se nenhum requisito pedir cadastro, senha ou sessão.

| Usuário |      O que faz?    |
| :---    | :---               |
| Jogador | Informa um nome, responde às perguntas escolhendo uma alternativa, recebe a pontuação da partida e consulta o ranking. |

| Quem cadastra perguntas  | O que faz? |
| :---                     | :---       |
| Desenvolvedor do Sistema | Insere, altera, deleta e gerencia o banco de perguntas, categorias e alternativas |

## 2. Minimundo

"Somos uma comunidade de desenvolvedores e queremos um quiz online sobre tecnologia e programação. Cada pergunta tem um enunciado, que é obrigatório, e vale uma quantidade de pontos para quem acertar. Cada pergunta tem alternativas, cada uma com o seu texto, e exatamente uma delas é a correta. Hoje cada pergunta tem quatro alternativas, mas no futuro queremos ter mais ou menos alternativas sem mudar a ficha da pergunta.

Para jogar, a pessoa precisa informar obrigatoriamente um nome. Cada partida guarda o nome de quem jogou e o total de pontos que fez. Na partida, o jogador responde a todas as perguntas do quiz, e para cada pergunta respondida fica registrado quantos pontos ele ganhou: o valor da pergunta se acertou, ou zero se errou. Uma mesma pergunta não é registrada duas vezes na mesma partida. Ao final, o sistema mostra a pontuação do jogador e o ranking, com as maiores pontuações primeiro. Em caso de empate, aparece antes quem jogou primeiro."

## 3. Requisitos e regras de negócio

Cada RD01–RD10 e cada RA01–RA05 entra numa linha. Não deixem código de fora.

| Código | Texto do requisito | Tipo |
| :--- | :--- | :--- |
| **RD01** | Toda pergunta tem enunciado obrigatório e um valor em pontos. | regra de negócio |
| **RD02** | Toda alternativa pertence a exatamente uma pergunta, e uma pergunta tem várias alternativas. | regra de negócio |
| **RD03** | Toda alternativa tem um texto e indica se é a correta ou não. | regra de negócio |
| **RD04** | Cada pergunta tem exatamente uma alternativa correta. | regra de negócio |
| **RD05** | O banco aceita, no futuro, mais ou menos de quatro alternativas por pergunta sem mudar a estrutura da pergunta. | funcional |
| **RD06** | Toda partida exige o nome do jogador (até 50 caracteres) e guarda o total de pontos feitos. | regra de negócio |
| **RD07** | Para cada pergunta respondida numa partida, fica registrado quantos pontos o jogador ganhou: o valor da pergunta se acertou, zero se errou. | regra de negócio |
| **RD08** | A mesma pergunta não é registrada duas vezes na mesma partida. | regra de negócio |
| **RA01** | Listar as perguntas com as suas alternativas, para montar o quiz. | funcional |
| **RA02** | Dada a pergunta e a alternativa escolhida, dizer se o jogador acertou. | funcional |
| **RA03** | Registrar a partida com o nome do jogador, os pontos feitos e os pontos de cada pergunta. | funcional |
| **RA04** | Listar o ranking com as 10 maiores pontuações e o nome dos jogadores, com o empate decidido por quem jogou primeiro. | funcional |
| **RA05** | Informar o total de pontos possível no quiz, que é a soma dos valores das perguntas. | funcional |
| **RNF01** | O SGBD é PostgreSQL. | não funcional |
| **RNF02** | Integridade: nome do jogador e enunciado da pergunta obrigatórios, indicação de correta obrigatória em toda alternativa, chaves estrangeiras preenchidas e uma única linha por pergunta em cada partida. | não funcional |
