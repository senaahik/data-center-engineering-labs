SELECT component, COUNT(*) AS tickets
FROM incidents
GROUP BY component
ORDER BY tickets DESC, component;

SELECT host_id, component, symptom, COUNT(*) AS tickets,
       MIN(opened_date) AS first_seen,
       MAX(opened_date) AS last_seen
FROM incidents
GROUP BY host_id, component, symptom
HAVING COUNT(*) > 1
ORDER BY tickets DESC, host_id;
