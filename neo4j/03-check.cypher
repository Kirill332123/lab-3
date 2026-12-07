// 19 узлов
MATCH (n:CelestialBody)
RETURN count(n) AS bodies;

// До вывода 14 ORBITS_SUN и 4 ORBITS_PRIMARY.
// После вывода дополнительно 4 HAS_MOON и 4 CO_ORBITS_SUN.
MATCH (:CelestialBody)-[r]->(:CelestialBody)
RETURN type(r) AS relation, count(r) AS total
ORDER BY relation;

// Граф объяснения для Харона.
MATCH (m:Moon {id:'Charon'})-[a:ORBITS_PRIMARY]->(p:DwarfPlanet)-[b:ORBITS_SUN]->(s:CelestialBody {id:'Sun'})
OPTIONAL MATCH (p)-[c:HAS_MOON]->(m)
OPTIONAL MATCH (m)-[d:CO_ORBITS_SUN]->(s)
RETURN m,a,p,b,s,c,d;

// Полный граф для Neo4j Browser.
MATCH (a:CelestialBody)-[r]->(b:CelestialBody)
RETURN a,r,b;
