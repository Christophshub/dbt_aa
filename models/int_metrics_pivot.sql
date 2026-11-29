-- pivot table for metrics
with pivoted as (
    select
        log_date::date as measurement_date,
        sum(case when metric_name = 'timeRun' then metric_value end) as "timeRun",
        sum(case when metric_name = 'gigabyteHours' then metric_value end) as "gigabyteHours",
        sum(case when metric_name = 'addSecondsToRuntime' then metric_value end) as "addSecondsToRuntime",
        sum(case when metric_name = 'addMegabyteToUsedMemory' then metric_value end) as "addMegabyteToUsedMemory"
    from {{ ref('stg_metric_log') }}
    group by 1
    order by 1
)

select * from pivoted