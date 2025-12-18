INSERT INTO formats (title, slug, size_id, agency_id, publisher_id, type, devices) VALUES
('Medium Rectangle', 'mrec', (SELECT id FROM sizes WHERE width = 300 AND height = 250 and unit = 'px') , NULL, NULL, 'Rich Media', ARRAY['desktop', 'tablet', 'phone']::device[]),
('Halfpage Ad', 'hpa', (SELECT id FROM sizes WHERE width = 300 AND height = 600 and unit = 'px') , NULL, NULL, 'Rich Media', ARRAY['desktop', 'tablet', 'phone']::device[]),
('Billboard', 'bb', (SELECT id FROM sizes WHERE width = 800 AND height = 250 and unit = 'px') , NULL, NULL, 'Rich Media', ARRAY['desktop', 'tablet']::device[]),
('Fireplace', 'fireplace', NULL, NULL, NULL, 'Rich Media', ARRAY['desktop']::device[]),
('Billboard Publisher A', 'bb', (SELECT id FROM sizes WHERE width = 800 AND height = 250 and unit = 'px') , NULL, (SELECT id from publishers WHERE slug = 'puba'), 'Rich Media', ARRAY['desktop']::device[]),
('Billboard Publisher B', 'bb', (SELECT id FROM sizes WHERE width = 970 AND height = 250 and unit = 'px') , NULL, (SELECT id from publishers WHERE slug = 'pubb'), 'Rich Media', ARRAY['desktop']::device[]),
('High Impact Ad', 'hia', (SELECT id FROM sizes WHERE width = 100 AND height = 100 and unit = '%') , (SELECT id FROM agencies WHERE domain = 'pixelpulse'), NULL, 'High Impact', ARRAY['desktop']::device[]),
('Dynamic Sitebar', 'sitebar', (SELECT id FROM sizes WHERE width = 100 AND height = 100 and unit = '%') , NULL, NULL, 'Rich Media', ARRAY['desktop']::device[]);