WITH comments AS (
    SELECT * FROM {{ ref('silver_airport_comments') }}
)
SELECT *
FROM comments
WHERE comment_timestamp > CURRENT_TIMESTAMP()