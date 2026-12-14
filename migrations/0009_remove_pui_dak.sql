-- Remove takeout-only place 培德素食 （外賣店）Pui Dak
DELETE FROM places WHERE id = 'catalog-22' OR name LIKE '%培德素食%';
