
select distinct
    order_date,
    to_char(order_date, 'YYYYMMDD')::int  as date_id,
    extract(isodow  from order_date)::int as day_id,     
    extract(month   from order_date)::int as month_id,
    extract(quarter from order_date)::int as quarter_id,
    to_char(order_date, 'IW')             as week,
    to_char(order_date, 'YYYY')           as year
from {{ source('bronze', 'orders') }}
where order_date is not null