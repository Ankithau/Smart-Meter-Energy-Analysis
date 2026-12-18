 SELECT date_trunc('month'::text, reading_time)::date AS month,
    sum(consumption_kwh) AS total_consumption,
    avg(consumption_kwh) AS average_consumption
   FROM smart_meter_clean
  GROUP BY (date_trunc('month'::text, reading_time)::date)
  ORDER BY (date_trunc('month'::text, reading_time)::date);
