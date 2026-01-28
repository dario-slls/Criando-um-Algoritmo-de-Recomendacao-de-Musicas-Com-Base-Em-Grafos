MATCH (:User)-[:LISTENED_TO]->(m:Music)
RETURN
  m.id AS musicId,
  m.title AS musicName,
  COUNT(*) AS totalPlays
ORDER BY totalPlays DESC
LIMIT 10;
