DROP TABLE IF EXISTS "temp";
DROP VIEW IF EXISTS "message";

CREATE TABLE IF NOT EXISTS "temp" (
    "phrase" TEXT
);

-- 14	98	4
INSERT INTO "temp" ("phrase")
SELECT substr("sentence", 98, 4) FROM "sentences"
WHERE "id" = 14;

-- 114	3	5
INSERT INTO "temp" ("phrase")
SELECT substr("sentence", 3, 5) FROM "sentences"
WHERE "id" = 114;

-- 618	72	9
INSERT INTO "temp" ("phrase")
SELECT substr("sentence", 72, 9) FROM "sentences"
WHERE "id" = 618;

-- 630	7	3
INSERT INTO "temp" ("phrase")
SELECT substr("sentence", 7, 3) FROM "sentences"
WHERE "id" = 630;

-- 932	12	5
INSERT INTO "temp" ("phrase")
SELECT substr("sentence", 12, 5) FROM "sentences"
WHERE "id" = 932;

-- 2230	50	7
INSERT INTO "temp" ("phrase")
SELECT substr("sentence", 50, 7) FROM "sentences"
WHERE "id" = 2230;

-- 2346	44	10
INSERT INTO "temp" ("phrase")
SELECT substr("sentence", 44, 10) FROM "sentences"
WHERE "id" = 2346;

-- 3041	14	5
INSERT INTO "temp" ("phrase")
SELECT substr("sentence", 14, 5) FROM "sentences"
WHERE "id" = 3041;


-- SELECT * FROM "temp";

CREATE VIEW "message" AS
SELECT * FROM "temp";

-- SELECT * FROM "message";
