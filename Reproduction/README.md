# Reproduce the baseline

Use a fresh local database; do not run write exercises or import into the extended graph.

1. Clone the fork and switch to the `Reproduce` branch after the evidence is committed. The original source is pinned at `51cf90d18c1a7f74bce7a77083543697dfb0139d`.
2. Install Neo4j Desktop 2.3.3 and create a local Neo4j 5.26.34 instance with database `neo4j`, username `neo4j`, and a private password. On Ubuntu the AppImage may require `sudo apt install libfuse2t64`.
3. Start the instance and execute `scripts/movies.cypher` in the Query interface, in the supplied order. Expected observed baseline: 171 nodes and 253 relationships.
4. From the repository root, create a fresh Python environment and install dependencies:

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r code/python/requirements.txt
python -m pip check
python code/python/reproduce_example.py
```

1. Enter the database password when prompted. Expect eight titles (see baseline_reproduction.md section 7)
2. Execute each statement in `baseline_queries.cypher` separately in the Query interface. Do not run the guide's six write exercises.
3. Verify `MATCH (n) RETURN count(n);`, `MATCH ()-[r]->() RETURN count(r);`, `SHOW CONSTRAINTS;` and `SHOW INDEXES;`. Compare with the evidence record.

No random seed is required. Queries without ORDER BY, especially LIMIT queries, may return different order or subsets. These instructions have not been independently tested in a fresh environment.
