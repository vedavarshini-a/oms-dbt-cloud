{{ config(materialized='table') }}    

SELECT
    o.orderid,
    o.orderdate,
    o.customerid,
    o.employeeid,
    o.storeid,
    o.statuscd,
    o.statusdesc,
    COUNT(DISTINCT o.orderid) AS ordercount,
    SUM(oi.totalprice) AS revenue
FROM
    {{ ref('orders_stg') }} AS o
JOIN
    {{ ref('orderitems_stg') }} AS oi ON o.orderid = oi.orderid

GROUP BY 1,2,3,4,5,6,7