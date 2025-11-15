
-- *** The Lost Letter ***
-- UTIL INFORMATION
-- 900 Somerville Avenue
-- package for Varsha
-- Varsha lives in 2 Finnegan Street
-- congratulatory note
-- see if package with congratulatory note content exits
SELECT * FROM "packages" WHERE "contents" LIKE "%congratulatory note%";
SELECT * FROM "packages" WHERE "contents" LIKE "%congratulatory%";
-- compare if package sent from correct address
SELECT * FROM "packages"
JOIN "addresses" ON "addresses"."id" = "packages"."from_address_id"
WHERE "contents" LIKE "%congratulatory%";
-- compare if package sent to correct address
SELECT * FROM "packages"
JOIN "addresses" ON "addresses"."id" = "packages"."to_address_id"
WHERE "contents" LIKE "%congratulatory%";
-- get the correct to address
SELECT * FROM "addresses"
WHERE "address" LIKE "2 F%n Street";
-- union tables for better visualization
SELECT "packages"."id", "packages"."contents",
    "a1"."address" AS "from_address",
    "a2"."address" AS "to_address" FROM "packages"
JOIN "addresses" AS "a1" ON "a1"."id" = "packages"."from_address_id"
JOIN "addresses" AS "a2" ON "a2"."id" = "packages"."to_address_id"
WHERE "contents" LIKE "%congratulatory%";
-- *** The Devious Delivery ***
-- UTIL INFORMATION
-- THERE IS NO FROM ADDRESS
-- Look for all packages sent without from address
SELECT * FROM "packages" WHERE "from_address_id" IS NULL;
-- GET TYPE OF ADDRESS THAT RECIVED THE PACKAGE
SELECT "type" FROM "addresses"
WHERE "id" = (
    SELECT "address_id" FROM "scans"
    WHERE "package_id" IN (
        SELECT "id" FROM "packages"
        WHERE "from_address_id" IS NULL
    )
    AND "address_id" != (
        SELECT "to_address_id" FROM "packages"
        WHERE "from_address_id" IS NULL
    )
);
-- *** The Forgotten Gift ***
-- UTIL INFORMATION
-- to 728 Maple Place
-- from 109 Tileston Street
-- two weeks ago
SELECT * FROM "packages"
JOIN "addresses" AS "a1" ON "a1"."id" = "packages"."from_address_id"
JOIN "addresses" AS "a2" ON "a2"."id" = "packages"."to_address_id"
WHERE "contents" LIKE "%gift%"
AND "a1"."address" LIKE "%Tileston Street%";
-- AND "a1"."address" = "109 Tileston Street";
-- AND "a2"."address" = "109 Tileston Street";

-- GET ALL INFORMATION ABOUT BOTH ADDRESSES
SELECT * FROM "addresses"
WHERE "address" = "109 Tileston Street";
SELECT * FROM "addresses"
WHERE "address" = "728 Maple Place";
-- GET SCANS REGISTER FOR THAT PACKAGE
SELECT * FROM "scans"
WHERE "address_id" = (
    SELECT "id" FROM "addresses"
    WHERE "address" = "109 Tileston Street"
) AND "action" = "Pick";

SELECT * FROM "scans"
WHERE "address_id" = (
    SELECT "id" FROM "addresses"
    WHERE "address" = "728 Maple Place"
);

-- UTIL INFO: "driver_id" = 11, "package_id" = 10432
-- GET PACKAGE
SELECT * FROM "packages"
WHERE "id" = (
    SELECT "package_id" FROM "scans"
    WHERE "address_id" = (
        SELECT "id" FROM "addresses"
        WHERE "address" = "109 Tileston Street"
    ) AND "action" = "Pick"
);
-- GETING WHO HAS IT
SELECT "name" FROM "drivers"
WHERE "id" = (
    SELECT "driver_id" FROM "scans"
    WHERE "package_id" = (
        SELECT "package_id" FROM "scans"
        WHERE "address_id" = (
            SELECT "id" FROM "addresses"
            WHERE "address" = "109 Tileston Street"
        )
    ) AND "action" = "Pick"
    ORDER BY "timestamp" DESC
    LIMIT 1
);
