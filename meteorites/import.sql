DROP TABLE IF EXISTS "temp";
DROP TABLE IF EXISTS "meteorites";

.import --csv --skip 0 meteorites.csv temp

-- SELECT * FROM "temp"
-- LIMIT 5;

DELETE FROM "temp" WHERE "long" IS NULL;

UPDATE "temp" SET "mass" = NULL
WHERE "mass" = '';
UPDATE "temp" SET "year" = NULL
WHERE "year" = '';
UPDATE "temp" SET "lat" = NULL
WHERE "lat" = '';
UPDATE "temp" SET "long" = NULL
WHERE "long" = '';

UPDATE "temp" SET "mass" = (
    SELECT ROUND("mass", 2) FROM "temp"
);
UPDATE "temp" SET "lat" = (
    SELECT ROUND("lat", 2) FROM "temp"
);
UPDATE "temp" SET "long" = (
    SELECT ROUND("long", 2) FROM "temp"
);

-- SELECT * FROM "temp"
-- LIMIT 5;
-- SELECT COUNT(*) FROM "temp";



CREATE TABLE IF NOT EXISTS "meteorites" (
    "id" INTEGER,
    "name" TEXT NOT NULL,
    "class" TEXT NOT NULL,
    "mass" REAL,
    "discovery" TEXT NOT NULL CHECK("discovery" IN ('Fell', 'Found')),
    "year" NUMERIC,
    "lat" REAL,
    "long" REAL,
    PRIMARY KEY("id")
);

INSERT INTO "meteorites" ("name", "class", "mass", "discovery", "year", "lat", "long")
SELECT "name", "class", "mass", "discovery", "year", "lat", "long"
FROM "temp"
WHERE "nametype" != 'Relict'
-- AND "descovery" IN ('Fell', 'Found')
ORDER BY "year", "name";

-- SELECT * FROM "meteorites"
-- LIMIT 5;
-- SELECT COUNT(*) FROM "meteorites";


DROP TABLE IF EXISTS "temp";
