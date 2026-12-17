-- Day 2 PM field survey updates:
-- Delete StuffBOX (catalog-65) & update daily route;
-- Add 4 places: 古着屋, 阿灣古著 Vintage Around, MAMADAY, 綺麗洋服制服;
-- Update 8 places: 八分目, 愛素食（連勝店）, 申城素坊, 香積樸臻, 日Rise, 集點.PickUp Point (renamed from O.N.E), 五月沐苔 The Moss Natural Life, 澳門低碳發展協會

DELETE FROM places WHERE id = 'catalog-65';

UPDATE routes
SET place_ids = '["catalog-75","catalog-81","catalog-77","catalog-63","catalog-172","catalog-163","catalog-6"]',
    updated_at = '2026-12-17T04:38:00.000Z'
WHERE id = 'daily';

INSERT OR REPLACE INTO places (
  id, name, en, cat, area, address, address_en, lat, lng, tags,
  description, description_en, story, story_en, hours, hours_en,
  phone, website, image, status, created_at, updated_at
) VALUES (
  'place-furugiya-hiyori',
  '古着屋',
  'Furugiya Hiyori — Used & Vintage',
  '買',
  '澳門半島',
  '澳門水坑尾巷16號A',
  'Travessa dos Santos 16-A, Macau',
  22.195484,
  113.54434,
  '["重用","減廢"]',
  '藏身於水坑尾巷的日系古著選物小店（古着屋 日和），精選二手服飾與復古單品，推動衣物循環再穿。',
  'A cosy used & vintage clothing shop tucked inside Travessa dos Santos, curating pre-loved garments for circular fashion.',
  '',
  '',
  '14:30 - 20:00',
  '14:30 - 20:00',
  '',
  'https://www.instagram.com/furugiya_hiyori/',
  'assets/place-furugiya-hiyori.jpg',
  'published',
  '2026-12-17T01:51:00.000Z',
  '2026-12-17T01:51:00.000Z'
);

INSERT OR REPLACE INTO places (
  id, name, en, cat, area, address, address_en, lat, lng, tags,
  description, description_en, story, story_en, hours, hours_en,
  phone, website, image, status, created_at, updated_at
) VALUES (
  'place-vintage-around',
  '阿灣古著 Vintage Around',
  'Vintage Around',
  '買',
  '澳門半島',
  '澳門荷蘭園大馬路44B (塔石廣場行車隧道向盧九方向第二個燈位，童畫王國旁)',
  'Avenida do Conselheiro Ferreira de Almeida 44B, Macau',
  22.199099,
  113.547589,
  '["重用","減廢"]',
  '位於荷蘭園大馬路的本地古著選物店，精選多款復古外套、襯衫與二手服飾，推動惜物重穿的循環時尚。',
  'Local vintage clothing store on Avenida do Conselheiro Ferreira de Almeida offering curated pre-loved jackets, shirts and retro apparel.',
  '',
  '',
  '',
  '',
  '',
  'https://www.facebook.com/vintagearoundmo',
  'assets/place-vintage-around.jpg',
  'published',
  '2026-12-17T04:13:00.000Z',
  '2026-12-17T04:13:00.000Z'
);

INSERT OR REPLACE INTO places (
  id, name, en, cat, area, address, address_en, lat, lng, tags,
  description, description_en, story, story_en, hours, hours_en,
  phone, website, image, status, created_at, updated_at
) VALUES (
  'place-mamaday',
  'MAMADAY',
  'MAMADAY — Vintage Used Select',
  '買',
  '澳門半島',
  '澳門荷蘭園大馬路30-A',
  'Avenida do Conselheiro Ferreira de Almeida 30-A, Macau',
  22.19706,
  113.54605,
  '["重用","減廢"]',
  '位於荷蘭園大馬路的古著與二手選物店（Vintage Used Select），精選復古服飾及特色二手單品。',
  'Vintage and pre-loved select store on Avenida do Conselheiro Ferreira de Almeida curating unique second-hand garments.',
  '',
  '',
  '週一至週日 12:00 - 20:00',
  'Mon–Sun 12:00 - 20:00',
  '',
  '',
  'assets/place-mamaday.jpg',
  'published',
  '2026-12-17T04:15:00.000Z',
  '2026-12-17T04:15:00.000Z'
);

INSERT OR REPLACE INTO places (
  id, name, en, cat, area, address, address_en, lat, lng, tags,
  description, description_en, story, story_en, hours, hours_en,
  phone, website, image, status, created_at, updated_at
) VALUES (
  'place-qili',
  '綺麗洋服制服',
  'Qi Li Tailors & Uniforms',
  '修',
  '澳門半島',
  '澳門美的路主教街11號永麗大廈地下C',
  'Rua do Bispo Medeiros 11-C, Edf. Weng Lai, R/C, Macau',
  22.199542,
  113.547213,
  '["重用","社區"]',
  '提供度身訂造西裝、禮服、西褲、制服與專業改衫修補服務。聯絡電郵：qilimaster@yahoo.com.hk',
  'Tailoring and garment alteration shop offering bespoke suits, uniforms and clothing repairs. Email: qilimaster@yahoo.com.hk',
  '',
  '',
  '11:00 - 19:00',
  '11:00 AM - 7:00 PM',
  '+853 6629 8841',
  'https://i.yp.mo/qilitailorsuniform/',
  'assets/place-qili-1.jpg' || char(10) || 'assets/place-qili-2.jpg',
  'published',
  '2026-12-17T04:29:00.000Z',
  '2026-12-17T04:29:00.000Z'
);

UPDATE places
SET image = 'assets/place-chakra.jpg',
    updated_at = '2026-12-17T04:38:00.000Z'
WHERE id = 'catalog-5';

UPDATE places
SET image = 'assets/place-love-veggie-liansheng.jpg',
    updated_at = '2026-12-17T04:38:00.000Z'
WHERE id = 'catalog-11';

UPDATE places
SET image = 'assets/place-shencheng-1.jpg' || char(10) || 'assets/place-shencheng-2.jpg',
    updated_at = '2026-12-17T04:38:00.000Z'
WHERE id = 'catalog-12';

UPDATE places
SET image = 'assets/place-xiangji.jpg' || char(10) || 'assets/place-xiangji-2.jpg',
    hours = '週一至週日 11:30–15:00、18:00–21:30',
    hours_en = 'Mon–Sun 11:30–15:00, 18:00–21:30',
    updated_at = '2026-12-17T04:38:00.000Z'
WHERE id = 'catalog-52';

UPDATE places
SET image = 'assets/place-rise-1.jpg' || char(10) || 'assets/place-rise-2.jpg',
    updated_at = '2026-12-17T04:38:00.000Z'
WHERE id = 'catalog-55';

UPDATE places
SET name = '集點.PickUp Point',
    en = 'PickUp Point — We Recycle Fashion',
    address = '澳門瘋堂中斜巷11號喜利大廈地下L1座',
    address_en = 'Calçada Central de São Lázaro 11, Edf. Hei Lei, R/C L1, Macau',
    lat = 22.196578,
    lng = 113.544444,
    tags = '["重用","減廢"]',
    description = '集點.PickUp Point 是由在奢侈品零售業有豐富經驗的兩位店主共同創立的二手工作室。這裡匯聚了各種時裝設計師和一線品牌回收的成衣、鞋子、包包和配飾，所有商品均經過嚴格鑑定及妥善的清潔處理，客戶可以混搭服裝造型、拍照或錄影等，還能買走心儀的二手時尚單品。工作室積極參與慈善及公益，會將部分收益捐贈給有需要的機構，並且注重環保，推崇時尚與生態環境和諧共存，提供可持續時尚的建議，以及衣櫥清理和回收服務等。',
    description_en = 'PickUp Point is a pre-loved fashion studio co-founded by two owners with extensive experience in luxury retail. It curates authenticated and professionally cleaned designer and luxury ready-to-wear, shoes, bags, and accessories, where visitors can style outfits, take photos or videos, and shop circular fashion pieces. Committed to philanthropy and sustainability, the studio donates part of its proceeds to charities and offers sustainable styling advice as well as wardrobe decluttering and recycling services.',
    hours = '',
    hours_en = '',
    phone = '+853 6689 8242',
    website = 'https://www.instagram.com/pickuppointmo1.0/',
    image = 'assets/place-pickup-point.jpg',
    updated_at = '2026-12-17T04:38:00.000Z'
WHERE id = 'catalog-62';

UPDATE places
SET name = '五月沐苔 The Moss Natural Life',
    en = 'The Moss Natural Life',
    hours = '週一至週六 12:00–21:00（週日休息）',
    hours_en = 'Mon–Sat 12:00–21:00 (Closed on Sundays)',
    image = 'assets/place-moss-1.jpg' || char(10) || 'assets/place-moss-2.jpg' || char(10) || 'assets/place-moss-3.jpg' || char(10) || 'assets/place-moss-4.jpg',
    updated_at = '2026-12-17T04:38:00.000Z'
WHERE id = 'catalog-63';

UPDATE places
SET image = 'assets/place-lowcarbon-1.jpg' || char(10) || 'assets/place-lowcarbon-2.jpg',
    updated_at = '2026-12-17T04:38:00.000Z'
WHERE id = 'catalog-166';
