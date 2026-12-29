WITH events AS (
  SELECT
    CONCAT(user_pseudo_id, '-', CAST(
      (SELECT value.int_value FROM UNNEST(event_params)
       WHERE key = 'ga_session_id') AS STRING)) AS session_key,
    event_name,
    IF((SELECT value.int_value FROM UNNEST(event_params)
    WHERE key = 'ga_session_number') = 1,
    'new', 'returning') AS visitor_type,
    event_timestamp AS ts
  FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
  WHERE _TABLE_SUFFIX BETWEEN '20210101' AND '20210131'
),
steps AS (
  SELECT
    session_key,
    ANY_VALUE(visitor_type) AS visitor_type,
    MIN(IF(event_name = 'view_item', ts, NULL)) AS v,
    MIN(IF(event_name = 'add_to_cart', ts, NULL)) AS c,
    MIN(IF(event_name = 'begin_checkout', ts, NULL)) AS b,
    MIN(IF(event_name = 'add_payment_info', ts, NULL)) AS p,
    MIN(IF(event_name = 'purchase', ts, NULL)) AS o
  FROM events
  GROUP BY session_key
)
SELECT
  visitor_type,
  COUNTIF(v IS NOT NULL) AS viewed,
  COUNTIF(c >= v) AS carted,
  COUNTIF(c >= v AND b >= c) AS checkout,
  COUNTIF(c >= v AND b >= c AND p >= b) AS payment,
  COUNTIF(c >= v AND b >= c AND p >= b AND o >= p) AS purchased
FROM steps
GROUP BY visitor_type;