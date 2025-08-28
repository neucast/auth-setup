-- Initialize WSO2 Identity Server database
-- This script will be automatically executed when MySQL container starts

-- Grant necessary privileges to wso2carbon user
GRANT ALL PRIVILEGES ON wso2carbon.* TO 'wso2carbon'@'%';
FLUSH PRIVILEGES;

-- Set SQL mode to be compatible with WSO2 IS
SET GLOBAL sql_mode = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION';

-- Create additional indexes for better performance
-- These will be applied after WSO2 IS creates its tables on first startup