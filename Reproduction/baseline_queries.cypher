// Read-only queries from documentation/movies.adoc; IDs refer to source block order.
// BQ01
MATCH (m:Movie) 
WHERE m.released > 2000 
RETURN m LIMIT 5;

// BQ02
MATCH (m:Movie) 
WHERE m.released > 2005 
RETURN m;

// BQ03
MATCH (m:Movie) 
WHERE m.released > 2005 
RETURN count(m);

// BQ04
MATCH (p:Person)-[d:DIRECTED]-(m:Movie) 
WHERE m.released > 2010 
RETURN p,d,m;

// BQ05
MATCH (p:Person)-[r:ACTED_IN]-(m:Movie) 
WHERE m.released > 2010 
RETURN p,r,m;

// BQ06
MATCH (p:Person) 
RETURN p 
LIMIT 20;

// BQ07
MATCH (n) 
RETURN n 
LIMIT 20;

// BQ08
MATCH (m:Movie) 
RETURN m.title, m.released;

// BQ09
MATCH (p:Person) 
RETURN p.name, p.born;

// BQ12
MATCH (p:Person {name: 'Tom Hanks'}) 
RETURN p;

// BQ13
MATCH (p:Person) 
WHERE p.name = "Tom Hanks" 
RETURN p;

// BQ14
MATCH (m:Movie {title: "Cloud Atlas"}) 
RETURN m;

// BQ15
MATCH (m:Movie) 
WHERE m.released > 2010 AND m.released < 2015 
RETURN m;

// BQ20
MATCH (p:Person)-[r:ACTED_IN]->(m:Movie) 
RETURN p,r,m;

// BQ21
MATCH (p:Person)-[r:ACTED_IN]-(m:Movie) 
RETURN p,r,m;

// BQ22
MATCH (p:Person)-[r:REVIEWED]-(m:Movie) 
RETURN p,r,m;

// BQ23
MATCH (m:Movie {title: 'Cloud Atlas'})<-[d:DIRECTED]-(p:Person) 
RETURN p.name;

// BQ24
MATCH (tom:Person {name: "Tom Hanks"})-[:ACTED_IN]->(:Movie)<-[:ACTED_IN]-(p:Person) 
RETURN p.name;

// BQ25
MATCH (p:Person)-[relatedTo]-(m:Movie {title: "Cloud Atlas"}) 
RETURN p.name, type(relatedTo);

// BQ26
MATCH (p:Person {name: 'Kevin Bacon'})-[*1..3]-(hollywood) 
RETURN DISTINCT p, hollywood;
