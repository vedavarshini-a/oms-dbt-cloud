{{ config(materialized='table') }}

SELECT
    orderitemid,
    orderid,
    productid,
    quantity,
    unitprice,
    quantity * unitprice AS totalprice,
    updated_at
FROM
    {{ source('landing', 'orderitems') }}