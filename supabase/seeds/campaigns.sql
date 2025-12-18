INSERT INTO campaigns (title, slug, brand_id, agency_id, industry_id, budget) VALUES
('Winter Sale 2025', 'ws2025', (SELECT id FROM brands WHERE title = 'FashionLine'), (SELECT id FROM agencies WHERE domain = 'pixelpulse'), (SELECT id FROM industries WHERE title = 'Style & Fashion IAB18'), 1257852),
('Holiday Escapes', 'holidayescape', (SELECT id FROM brands WHERE title = 'TravelGo'), (SELECT id FROM agencies WHERE domain = 'pixelpulse'), (SELECT id FROM industries WHERE title = 'Travel IAB20'), 155324),
('Blockbuster Nights', 'blockbusternights', (SELECT id FROM brands WHERE domain = 'cinewave'), (SELECT id FROM agencies WHERE domain = 'skylinesolutions'), (SELECT id FROM industries WHERE title = 'Arts & Entertainment IAB1'), 150000);
