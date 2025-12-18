INSERT INTO
    profiles (
        first_name,
        family_name,
        brand_id,
        agency_id,
        avatar_id,
        auth_id
    )
    SELECT 
        raw_user_meta_data->>'first_name',
        raw_user_meta_data->>'family_name',        
        CASE
            WHEN email IN (
                'chatherine.chase@pixelpulse.inc'
            ) THEN (
                SELECT id
                FROM brands
                WHERE domain = 'fashionline'
                LIMIT 1
            )
            ELSE
                NULL
        END,
        CASE
            WHEN email IN (
                'patrick.miller@pixelpulse.inc',
                'anna.ortiz@pixelpulse.inc',
                'emily.parker@pixelpulse.inc',
                'samantha.moore@pixelpulse.inc',
                'michael.adams@pixelpulse.inc',
                'gina.davis@pixelpulse.inc',
                'paul.mitchell@pixelpulse.inc',
                'chatherine.chase@pixelpulse.inc'
            ) THEN (
                SELECT id
                FROM agencies
                WHERE domain = 'pixelpulse'
                LIMIT 1
            )
            WHEN email IN (
                'john.doe@skylinesolutions.inc'
            ) THEN (
                SELECT id 
                FROM agencies
                WHERE domain = 'skylinesolutions'
                LIMIT 1
            )
            ELSE
                NULL
        END,
        (
            SELECT id 
            FROM avatars 
            WHERE avatars.square 
                LIKE '%' || email || '%'            
                LIMIT 1
        ),
        id
    FROM
        auth.users;