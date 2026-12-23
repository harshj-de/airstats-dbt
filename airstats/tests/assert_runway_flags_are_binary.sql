WITH runways AS (
    SELECT * FROM {{ ref('silver_runways') }}
)
SELECT *
FROM runways
WHERE runway_lighted NOT IN (0, 1)
   OR runway_closed  NOT IN (0, 1)