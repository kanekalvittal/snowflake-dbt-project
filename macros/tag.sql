{% macro tag(column_name)%}
   case
       when TRY_TO_NUMBER({{column_name}}) < 100 then 'Low'
       when TRY_TO_NUMBER({{column_name}}) < 200 then  'Medium'
       else 'High'
    end
{%endmacro%}       