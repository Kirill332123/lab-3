// SWRL InferHasMoon
MATCH (m:Moon)-[:ORBITS_PRIMARY]->(p:CelestialBody)
MERGE (p)-[r:HAS_MOON]->(m)
RETURN p.name AS primary, type(r) AS rule_result, m.name AS moon
ORDER BY primary, moon;

// SWRL InferCoOrbitsSun
MATCH (m:Moon)-[:ORBITS_PRIMARY]->(p:CelestialBody)-[:ORBITS_SUN]->(s:CelestialBody {id:'Sun'})
MERGE (m)-[r:CO_ORBITS_SUN]->(s)
RETURN m.name AS moon, p.name AS primary, type(r) AS rule_result, s.name AS center
ORDER BY moon;
