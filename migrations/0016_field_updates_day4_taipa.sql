-- Day 4 Taipa & Coloane field survey updates:
-- Add 1 place: 樂舊時 (place-lejiushi);
-- Update photos for 6 places (15 new photos total)

INSERT OR REPLACE INTO places (
  id, name, en, cat, area, address, address_en, lat, lng, tags,
  description, description_en, story, story_en, hours, hours_en,
  phone, website, image, status, created_at, updated_at
) VALUES (
  'place-lejiushi',
  '樂舊時',
  '',
  '買',
  '氹仔',
  '澳門氹仔海洋花園大馬路522-526號海洋廣場1樓',
  '1/F, Ocean Plaza, Avenida dos Jardins do Oceano 522-526, Taipa, Macau',
  22.160952,
  113.544191,
  '["重用","減廢"]',
  '',
  '',
  '',
  '',
  '週三至週五 13:00–19:00',
  'Wed–Fri 13:00–19:00',
  '+853 6677 3143',
  '',
  'assets/place-lejiushi-1.jpg' || char(10) || 'assets/place-lejiushi-2.jpg',
  'published',
  '2026-12-30T01:25:00.000Z',
  '2026-12-30T01:25:00.000Z'
);

UPDATE places
SET image = 'assets/place-tiangengge-puti-1.jpg' || char(10) || 'assets/place-tiangengge-puti-2.jpg' || char(10) || 'assets/place-tiangengge-puti-3.jpg',
    updated_at = '2026-12-30T01:34:00.000Z'
WHERE id = 'catalog-13';

UPDATE places
SET image = 'assets/place-tiangengge-glp.jpg',
    updated_at = '2026-12-30T01:34:00.000Z'
WHERE id = 'catalog-15';

UPDATE places
SET image = 'assets/place-love-veggie-1.jpg' || char(10) || 'assets/place-love-veggie-2.jpg',
    updated_at = '2026-12-30T01:34:00.000Z'
WHERE id = 'catalog-29';

UPDATE places
SET image = 'assets/place-puti-veg-1.jpg' || char(10) || 'assets/place-puti-veg-2.jpg',
    updated_at = '2026-12-30T01:34:00.000Z'
WHERE id = 'catalog-31';

UPDATE places
SET image = 'assets/place-sp-tailor-hut.jpg',
    updated_at = '2026-12-30T01:34:00.000Z'
WHERE id = 'catalog-92';

UPDATE places
SET image = 'assets/place-seacpaiwan-edu-1.jpg' || char(10) || 'assets/place-seacpaiwan-edu-2.jpg' || char(10) || 'assets/place-seacpaiwan-edu-3.jpg' || char(10) || 'assets/place-seacpaiwan-edu-4.jpg',
    updated_at = '2026-12-30T01:34:00.000Z'
WHERE id = 'catalog-157';
