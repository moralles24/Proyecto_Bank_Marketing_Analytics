# 🏦 Bank Marketing Analytics Pipeline
*Infraestructura en la Nube · Azure · Python · Power BI · Claude AI*

---

## Descripción

Pipeline de datos end-to-end que transforma datos crudos de campañas de marketing bancario en dashboards interactivos, utilizando **Claude AI** como asistente a lo largo de todo el proceso de desarrollo.

El proyecto toma como base el **Bank Marketing Dataset**, un conjunto de datos de una institución bancaria portuguesa con 11,162 registros y 17 variables que registran los resultados de campañas de marketing telefónico orientadas a promover la contratación de depósitos a plazo fijo.

El objetivo central es demostrar cómo un profesional de datos puede combinar infraestructura cloud, ingeniería de datos y asistencia de inteligencia artificial para construir una solución completa de nivel profesional que genere valor real.

---

## Stack Tecnológico

| Capa | Tecnología |
|---|---|
| Nube | Microsoft Azure |
| Almacenamiento | Azure Data Lake Storage Gen2 |
| Procesamiento | Azure Synapse Analytics |
| Transformación | Python · Pandas |
| Base de datos | Synapse Serverless SQL Pool |
| Visualización | Power BI Desktop |
| IA Asistente | Claude (Anthropic) |
| Control de versiones | Git · GitHub |

---

## Etapas del Proyecto

### 1. Configuración de Infraestructura Azure
Se provisionaron todos los recursos dentro del grupo `rg-bank-data-dev` en la región Central US: una cuenta de almacenamiento ADLS Gen2 con espacio de nombres jerárquico habilitado, los directorios Medallion dentro del contenedor `bank-data`, y un workspace de Azure Synapse Analytics integrado nativamente con el Data Lake.

### 2. Arquitectura Medallion
Los datos fluyen a través de tres capas progresivas de calidad:

- **Bronze** — Datos originales sin modificar, preservando la fuente de verdad
- **Silver** — Limpieza exhaustiva: nulos, duplicados, tipos de datos, estandarización de strings, validación de rangos y creación de columnas derivadas como `age_group` y `balance_group`
- **Gold** — 8 tablas temáticas optimizadas para consumo analítico: `TBL_Campaña_GZ`, `TBL_Conversion_GZ`, `TBL_Demografico_GZ`, `TBL_Financiero_GZ`, `TBL_Historial_GZ`, `TBL_Kpis_GZ`, `TBL_Riesgo_GZ`, `TBL_Temporal_GZ`

### 3. ETL Pipeline
Notebooks de Python con Pandas ejecutados en Synapse Analytics para todas las transformaciones. Las tablas resultantes de la Gold Zone se cargan como tablas externas en una base de datos SQL de Synapse, habilitando su consumo desde Power BI.

### 4. Dashboard con IA (Power BI + Claude)
La fase más innovadora del proyecto. Claude se conectó directamente al modelo semántico del archivo `.pbix` a través de la aplicación de escritorio, lo que le permitió:

- Explorar la estructura de tablas y columnas
- Ejecutar consultas DAX con datos reales
- Identificar y resolver problemas de relaciones entre tablas
- Proponer la creación de un `RowIndex` vía Power Query para habilitar las 8 relaciones 1:1 entre tablas
- Generar un dashboard modelo de dos páginas como guía de desarrollo

---

## Dataset

**Bank Marketing Dataset** — UCI Machine Learning Repository
- **Registros:** 11,162 · **Variables:** 17
- Campañas de marketing telefónico de una institución bancaria portuguesa
- Variable objetivo: contratación de depósito a plazo fijo (`deposit`: yes / no)
- Variables incluidas: datos demográficos del cliente, situación financiera, detalles del contacto y resultado de campañas anteriores

---

## Dashboard

El resultado final es un dashboard interactivo de dos páginas con filtros cruzados habilitados por las relaciones entre tablas:

**Página 1 · Campaña & KPIs**
Total de clientes contactados, depósitos logrados, balance total, duración promedio de llamadas, análisis mensual de contactos y depósitos, tasa de conversión por mes, distribución por canal de contacto y resultado de campaña anterior.

**Página 2 · Perfil de Clientes**
Análisis por ocupación, nivel educativo, grupo etario, estado civil, y combinación de hipoteca y préstamo personal para identificar los segmentos con mayor probabilidad de conversión.

---

## Conclusión

Este proyecto demuestra que con las herramientas correctas, un enfoque metodológico sólido y el apoyo estratégico de la inteligencia artificial, es posible construir soluciones de datos de nivel profesional. La combinación de Azure, Synapse, Python, SQL, Power BI y Claude representa un stack tecnológico moderno y relevante que refleja las demandas reales del mercado laboral en el área de datos.

---

## Autor

**Daniel Morales López** · Mayo 2026
