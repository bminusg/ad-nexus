INSERT 
    INTO creatives 
        (
            version,
            slug,
            state, 
            format_id, 
            agency_id, 
            campaign_id, 
            assignee_id, 
            devices
        ) 
    VALUES
    (
        1,
        'fashionline_ws2025_mrec_300x250', 
        'OPEN',
        (SELECT id FROM formats WHERE slug = 'mrec'), 
        (SELECT id FROM agencies WHERE domain = 'pixelpulse'), 
        (SELECT id FROM campaigns WHERE slug = 'ws2025'), 
        (SELECT id FROM profiles WHERE first_name = 'Gina' AND family_name = 'Davis'),
        ARRAY['desktop']::device[]
    ),
    (
        1,
        'templates_mrec_300x250', 
        'REVIEW',
        (SELECT id FROM formats WHERE slug = 'mrec'), 
        (SELECT id FROM agencies WHERE domain = 'pixelpulse'), 
        (SELECT id FROM campaigns WHERE slug = 'ws2025'), 
        (SELECT id FROM profiles WHERE first_name = 'Catherine' AND family_name = 'Chase'),
        ARRAY['desktop']::device[]
    ),
    (
        2,
        'fashionline_ws2025_hpa_300x600',
        'PRODUCTION',
        (SELECT id FROM formats WHERE slug = 'hpa'),
        (SELECT id FROM agencies WHERE domain = 'pixelpulse'),
        (SELECT id FROM campaigns WHERE slug = 'ws2025'),
        (SELECT id FROM profiles WHERE first_name = 'Gina' AND family_name = 'Davis'),
        ARRAY['phone']::device[]
    ),
    (
        1,
        'fashionline_ws2025_hia_responsive',
        'READY',
        (SELECT id FROM formats WHERE slug = 'hia'),
        (SELECT id FROM agencies WHERE domain = 'pixelpulse'),
        (SELECT id FROM campaigns WHERE slug = 'ws2025'),
        (SELECT id FROM profiles WHERE first_name = 'Gina' AND family_name = 'Davis'),
        ARRAY['desktop']::device[]
    ),
    (
        1,
        'fashionline_ws2025_fireplace',
        'OPEN',
        (SELECT id FROM formats WHERE slug = 'fireplace'),
        (SELECT id FROM agencies WHERE domain = 'pixelpulse'),
        (SELECT id FROM campaigns WHERE slug = 'ws2025'),
        (SELECT id FROM profiles WHERE first_name = 'Patrick' AND family_name = 'Miller'),
        ARRAY['desktop']::device[]
    ),
    (
        1,
        'travelgo_holidayescape_sitebar_responsive',
        'OPEN',
        (SELECT id FROM formats WHERE slug = 'sitebar'),
        (SELECT id FROM agencies WHERE domain = 'pixelpulse'),
        (SELECT id FROM campaigns WHERE slug = 'holidayescape'),
        (SELECT id FROM profiles WHERE first_name = 'Patrick' AND family_name = 'Miller'),
        ARRAY['desktop']::device[]
    ),
    (
        1,
        'cinewave_blockbusternights_bb_800x250',
        'READY',
        (SELECT id FROM formats WHERE slug = 'bb' AND publisher_id = (SELECT id from publishers WHERE slug = 'puba')),
        (SELECT id FROM agencies WHERE domain = 'skylinesolutions'),
        (SELECT id FROM campaigns WHERE slug = 'blockbusternights'),
        (SELECT id FROM profiles WHERE first_name = 'Gina' AND family_name = 'Davis'),
        ARRAY['desktop']::device[]
    ),
    (
        1,
        'cinewave_blockbusternights_bb_970x250',
        'READY',
        (SELECT id FROM formats WHERE slug = 'bb' AND publisher_id = (SELECT id from publishers WHERE slug = 'pubb')),
        (SELECT id FROM agencies WHERE domain = 'skylinesolutions'),
        (SELECT id FROM campaigns WHERE slug = 'blockbusternights'),
        NULL,
        ARRAY['desktop']::device[]
    ),
    (
        1,
        'cinewave_blockbusternights_sitebar_responsive',
        'OPEN',
        (SELECT id FROM formats WHERE slug = 'sitebar'),
        (SELECT id FROM agencies WHERE domain = 'skylinesolutions'),
        (SELECT id FROM campaigns WHERE slug = 'blockbusternights'),
        NULL,
        ARRAY['desktop']::device[]
    );