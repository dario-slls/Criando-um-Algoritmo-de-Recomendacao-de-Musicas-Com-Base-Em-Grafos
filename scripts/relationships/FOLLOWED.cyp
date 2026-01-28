UNWIND [
    {userId: 1, artistIds: [3, 5]},
    {userId: 2, artistIds: [4, 5, 8]},
    {userId: 3, artistIds: [2, 6, 7, 9]},
    {userId: 4, artistIds: [1, 7, 10]},
    {userId: 5, artistIds: [2, 3, 6, 7, 10]}
] AS followed

MATCH (u:User {id: followed.userId})
UNWIND followed.artistIds AS artistId
MATCH (a:Artist {id: artistId})
MERGE (u)-[:FOLLOWED]->(a);
