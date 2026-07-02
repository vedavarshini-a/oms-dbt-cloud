{{ config(materialized='table') }}

SELECT
    customerid,
    firstname,
    lastname,
    email,
    phone,
    address,
    city,
    state,
    zipcode,
    updated_at,
    CONCAT(firstname, ' ', lastname) AS customername
FROM
    {{ source('landing', 'customers') }}