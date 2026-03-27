WITH sales AS (
    SELECT 
        sales_id,
        product_sk,
        customer_sk,
        gross_amount,
        quantity,
        unit_price,
        ROUND(
            {{ multiply('quantity', 'unit_price') }}
         ) AS calculated_revenue,
        discount_amount,
        payment_method
    FROM {{ ref('bronze_sales')}}
), 
products AS (
    SELECT 
        product_sk,
        category
    FROM {{ ref('bronze_product') }}
),
customers AS (
    SELECT 
        customer_sk,
        gender
    FROM {{ ref('bronze_customer') }}
),
joined_query AS (
    SELECT
        sales.sales_id,
        products.product_sk,
        ROUND(sales.gross_amount, 2) AS gross_amount,
        sales.calculated_revenue,
        sales.payment_method,
        products.category,
        customers.gender
    FROM 
        sales
    JOIN products 
        ON sales.product_sk = products.product_sk
    JOIN customers
        ON sales.customer_sk = customers.customer_sk
)

SELECT 
    category,
    gender,
    ROUND(
        SUM(gross_amount), 2
    ) AS total_sales
FROM joined_query
GROUP BY all
ORDER BY SUM(gross_amount) DESC