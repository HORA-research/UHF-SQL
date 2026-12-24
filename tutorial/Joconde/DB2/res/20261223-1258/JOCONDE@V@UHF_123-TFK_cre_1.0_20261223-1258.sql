/*
-- =========================================================================== A
Schema      : JOCONDE@V@UHF
Creation    : 20261223-1258
Encoding    : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme  : IBM DB2 11.5
Responsable : uhf
Version     : 1.0
Status      : dev
Objet       : Create the referential key constraint functions
-- =========================================================================== A
*/

-- Temporal foreign key constraint : ARTLOCATION_history -> ARTWORK_history
create or replace function "JOCONDE@V@UHF"."check_tfk_ARTLOCATION_history_ARTWORK_history"()
returns table (
  "ARTID" VARCHAR(10),
  "dest_start" TIMESTAMP(12),
  "dest_end" TIMESTAMP(12)
)
language sql
return
with pts as
(
  select d."ARTID",
         d."valid_time_start" as row_start,
         d."valid_time_end" as row_end,
         d."valid_time_start" as ts
  from "JOCONDE@V@UHF"."ARTLOCATION_history" d
  union
  select d."ARTID",
         d."valid_time_start",
         d."valid_time_end",
         d."valid_time_end"
  from "JOCONDE@V@UHF"."ARTLOCATION_history" d
  union
  select d."ARTID",
         d."valid_time_start",
         d."valid_time_end",
         p."valid_time_start"
  from "JOCONDE@V@UHF"."ARTLOCATION_history" d
  join "JOCONDE@V@UHF"."ARTWORK_history" p on (
    d."ARTID" = p."ARTID"
  )
  where p."valid_time_start" > d."valid_time_start"
    and p."valid_time_start" < d."valid_time_end"
  union
  select d."ARTID",
         d."valid_time_start",
         d."valid_time_end",
         p."valid_time_end"
  from "JOCONDE@V@UHF"."ARTLOCATION_history" d
  join "JOCONDE@V@UHF"."ARTWORK_history" p on (
    d."ARTID" = p."ARTID"
  )
  where p."valid_time_end" > d."valid_time_start"
    and p."valid_time_end" < d."valid_time_end"
),
seg as
(
  select "ARTID",
         ts as seg_start,
         lead(ts) over (
           partition by "ARTID", row_start, row_end
           order by ts
         ) as seg_end
  from pts
)
select s."ARTID",
       s.seg_start as "dest_start",
       s.seg_end as "dest_end"
from seg s
where s.seg_end is not null
  and not exists (
    select 1
    from "JOCONDE@V@UHF"."ARTWORK_history" p
    where s."ARTID" = p."ARTID"
      and p."valid_time_start" <= s.seg_start
      and p."valid_time_end" >= s.seg_end
  );

-- Temporal foreign key constraint : ARTOWNER_history -> ARTWORK_history
create or replace function "JOCONDE@V@UHF"."check_tfk_ARTOWNER_history_ARTWORK_history"()
returns table (
  "ARTID" VARCHAR(10),
  "dest_start" TIMESTAMP(12),
  "dest_end" TIMESTAMP(12)
)
language sql
return
with pts as
(
  select d."ARTID",
         d."valid_time_start" as row_start,
         d."valid_time_end" as row_end,
         d."valid_time_start" as ts
  from "JOCONDE@V@UHF"."ARTOWNER_history" d
  union
  select d."ARTID",
         d."valid_time_start",
         d."valid_time_end",
         d."valid_time_end"
  from "JOCONDE@V@UHF"."ARTOWNER_history" d
  union
  select d."ARTID",
         d."valid_time_start",
         d."valid_time_end",
         p."valid_time_start"
  from "JOCONDE@V@UHF"."ARTOWNER_history" d
  join "JOCONDE@V@UHF"."ARTWORK_history" p on (
    d."ARTID" = p."ARTID"
  )
  where p."valid_time_start" > d."valid_time_start"
    and p."valid_time_start" < d."valid_time_end"
  union
  select d."ARTID",
         d."valid_time_start",
         d."valid_time_end",
         p."valid_time_end"
  from "JOCONDE@V@UHF"."ARTOWNER_history" d
  join "JOCONDE@V@UHF"."ARTWORK_history" p on (
    d."ARTID" = p."ARTID"
  )
  where p."valid_time_end" > d."valid_time_start"
    and p."valid_time_end" < d."valid_time_end"
),
seg as
(
  select "ARTID",
         ts as seg_start,
         lead(ts) over (
           partition by "ARTID", row_start, row_end
           order by ts
         ) as seg_end
  from pts
)
select s."ARTID",
       s.seg_start as "dest_start",
       s.seg_end as "dest_end"
from seg s
where s.seg_end is not null
  and not exists (
    select 1
    from "JOCONDE@V@UHF"."ARTWORK_history" p
    where s."ARTID" = p."ARTID"
      and p."valid_time_start" <= s.seg_start
      and p."valid_time_end" >= s.seg_end
  );

