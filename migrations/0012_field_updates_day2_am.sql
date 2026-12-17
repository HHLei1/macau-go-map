-- Day 2 AM field survey updates: recategorize & add photos for 創藝工房, remove Hi Organic, add 慈航健康素食, update photos for 5 places

DELETE FROM places WHERE id = 'catalog-68';

INSERT OR REPLACE INTO places (
  id, name, en, cat, area, address, address_en, lat, lng, tags,
  description, description_en, story, story_en, hours, hours_en,
  phone, website, image, status, created_at, updated_at
) VALUES (
  'place-cihang',
  '慈航健康素食',
  'Chi Hong Kin Hong Sousek (Vegetarian Store & Food)',
  '食',
  '澳門半島',
  '澳門新馬路關前正街60號地舖',
  'Rua dos Ervanários 60, R/C, Macau',
  22.195933,
  113.540001,
  '["食物"]',
  '位於新馬路關前正街的街坊健康素食士多，提供各類素食食材與健康素食品。',
  'Neighbourhood vegetarian food store on Rua dos Ervanários near Avenida de Almeida Ribeiro.',
  '',
  '',
  '',
  '',
  '',
  '',
  'assets/place-cihang.jpg',
  'published',
  '2026-12-16T03:23:00.000Z',
  '2026-12-16T03:23:00.000Z'
);

UPDATE routes
SET place_ids = '["catalog-158","catalog-64","catalog-4","catalog-5","place-cihang","catalog-154"]',
    updated_at = '2026-12-16T03:23:00.000Z'
WHERE id = 'food';

UPDATE places
SET cat = '參與',
    image = 'assets/place-fuhong-creative-1.jpg' || char(10) || 'assets/place-fuhong-creative-2.jpg',
    updated_at = '2026-12-16T03:25:00.000Z'
WHERE id = 'catalog-77';

UPDATE places
SET image = 'assets/place-xinjingjin-1.jpg' || char(10) || 'assets/place-xinjingjin-2.jpg' || char(10) || 'assets/place-xinjingjin-3.jpg',
    updated_at = '2026-12-16T03:24:00.000Z'
WHERE id = 'catalog-34';

UPDATE places
SET image = 'assets/place-houkouchon-1.jpg' || char(10) || 'assets/place-houkouchon-2.jpg',
    updated_at = '2026-12-16T03:26:00.000Z'
WHERE id = 'catalog-18';

UPDATE places
SET image = 'assets/place-puffin.jpg',
    updated_at = '2026-12-16T03:27:00.000Z'
WHERE id = 'catalog-48';

UPDATE places
SET image = 'assets/place-aixin-1.jpg' || char(10) || 'assets/place-aixin-2.jpg' || char(10) || 'assets/place-aixin-3.jpg',
    updated_at = '2026-12-16T03:28:00.000Z'
WHERE id = 'catalog-44';

UPDATE places
SET image = 'assets/place-tingting-1.jpg' || char(10) || 'assets/place-tingting-2.jpg' || char(10) || 'assets/place-tingting-3.jpg',
    updated_at = '2026-12-16T03:29:00.000Z'
WHERE id = 'catalog-7';
