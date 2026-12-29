SELECT event_date, event_name, user_pseudo_id, device.category
FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_20210101`
LIMIT 10;