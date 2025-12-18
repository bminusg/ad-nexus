INSERT INTO avatars (landscape, portrait, square)
SELECT 
    'https://projects.bminusg.de/adglance/avatars/landscape.png', NULL, NULL -- Hardcoded row
UNION ALL
SELECT 
    NULL, NULL, CONCAT('https://i.pravatar.cc/150?u=', email) -- Dynamic row from auth.users
FROM auth.users;