{{ config(materialized='table') }}

SELECT
    orderid,
    orderdate,
    customerid,
    employeeid,
    storeid,
    status AS statuscd,
    CASE
        WHEN status = '01' THEN 'In Progress'
        WHEN status = '02' THEN 'Completed'
        WHEN status = '03' THEN 'Cancelled'
    END AS statusdesc,
    CASE
        WHEN storeid = 1000 THEN 'Online'
        ELSE 'In-store'
    END AS order_channel,
    updated_at,
    current_timestamp AS dbt_updated_at
FROM
    {{ source('landing', 'orders') }}