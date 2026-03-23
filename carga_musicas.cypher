// 1. CONSTRAINTS
CREATE CONSTRAINT IF NOT EXISTS FOR (u:Usuario) REQUIRE u.nome IS UNIQUE;
CREATE CONSTRAINT IF NOT EXISTS FOR (m:Musica) REQUIRE m.titulo IS UNIQUE;

// 2. CARGA DE DADOS (USUÁRIOS E PREFERÊNCIAS)
UNWIND [
  {user: "GidOn", gosta: ["Rock", "Metal"], ouviu: "Master of Puppets"},
  {user: "Ana", gosta: ["Rock", "Blues"], ouviu: "Master of Puppets"},
  {user: "Carlos", gosta: ["Pop"], ouviu: "Flowers"}
] AS row

MERGE (u:Usuario {nome: row.user})
WITH u, row
UNWIND row.gosta AS genero
MERGE (g:Genero {nome: genero})
MERGE (u)-[:GOSTA_DE]->(g)

MERGE (m:Musica {titulo: row.ouviu})
MERGE (u)-[:OUVIU]->(m);

// 3. A MÁGICA DA RECOMENDAÇÃO (QUERY DE INSIGHT)
// "Pessoas que gostam do mesmo gênero que eu, ouvem quais músicas?"
MATCH (u1:Usuario {nome: "GidOn"})-[:GOSTA_DE]->(g:Genero)<-[:GOSTA_DE]-(u2:Usuario)
MATCH (u2)-[:OUVIU]->(m:Musica)
WHERE NOT (u1)-[:OUVIU]->(m)
RETURN m.titulo AS Recomendacao, count(*) AS Forca_da_Recomendacao;
