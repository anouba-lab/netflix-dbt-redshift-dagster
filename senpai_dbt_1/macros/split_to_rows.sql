{% macro split_to_rows(relation, id_col, list_col, out_col, delimiter=',', max_items=50) %}
    select
        t.{{ id_col }},
        trim(split_part(t.{{ list_col }}, '{{ delimiter }}', cast(nums.n as integer))) as {{ out_col }}
    from {{ relation }} as t
    join (
        select cast(row_number() over (order by {{ id_col }}) as integer) as n
        from {{ relation }}
        limit {{ max_items }}
    ) as nums
      on nums.n <= regexp_count(t.{{ list_col }}, '{{ delimiter }}') + 1
    where t.{{ list_col }} is not null
{% endmacro %}