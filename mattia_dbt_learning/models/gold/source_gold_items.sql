WITH dedup_query AS (
    SELECT 
        *,
        ROW_NUMBER() OVER (PARTITION BY id ORDER BY updateDate DESC) AS dedup_key
    FROM {{ source('source', 'items')}}
)
SELECT * 
FROM dedup_query
WHERE dedup_key = 1