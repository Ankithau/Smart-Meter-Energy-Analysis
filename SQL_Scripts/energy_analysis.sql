SELECT
    COUNT(*) AS total_rows,
    COUNT(*) FILTER (WHERE tariff_type = 'Std') AS std_rows,
    COUNT(*) FILTER (WHERE tariff_type = 'ToU') AS tou_rows
FROM smart_meter_staging;

SELECT
    MIN(reading_time) AS first_date,
    MAX(reading_time) AS last_date,
    COUNT(*) AS total_rows
FROM smart_meter_staging;

SELECT*
FROM smart_meter_staging
WHERE tariff_type = 'ToU';

SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'smart_meter_staging'
ORDER BY ordinal_position;


SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT (household_id, reading_time, tariff_type)) AS unique_rows
FROM smart_meter_staging;


SELECT 'Std' AS tariff_type, COUNT(*) AS total_rows
FROM smart_meter_staging

UNION ALL

SELECT 'ToU', COUNT(*)
FROM smart_meter_tou_staging;


CREATE OR REPLACE VIEW smart_meter_combined AS

SELECT
    household_id,
    tariff_type,
    reading_time,
    consumption_kwh
FROM smart_meter_staging

UNION ALL

SELECT
    household_id,
    tariff_type,
    reading_time,
    consumption_kwh
FROM smart_meter_tou_staging;


SELECT COUNT(*)
FROM smart_meter_combined;


SELECT
    tariff_type,
    COUNT(*) AS total_rows,
    COUNT(consumption_kwh) AS non_null_values,
    SUM(consumption_kwh) AS total_consumption
FROM smart_meter_tou_staging
GROUP BY tariff_type;
