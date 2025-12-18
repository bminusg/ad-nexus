INSERT 
    INTO permissions (resource, resource_id, can_create, can_read, can_update, can_delete, description) 
    VALUES
        ('campaigns', NULL, TRUE, TRUE, TRUE, TRUE, 'Full access to all campaigns.'),
        ('campaigns', (SELECT id FROM campaigns WHERE title = 'Winter Sale 2025'), TRUE, TRUE, TRUE, TRUE, 'Full access to campaign Winter Sale 2015.'),
        ('campaigns', NULL, FALSE, TRUE, FALSE, FALSE, 'Read-only access to all campaigns.');