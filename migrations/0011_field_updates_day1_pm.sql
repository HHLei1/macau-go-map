-- Day 1 PM field survey updates: remove 澳門綠色環境保護協會, update photos for Oxfam, Woodlands, Friends U Can Keep, and Concept H

DELETE FROM places WHERE id = 'catalog-167';

UPDATE places
SET image = 'assets/place-oxfam-1.jpg' || char(10) || 'assets/place-oxfam-2.jpg',
    updated_at = '2026-12-15T09:16:00.000Z'
WHERE id = 'catalog-154';

UPDATE places
SET image = 'assets/catalog-0d621527-8c49-58d7-b611-408ce9b5acc8.webp'
         || char(10) || 'assets/place-woodlands-1.jpg'
         || char(10) || 'assets/place-woodlands-2.jpg'
         || char(10) || 'assets/place-woodlands-3.jpg'
         || char(10) || 'assets/place-woodlands-4.jpg'
         || char(10) || 'assets/place-woodlands-5.jpg'
         || char(10) || 'assets/place-woodlands-6.jpg',
    updated_at = '2026-12-15T09:16:00.000Z'
WHERE id = 'catalog-51';

UPDATE places
SET image = 'assets/catalog-05410378-f5ec-541c-96ec-266239f88bdf.webp' || char(10) || 'assets/place-friendsucankeep-1.jpg',
    updated_at = '2026-12-15T09:16:00.000Z'
WHERE id = 'catalog-57';

UPDATE places
SET image = 'assets/place-concepth.jpg',
    updated_at = '2026-12-15T09:16:00.000Z'
WHERE id = 'catalog-25';
