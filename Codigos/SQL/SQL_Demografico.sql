
IF NOT EXISTS (SELECT * FROM sys.external_file_formats WHERE name = 'SynapseDelimitedTextFormat03')
BEGIN
    CREATE EXTERNAL FILE FORMAT SynapseDelimitedTextFormat03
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
    WHERE name = 'ADFS_ExternalSource03'
)
BEGIN
    CREATE EXTERNAL DATA SOURCE ADFS_ExternalSource03
    WITH (
        LOCATION = 'abfss://bank-data@stbankdata.dfs.core.windows.net'
    );
END
GO

IF EXISTS (
    SELECT * FROM sys.external_tables 
    WHERE name = 'TBL_Demografico_GZ'
)
BEGIN
    DROP EXTERNAL TABLE dbo.TBL_Demografico_GZ;
END
GO


CREATE EXTERNAL TABLE dbo.TBL_Demografico_GZ (
    [age] int,
    [age_group] nvarchar(4000),
    [job] nvarchar(4000),
    [marital] nvarchar(4000),
    [education] nvarchar(4000),
    [deposit] nvarchar(4000)
)
WITH (
    LOCATION = 'gold-bank/gold-demografico_GZ.csv',
    DATA_SOURCE = ADFS_ExternalSource03,
    FILE_FORMAT = SynapseDelimitedTextFormat03
);
GO

-- Validar contenido
SELECT TOP 100 * FROM dbo.TBL_Demografico_GZ;
GO
