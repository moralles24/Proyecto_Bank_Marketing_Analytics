
IF NOT EXISTS (SELECT * FROM sys.external_file_formats WHERE name = 'SynapseDelimitedTextFormat08')
BEGIN
    CREATE EXTERNAL FILE FORMAT SynapseDelimitedTextFormat08
    WITH (
        FORMAT_TYPE = DELIMITEDTEXT,
        FORMAT_OPTIONS (
            FIELD_TERMINATOR = ',',
            FIRST_ROW = 2,
            USE_TYPE_DEFAULT = TRUE
        )
    );
END
GO

-- Crear la fuente de datos externa si no existe
IF NOT EXISTS (
    SELECT * FROM sys.external_data_sources 
    WHERE name = 'ADFS_ExternalSource08'
)
BEGIN
    CREATE EXTERNAL DATA SOURCE ADFS_ExternalSource08
    WITH (
        LOCATION = 'abfss://bank-data@stbankdata.dfs.core.windows.net'
    );
END
GO

IF EXISTS (
    SELECT * FROM sys.external_tables 
    WHERE name = 'TBL_Temporal_GZ'
)
BEGIN
    DROP EXTERNAL TABLE dbo.TBL_Temporal_GZ;
END
GO


CREATE EXTERNAL TABLE dbo.TBL_Temporal_GZ (
    [month] nvarchar(4000),
    [day] int,
    [campaign] int,
    [duration] int,
    [deposit] nvarchar(4000)
)
WITH (
    LOCATION = 'gold-bank/gold-temporal_GZ.csv',
    DATA_SOURCE = ADFS_ExternalSource08,
    FILE_FORMAT = SynapseDelimitedTextFormat08
);
GO

-- Validar contenido
SELECT TOP 100 * FROM dbo.TBL_Temporal_GZ;
GO
