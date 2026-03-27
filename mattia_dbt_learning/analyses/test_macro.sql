SELECT 
    *,
    {{ multiply('quantity', 'unit_price') }} AS revenue
FROM {{ ref("bronze_sales") }}