-- Day 3 PM field survey updates:
-- Delete 4 places: 森島選物 (catalog-66), 澳門明愛福悠坊 (catalog-70), 澳門快菲爾 Fifie (catalog-81), 市政署園林綠化廳自然護理處 (catalog-155);
-- Replace catalog-81 with place-qili in daily route;
-- Update photos for 5 places (7 new photos total)

DELETE FROM places WHERE id IN ('catalog-66', 'catalog-70', 'catalog-81', 'catalog-155');

UPDATE routes
SET place_ids = '["catalog-75","place-qili","catalog-77","catalog-63","catalog-172","catalog-163","catalog-6"]',
    updated_at = '2026-12-28T03:05:00.000Z'
WHERE id = 'daily';

UPDATE places
SET image = 'assets/place-dlight.jpg',
    updated_at = '2026-12-28T03:05:00.000Z'
WHERE id = 'catalog-8';

UPDATE places
SET image = 'assets/place-tiangengge-qingzhou.jpg',
    updated_at = '2026-12-28T03:05:00.000Z'
WHERE id = 'catalog-14';

UPDATE places
SET image = 'assets/place-so-kitchen.jpg',
    updated_at = '2026-12-28T03:05:00.000Z'
WHERE id = 'catalog-41';

UPDATE places
SET image = 'assets/place-shanyuan-1.jpg' || char(10) || 'assets/place-shanyuan-2.jpg',
    updated_at = '2026-12-28T03:05:00.000Z'
WHERE id = 'catalog-45';

UPDATE places
SET image = 'assets/place-sjoey-1.jpg' || char(10) || 'assets/place-sjoey-2.jpg',
    updated_at = '2026-12-28T03:05:00.000Z'
WHERE id = 'catalog-49';
