# Baseline reproduction

Neo4j Movies knowledge graph • Phase 1 evidence record

## 1. Repository and scope

The baseline reproduces the supplied Movies graph and documented Cypher queries using a local Neo4j instance. The upstream repository was forked and cloned, and the Reproduce branch was created at the instructor-specified commit.

Upstream: https://github.com/neo4j-graph-examples/movies  
Fork: https://github.com/BayanAlsayed/ITML601_Project_P2_Fork_movies.git

```bash
git clone https://github.com/BayanAlsayed/ITML601_Project_P2_Fork_movies.git
cd ITML601_Project_P2_Fork_movies
git switch -c Reproduce 51cf90d  # Initial branch creation only
```

Key files: scripts/movies.cypher (graph creation); documentation/movies.adoc (query guide); code/python/example.py (driver example); data/ (database dumps for several versions). The script, rather than a dump, was used for the local import.

Full source commit: `51cf90d18c1a7f74bce7a77083543697dfb0139d`. Git status confirmed no tracked modifications; additions were untracked at the time of inspection.

### Repository structure

★ denotes reproduction materials. Tree is abbreviated; new documentation files are supplied in this package.

```text
ITML601_Project_P2_Fork_movies/
├── bloom/
├── code/
│   ├── csharp/
│   ├── go/
│   ├── java/
│   ├── javascript/
│   └── python/
│       ├── example.py ★
│       ├── reproduce_example.py ★
│       └── requirements.txt ★
├── data/
├── documentation/
│   ├── movies.adoc ★
│   ├── movies.neo4j-browser-guide
│   ├── movies.workspace.adoc
│   ├── img/
│   └── sandbox-guide/
├── Reproduction/ ★
│   ├── README.md ★
│   ├── baseline_reproduction.md ★
│   ├── baseline_queries.cypher ★
│   └── images/baseline/figure_*.png ★
├── scripts/movies.cypher ★
├── README.adoc
├── relate.project-install.json
└── .gitignore
```

## 2. Preliminary exploration

The hosted Neo4j demo was explored to understand graph visualization and Cypher. These screenshots are exploratory evidence, not local reproduction results.

![Figure 1](images/baseline/figure_01.png)

Figure 1. Hosted demo graph exploration.

![Figure 2](images/baseline/figure_02.png)

Figure 2. Hosted demo relationship exploration.

## 3. Local installation and import

Neo4j Desktop was downloaded from the official website. The Ubuntu FUSE compatibility package was installed using sudo apt install libfuse2t64. A local instance named ITML601-P2-Movies was created and connected to the Query interface.

![Figure 3](images/baseline/figure_03.png)

Figure 3. Local instance configuration.

![Figure 4](images/baseline/figure_04.png)

Figure 4. Execution of the supplied movies.cypher script.

![Figure 5](images/baseline/figure_05.png)

Figure 5. Graph displayed after import.

## 4. Baseline schema and counts

The observed graph contains 171 nodes (38 Movie and 133 Person) and 253 relationships. Some movies lack tagline and some people lack born. The FOLLOWS relationship was omitted from the original notes but appears in the recorded schema.

![Figure 6](images/baseline/figure_06.png)

Figure 6. Schema visualization.

![Figure 7](images/baseline/figure_07.png)

Figure 7. Relationship types, property keys and counts.

![Figure 8](images/baseline/figure_08.png)

Figure 8. Node labels, property keys and counts.

| Node label | Count |
|---|---:|
| Movie | 38 |
| Person | 133 |
| Total | 171 |

| Relationship | Count |
|---|---:|
| ACTED_IN | 172 |
| DIRECTED | 44 |
| PRODUCED | 15 |
| WROTE | 10 |
| FOLLOWS | 3 |
| REVIEWED | 9 |
| Total | 253 |

The recorded uniqueness constraints are `movie_title` on Movie.title and `person_name` on Person.name. Four indexes were observed online (two lookup and two constraint-backed range indexes).

## 5. Experimental environment

| Component | Specification |
|---|---|
| Operating System | Ubuntu 24.04.5 LTS |
| CPU | Intel Core i7-11800H; 8 cores, 16 threads; x86_64 |
| RAM | 15 GiB |
| Execution Mode | CPU only |
| Python Version | 3.12.3 |
| Virtual Environment | Python venv (.venv) |
| pip Version | 24.0 |
| Git Version | 2.43.0 |
| Code Editor | Visual Studio Code 1.147.0 |
| Java Version | 21 |
| Neo4j Desktop Version | 2.3.3 |
| Neo4j Database Version | 5.26.34 |
| Neo4j Edition | Enterprise |
| Neo4j Python Driver | 5.28.8 |
| Instance Name | ITML601-P2-Movies |
| Database Name | neo4j |
| Connection URI | neo4j://127.0.0.1:7687 |
| Database Port | 7687 |

## 6. Query reproduction

### 6.1. Filtering

The following figures preserve the original query and result evidence. Query IDs follow the source block order in `documentation/movies.adoc`. Result interpretations describe the returned data; counts explicitly labelled expected are derived from the recorded graph counts, not independently measured query outputs. Queries without ORDER BY do not guarantee a stable row order.

**BQ01**

```cypher
MATCH (m:Movie)
WHERE m.released > 2000
RETURN m LIMIT 5
```

![Figure 9](images/baseline/figure_09.png)

Figure 9. Retrieve five movies released after 2000.

**Result interpretation:** Up to five matching movie nodes; selection is not ordered.

**BQ02**

```cypher
MATCH (m:Movie)
WHERE m.released > 2005
RETURN m
```

![Figure 10](images/baseline/figure_10.png)

Figure 10. Retrieve all movies released after 2005.

**Result interpretation:** Matching movie nodes released after 2005.

**BQ03**

```cypher
MATCH (m:Movie)
WHERE m.released > 2005
RETURN count(m)
```

![Figure 11](images/baseline/figure_11.png)

Figure 11. Count movies released after 2005.

**Result interpretation:** A single count of movies released after 2005.

### 6.2. Nodes and relationships

**BQ04**

```cypher
MATCH (p:Person)-[d:DIRECTED]-(m:Movie)
WHERE m.released > 2010
RETURN p,d,m
```

![Figure 12](images/baseline/figure_12.png)

Figure 12. Movies released after 2010 and their directors.

**Result interpretation:** Matching director–movie relationships for releases after 2010.

**BQ05**

```cypher
MATCH (p:Person)-[r:ACTED_IN]-(m:Movie)
WHERE m.released > 2010
RETURN p,r,m
```

![Figure 13](images/baseline/figure_13.png)

Figure 13. Actors in movies released after 2010.

**Result interpretation:** Matching actor–movie relationships for releases after 2010.

### 6.3. Labels

**BQ06**

```cypher
MATCH (p:Person)
RETURN p
LIMIT 20
```

![Figure 14](images/baseline/figure_14.png)

Figure 14. Retrieve 20 Person nodes.

**Result interpretation:** Up to 20 Person nodes.

**BQ07**

```cypher
MATCH (n)
RETURN n
LIMIT 20
```

![Figure 15](images/baseline/figure_15.png)

Figure 15. Retrieve 20 nodes without specifying a label.

**Result interpretation:** Up to 20 nodes, regardless of label.

### 6.4. Properties

**BQ08**

```cypher
MATCH (m:Movie)
RETURN m.title, m.released
```

![Figure 16](images/baseline/figure_16.png)

Figure 16. Movie titles and release years.

**Result interpretation:** Movie titles and release years; 38 rows expected from the recorded graph counts.

**BQ09**

```cypher
MATCH (p:Person)
RETURN p.name, p.born
```

![Figure 17](images/baseline/figure_17.png)

Figure 17. Person names and birth years.

**Result interpretation:** Person names and birth years; 133 rows expected, with null birth years where absent.

### 6.5. Finding nodes with MATCH and WHERE

**BQ12**

```cypher
MATCH (p:Person {name: 'Tom Hanks'})
RETURN p
```

![Figure 18](images/baseline/figure_18.png)

Figure 18. Find Tom Hanks using an inline property pattern.

**Result interpretation:** The Tom Hanks person node.

**BQ13**

```cypher
MATCH (p:Person)
WHERE p.name = "Tom Hanks"
RETURN p
```

![Figure 19](images/baseline/figure_19.png)

Figure 19. Equivalent lookup using WHERE.

**Result interpretation:** The same Tom Hanks lookup using WHERE.

**BQ14**

```cypher
MATCH (m:Movie {title: "Cloud Atlas"})
RETURN m
```

![Figure 20](images/baseline/figure_20.png)

Figure 20. Find Cloud Atlas using an inline property pattern.

**Result interpretation:** The Cloud Atlas movie node; screenshot added by the group.

**BQ15**

```cypher
MATCH (m:Movie)
WHERE m.released > 2010 AND m.released < 2015
RETURN m
```

![Figure 21](images/baseline/figure_21.png)

Figure 21. Movies released within the specified year range.

**Result interpretation:** Movies released from 2011 through 2014 inclusive.

### 6.6. Relationship patterns

Cypher can constrain relationship types and direction. Undirected patterns can match either direction.

**BQ20**

```cypher
MATCH (p:Person)-[r:ACTED_IN]->(m:Movie)
RETURN p,r,m
```

![Figure 22](images/baseline/figure_22.png)

Figure 22. ACTED_IN relationship pattern.

**Result interpretation:** Actor–movie matches in the stored direction; 172 relationships expected.

**BQ21**

```cypher
MATCH (p:Person)-[r:ACTED_IN]-(m:Movie)
RETURN p,r,m
```

![Figure 23](images/baseline/figure_23.png)

Figure 23. ACTED_IN relationship pattern without direction.

**Result interpretation:** Actor–movie matches without a direction restriction; 172 relationships expected from the recorded schema. Screenshot added by the group.

**BQ22**

```cypher
MATCH (p:Person)-[r:REVIEWED]-(m:Movie)
RETURN p,r,m
```

![Figure 24](images/baseline/figure_24.png)

Figure 24. REVIEWED relationship pattern.

**Result interpretation:** Person–movie review matches; nine relationships expected.

### 6.7. Advanced bundled queries

**BQ23**

```cypher
MATCH (m:Movie {title: 'Cloud Atlas'})<-[d:DIRECTED]-(p:Person)
RETURN p.name
```

![Figure 25](images/baseline/figure_25.png)

Figure 25. Directors of Cloud Atlas (one hop).

**Result interpretation:** Names of directors of Cloud Atlas.

**BQ24**

```cypher
MATCH (tom:Person {name: "Tom Hanks"})-[:ACTED_IN]->(:Movie)<-[:ACTED_IN]-(p:Person)
RETURN p.name
```

![Figure 26](images/baseline/figure_26.png)

Figure 26. Co-actors of Tom Hanks (two hops through a movie).

**Result interpretation:** Names of people sharing a movie with Tom Hanks; the query does not exclude Tom Hanks or duplicate names.

**BQ25**

```cypher
MATCH (p:Person)-[relatedTo]-(m:Movie {title: "Cloud Atlas"})
RETURN p.name, type(relatedTo)
```

![Figure 27](images/baseline/figure_27.png)

Figure 27. People related to Cloud Atlas, with relationship types.

**Result interpretation:** Names and relationship types of people connected to Cloud Atlas.

**BQ26**

```cypher
MATCH (p:Person {name: 'Kevin Bacon'})-[*1..3]-(hollywood)
RETURN DISTINCT p, hollywood
```

![Figure 28](images/baseline/figure_28.png)

Figure 28. Variable-length traversal from Kevin Bacon, up to three hops; using paths of length one to three.

**Result interpretation:** Distinct reachable endpoints paired with Kevin Bacon, using paths of length one to three.

These are baseline graph traversals, not evidence of a new extension or formal inference engine.

## 7. Python reproduction

The dependency is pinned to `neo4j==5.28.8`. The reproduced script uses getpass for the password and connects to the local instance. The parameterized query traverses Movie ← ACTED_IN — Person — ACTED_IN → Movie to find movies sharing actors with The Matrix.

```python
# Install dependency: python -m pip install neo4j==5.28.8
# Run: python3 reproduce_example.py

from neo4j import GraphDatabase, basic_auth
from getpass import getpass

password = getpass("Enter Neo4j password: ")

driver = GraphDatabase.driver(
  "neo4j://127.0.0.1:7687",
  auth=basic_auth("neo4j", password))

cypher_query = '''
MATCH (movie:Movie {title:$favorite})<-[:ACTED_IN]-(actor)-[:ACTED_IN]->(rec:Movie)
 RETURN distinct rec.title as title LIMIT 20
'''

with driver.session(database="neo4j") as session:
  results = session.read_transaction(
    lambda tx: tx.run(cypher_query,
                      favorite="The Matrix").data())
  for record in results:
    print(record['title'])

driver.close()
```

![Figure 29](images/baseline/figure_29.png)

Figure 29. reproduce_example.py and terminal output.

**Observed result:** Eight returned titles: The Matrix Reloaded, The Matrix Revolutions, The Devil’s Advocate, The Replacements, Johnny Mnemonic, Something’s Gotta Give, Cloud Atlas and V for Vendetta. The terminal shows a deprecation warning for read_transaction; execute_read is the modern replacement. The recorded execution used the original method.


