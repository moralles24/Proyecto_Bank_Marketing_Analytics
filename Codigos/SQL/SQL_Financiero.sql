
IF NOT EXISTS (SELECT * FROM sys.external_file_formats WHERE name = 'SynapseDelimitedTextFormat04')
BEGIN
    CREATE EXTERNAL FILE FORMAT SynapseDelimitedTextFormat04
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
    WHERE name = 'ADFS_ExternalSource04'
)
BEGIN
    CREATE EXTERNAL DATA SOURCE ADFS_ExternalSource04
    WITH (
        LOCATION = 'abfss://bank-data@stbankdata.dfs.core.windows.net'
    );
END
GO

IF EXISTS (
    SELECT * FROM sys.external_tables 
    WHERE name = 'TBL_Financiero_GZ'
)
BEGIN
    DROP EXTERNAL TABLE dbo.TTBL_Financiero_GZ;
END
GO


CREATE EXTERNAL TABLE dbo.TBL_Financiero_GZ (
    [balance] int,
    [balance_group] nvarchar(4000),
    [default] nvarchar(4000),
    [housing] nvarchar(4000),
    [loan] nvarchar(4000),
    [deposit] nvarchar(4000)
)
WITH (
    LOCATION = 'gold-bank/gold-financiero_GZ.csv',
    DATA_SOURCE = ADFS_ExternalSource04,
    FILE_FORMAT = SynapseDelimitedTextFormat04
);
GO

-- Validar contenido
SELECT TOP 100 * FROM dbo.TBL_Financiero_GZ;
GO
