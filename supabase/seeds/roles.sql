INSERT INTO roles (title, slug, permission_id) VALUES
( 'Project Manager', 'project-manager', (SELECT id FROM permissions WHERE description = 'Full access to all campaigns.')),
( 'Ad Operations', 'ad-operations', (SELECT id FROM permissions WHERE description = 'Full access to all campaigns.')),
( 'Creative Developer', 'creative-developer', NULL),
( 'Editor', 'editor', NULL),
( 'Sales Manager', 'sales-manager', NULL),
( 'Media Agency', 'media-agency', NULL),
( 'Graphic Designer', 'graphic-designer', NULL),
( 'Client', 'client', NULL);