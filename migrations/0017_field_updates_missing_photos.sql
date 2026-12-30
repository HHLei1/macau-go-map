-- Fill missing photos for 5 places (7 new photos total):
-- 清清哋Taste of Light (catalog-47), 路氹城生態保護區 (catalog-97),
-- 環保加Fun站（石排灣）(catalog-169), 環保加Fun站（青洲）(catalog-170), 環保加Fun站（佑漢）(catalog-171)

UPDATE places
SET image = 'assets/place-taste-of-light.jpg',
    updated_at = '2026-12-30T02:06:00.000Z'
WHERE id = 'catalog-47';

UPDATE places
SET image = 'assets/place-cotai-eco-1.jpg' || char(10) || 'assets/place-cotai-eco-2.jpg' || char(10) || 'assets/place-cotai-eco-3.jpg',
    updated_at = '2026-12-30T02:06:00.000Z'
WHERE id = 'catalog-97';

UPDATE places
SET image = 'assets/place-ecofun-seacpaiwan.jpg',
    updated_at = '2026-12-30T02:06:00.000Z'
WHERE id = 'catalog-169';

UPDATE places
SET image = 'assets/place-ecofun-qingzhou.jpg',
    updated_at = '2026-12-30T02:06:00.000Z'
WHERE id = 'catalog-170';

UPDATE places
SET image = 'assets/place-ecofun-iaohon.jpg',
    updated_at = '2026-12-30T02:06:00.000Z'
WHERE id = 'catalog-171';
