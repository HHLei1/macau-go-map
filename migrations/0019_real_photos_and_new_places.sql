-- Replace all remaining illustration paths in D1 (routes, articles, site_settings) with real Macau photos
-- and add 2 new places: 鮑青士多（Bosco Green Store）, 聖若瑟大學 (USJ)

UPDATE routes SET image = 'assets/place-utm-restaurant-1.jpg', updated_at = '2026-12-30T03:03:00.000Z' WHERE id = 'food';
UPDATE routes SET image = 'assets/place-moss-1.jpg', updated_at = '2026-12-30T03:03:00.000Z' WHERE id = 'daily';
UPDATE routes SET image = 'assets/place-cotai-eco-3.jpg', updated_at = '2026-12-30T03:03:00.000Z' WHERE id = 'nature';

UPDATE articles SET image = 'assets/place-sinmeng-1.jpg', updated_at = '2026-12-30T03:03:00.000Z' WHERE id = 'story-afa';
UPDATE articles SET image = 'assets/catalog-ec83f7d5-81de-56a5-a0d6-b2673c058e48.webp', updated_at = '2026-12-30T03:03:00.000Z' WHERE id = 'story-garden';
UPDATE articles SET image = 'assets/place-lee-on-recycle.jpg', updated_at = '2026-12-30T03:03:00.000Z' WHERE id = 'story-youth';

UPDATE site_settings
SET content =
  replace(
  replace(
  replace(
  replace(
  replace(
  replace(
  replace(
  replace(
  replace(
  replace(
  replace(content,
    'assets/flat-waterfront.webp', 'assets/place-cotai-eco-3.jpg'),
    'assets/flat-cafe.webp', 'assets/place-vega-vega.jpg'),
    'assets/flat-shop.webp', 'assets/place-moss-1.jpg'),
    'assets/flat-afa.webp', 'assets/place-sp-tailor-hut.jpg'),
    'assets/flat-learn.webp', 'assets/place-mongha-eco-1.jpg'),
    'assets/flat-youth.webp', 'assets/place-ecofun-barbosa.jpg'),
    'assets/flat-garden.webp', 'assets/catalog-ec83f7d5-81de-56a5-a0d6-b2673c058e48.webp'),
    'assets/flat-coast.webp', 'assets/catalog-bf4ecc0a-d311-5165-8b8e-03edf53025b4.webp'),
    'assets/flat-repairbike.webp', 'assets/place-sp-tailor-hut.jpg'),
    'assets/flat-market.webp', 'assets/place-mailon-1.jpg'),
    'assets/flat-reuse.webp', 'assets/place-moss-2.jpg'),
  updated_at = '2026-12-30T03:03:00.000Z'
WHERE id = 1;

INSERT OR REPLACE INTO places (
  id, name, en, cat, area, address, address_en, lat, lng, tags,
  description, description_en, story, story_en, hours, hours_en,
  phone, website, image, status, created_at, updated_at
) VALUES (
  'place-bosco-green-store',
  '鮑青士多（Bosco Green Store）',
  'Bosco Green Store',
  '買',
  '澳門半島',
  '澳門司打口安仿西街101、103號（下環區）',
  'Rua de Francisco António 101–103, Praça de Ponte e Horta, Macau',
  22.193029,
  113.535884,
  '["減廢","社區","青年"]',
  '澳門鮑思高青年服務網絡（鮑青網）開設的首家環保裸賣社會企業，主打綠色生活與無包裝清潔用品，同時為澳門文創青年提供寄賣平台，並協助特殊教育需要（SEN，如自閉症譜系障礙或學習困難）青年累積工作經驗與職涯規劃。' || char(10) || char(10) || '主打商品與特色：' || char(10) || '• 裸賣清潔與洗護用品：提供居家清潔、洗衣與個人洗護補充裝（如茶籽洗衣液、洗髮／沐浴與廚房清潔類品項），減少一次性包裝。' || char(10) || '• 文創與 SEN 手作：設有文創區域，展售本地青年創作及特殊學生手作（如押花相框、盆栽、浮游花等）。' || char(10) || '• 節慶預購企劃：不定期推出節日限定團購或新年揮春預購（實際檔期以官方公告為準）。',
  'Macau''s first eco-refill social enterprise operated by Bosco Youth Service Network, offering package-free household and personal care refills, a consignment platform for local young makers, and work experience opportunities for youth with special educational needs (SEN).',
  '',
  '',
  '週一至週五 13:00–19:00；週六 14:00–18:00；週日休息',
  'Mon–Fri 13:00–19:00; Sat 14:00–18:00; Closed on Sundays',
  '+853 6266 1339',
  'https://www.facebook.com/p/Bosco-Green-Store-61552166513651/',
  'assets/place-bosco-green-store.jpg',
  'published',
  '2026-12-30T02:56:00.000Z',
  '2026-12-30T02:56:00.000Z'
);

INSERT OR REPLACE INTO places (
  id, name, en, cat, area, address, address_en, lat, lng, tags,
  description, description_en, story, story_en, hours, hours_en,
  phone, website, image, status, created_at, updated_at
) VALUES (
  'place-usj',
  '聖若瑟大學',
  'University of Saint Joseph (USJ)',
  '學',
  '澳門半島',
  '澳門青洲河邊馬路14-17號',
  'Estrada Marginal da Ilha Verde, 14-17, Macau',
  22.211201,
  113.538961,
  '["自然與生物多樣性","減廢","青年"]',
  '聖若瑟大學（USJ）青洲校舍為澳門知名的「綠色校園」典範，建築設計結合自然通風、雨水回收系統、屋頂綠化花園與太陽能發電設施，以降低能源與資源消耗，並引入美國綠色建築委員會 ARC 平台持續追蹤校園在能源、水資源、廢棄物管理及室內空氣品質的可持續表現。' || char(10) || char(10) || '校內設有科學及環境研究所（ISE），長期推動澳門紅樹林保育及幼苗種植（如桐花樹與秋茄）、海岸生態研究與環境教育，致力培養本地青年參與可持續發展行動。',
  'The University of Saint Joseph (USJ) Ilha Verde Campus is a flagship green campus in Macau, integrating natural ventilation, rainwater harvesting, rooftop gardens, and solar panels while tracking energy, water, waste, and air quality via the USGBC ARC platform. Through its Institute of Science and Environment (ISE), USJ actively leads Macao mangrove conservation, coastal ecology research, and environmental education.',
  '',
  '',
  '',
  '',
  '+853 8592 5600',
  'https://www.usj.edu.mo/zh/',
  'assets/place-usj-1.jpg' || char(10) || 'assets/place-usj-2.jpg',
  'published',
  '2026-12-30T03:00:00.000Z',
  '2026-12-30T03:00:00.000Z'
);
