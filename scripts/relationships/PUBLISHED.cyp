UNWIND [
    {artistId: 1, musicIds: [1, 2, 3]},
    {artistId: 2, musicIds: [4, 5, 6, 7]},
    {artistId: 3, musicIds: [8, 9]},
    {artistId: 4, musicIds: [10, 11, 12]},
    {artistId: 5, musicIds: [13, 14, 15]},
    {artistId: 6, musicIds: [16, 17, 18, 19, 20]},
    {artistId: 7, musicIds: [12, 14, 21, 22, 23]},
    {artistId: 8, musicIds: [24, 25]},
    {artistId: 9, musicIds: [26, 27, 28]},
    {artistId: 10, musicIds: [29, 30]}
] AS published

MATCH (a:Artist {id: published.artistId})
UNWIND published.musicIds AS musicId
MATCH (m:Music {id: musicId})
MERGE (a)-[:PUBLISHED]->(m);
