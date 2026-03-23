# recomendacao-musicas-neo4j
Algoritmo de recomendação de músicas baseado em afinidade de gêneros e artistas usando Neo4j.
# 🎵 Neo4j Music Recommendation System

## 📌 Sobre o Projeto
Este projeto demonstra a implementação de um **Sistema de Recomendação** utilizando bancos de dados orientados a grafos. O objetivo é sugerir novas músicas a usuários com base em afinidades de gêneros musicais e comportamentos de escuta de perfis similares (Filtragem Colaborativa).

Diferente de tabelas SQL, o uso de grafos permite percorrer múltiplos níveis de conexões (amigo do amigo, gênero do artista) de forma extremamente performática.

## 🛠️ Tecnologias Utilizadas
- **Neo4j AuraDB**: Instância na nuvem para persistência dos grafos.
- **Cypher Query Language**: Utilização de lógica de recomendação por vizinhança.
- **Técnicas**: Constraints de unicidade, `MERGE` para grafos dinâmicos e `MATCH` com filtros de exclusão.

## 🧬 Estrutura do Grafo
- **Nós**: `Usuario`, `Musica`, `Genero`.
- **Relacionamentos**:
  - `(Usuario)-[:GOSTA_DE]->(Genero)`
  - `(Usuario)-[:OUVIU]->(Musica)`

## 🚀 Lógica de Recomendação
A consulta principal identifica usuários que compartilham o mesmo gosto musical e recomenda músicas que esses "pares" ouviram, mas que o usuário alvo ainda não conhece.

Exemplo de Query de Recomendação:
```cypher
MATCH (u1:Usuario {nome: "GidOn"})-[:GOSTA_DE]->(g:Genero)<-[:GOSTA_DE]-(u2:Usuario)
MATCH (u2)-[:OUVIU]->(m:Musica)
WHERE NOT (u1)-[:OUVIU]->(m)
RETURN m.titulo AS Sugestao
