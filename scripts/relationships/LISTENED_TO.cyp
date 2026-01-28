UNWIND [
    {userId: 1, musicIds: [8, 9, 13, 14, 15]},
    {userId: 2, musicIds: [10, 11, 12, 13, 14, 15, 24, 25]},
    {userId: 3, musicIds: [4, 5, 6, 7, 16, 17, 18, 19, 20, 21, 22, 23]},
    {userId: 4, musicIds: [1, 2, 3, 21, 22, 23, 29, 30]},
    {userId: 5, musicIds: [4, 5, 6, 7, 8, 9, 16, 17, 18, 19, 20, 21, 22, 23, 29, 30]}
] AS listened

MATCH (u:User {id: listened.userId})
UNWIND listened.musicIds AS musicId
MATCH (m:Music {id: musicId})
MERGE (u)-[:LISTENED_TO]->(m);
