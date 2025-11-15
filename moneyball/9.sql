SELECT "name", ROUND(AVG("salary"), 2) AS "average salary" FROM "teams"
JOIN "salaries" ON "salaries"."team_id" = "teams"."id"
WHERE "teams"."year" = 2001
AND "salaries"."year" = 2001
GROUP BY "team_id"
ORDER BY "average salary"
LIMIT 5;
