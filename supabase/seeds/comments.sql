INSERT INTO comments (content, profile_id, agency_id, creative_id) VALUES
(
    'Looks amazing!!1 Can you please increase the size of logo, please? There is too much white space', 
    (
        SELECT id 
        FROM profiles
        WHERE first_name = 'Chatherine'
        AND family_name = 'Chase'
        LIMIT 1
    ),
    (
        SELECT agency_id 
        FROM profiles
        WHERE first_name = 'Chatherine'
        AND family_name = 'Chase'
        LIMIT 1
    ),
    (
        SELECT id 
        FROM creatives
        WHERE slug = 'templates_mrec_300x250'
        LIMIT 1
    )
);