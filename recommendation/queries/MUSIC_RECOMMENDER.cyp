MATCH (u:User {id: 5})-[:LISTENED_TO]->(m:Music)<-[:LISTENED_TO]-(other:User)
MATCH (other)-[:LISTENED_TO]->(rec:Music)
WHERE NOT (u)-[:LISTENED_TO]->(rec)

WITH rec, COUNT(*) AS score
WITH MAX(score) AS maxScore, COLLECT({rec: rec, score: score}) AS recs
UNWIND recs AS r
RETURN
  r.rec.title AS music,
  r.score AS score,
  (r.score * 100.0 / maxScore) AS recommendationPercent
ORDER BY recommendationPercent DESC;
