-- =====================================================
-- PROJECT: Intel Sustainability Impact Analysis
-- AUTHOR: Gertrude Vanessa Ngono Essono
-- PROGRAM: Global Career Accelerator
-- ANALYSIS YEAR: 2024
-- =====================================================

-- SECTION 1: DATA PREPARATION

-- Join device and impact data, calculate device age,
-- and classify devices into age categories.

SELECT
    D.device_id,
    D.device_type,
    D.model_year,
    I.impact_id,
    I.usage_purpose,
    I.power_consumption,
    I.energy_savings_yr,
    I.co2_saved_kg_yr,
    I.recycling_rate,
    I.region,
    2024 - D.model_year AS device_age,
    CASE
        WHEN D.model_year IS NULL THEN 'Unknown'
        WHEN 2024 - D.model_year <= 3 THEN 'Newer'
        WHEN 2024 - D.model_year <= 6 THEN 'Mid-age'
        ELSE 'Older'
    END AS device_age_bucket
FROM intel.device_data AS D
INNER JOIN intel.impact_data AS I
    ON D.device_id = I.device_id;

-- =====================================================
-- SECTION 2: OVERALL SUSTAINABILITY KPIs
-- =====================================================

-- Calculate the overall environmental impact of
-- the device repurposing program.

WITH device_data AS (
    SELECT
        D.device_id,
        2024 - D.model_year AS device_age,
        I.energy_savings_yr,
        I.co2_saved_kg_yr
    FROM intel.device_data AS D
    INNER JOIN intel.impact_data AS I
        ON D.device_id = I.device_id
)

SELECT
    COUNT(*) AS total_devices,
    AVG(device_age) AS average_device_age,
    AVG(energy_savings_yr) AS avg_energy_savings_kwh,
    SUM(energy_savings_yr) AS total_energy_savings_kwh,
    SUM(co2_saved_kg_yr) / 1000.0 AS total_co2_saved_tons
FROM device_data;


-- =====================================================
-- SECTION 3: DEVICE ANALYSIS
-- =====================================================

-- 3.1: Analyze sustainability metrics by device type.

WITH device_data AS (
    SELECT
        D.device_type,
        I.energy_savings_yr,
        I.co2_saved_kg_yr
    FROM intel.device_data AS D
    INNER JOIN intel.impact_data AS I
        ON D.device_id = I.device_id
)

SELECT
    device_type,
    COUNT(*) AS total_devices,
    AVG(energy_savings_yr) AS avg_energy_savings_kwh,
    SUM(energy_savings_yr) AS total_energy_savings_kwh,
    AVG(co2_saved_kg_yr) / 1000.0 AS avg_co2_saved_tons,
    SUM(co2_saved_kg_yr) / 1000.0 AS total_co2_saved_tons
FROM device_data
GROUP BY device_type
ORDER BY total_devices DESC;


-- 3.2: Analyze sustainability metrics by device age.

WITH device_data AS (
    SELECT
        CASE
            WHEN D.model_year IS NULL THEN 'Unknown'
            WHEN 2024 - D.model_year <= 3 THEN 'Newer'
            WHEN 2024 - D.model_year <= 6 THEN 'Mid-age'
            ELSE 'Older'
        END AS device_age_bucket,
        I.energy_savings_yr,
        I.co2_saved_kg_yr
    FROM intel.device_data AS D
    INNER JOIN intel.impact_data AS I
        ON D.device_id = I.device_id
)

SELECT
    device_age_bucket,
    COUNT(*) AS total_devices,
    AVG(energy_savings_yr) AS avg_energy_savings_kwh,
    SUM(energy_savings_yr) AS total_energy_savings_kwh,
    AVG(co2_saved_kg_yr) / 1000.0 AS avg_co2_saved_tons,
    SUM(co2_saved_kg_yr) / 1000.0 AS total_co2_saved_tons
FROM device_data
GROUP BY device_age_bucket
ORDER BY total_devices DESC;


-- =====================================================
-- SECTION 4: REGIONAL ANALYSIS
-- =====================================================

-- Analyze environmental savings across geographic regions.

WITH device_data AS (
    SELECT
        I.region,
        I.energy_savings_yr,
        I.co2_saved_kg_yr
    FROM intel.device_data AS D
    INNER JOIN intel.impact_data AS I
        ON D.device_id = I.device_id
)

SELECT
    region,
    COUNT(*) AS total_devices,
    AVG(energy_savings_yr) AS avg_energy_savings_kwh,
    SUM(energy_savings_yr) AS total_energy_savings_kwh,
    AVG(co2_saved_kg_yr) / 1000.0 AS avg_co2_saved_tons,
    SUM(co2_saved_kg_yr) / 1000.0 AS total_co2_saved_tons
FROM device_data
GROUP BY region
ORDER BY avg_co2_saved_tons DESC;


-- =====================================================
-- SECTION 5: ADVANCED ANALYSIS
-- =====================================================

-- Calculate the percentage contribution of each device
-- type to energy and CO2 savings within each region.

WITH device_data AS (
    SELECT
        I.region,
        D.device_type,
        I.energy_savings_yr,
        I.co2_saved_kg_yr
    FROM intel.device_data AS D
    INNER JOIN intel.impact_data AS I
        ON D.device_id = I.device_id
)

SELECT
    region,
    device_type,
    COUNT(*) AS total_devices,
    AVG(energy_savings_yr) AS avg_energy_savings_kwh,
    AVG(co2_saved_kg_yr) / 1000.0 AS avg_co2_saved_tons,

    SUM(energy_savings_yr) AS total_energy_savings_kwh,

    SUM(co2_saved_kg_yr) / 1000.0 AS total_co2_saved_tons,

    100.0 * SUM(energy_savings_yr) /
        NULLIF(
            SUM(SUM(energy_savings_yr))
                OVER (PARTITION BY region), 0
        ) AS percent_energy_savings,

    100.0 * SUM(co2_saved_kg_yr) /
        NULLIF(
            SUM(SUM(co2_saved_kg_yr))
                OVER (PARTITION BY region), 0
        ) AS percent_co2_savings

FROM device_data
GROUP BY region, device_type
ORDER BY region, percent_energy_savings DESC;