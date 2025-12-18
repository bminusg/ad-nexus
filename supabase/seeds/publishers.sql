INSERT INTO publishers (title, slug, agency_id) VALUES
('Publisher A', 'puba', NULL),
('Publisher B', 'pubb', NULL),
('Publisher C', 'pubc', (SELECT id FROM agencies WHERE domain = 'pixelpulse'));

