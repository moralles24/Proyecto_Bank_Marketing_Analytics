
IF NOT EXISTS (SELECT * FROM sys.external_file_formats WHERE name = 'SynapseDelimitedTextFormat02')
BEGIN
    CREATE EXTERNAL FILE FORMAT SynapseDelimitedTextFormat02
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
    WHERE name = 'ADFS_ExternalSource02'
)
BEGIN
    CREATE EXTERNAL DATA SOURCE ADFS_ExternalSource02
    WITH (
        LOCATION = 'abfss://bank-data@stbankdata.dfs.core.windows.net'
    );
END
GO

IF EXISTS (
    SELECT * FROM sys.external_tables 
    WHERE name = 'TBL_Conversion_GZ'
)
BEGIN
    DROP EXTERNAL TABLE dbo.TBL_Conversion_GZ;
END
GO


CREATE EXTERNAL TABLE dbo.TBL_Conversion_GZ (
    [job] nvarchar(4000),
    [marital] nvarchar(4000),
    [education] nvarchar(4000),
    [age_group] nvarchar(4000),
    [balance_group] nvarchar(4000),
    [deposit] nvarchar(4000)
)
WITH (
    LOCATION = 'gold-bank/gold-conversion_GZ.csv',
    DATA_SOURCE = ADFS_ExternalSource02,
    FILE_FORMAT = SynapseDelimitedTextFormat02
);
GO

-- Validar contenido
SELECT TOP 100 * FROM dbo.TBL_Conversion_GZ;
GO
