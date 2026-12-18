CREATE TABLE public.smart_meter_combined (
    household_id TEXT,
    tariff_type TEXT,
    reading_time TIMESTAMP WITHOUT TIME ZONE,
    consumption_kwh DOUBLE PRECISION
);
