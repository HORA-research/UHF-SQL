/*
-- =========================================================================== A
Schema      : MIMICIV_HOSP@VT@UHF
Creation    : 20261208-0035
Encoding    : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme  : IBM DB2 11.5
Responsable : uhf
Version     : 1.0
Status      : dev
Objet       : Create the referential key constraint functions
-- =========================================================================== A
*/

-- Temporal foreign key constraint : ADMISSIONS_SUBJECT_ID_history -> PATIENTS_history_created
create or replace function "MIMICIV_HOSP@VT@UHF"."check_tfk_ADMISSIONS_SUBJECT_ID_history_PATIENTS_history_created"()
returns table (
  "SUBJECT_ID" INTEGER,
  "dest_start" TIMESTAMP(12),
  "dest_end" TIMESTAMP(12)
)
language sql
return
with pts as
(
  select d."SUBJECT_ID",
         d."valid_time_start" as row_start,
         d."valid_time_end" as row_end,
         d."valid_time_start" as ts
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_history" d
  union
  select d."SUBJECT_ID",
         d."valid_time_start",
         d."valid_time_end",
         d."valid_time_end"
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_history" d
  union
  select d."SUBJECT_ID",
         d."valid_time_start",
         d."valid_time_end",
         p."valid_time_start"
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_history" d
  join "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_created" p on (
    d."SUBJECT_ID" = p."SUBJECT_ID"
  )
  where p."valid_time_start" > d."valid_time_start"
    and p."valid_time_start" < d."valid_time_end"
  union
  select d."SUBJECT_ID",
         d."valid_time_start",
         d."valid_time_end",
         p."valid_time_end"
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_history" d
  join "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_created" p on (
    d."SUBJECT_ID" = p."SUBJECT_ID"
  )
  where p."valid_time_end" > d."valid_time_start"
    and p."valid_time_end" < d."valid_time_end"
),
seg as
(
  select "SUBJECT_ID",
         ts as seg_start,
         lead(ts) over (
           partition by "SUBJECT_ID", row_start, row_end
           order by ts
         ) as seg_end
  from pts
)
select s."SUBJECT_ID",
       s.seg_start as "dest_start",
       s.seg_end as "dest_end"
from seg s
where s.seg_end is not null
  and not exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_created" p
    where s."SUBJECT_ID" = p."SUBJECT_ID"
      and p."valid_time_start" <= s.seg_start
      and p."valid_time_end" >= s.seg_end
  );

-- Temporal foreign key constraint : TRANSFERS_SUBJECT_ID_history -> PATIENTS_history_created
create or replace function "MIMICIV_HOSP@VT@UHF"."check_tfk_TRANSFERS_SUBJECT_ID_history_PATIENTS_history_created"()
returns table (
  "SUBJECT_ID" INTEGER,
  "dest_start" TIMESTAMP(12),
  "dest_end" TIMESTAMP(12)
)
language sql
return
with pts as
(
  select d."SUBJECT_ID",
         d."valid_time_start" as row_start,
         d."valid_time_end" as row_end,
         d."valid_time_start" as ts
  from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_history" d
  union
  select d."SUBJECT_ID",
         d."valid_time_start",
         d."valid_time_end",
         d."valid_time_end"
  from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_history" d
  union
  select d."SUBJECT_ID",
         d."valid_time_start",
         d."valid_time_end",
         p."valid_time_start"
  from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_history" d
  join "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_created" p on (
    d."SUBJECT_ID" = p."SUBJECT_ID"
  )
  where p."valid_time_start" > d."valid_time_start"
    and p."valid_time_start" < d."valid_time_end"
  union
  select d."SUBJECT_ID",
         d."valid_time_start",
         d."valid_time_end",
         p."valid_time_end"
  from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_history" d
  join "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_created" p on (
    d."SUBJECT_ID" = p."SUBJECT_ID"
  )
  where p."valid_time_end" > d."valid_time_start"
    and p."valid_time_end" < d."valid_time_end"
),
seg as
(
  select "SUBJECT_ID",
         ts as seg_start,
         lead(ts) over (
           partition by "SUBJECT_ID", row_start, row_end
           order by ts
         ) as seg_end
  from pts
)
select s."SUBJECT_ID",
       s.seg_start as "dest_start",
       s.seg_end as "dest_end"
from seg s
where s.seg_end is not null
  and not exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_created" p
    where s."SUBJECT_ID" = p."SUBJECT_ID"
      and p."valid_time_start" <= s.seg_start
      and p."valid_time_end" >= s.seg_end
  );

-- Temporal foreign key constraint : PRESCRIPTIONS_HADM_ID_history -> ADMISSIONS_history_created
create or replace function "MIMICIV_HOSP@VT@UHF"."check_tfk_PRESCRIPTIONS_HADM_ID_history_ADMISSIONS_history_created"()
returns table (
  "HADM_ID" INTEGER,
  "dest_start" TIMESTAMP(12),
  "dest_end" TIMESTAMP(12)
)
language sql
return
with pts as
(
  select d."HADM_ID",
         d."valid_time_start" as row_start,
         d."valid_time_end" as row_end,
         d."valid_time_start" as ts
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_history" d
  union
  select d."HADM_ID",
         d."valid_time_start",
         d."valid_time_end",
         d."valid_time_end"
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_history" d
  union
  select d."HADM_ID",
         d."valid_time_start",
         d."valid_time_end",
         p."valid_time_start"
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_history" d
  join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_created" p on (
    d."HADM_ID" = p."HADM_ID"
  )
  where p."valid_time_start" > d."valid_time_start"
    and p."valid_time_start" < d."valid_time_end"
  union
  select d."HADM_ID",
         d."valid_time_start",
         d."valid_time_end",
         p."valid_time_end"
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_history" d
  join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_created" p on (
    d."HADM_ID" = p."HADM_ID"
  )
  where p."valid_time_end" > d."valid_time_start"
    and p."valid_time_end" < d."valid_time_end"
),
seg as
(
  select "HADM_ID",
         ts as seg_start,
         lead(ts) over (
           partition by "HADM_ID", row_start, row_end
           order by ts
         ) as seg_end
  from pts
)
select s."HADM_ID",
       s.seg_start as "dest_start",
       s.seg_end as "dest_end"
from seg s
where s.seg_end is not null
  and not exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_created" p
    where s."HADM_ID" = p."HADM_ID"
      and p."valid_time_start" <= s.seg_start
      and p."valid_time_end" >= s.seg_end
  );

-- Temporal foreign key constraint : PRESCRIPTIONS_SUBJECT_ID_history -> PATIENTS_history_created
create or replace function "MIMICIV_HOSP@VT@UHF"."check_tfk_PRESCRIPTIONS_SUBJECT_ID_history_PATIENTS_history_created"()
returns table (
  "SUBJECT_ID" INTEGER,
  "dest_start" TIMESTAMP(12),
  "dest_end" TIMESTAMP(12)
)
language sql
return
with pts as
(
  select d."SUBJECT_ID",
         d."valid_time_start" as row_start,
         d."valid_time_end" as row_end,
         d."valid_time_start" as ts
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_history" d
  union
  select d."SUBJECT_ID",
         d."valid_time_start",
         d."valid_time_end",
         d."valid_time_end"
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_history" d
  union
  select d."SUBJECT_ID",
         d."valid_time_start",
         d."valid_time_end",
         p."valid_time_start"
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_history" d
  join "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_created" p on (
    d."SUBJECT_ID" = p."SUBJECT_ID"
  )
  where p."valid_time_start" > d."valid_time_start"
    and p."valid_time_start" < d."valid_time_end"
  union
  select d."SUBJECT_ID",
         d."valid_time_start",
         d."valid_time_end",
         p."valid_time_end"
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_history" d
  join "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_created" p on (
    d."SUBJECT_ID" = p."SUBJECT_ID"
  )
  where p."valid_time_end" > d."valid_time_start"
    and p."valid_time_end" < d."valid_time_end"
),
seg as
(
  select "SUBJECT_ID",
         ts as seg_start,
         lead(ts) over (
           partition by "SUBJECT_ID", row_start, row_end
           order by ts
         ) as seg_end
  from pts
)
select s."SUBJECT_ID",
       s.seg_start as "dest_start",
       s.seg_end as "dest_end"
from seg s
where s.seg_end is not null
  and not exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_created" p
    where s."SUBJECT_ID" = p."SUBJECT_ID"
      and p."valid_time_start" <= s.seg_start
      and p."valid_time_end" >= s.seg_end
  );

