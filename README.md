# Desafio de Projeto: Criando um Algoritmo de Recomendação de Músicas Com Base Em Grafos

## 📌 Problema:
Você foi contratado para desenvolver um sistema de recomendação de música que utiliza grafos para identificar padrões de escuta e sugerir novas faixas aos usuários.

## 🔗 Modelagem de Dados em Grafos:
![img](relationships.png)
*Modelo do diagrama, baseado em grafos, utilizado no projeto.*

O modelo inclui:
- Nós:
  - *User*
  - *Music*
  - *Artist*
  - *Genre*
- Relacionamentos:
  - **FOLLOWED**
  - **PUBLISHED**
  - **LIKED_TO**
  - **LISTENED_TO**
  - **BELONGS_TO**
- Consultas e pesquisas para gerar recomendações personalizadas com base nas conexões do grafo.
  - [Qual o ranking top 10 das músicas mais ouvidas?](research/results/RANKING_TOP10.csv)
  - [Quais músicas os usuários têm em comum?](research/results/USERS_COMMON_MUSICS.csv)
- O algoritmo de recomendação identifica padrões de gostos musicais dos usuários com base nas consultas e pesquisas feitas. Então, gera uma [tabela](recommendation/results/MUSIC_RECOMMENDER.csv) com o nome das músicas e outras duas informações importantes:
  - O **score**, ele mede a popularidade relativa da música dentro do grupo de usuários similares.
  - O **percentual de recomendação**, gera o percetual de relevância da música, quanto mais alto, mais sujeito a recomendações entre os usuários.

## 🔎 Screenshots:
![img1](screenshots/bloom-visualisation_1.png)
- ***Imagem 1:** Screenshot da rede de grafos completa.*

![img2](screenshots/bloom-visualisation_2.png)
- ***Imagem 2:** Screenshot ampliada de uma das partes da rede de grafos.*

![img3](screenshots/research_01.png)
- ***Imagem 3:** Screenshot do ranking top 10 músicas mais ouvidas entre os usuários.*

![img4](screenshots/research_02.png)
- ***Imagem 4:** Screenshot da contagem de músicas em comum entre os usuários.*

![img5](screenshots/recommendation.png)
- ***Imagem 5:** Screenshot do algoritmo de recomendação de músicas para os usuários.*

## 📊 Resultados:
- Um banco de dados de um **streaming de músicas**, baseado em grafos, foi criado com sucesso.
- O sistema aborda uma pasta de `/research` com algumas consultas e pesquisas interessantes, o que inclui **queries** e seus **resultados**.
- As faixas recomendadas foram ranqueadas com base na recorrência entre usuários similares, priorizando músicas ainda não exploradas pelo usuário alvo.
