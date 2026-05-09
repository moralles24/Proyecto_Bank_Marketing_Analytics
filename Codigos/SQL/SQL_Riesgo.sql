
IF NOT EXISTS (SELECT * FROM sys.external_file_formats WHERE name = 'SynapseDelimitedTextFormat07')
BEGIN
    CREATE EXTERNAL FILE FORMAT SynapseDelimitedTextFormat07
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
    WHERE name = 'ADFS_ExternalSource07'
)
BEGIN
    CREATE EXTERNAL DATA SOURCE ADFS_ExternalSource07
    WITH (
        LOCATION = 'abfss://bank-data@stbankdata.dfs.core.windows.net'
    );
END
GO

IF EXISTS (
    SELECT * FROM sys.external_tables 
    WHERE name = 'TBL_Riesgo_GZ'
)
BEGIN
    DROP EXTERNAL TABLE dbo.TBL_Riesgo_GZ;
END
GO


CREATE EXTERNAL TABLE dbo.TBL_Riesgo_GZ (
    [default] nvarchar(4000),
    [housing] nvarchar(4000),
    [loan] nvarchar(4000),
    [balance] int,
    [balance_group] nvarchar(4000),
    [age_group] nvarchar(4000),
    [deposit] nvarchar(4000)
)
WITH (
    LOCATION = 'gold-bank/gold-riesgo_GZ.csv',
    DATA_SOURCE = ADFS_ExternalSource07,
    FILE_FORMAT = SynapseDelimitedTextFormat07
);
GO

-- Validar contenido
SELECT TOP 100 * FROM dbo.TBL_Riesgo_GZ;
GO
