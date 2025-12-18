INSERT INTO logs (entity_ressource, entity_type, campaign_id, creative_id, profile_id, agency_id) VALUES
(
    'campaigns',
    'CREATE',
    (
        SELECT id
        FROM campaigns
        WHERE slug = 'ws2025'    
    ),
    NULL,
    (
        SELECT id
        FROM profiles
        WHERE first_name = 'Patrick'
            AND family_name = 'Miller'
        LIMIT 1
    ),
    (
        SELECT id
        FROM agencies
        WHERE domain = 'pixelpulse'
    )
),
(
    'campaigns',
    'UPDATE',
    (
        SELECT id
        FROM campaigns
        WHERE slug = 'ws2025'    
    ),
    NULL,
    (
        SELECT id
        FROM profiles
        WHERE first_name = 'Patrick'
            AND family_name = 'Miller'
        LIMIT 1
    ),
    (
        SELECT id
        FROM agencies
        WHERE domain = 'pixelpulse'
    )
),
(
    'creatives',
    'CREATE',
    (
        SELECT id
        FROM campaigns
        WHERE slug = 'ws2025'    
    ),
    (
        SELECT id
        FROM creatives
        WHERE slug = 'templates_mrec_300x250'    
    ),
    (
        SELECT id
        FROM profiles
        WHERE first_name = 'Gina'
            AND family_name = 'Davis'
        LIMIT 1
    ),
    (
        SELECT id
        FROM agencies
        WHERE domain = 'pixelpulse'
    )
),
(
    'creatives',
    'UPDATE',
    (
        SELECT id
        FROM campaigns
        WHERE slug = 'ws2025'    
    ),
    (
        SELECT id
        FROM creatives
        WHERE slug = 'templates_mrec_300x250'    
    ),
    (
        SELECT id
        FROM profiles
        WHERE first_name = 'Chatherine'
            AND family_name = 'Chase'
        LIMIT 1
    ),
    (
        SELECT id
        FROM agencies
        WHERE domain = 'pixelpulse'
    )
);