-- Populate verified coordinates for 9 previously unpinned Macau places (catalog-16..catalog-176)
UPDATE places SET lat = 22.204932, lng = 113.546211, updated_at = '2026-12-14T01:40:00.000Z' WHERE id = 'catalog-16' AND (lat IS NULL OR lng IS NULL);
UPDATE places SET lat = 22.197210, lng = 113.545920, updated_at = '2026-12-14T01:40:00.000Z' WHERE id = 'catalog-63' AND (lat IS NULL OR lng IS NULL);
UPDATE places SET lat = 22.207964, lng = 113.549244, updated_at = '2026-12-14T01:40:00.000Z' WHERE id = 'catalog-69' AND (lat IS NULL OR lng IS NULL);
UPDATE places SET lat = 22.204710, lng = 113.548233, updated_at = '2026-12-14T01:40:00.000Z' WHERE id = 'catalog-70' AND (lat IS NULL OR lng IS NULL);
UPDATE places SET lat = 22.152880, lng = 113.556750, updated_at = '2026-12-14T01:40:00.000Z' WHERE id = 'catalog-89' AND (lat IS NULL OR lng IS NULL);
UPDATE places SET lat = 22.144734, lng = 113.558939, updated_at = '2026-12-14T01:40:00.000Z' WHERE id = 'catalog-101' AND (lat IS NULL OR lng IS NULL);
UPDATE places SET lat = 22.190497, lng = 113.533017, updated_at = '2026-12-14T01:40:00.000Z' WHERE id = 'catalog-156' AND (lat IS NULL OR lng IS NULL);
UPDATE places SET lat = 22.126320, lng = 113.558650, updated_at = '2026-12-14T01:40:00.000Z' WHERE id = 'catalog-157' AND (lat IS NULL OR lng IS NULL);
UPDATE places SET lat = 22.152880, lng = 113.556750, updated_at = '2026-12-14T01:40:00.000Z' WHERE id = 'catalog-176' AND (lat IS NULL OR lng IS NULL);
