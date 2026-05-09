
IF NOT EXISTS (SELECT * FROM sys.external_file_formats WHERE name = 'SynapseDelimitedTextFormat01')
BEGIN
    CREATE EXTERNAL FILE FORMAT SynapseDelimitedTextFormat01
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
    WHERE name = 'ADFS_ExternalSource01'
)
BEGIN
    CREATE EXTERNAL DATA SOURCE ADFS_ExternalSource01
    WITH (
        LOCATION = 'abfss://bank-data@stbankdata.dfs.core.windows.net'
    );
END
GO

IF EXISTS (
    SELECT * FROM sys.external_tables 
    WHERE name = 'TBL_Campaña_GZ'
)
BEGIN
    DROP EXTERNAL TABLE dbo.TBL_Campaña_GZ;
END
GO


CREATE EXTERNAL TABLE dbo.TBL_Campaña_GZ (
    [contac] nvarchar(4000),
    [month] nvarchar(4000),
    [day] int,
    [duration] int,
    [campaing] int,
    [deposit] nvarchar(4000)
)
WITH (
    LOCATION = 'gold-bank/gold-campaña_GZ.csv',
    DATA_SOURCE = ADFS_ExternalSource01,
    FILE_FORMAT = SynapseDelimitedTextFormat01
);
GO

-- Validar contenido
SELECT TOP 100 * FROM dbo.TBL_Campaña_GZ;
GO
