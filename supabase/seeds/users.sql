INSERT INTO auth.users (
    instance_id,
    id,
    aud,
    role,
    email,
    encrypted_password,
    email_confirmed_at,
    recovery_sent_at,
    last_sign_in_at,
    raw_app_meta_data,
    raw_user_meta_data,
    created_at,
    updated_at,
    confirmation_token,
    email_change,
    email_change_token_new,
    recovery_token
)
VALUES
-- User 1: Patrick Miller
(
    '00000000-0000-0000-0000-000000000000',
    uuid_generate_v4(),
    'authenticated',
    'authenticated',
    'patrick.miller@pixelpulse.inc',
    crypt('password123', gen_salt('bf')),
    current_timestamp,
    current_timestamp,
    current_timestamp,
    '{"provider":"email","providers":["email"]}'::jsonb,
    jsonb_build_object(
        'first_name', 'Patrick',
        'family_name', 'Miller',
        'brand_id', NULL,
        'agency_id', (SELECT id FROM agencies WHERE domain = 'pixelpulse'),
        'role_id', (SELECT id FROM roles WHERE slug = 'project-manager')
    ),
    current_timestamp,
    current_timestamp,
    '',
    '',
    '',
    ''
),
-- User 2: Anna Ortiz
(
    '00000000-0000-0000-0000-000000000000',
    uuid_generate_v4(),
    'authenticated',
    'authenticated',
    'anna.ortiz@pixelpulse.inc',
    crypt('password123', gen_salt('bf')),
    current_timestamp,
    current_timestamp,
    current_timestamp,
    '{"provider":"email","providers":["email"]}'::jsonb,
    jsonb_build_object(
        'first_name', 'Anna',
        'family_name', 'Ortiz',
        'brand_id', NULL,
        'agency_id', (SELECT id FROM agencies WHERE domain = 'pixelpulse'),
        'role_id', (SELECT id FROM roles WHERE slug = 'ad-operations')
    ),
    current_timestamp,
    current_timestamp,
    '',
    '',
    '',
    ''
),
-- User 3: Emily Parker
(
    '00000000-0000-0000-0000-000000000000',
    uuid_generate_v4(),
    'authenticated',
    'authenticated',
    'emily.parker@pixelpulse.inc',
    crypt('password123', gen_salt('bf')),
    current_timestamp,
    current_timestamp,
    current_timestamp,
    '{"provider":"email","providers":["email"]}'::jsonb,
    jsonb_build_object(
        'first_name', 'Emily',
        'family_name', 'Parker',
        'brand_id', NULL,
        'agency_id', (SELECT id FROM agencies WHERE domain = 'pixelpulse'),
        'role_id', (SELECT id FROM roles WHERE slug = 'editor')
    ),
    current_timestamp,
    current_timestamp,
    '',
    '',
    '',
    ''
),
-- User 4: Samantha Moore
(
    '00000000-0000-0000-0000-000000000000',
    uuid_generate_v4(),
    'authenticated',
    'authenticated',
    'samantha.moore@pixelpulse.inc',
    crypt('password123', gen_salt('bf')),
    current_timestamp,
    current_timestamp,
    current_timestamp,
    '{"provider":"email","providers":["email"]}'::jsonb,
    jsonb_build_object(
        'first_name', 'Samantha',
        'family_name', 'Moore',
        'brand_id', NULL,
        'agency_id', (SELECT id FROM agencies WHERE domain = 'pixelpulse'),
        'role_id', (SELECT id FROM roles WHERE slug = 'sales-manager')
    ),
    current_timestamp,
    current_timestamp,
    '',
    '',
    '',
    ''
),
-- User 5: Michael Adams
(
    '00000000-0000-0000-0000-000000000000',
    uuid_generate_v4(),
    'authenticated',
    'authenticated',
    'michael.adams@pixelpulse.inc',
    crypt('password123', gen_salt('bf')),
    current_timestamp,
    current_timestamp,
    current_timestamp,
    '{"provider":"email","providers":["email"]}'::jsonb,
    jsonb_build_object(
        'first_name', 'Michael',
        'family_name', 'Adams',
        'brand_id', NULL,
        'agency_id', (SELECT id FROM agencies WHERE domain = 'pixelpulse'),
        'role_id', (SELECT id FROM roles WHERE slug = 'media-agency')
    ),
    current_timestamp,
    current_timestamp,
    '',
    '',
    '',
    ''
),
-- User 6: Gina Davis
(
    '00000000-0000-0000-0000-000000000000',
    uuid_generate_v4(),
    'authenticated',
    'authenticated',
    'gina.davis@pixelpulse.inc',
    crypt('password123', gen_salt('bf')),
    current_timestamp,
    current_timestamp,
    current_timestamp,
    '{"provider":"email","providers":["email"]}'::jsonb,
    jsonb_build_object(
        'first_name', 'Gina',
        'family_name', 'Davis',
        'brand_id', NULL,
        'agency_id', (SELECT id FROM agencies WHERE domain = 'pixelpulse'),
        'role_id', (SELECT id FROM roles WHERE slug = 'graphic-designer')
    ),
    current_timestamp,
    current_timestamp,
    '',
    '',
    '',
    ''
),
-- User 7: Paul Mitchell
(
    '00000000-0000-0000-0000-000000000000',
    uuid_generate_v4(),
    'authenticated',
    'authenticated',
    'paul.mitchell@pixelpulse.inc',
    crypt('password123', gen_salt('bf')),
    current_timestamp,
    current_timestamp,
    current_timestamp,
    '{"provider":"email","providers":["email"]}'::jsonb,
    jsonb_build_object(
        'first_name', 'Paul',
        'family_name', 'Mitchell',
        'brand_id', NULL,
        'agency_id', (SELECT id FROM agencies WHERE domain = 'pixelpulse'),
        'role_id', (SELECT id FROM roles WHERE slug = 'project-manager')
    ),
    current_timestamp,
    current_timestamp,
    '',
    '',
    '',
    ''
),
-- User 8: Chatherine Chase
(
    '00000000-0000-0000-0000-000000000000',
    uuid_generate_v4(),
    'authenticated',
    'authenticated',
    'chatherine.chase@pixelpulse.inc',
    crypt('password123', gen_salt('bf')),
    current_timestamp,
    current_timestamp,
    current_timestamp,
    '{"provider":"email","providers":["email"]}'::jsonb,
    jsonb_build_object(
        'first_name', 'Chatherine',
        'family_name', 'Chase',
        'brand_id', NULL,
        'agency_id', (SELECT id FROM agencies WHERE domain = 'pixelpulse'),
        'role_id', (SELECT id FROM roles WHERE slug = 'client')
    ),
    current_timestamp,
    current_timestamp,
    '',
    '',
    '',
    ''
),
-- User 9: John Doe
(
    '00000000-0000-0000-0000-000000000000',
    uuid_generate_v4(),
    'authenticated',
    'authenticated',
    'john.doe@skylinesolutions.inc',
    crypt('password123', gen_salt('bf')),
    current_timestamp,
    current_timestamp,
    current_timestamp,
    '{"provider":"email","providers":["email"]}'::jsonb,
    jsonb_build_object(
        'first_name', 'John',
        'family_name', 'Doe'
    ),
    current_timestamp,
    current_timestamp,
    '',
    '',
    '',
    ''
);



-- test user email identities
INSERT INTO
    auth.identities (
        id,
        user_id,
        provider_id,
        identity_data,
        provider,
        last_sign_in_at,
        created_at,
        updated_at
    ) (
        select
            uuid_generate_v4 (),
            id,
            id,
            format('{"sub":"%s","email":"%s"}', id :: text, email) :: jsonb,
            'email',
            current_timestamp,
            current_timestamp,
            current_timestamp
        from
            auth.users
    );