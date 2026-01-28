UNWIND [
    {userId: 1, musicIds: [8, 13, 14]},
    {userId: 2, musicIds: [10, 13, 14, 25]},
    {userId: 3, musicIds: [4, 7, 16, 17, 19, 20, 21, 22]},
    {userId: 4, musicIds: [1, 2, 3, 21, 29, 30]},
    {userId: 5, musicIds: [4, 5, 6, 8, 9, 17, 18, 19, 20, 22, 23, 29]}
] AS liked

MATCH (u:User {id: liked.userId})
UNWIND liked.musicIds AS musicId
MATCH (m:Music {id: musicId})
MERGE (u)-[:LIKED_TO]->(m);
