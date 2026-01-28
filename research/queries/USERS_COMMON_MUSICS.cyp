MATCH (u1:User)-[:LISTENED_TO]->(m:Music)<-[:LISTENED_TO]-(u2:User)
WHERE u1.id < u2.id
WITH u1, u2, COUNT(m) AS commonMusics
WHERE commonMusics > 0
RETURN
  u1.name AS user1,
  u2.name AS user2,
  commonMusics
ORDER BY commonMusics DESC;
