
IF NOT EXISTS (SELECT * FROM sys.external_file_formats WHERE name = 'SynapseDelimitedTextFormat06')
BEGIN
    CREATE EXTERNAL FILE FORMAT SynapseDelimitedTextFormat06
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
    WHERE name = 'ADFS_ExternalSource06'
)
BEGIN
    CREATE EXTERNAL DATA SOURCE ADFS_ExternalSource06
    WITH (
        LOCATION = 'abfss://bank-data@stbankdata.dfs.core.windows.net'
    );
END
GO

IF EXISTS (
    SELECT * FROM sys.external_tables 
    WHERE name = 'TBL_Kpis_GZ'
)
BEGIN
    DROP EXTERNAL TABLE dbo.TBL_Kpis_GZ;
END
GO


CREATE EXTERNAL TABLE dbo.TBL_Kpis_GZ (
    [deposit] nvarchar(4000),
    [balance] int,
    [duration] int,
    [campaign] int,
    [age] int
)
WITH (
    LOCATION = 'gold-bank/gold-kpis_GZ.csv',
    DATA_SOURCE = ADFS_ExternalSource06,
    FILE_FORMAT = SynapseDelimitedTextFormat06
);
GO

-- Validar contenido
SELECT TOP 100 * FROM dbo.TBL_Kpis_GZ;
GO
