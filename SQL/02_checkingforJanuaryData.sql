SELECT
  event_name,
  COUNT(*) AS total_events,
  COUNTIF((SELECT value.int_value FROM UNNEST(event_params)
           WHERE key = 'ga_session_id') IS NULL) AS missing_session_id,
  COUNTIF(user_pseudo_id IS NULL) AS missing_user_id
FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
WHERE _TABLE_SUFFIX BETWEEN '20210101' AND '20210131'
GROUP BY event_name
ORDER BY total_events DESC;