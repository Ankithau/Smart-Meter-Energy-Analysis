SELECT DISTINCT household_id,
    tariff_type,
    reading_time,
    consumption_kwh
FROM smart_meter_staging
WHERE consumption_kwh IS NOT NULL;
