SELECT "p"."first_name", "p"."last_name"
FROM "players" AS "p"
JOIN "salaries" AS "s" ON "p"."id" = "s"."player_id"
JOIN "performances" AS "perf" ON "p"."id" = "perf"."player_id"
WHERE "s"."year" = 2001
  AND "perf"."year" = 2001
  AND "perf"."H" > 0
  AND "perf"."RBI" > 0
  AND "p"."id" IN (
    SELECT "p1"."id"
    FROM "players" "p1"
    JOIN "salaries" AS "s1" ON "p1"."id" = "s1"."player_id"
    JOIN "performances" AS "perf1" ON "p1"."id" = "perf1"."player_id"
    WHERE "s1"."year" = 2001
      AND "perf1"."year" = 2001
      AND "perf1"."H" > 0
    ORDER BY ("s1"."salary" * 1.0 / "perf1"."H") ASC
    LIMIT 10
  )
  AND "p"."id" IN (
    SELECT "p2"."id"
    FROM "players" AS "p2"
    JOIN "salaries" AS "s2" ON p2.id = "s2"."player_id"
    JOIN "performances" AS "perf2" ON "p2"."id" = "perf2"."player_id"
    WHERE "s2"."year" = 2001
      AND "perf2"."year" = 2001
      AND "perf2"."RBI" > 0
    ORDER BY ("s2"."salary" * 1.0 / "perf2"."RBI") ASC
    LIMIT 10
  )
ORDER BY "p"."id", "p"."last_name";
