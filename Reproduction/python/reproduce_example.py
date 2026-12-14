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
