// Проверить число тел и распределение отношений до и после вывода.
MATCH (n:CelestialBody) RETURN count(n) AS bodies;

MATCH (:CelestialBody)-[r]->(:CelestialBody)
RETURN type(r) AS relation, count(r) AS total
ORDER BY relation;

// Четыре дуги после вывода, две до него.
MATCH (m:Moon {id:'Charon'})-[a:ORBITS_PRIMARY]->
(p:DwarfPlanet)-[b:ORBITS_SUN]->(s:CelestialBody {id:'Sun'})
OPTIONAL MATCH (p)-[c:HAS_MOON]->(m)
OPTIONAL MATCH (m)-[d:CO_ORBITS_SUN]->(s)
RETURN m,a,p,b,s,c,d;

// Выведенные факты о Хароне с явным направлением.
MATCH (a)-[r:HAS_MOON|CO_ORBITS_SUN]->(b)
WHERE a.id='Charon' OR b.id='Charon'
RETURN a.name AS source, type(r) AS relation, b.name AS target
ORDER BY relation;

// Полный граф в текущем состоянии.
MATCH (a:CelestialBody)-[r]->(b:CelestialBody) RETURN a,r,b;
