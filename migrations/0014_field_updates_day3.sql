-- Day 3 field survey updates:
-- Delete 2 places: 沙律掂 (catalog-9), 喜悅市場社會企業 (catalog-69);
-- Add 3 places: Green house Cafe, 德源回收貿易一人有限公司, 眞善齋;
-- Update 19 places (37 new photos total)

DELETE FROM places WHERE id IN ('catalog-9', 'catalog-69');

INSERT OR REPLACE INTO places (
  id, name, en, cat, area, address, address_en, lat, lng, tags,
  description, description_en, story, story_en, hours, hours_en,
  phone, website, image, status, created_at, updated_at
) VALUES (
  'place-greenhouse-cafe',
  'Green house Cafe',
  'Greenhouse Café (青見咖啡)',
  '食',
  '澳門半島',
  '澳門望廈炮台斜坡',
  'Rampa do Forte de Mong Há (Colina de Mong-Há), Macau',
  22.206723,
  113.548198,
  '["食物","減廢"]',
  '位於望廈炮台斜坡澳門旅遊大學（UTM）望廈校區內的「青見咖啡 Greenhouse Café」，提供咖啡、茶飲及輕食小點，響應校園綠色飲食與環保生活。',
  'Greenhouse Café located inside the Macao University of Tourism (UTM) Mong-Há Campus on Colina de Mong-Há, serving coffee, tea, and light snacks.',
  '',
  '',
  '',
  '',
  '',
  '',
  'assets/place-greenhouse-cafe-1.jpg' || char(10) || 'assets/place-greenhouse-cafe-2.jpg',
  'published',
  '2026-12-28T01:13:00.000Z',
  '2026-12-28T01:13:00.000Z'
);

INSERT OR REPLACE INTO places (
  id, name, en, cat, area, address, address_en, lat, lng, tags,
  description, description_en, story, story_en, hours, hours_en,
  phone, website, image, status, created_at, updated_at
) VALUES (
  'place-deyuan-recycle',
  '德源回收貿易一人有限公司',
  '',
  '買',
  '澳門半島',
  '澳門大興街47號地下',
  'Rua de João de Araújo 47, R/C, Macau',
  22.200831,
  113.541568,
  '["重用","減廢"]',
  '',
  '',
  '',
  '',
  '',
  '',
  '',
  '',
  'assets/place-deyuan-recycle.jpg',
  'published',
  '2026-12-28T01:32:00.000Z',
  '2026-12-28T01:32:00.000Z'
);

INSERT OR REPLACE INTO places (
  id, name, en, cat, area, address, address_en, lat, lng, tags,
  description, description_en, story, story_en, hours, hours_en,
  phone, website, image, status, created_at, updated_at
) VALUES (
  'place-zhenshanzhai',
  '眞善齋',
  '',
  '食',
  '澳門半島',
  '澳門福安街73號地下',
  '',
  22.200528,
  113.54112,
  '["食物"]',
  '',
  '',
  '',
  '',
  '',
  '',
  '',
  '',
  'assets/place-zhenshanzhai.jpg',
  'published',
  '2026-12-28T01:33:00.000Z',
  '2026-12-28T01:33:00.000Z'
);

UPDATE places
SET image = 'assets/place-utm-restaurant-1.jpg' || char(10) || 'assets/place-utm-restaurant-2.jpg',
    updated_at = '2026-12-28T02:20:00.000Z'
WHERE id = 'catalog-4';

UPDATE places
SET image = 'assets/place-vega-vega.jpg',
    updated_at = '2026-12-28T02:20:00.000Z'
WHERE id = 'catalog-6';

UPDATE places
SET image = 'assets/place-veggie-macau-1.jpg' || char(10) || 'assets/place-veggie-macau-2.jpg',
    updated_at = '2026-12-28T02:20:00.000Z'
WHERE id = 'catalog-10';

UPDATE places
SET image = 'assets/place-cheongsauchai-1.jpg' || char(10) || 'assets/place-cheongsauchai-2.jpg',
    updated_at = '2026-12-28T02:20:00.000Z'
WHERE id = 'catalog-16';

UPDATE places
SET image = 'assets/place-weishifang.jpg',
    updated_at = '2026-12-28T02:20:00.000Z'
WHERE id = 'catalog-17';

UPDATE places
SET image = 'assets/place-jixiang-veggie.jpg',
    updated_at = '2026-12-28T02:20:00.000Z'
WHERE id = 'catalog-23';

UPDATE places
SET name = '仙台素料雜貨（義字街店）Sin Toi',
    image = 'assets/place-sintoi-yizi.jpg',
    updated_at = '2026-12-28T02:20:00.000Z'
WHERE id = 'catalog-24';

UPDATE places
SET image = 'assets/place-gongdemen-taishan.jpg',
    updated_at = '2026-12-28T02:20:00.000Z'
WHERE id = 'catalog-26';

UPDATE places
SET image = 'assets/place-ruyizhai.jpg',
    updated_at = '2026-12-28T02:20:00.000Z'
WHERE id = 'catalog-30';

UPDATE places
SET image = 'assets/place-more-more-veggie-1.jpg' || char(10) || 'assets/place-more-more-veggie-2.jpg',
    updated_at = '2026-12-28T02:20:00.000Z'
WHERE id = 'catalog-46';

UPDATE places
SET image = 'assets/place-love-earth.jpg',
    description = '',
    description_en = '',
    story = '',
    story_en = '',
    updated_at = '2026-12-28T02:20:00.000Z'
WHERE id = 'catalog-54';

UPDATE places
SET image = 'assets/place-salvation-horta-1.jpg' || char(10) || 'assets/place-salvation-horta-2.jpg' || char(10) || 'assets/place-salvation-horta-3.jpg',
    hours = '週一至週六 10:00–19:00（或至20:30）；週日 13:30–20:00',
    updated_at = '2026-12-28T02:20:00.000Z'
WHERE id = 'catalog-71';

UPDATE places
SET image = 'assets/place-sinmeng-1.jpg' || char(10) || 'assets/place-sinmeng-2.jpg' || char(10) || 'assets/place-sinmeng-3.jpg',
    updated_at = '2026-12-28T02:20:00.000Z'
WHERE id = 'catalog-75';

UPDATE places
SET image = 'assets/place-fuhong-baoli.jpg',
    updated_at = '2026-12-28T02:20:00.000Z'
WHERE id = 'catalog-76';

UPDATE places
SET image = 'assets/place-taiyang-clean.jpg',
    updated_at = '2026-12-28T02:20:00.000Z'
WHERE id = 'catalog-78';

UPDATE places
SET image = 'assets/place-mongha-eco-1.jpg' || char(10) || 'assets/place-mongha-eco-2.jpg' || char(10) || 'assets/place-mongha-eco-3.jpg' || char(10) || 'assets/place-mongha-eco-4.jpg' || char(10) || 'assets/place-mongha-eco-5.jpg' || char(10) || 'assets/place-mongha-eco-6.jpg',
    updated_at = '2026-12-28T02:20:00.000Z'
WHERE id = 'catalog-151';

UPDATE places
SET image = 'assets/place-dspa-1.jpg' || char(10) || 'assets/place-dspa-2.jpg',
    updated_at = '2026-12-28T02:20:00.000Z'
WHERE id = 'catalog-162';

UPDATE places
SET name = '利安環保資源回收行',
    en = 'Lee On Recycle Resources Company',
    address = '澳門大纜巷40號B地下',
    address_en = '',
    description = '',
    description_en = '',
    story = '',
    story_en = '',
    hours = '',
    hours_en = '',
    website = '',
    image = 'assets/place-lee-on-recycle.jpg',
    updated_at = '2026-12-28T02:20:00.000Z'
WHERE id = 'catalog-163';

UPDATE places
SET image = 'assets/place-mepva.jpg',
    updated_at = '2026-12-28T02:20:00.000Z'
WHERE id = 'catalog-165';
