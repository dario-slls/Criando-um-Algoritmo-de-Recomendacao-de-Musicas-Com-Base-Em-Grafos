UNWIND [
  {musicId: 1,  genreIds: [1]},
  {musicId: 2,  genreIds: [1]},
  {musicId: 3,  genreIds: [1, 2]},
  {musicId: 4,  genreIds: [3]},
  {musicId: 5,  genreIds: [3]},
  {musicId: 6,  genreIds: [3]},
  {musicId: 7,  genreIds: [4]},
  {musicId: 8,  genreIds: [1]},
  {musicId: 9,  genreIds: [1]},
  {musicId: 10, genreIds: [5]},
  {musicId: 11, genreIds: [5]},
  {musicId: 12, genreIds: [1, 6]},
  {musicId: 13, genreIds: [2]},
  {musicId: 14, genreIds: [2]},
  {musicId: 15, genreIds: [2]},
  {musicId: 16, genreIds: [7]},
  {musicId: 17, genreIds: [7]},
  {musicId: 18, genreIds: [7]},
  {musicId: 19, genreIds: [7]},
  {musicId: 20, genreIds: [7]},
  {musicId: 21, genreIds: [6]},
  {musicId: 22, genreIds: [6]},
  {musicId: 23, genreIds: [6]},
  {musicId: 24, genreIds: [8]},
  {musicId: 25, genreIds: [8]},
  {musicId: 26, genreIds: [9]},
  {musicId: 27, genreIds: [9]},
  {musicId: 28, genreIds: [9]},
  {musicId: 29, genreIds: [10]},
  {musicId: 30, genreIds: [10]}
] AS belongs

MATCH (m:Music {id: belongs.musicId})
UNWIND belongs.genreIds AS genreId
MATCH (g:Genre {id: genreId})
MERGE (m)-[:BELONGS_TO]->(g);
