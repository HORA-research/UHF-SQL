/*
-- =========================================================================== A
Schema      : MIMICIV_HOSP@T@UHF
Creation    : 20261208-0038
Encoding    : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme  : IBM DB2 11.5
Responsable : uhf
Version     : 1.0
Status      : dev
Objet       : Create the referential key constraint functions
-- =========================================================================== A
*/

-- Temporal foreign key constraint : ADMISSIONS_SUBJECT_ID_created -> PATIENTS_created
create or replace function "MIMICIV_HOSP@T@UHF"."check_tfk_ADMISSIONS_SUBJECT_ID_created_PATIENTS_created"()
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
         d."lifespan_start" as row_start,
         d."lifespan_end" as row_end,
         d."lifespan_start" as ts
  from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_SUBJECT_ID_created" d
  union
  select d."SUBJECT_ID",
         d."lifespan_start",
         d."lifespan_end",
         d."lifespan_end"
  from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_SUBJECT_ID_created" d
  union
  select d."SUBJECT_ID",
         d."lifespan_start",
         d."lifespan_end",
         p."lifespan_start"
  from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_SUBJECT_ID_created" d
  join "MIMICIV_HOSP@T@UHF"."PATIENTS_created" p on (
    d."SUBJECT_ID" = p."SUBJECT_ID"
  )
  where p."lifespan_start" > d."lifespan_start"
    and p."lifespan_start" < d."lifespan_end"
  union
  select d."SUBJECT_ID",
         d."lifespan_start",
         d."lifespan_end",
         p."lifespan_end"
  from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_SUBJECT_ID_created" d
  join "MIMICIV_HOSP@T@UHF"."PATIENTS_created" p on (
    d."SUBJECT_ID" = p."SUBJECT_ID"
  )
  where p."lifespan_end" > d."lifespan_start"
    and p."lifespan_end" < d."lifespan_end"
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
    from "MIMICIV_HOSP@T@UHF"."PATIENTS_created" p
    where s."SUBJECT_ID" = p."SUBJECT_ID"
      and p."lifespan_start" <= s.seg_start
      and p."lifespan_end" >= s.seg_end
  );

-- Foreign key constraint : ADMISSIONS_SUBJECT_ID_created -> PATIENTS_created
alter table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_SUBJECT_ID_created"
  add constraint "ADMISSIONS_SUBJECT_ID_created_fk_PATIENTS_created" foreign key ("SUBJECT_ID")
  references "MIMICIV_HOSP@T@UHF"."PATIENTS_created" ("SUBJECT_ID")
  on delete restrict;

-- Temporal foreign key constraint : TRANSFERS_SUBJECT_ID_created -> PATIENTS_created
create or replace function "MIMICIV_HOSP@T@UHF"."check_tfk_TRANSFERS_SUBJECT_ID_created_PATIENTS_created"()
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
         d."lifespan_start" as row_start,
         d."lifespan_end" as row_end,
         d."lifespan_start" as ts
  from "MIMICIV_HOSP@T@UHF"."TRANSFERS_SUBJECT_ID_created" d
  union
  select d."SUBJECT_ID",
         d."lifespan_start",
         d."lifespan_end",
         d."lifespan_end"
  from "MIMICIV_HOSP@T@UHF"."TRANSFERS_SUBJECT_ID_created" d
  union
  select d."SUBJECT_ID",
         d."lifespan_start",
         d."lifespan_end",
         p."lifespan_start"
  from "MIMICIV_HOSP@T@UHF"."TRANSFERS_SUBJECT_ID_created" d
  join "MIMICIV_HOSP@T@UHF"."PATIENTS_created" p on (
    d."SUBJECT_ID" = p."SUBJECT_ID"
  )
  where p."lifespan_start" > d."lifespan_start"
    and p."lifespan_start" < d."lifespan_end"
  union
  select d."SUBJECT_ID",
         d."lifespan_start",
         d."lifespan_end",
         p."lifespan_end"
  from "MIMICIV_HOSP@T@UHF"."TRANSFERS_SUBJECT_ID_created" d
  join "MIMICIV_HOSP@T@UHF"."PATIENTS_created" p on (
    d."SUBJECT_ID" = p."SUBJECT_ID"
  )
  where p."lifespan_end" > d."lifespan_start"
    and p."lifespan_end" < d."lifespan_end"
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
    from "MIMICIV_HOSP@T@UHF"."PATIENTS_created" p
    where s."SUBJECT_ID" = p."SUBJECT_ID"
      and p."lifespan_start" <= s.seg_start
      and p."lifespan_end" >= s.seg_end
  );

-- Foreign key constraint : TRANSFERS_SUBJECT_ID_created -> PATIENTS_created
alter table "MIMICIV_HOSP@T@UHF"."TRANSFERS_SUBJECT_ID_created"
  add constraint "TRANSFERS_SUBJECT_ID_created_fk_PATIENTS_created" foreign key ("SUBJECT_ID")
  references "MIMICIV_HOSP@T@UHF"."PATIENTS_created" ("SUBJECT_ID")
  on delete restrict;

-- Temporal foreign key constraint : PRESCRIPTIONS_HADM_ID_created -> ADMISSIONS_created
create or replace function "MIMICIV_HOSP@T@UHF"."check_tfk_PRESCRIPTIONS_HADM_ID_created_ADMISSIONS_created"()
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
         d."lifespan_start" as row_start,
         d."lifespan_end" as row_end,
         d."lifespan_start" as ts
  from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_HADM_ID_created" d
  union
  select d."HADM_ID",
         d."lifespan_start",
         d."lifespan_end",
         d."lifespan_end"
  from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_HADM_ID_created" d
  union
  select d."HADM_ID",
         d."lifespan_start",
         d."lifespan_end",
         p."lifespan_start"
  from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_HADM_ID_created" d
  join "MIMICIV_HOSP@T@UHF"."ADMISSIONS_created" p on (
    d."HADM_ID" = p."HADM_ID"
  )
  where p."lifespan_start" > d."lifespan_start"
    and p."lifespan_start" < d."lifespan_end"
  union
  select d."HADM_ID",
         d."lifespan_start",
         d."lifespan_end",
         p."lifespan_end"
  from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_HADM_ID_created" d
  join "MIMICIV_HOSP@T@UHF"."ADMISSIONS_created" p on (
    d."HADM_ID" = p."HADM_ID"
  )
  where p."lifespan_end" > d."lifespan_start"
    and p."lifespan_end" < d."lifespan_end"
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
    from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_created" p
    where s."HADM_ID" = p."HADM_ID"
      and p."lifespan_start" <= s.seg_start
      and p."lifespan_end" >= s.seg_end
  );

-- Foreign key constraint : PRESCRIPTIONS_HADM_ID_created -> ADMISSIONS_created
alter table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_HADM_ID_created"
  add constraint "PRESCRIPTIONS_HADM_ID_created_fk_ADMISSIONS_created" foreign key ("HADM_ID")
  references "MIMICIV_HOSP@T@UHF"."ADMISSIONS_created" ("HADM_ID")
  on delete restrict;

-- Temporal foreign key constraint : PRESCRIPTIONS_SUBJECT_ID_created -> PATIENTS_created
create or replace function "MIMICIV_HOSP@T@UHF"."check_tfk_PRESCRIPTIONS_SUBJECT_ID_created_PATIENTS_created"()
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
         d."lifespan_start" as row_start,
         d."lifespan_end" as row_end,
         d."lifespan_start" as ts
  from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_SUBJECT_ID_created" d
  union
  select d."SUBJECT_ID",
         d."lifespan_start",
         d."lifespan_end",
         d."lifespan_end"
  from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_SUBJECT_ID_created" d
  union
  select d."SUBJECT_ID",
         d."lifespan_start",
         d."lifespan_end",
         p."lifespan_start"
  from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_SUBJECT_ID_created" d
  join "MIMICIV_HOSP@T@UHF"."PATIENTS_created" p on (
    d."SUBJECT_ID" = p."SUBJECT_ID"
  )
  where p."lifespan_start" > d."lifespan_start"
    and p."lifespan_start" < d."lifespan_end"
  union
  select d."SUBJECT_ID",
         d."lifespan_start",
         d."lifespan_end",
         p."lifespan_end"
  from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_SUBJECT_ID_created" d
  join "MIMICIV_HOSP@T@UHF"."PATIENTS_created" p on (
    d."SUBJECT_ID" = p."SUBJECT_ID"
  )
  where p."lifespan_end" > d."lifespan_start"
    and p."lifespan_end" < d."lifespan_end"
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
    from "MIMICIV_HOSP@T@UHF"."PATIENTS_created" p
    where s."SUBJECT_ID" = p."SUBJECT_ID"
      and p."lifespan_start" <= s.seg_start
      and p."lifespan_end" >= s.seg_end
  );

-- Foreign key constraint : PRESCRIPTIONS_SUBJECT_ID_created -> PATIENTS_created
alter table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_SUBJECT_ID_created"
  add constraint "PRESCRIPTIONS_SUBJECT_ID_created_fk_PATIENTS_created" foreign key ("SUBJECT_ID")
  references "MIMICIV_HOSP@T@UHF"."PATIENTS_created" ("SUBJECT_ID")
  on delete restrict;

