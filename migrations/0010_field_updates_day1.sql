-- Day 1 field survey updates: remove 5 outdated places, add multi-photo gallery for 尚膳蔬食, add 3 newly surveyed local spots

DELETE FROM places WHERE id IN (
  'catalog-168',
  'catalog-156',
  'catalog-40',
  'catalog-21',
  'catalog-164'
);

UPDATE articles
SET place_id = 'catalog-163',
    updated_at = '2026-12-15T04:12:00.000Z'
WHERE id = 'story-youth';

UPDATE places
SET image = 'assets/catalog-50a6b98e-a677-5456-aee8-6542e6d2ada2.webp' || char(10) || 'assets/place-shangshan-1.jpg' || char(10) || 'assets/place-shangshan-2.jpg',
    updated_at = '2026-12-15T04:12:00.000Z'
WHERE id = 'catalog-27';

INSERT OR REPLACE INTO places (
  id, name, en, cat, area, address, address_en, lat, lng, tags,
  description, description_en, story, story_en, hours, hours_en,
  phone, website, image, status, created_at, updated_at
) VALUES (
  'place-ruyizhai-banqian',
  '澳門儒意齋板前素食料理',
  'Macau Yu Yee Chai — Counter-seated Vegetarian Restaurant',
  '食',
  '澳門半島',
  '澳門羅保博士街5號立興大廈地下A1-A2室, Rua do Dr. Pedro José Lobo n.º 5, A1-A2, Macau',
  'Rua do Dr. Pedro José Lobo n.º 5, A1-A2, Macau',
  22.191868,
  113.540878,
  '["食物"]',
  '位於澳門南灣羅保博士街的一家板前素食料理小店，主打溫暖精緻的素食料理。',
  'A warm counter-seated vegetarian restaurant on Rua do Dr. Pedro José Lobo in Nam Van, Macau.',
  '',
  '',
  '09:00 - 21:00（逢星期日休息）',
  '09:00 - 21:00 (Closed on Sundays)',
  '',
  '',
  'assets/place-ruyizhai-banqian-1.jpg' || char(10) || 'assets/place-ruyizhai-banqian-2.jpg',
  'published',
  '2026-12-15T04:01:00.000Z',
  '2026-12-15T04:01:00.000Z'
);

INSERT OR REPLACE INTO places (
  id, name, en, cat, area, address, address_en, lat, lng, tags,
  description, description_en, story, story_en, hours, hours_en,
  phone, website, image, status, created_at, updated_at
) VALUES (
  'place-chengcheng',
  '晶晶改衫',
  'Quinquilharia Cheng Cheng (Clothing Alteration & Repair)',
  '修',
  '澳門半島',
  '澳門小販巷7-A號地舖',
  'Travessa dos Vendilhões 7-A, R/C, Macau',
  22.189844,
  113.533827,
  '["重用","社區"]',
  '下環街坊改衣及修補老店（晶晶服裝百貨），經營百貨、鈒骨與修補，改衣、改褲約 20–25 元。',
  'Neighbourhood tailoring and clothing repair shop in Barra offering hemming, overlocking and alterations (around MOP 20–25 for shirts and trousers).',
  '',
  '',
  '09:30 - 13:00、14:30 - 18:30',
  '09:30 - 13:00, 14:30 - 18:30',
  '+853 2896 6605',
  '',
  'assets/place-chengcheng-1.jpg' || char(10) || 'assets/place-chengcheng-2.jpg',
  'published',
  '2026-12-15T04:08:00.000Z',
  '2026-12-15T04:08:00.000Z'
);

INSERT OR REPLACE INTO places (
  id, name, en, cat, area, address, address_en, lat, lng, tags,
  description, description_en, story, story_en, hours, hours_en,
  phone, website, image, status, created_at, updated_at
) VALUES (
  'place-chunsek',
  '鑽石電業行',
  'Artigos Eléctricos Chun Sek (Appliance Repair)',
  '修',
  '澳門半島',
  '澳門小販巷13號地舖',
  'Travessa dos Vendilhões 13, R/C, Macau',
  22.18993,
  113.53396,
  '["重用","社區"]',
  '下環街坊電器維修及水電工程老店，提供洗衣機、雪櫃、冷氣機、電視機及各類家用電器修理與零件服務。',
  'Neighbourhood electrical and appliance repair shop in Barra servicing washing machines, fridges, air conditioners, fans and household electronics.',
  '',
  '',
  '',
  '',
  '+853 2859 5156',
  '',
  'assets/place-chunsek.jpg',
  'published',
  '2026-12-15T04:10:00.000Z',
  '2026-12-15T04:10:00.000Z'
);
