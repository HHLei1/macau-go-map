-- Complete all remaining place photos (100% coverage across 131 places):
-- Delete MIECF (catalog-101);
-- Add photos for 米量雜貨店MaiLon Store (catalog-64), 環保加Fun站（巴波沙）(catalog-175), 環保加Fun站（林茂塘）(catalog-177)

DELETE FROM places WHERE id = 'catalog-101';

UPDATE places
SET image = 'assets/place-mailon-1.jpg' || char(10) || 'assets/place-mailon-2.jpg',
    updated_at = '2026-12-30T02:39:00.000Z'
WHERE id = 'catalog-64';

UPDATE places
SET image = 'assets/place-ecofun-barbosa.jpg',
    updated_at = '2026-12-30T02:39:00.000Z'
WHERE id = 'catalog-175';

UPDATE places
SET image = 'assets/place-ecofun-lammautong-1.jpg' || char(10) || 'assets/place-ecofun-lammautong-2.jpg',
    updated_at = '2026-12-30T02:39:00.000Z'
WHERE id = 'catalog-177';
