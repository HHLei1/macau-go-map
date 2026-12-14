-- Remove takeout-only places, duplicates, demo seed places, test entries, and all 環保加Fun站 under 修
DELETE FROM places WHERE id IN (
  'catalog-19','catalog-20','catalog-35','catalog-36','catalog-37','catalog-38',
  'catalog-39','catalog-42','catalog-43','catalog-53','catalog-56',
  '21d95b89-be46-40de-b3d6-7c3f4b948467','7839a7e7-56d4-40e2-a20e-583f630d32c2',
  'cafe','market',
  'catalog-67','shop',
  'catalog-79','catalog-80','afa','repairbike','reuse',
  'catalog-82','catalog-83','catalog-84','catalog-85','catalog-86',
  'catalog-87','catalog-88','catalog-89','catalog-90','catalog-91',
  'coast','garden',
  'catalog-153','bookshop','learn',
  'catalog-259','youth','coastcare'
) OR lower(trim(name)) = 'test' OR (cat = '修' AND name LIKE '%環保加Fun站%');

-- Add 利瑪竇中學 and 海星中學 under 學 with real photos and coordinates
INSERT OR REPLACE INTO places (
  id, name, en, cat, area, address, address_en, lat, lng, tags,
  description, description_en, story, story_en, hours, hours_en,
  phone, website, image, status, created_at, updated_at
) VALUES (
  'school-ricci',
  '利瑪竇中學',
  'Colégio Mateus Ricci',
  '學',
  '澳門半島',
  '澳門大三巴巷1號A（中小學部）',
  'Travessa de S. Paulo 1A, Macau',
  22.19644,
  113.541288,
  '["社區","青年"]',
  '澳門積極推動綠色校園與可持續發展教育的學校，曾獲環境保護局頒發「綠色學校傑出表現獎」，並定期舉辦減碳講座與無痕山林戶外環保學習活動。',
  'A Macau school recognised with the Green School Outstanding Performance Award, actively promoting low-carbon learning and Leave No Trace outdoor environmental education.',
  '',
  '',
  '',
  '',
  '+853 2896 5344',
  'https://www.ricci.edu.mo',
  'assets/school-ricci.jpg',
  'published',
  '2026-12-14T02:42:00.000Z',
  '2026-12-14T02:42:00.000Z'
);

INSERT OR REPLACE INTO places (
  id, name, en, cat, area, address, address_en, lat, lng, tags,
  description, description_en, story, story_en, hours, hours_en,
  phone, website, image, status, created_at, updated_at
) VALUES (
  'school-estrela',
  '海星中學',
  'Escola Estrela do Mar',
  '學',
  '澳門半島',
  '澳門高樓街36號',
  'Rua do Padre António 36, Macau',
  22.189182,
  113.535051,
  '["社區","青年"]',
  '位於澳門高樓街的傳統學校，重視全人與公民環保教育，透過實地考察本地環保設施及生活化減廢活動，引導學生從日常實踐綠色校園與資源回收。',
  'A historic school on Rua do Padre António promoting everyday environmental awareness, waste-reduction habits and field visits to local eco-facilities.',
  '',
  '',
  '',
  '',
  '+853 2897 6464',
  'https://edm.edu.mo',
  'assets/school-estrela.jpg',
  'published',
  '2026-12-14T02:42:00.000Z',
  '2026-12-14T02:42:00.000Z'
);

-- Update the 3 homepage routes to use verified real Macau places
UPDATE routes
SET place_ids = '["catalog-158","catalog-64","catalog-4","catalog-5","catalog-68","catalog-154"]',
    updated_at = '2026-12-14T02:45:00.000Z'
WHERE id = 'food';

UPDATE routes
SET place_ids = '["catalog-75","catalog-81","catalog-77","catalog-65","catalog-172","catalog-163","catalog-6"]',
    updated_at = '2026-12-14T02:45:00.000Z'
WHERE id = 'daily';

UPDATE routes
SET place_ids = '["catalog-96","catalog-97","catalog-98","catalog-157","catalog-99","catalog-102"]',
    updated_at = '2026-12-14T02:45:00.000Z'
WHERE id = 'nature';

-- Update linked places on the 3 seed articles
UPDATE articles SET place_id = 'catalog-75', updated_at = '2026-12-14T02:45:00.000Z' WHERE id = 'story-afa';
UPDATE articles SET place_id = 'catalog-158', updated_at = '2026-12-14T02:45:00.000Z' WHERE id = 'story-garden';
UPDATE articles SET place_id = 'catalog-164', updated_at = '2026-12-14T02:45:00.000Z' WHERE id = 'story-youth';

-- Update stored featureImage if still pointing to deleted 阿發修鞋店 illustration
UPDATE site_settings
SET content = replace(content, '"assets/flat-afa.webp"', '"assets/flat-garden.webp"'),
    updated_at = '2026-12-14T02:45:00.000Z'
WHERE id = 1 AND content LIKE '%"featureImage":"assets/flat-afa.webp"%';
