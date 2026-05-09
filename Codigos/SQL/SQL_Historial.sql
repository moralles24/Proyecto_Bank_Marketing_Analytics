
IF NOT EXISTS (SELECT * FROM sys.external_file_formats WHERE name = 'SynapseDelimitedTextFormat05')
BEGIN
    CREATE EXTERNAL FILE FORMAT SynapseDelimitedTextFormat05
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
    WHERE name = 'ADFS_ExternalSource05'
)
BEGIN
    CREATE EXTERNAL DATA SOURCE ADFS_ExternalSource05
    WITH (
        LOCATION = 'abfss://bank-data@stbankdata.dfs.core.windows.net'
    );
END
GO

IF EXISTS (
    SELECT * FROM sys.external_tables 
    WHERE name = 'TBL_Historial_GZ'
)
BEGIN
    DROP EXTERNAL TABLE dbo.TBL_Historial_GZ;
END
GO


CREATE EXTERNAL TABLE dbo.TBL_Historial_GZ (
    [pdays] int,
    [previous] int,
    [poutcome] nvarchar(4000),
    [was_contacted_before] int,
    [deposit] nvarchar(4000)
)
WITH (
    LOCATION = 'gold-bank/gold-historial_GZ.csv',
    DATA_SOURCE = ADFS_ExternalSource05,
    FILE_FORMAT = SynapseDelimitedTextFormat05
);
GO

-- Validar contenido
SELECT TOP 100 * FROM dbo.TBL_Historial_GZ;
GO
