with dedup_query as
(
    select *, row_number() over(partition by id order by updateDate DESC) as deduplication_id
    from {{ source('source','items_rachit')}}
)
select id, item, category, updateDate
from dedup_query
where deduplication_id = 1