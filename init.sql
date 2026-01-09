-- Azure SQL Database initialization script for Media Platform
-- Creates tables for user management and file metadata storage

-- Users table
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[users]') AND type in (N'U'))
BEGIN
    CREATE TABLE dbo.users (
        id UNIQUEIDENTIFIER NOT NULL DEFAULT NEWSEQUENTIALID() PRIMARY KEY,
        email NVARCHAR(256) NOT NULL UNIQUE,
        display_name NVARCHAR(256) NULL,
        created_at DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
    );
    PRINT 'Users table created successfully';
END
ELSE
BEGIN
    PRINT 'Users table already exists';
END
GO

-- File metadata table
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[file_metadata]') AND type in (N'U'))
BEGIN
    CREATE TABLE dbo.file_metadata (
        id UNIQUEIDENTIFIER NOT NULL PRIMARY KEY,
        user_id UNIQUEIDENTIFIER NULL,
        file_name NVARCHAR(512) NOT NULL,
        file_type NVARCHAR(256) NOT NULL,
        file_size BIGINT NOT NULL,
        blob_url NVARCHAR(1024) NOT NULL,
        status NVARCHAR(32) NOT NULL DEFAULT 'pending',
        created_at DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
        CONSTRAINT FK_file_metadata_user FOREIGN KEY (user_id) REFERENCES dbo.users(id)
    );
    PRINT 'File metadata table created successfully';
END
ELSE
BEGIN
    PRINT 'File metadata table already exists';
END
GO

-- Index on created_at for faster sorting
IF NOT EXISTS (SELECT name FROM sys.indexes WHERE name = 'IX_file_metadata_created_at')
BEGIN
    CREATE INDEX IX_file_metadata_created_at 
    ON dbo.file_metadata (created_at DESC);
    PRINT 'Index IX_file_metadata_created_at created successfully';
END
ELSE
BEGIN
    PRINT 'Index IX_file_metadata_created_at already exists';
END
GO

-- Index on status for filtering
IF NOT EXISTS (SELECT name FROM sys.indexes WHERE name = 'IX_file_metadata_status')
BEGIN
    CREATE INDEX IX_file_metadata_status 
    ON dbo.file_metadata (status);
    PRINT 'Index IX_file_metadata_status created successfully';
END
ELSE
BEGIN
    PRINT 'Index IX_file_metadata_status already exists';
END
GO

