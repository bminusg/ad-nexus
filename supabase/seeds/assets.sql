INSERT 
    INTO assets 
        (
            version,
            target,
            redirect,
            slug,
            format_id,
            creative_id,
            agency_id,
            feed_id,
            template_id
        ) VALUES
    (
        1,
        'mrec',
        'https://projects.bminusg.de/creatives/2024/cosmosdirekt/cosmosdirekt_kfztipp_mrec_300x250_02/index.html',
        'fashionline_ws2025_mrec_300x250_01',
        (SELECT id FROM formats WHERE slug = 'mrec'),
        (SELECT id FROM creatives WHERE slug = 'fashionline_ws2025_mrec_300x250'),
        (SELECT id FROM agencies WHERE domain = 'pixelpulse'), 
        NULL, 
        NULL
    ),
    (
        1,
        'mrec',
        'https://projects.bminusg.de/creatives/2025/templates/templates_mrec_300x250_01/index.html',
        'templates_mrec_300x250_01',
        (SELECT id FROM formats WHERE slug = 'mrec'),
        (SELECT id FROM creatives WHERE slug = 'templates_mrec_300x250'),
        (SELECT id FROM agencies WHERE domain = 'pixelpulse'),
        (SELECT id FROM feeds WHERE title = 'Creative Elements'),
        (SELECT id FROM templates WHERE title = 'Basic Medium Rectangle')
    ),
    (
        1,
        'hpa',
        'https://projects.bminusg.de/creatives/2025/disney/disney_cabnw_sitebar_01/index.html',
        'disney_cabnw_hpa_300x600_01',
        (SELECT id FROM formats WHERE slug = 'hpa'),
        (SELECT id FROM creatives WHERE slug = 'fashionline_ws2025_hpa_300x600'),
        (SELECT id FROM agencies WHERE domain = 'pixelpulse'), 
        NULL, 
        NULL
    ),
    (
        2,
        'hpa',
        'https://projects.bminusg.de/creatives/2025/disney/disney_cabnw_sitebar_02/index.html',
        'disney_cabnw_hpa_300x600_02', 
        (SELECT id FROM formats WHERE slug = 'hpa'),
        (SELECT id FROM creatives WHERE slug = 'fashionline_ws2025_hpa_300x600'),
        (SELECT id FROM agencies WHERE domain = 'pixelpulse'), 
        NULL,
        NULL
        ),
    (
        1,
        'sitebar',
        'https://example.com/sitebar/index.html',
        'fashionline_ws2025_sitebar_responsive_01',
        (SELECT id FROM formats WHERE slug = 'sitebar'),
        (SELECT id FROM creatives WHERE slug = 'fashionline_ws2025_fireplace'),
        (SELECT id FROM agencies WHERE domain = 'pixelpulse'),
        NULL,
        NULL
    ),
    (
        1,
        'sitebar-left',
        'https://example.com/sitebar/index.html',
        'fashionline_ws2025_sitebar-left_responsive_01',
        (SELECT id FROM formats WHERE slug = 'sitebar'),
        (SELECT id FROM creatives WHERE slug = 'fashionline_ws2025_fireplace'),
        (SELECT id FROM agencies WHERE domain = 'pixelpulse'), 
        NULL, 
        NULL
    ),
    (
        1,
        'bb',
        'https://example.com/bb/index.html',
        'fashionline_ws2025_bb_970x250_01',
        (SELECT id FROM formats WHERE slug = 'bb' AND size_id = (SELECT id FROM sizes WHERE width = 970 and height = 250) ),
        (SELECT id FROM creatives WHERE slug = 'fashionline_ws2025_fireplace'),
        (SELECT id FROM agencies WHERE domain = 'pixelpulse'),
        NULL,
        NULL
    ),
    (
        2,
        'sitebar',
        'https://example.com/sitebar/index.html',
        'fashionline_ws2025_sitebar_responsive_02',
        (SELECT id FROM formats WHERE slug = 'sitebar'),
        (SELECT id FROM creatives WHERE slug = 'fashionline_ws2025_fireplace'),
        (SELECT id FROM agencies WHERE domain = 'pixelpulse'),
        NULL,
        NULL
    ),
    (
        2,
        'sitebar-left',
        'https://example.com/sitebar/index.html', 
        'fashionline_ws2025_sitebar-left_responsive_02', 
        (SELECT id FROM formats WHERE slug = 'sitebar'), 
        (SELECT id FROM creatives WHERE slug = 'fashionline_ws2025_fireplace'), 
        (SELECT id FROM agencies WHERE domain = 'pixelpulse'), 
        NULL, 
        NULL
    ),
    (
        2,
        'bb',
        'https://example.com/bb/index.html', 
        'fashionline_ws2025_bb_970x250_02',
        (SELECT id FROM formats WHERE slug = 'bb' AND size_id = (SELECT id FROM sizes WHERE width = 970 and height = 250) ),
        (SELECT id FROM creatives WHERE slug = 'fashionline_ws2025_fireplace'),
        (SELECT id FROM agencies WHERE domain = 'pixelpulse'),
        NULL,
        NULL
    ),
    (
        1,
        'sitebar',
        'https://example.com/sitebar/index.html',
        'travelgo_holidayescape_sitebar_responsive_01',
        (SELECT id FROM formats WHERE slug = 'sitebar'),
        (SELECT id FROM creatives WHERE slug = 'travelgo_holidayescape_sitebar_responsive'),
        (SELECT id FROM agencies WHERE domain = 'pixelpulse'),
        NULL,
        NULL
    ),
    (
        1,
        'hia',
        'https://example.com/fashionline_ws2025_hia_responsive_01/index.html',
        'fashionline_ws2025_hia_responsive_01',
        (SELECT id FROM formats WHERE slug = 'hia'),
        (SELECT id FROM creatives WHERE slug = 'fashionline_ws2025_hia_responsive'),
        (SELECT id FROM agencies WHERE domain = 'pixelpulse'),
        NULL,
        NULL
    );