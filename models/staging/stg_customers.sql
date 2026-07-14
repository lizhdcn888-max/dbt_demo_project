select
    id as customer_id,
    first_name::string as first_name,
    last_name::string as last_name
from {{ source('raw_retail', 'customers') }}
