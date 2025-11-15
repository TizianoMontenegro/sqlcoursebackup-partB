SELECT "salary" FROM "salaries"
WHERE "player_id" = (
    SELECT "id" FROM "players"
    WHERE "id" = (
        SELECT "player_id" FROM "performances"
        WHERE "year" = 2001
        ORDER BY "HR" DESC
    )
) AND "year" = 2001;
