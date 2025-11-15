SELECT "id", "last_name", "height", "weight" FROM "players"
WHERE "birth_state" = "NY" AND "first_name" = "Bill" AND "height" IS NOT NULL AND "weight" IS NOT NULL
ORDER BY "weight" DESC, "height" DESC, "last_name"
LIMIT 20;
