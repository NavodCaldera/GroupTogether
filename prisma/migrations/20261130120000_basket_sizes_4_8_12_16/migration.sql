-- A basket is 4, 8, 12 or 16 families (DEC-032). Each size keeps the discount of the size it replaces;
-- 16 starts at 12's. Baskets already started keep their size, which never changes.
ALTER TABLE "PackVersion" DROP CONSTRAINT "PackVersion_discount_check";
ALTER TABLE "PackVersion" RENAME COLUMN "discount5" TO "discount4";
ALTER TABLE "PackVersion" RENAME COLUMN "discount10" TO "discount8";
ALTER TABLE "PackVersion" RENAME COLUMN "discount15" TO "discount12";
ALTER TABLE "PackVersion" ADD COLUMN "discount16" DECIMAL(5,2) NOT NULL DEFAULT 0;
UPDATE "PackVersion" SET "discount16" = "discount12";
ALTER TABLE "PackVersion" ADD CONSTRAINT "PackVersion_discount_check"
  CHECK ("discount4" BETWEEN 0 AND 90 AND "discount8" BETWEEN 0 AND 90
    AND "discount12" BETWEEN 0 AND 90 AND "discount16" BETWEEN 0 AND 90);

ALTER TABLE "PackGroup" DROP CONSTRAINT "PackGroup_size_check";
ALTER TABLE "PackGroup" ADD CONSTRAINT "PackGroup_size_check"
  CHECK ("size" IN (4, 8, 12, 16, 5, 10, 15)); -- 5, 10 and 15 only on baskets started before this
