with dulicates as(

Select 
    *,
    ROW_number() over( PARTITION by id order by updateDate DESC) as deduplicateid
 from
{{source('source', 'items')}}
)
select 
id,
name,
category,
updateDate from dulicates
where deduplicateid = 1