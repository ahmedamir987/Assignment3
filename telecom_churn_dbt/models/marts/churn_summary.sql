select
    state,
    count(*) as total_customers,
    sum(case when churn = 'Yes' then 1 else 0 end) as churned_customers
from {{ ref('stg_customer_churn') }}
group by state
