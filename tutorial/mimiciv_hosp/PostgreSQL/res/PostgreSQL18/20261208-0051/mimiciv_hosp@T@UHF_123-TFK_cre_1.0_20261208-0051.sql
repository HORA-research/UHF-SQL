/*
-- =========================================================================== A
Schema     : mimiciv_hosp@T@UHF
Creation   : 20261208-0051
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : PostgreSQL 18
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create the referential key constraint functions
-- =========================================================================== A
*/

-- Foreign key : admissions_subject_id_created -> patients_created
alter table "mimiciv_hosp@T@UHF"."admissions_subject_id_created"
  add constraint admissions_fk0 foreign key ("subject_id")
    references "mimiciv_hosp@T@UHF"."patients_created" ("subject_id")
    on delete restrict;

-- Temporal foreign key constraint : admissions_subject_id_log -> patients_log
/* QUERYNAME=CkeckTemporalForeignKeyUsingWindowFunction */
create or replace function "mimiciv_hosp@T@UHF".check_tfk_admissions_subject_id_log_patients_log()
returns table (
    subject_id INT4,
    periode_dest "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
    periode_source "mimiciv_hosp@T@UHF"."TBE_INTERVAL"
) as $$
  with T1_source (ts, subject_id) as (
    select
      lower("transaction_time"),
      "subject_id"
    from "mimiciv_hosp@T@UHF".patients_log
    union all
    select
      upper("transaction_time"),
      "subject_id"
    from "mimiciv_hosp@T@UHF".patients_log
  ),
  T1_dest (ts, subject_id) as (
    select
      lower("transaction_time"),
      "subject_id"
    from "mimiciv_hosp@T@UHF".admissions_subject_id_log
    union all
    select
      upper("transaction_time"),
      "subject_id"
    from "mimiciv_hosp@T@UHF".admissions_subject_id_log
  ),
  t3 as (
    select * from (
      select distinct
        "subject_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "subject_id"
          order by ts
        )) as during from T1_source
    ) sub
    where during <> 'empty'
      and upper(during) is not null),
  t7 as (
    select * from (
      select distinct
        "subject_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "subject_id"
          order by ts
        )) as during from T1_dest
    ) sub
    where during <> 'empty'
      and upper(during) is not null)
  select
      t7."subject_id",
      t7.during as periode_dest,
      t3.during as periode_source
  from t7
  left join t3 on (
    t7."subject_id" = t3."subject_id"
    and t7.during <@ t3.during)
  where t3."subject_id" is null;
$$ language sql;

-- Foreign key : transfers_subject_id_created -> patients_created
alter table "mimiciv_hosp@T@UHF"."transfers_subject_id_created"
  add constraint transfers_fk0 foreign key ("subject_id")
    references "mimiciv_hosp@T@UHF"."patients_created" ("subject_id")
    on delete restrict;

-- Temporal foreign key constraint : transfers_subject_id_log -> patients_log
/* QUERYNAME=CkeckTemporalForeignKeyUsingWindowFunction */
create or replace function "mimiciv_hosp@T@UHF".check_tfk_transfers_subject_id_log_patients_log()
returns table (
    subject_id INT4,
    periode_dest "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
    periode_source "mimiciv_hosp@T@UHF"."TBE_INTERVAL"
) as $$
  with T1_source (ts, subject_id) as (
    select
      lower("transaction_time"),
      "subject_id"
    from "mimiciv_hosp@T@UHF".patients_log
    union all
    select
      upper("transaction_time"),
      "subject_id"
    from "mimiciv_hosp@T@UHF".patients_log
  ),
  T1_dest (ts, subject_id) as (
    select
      lower("transaction_time"),
      "subject_id"
    from "mimiciv_hosp@T@UHF".transfers_subject_id_log
    union all
    select
      upper("transaction_time"),
      "subject_id"
    from "mimiciv_hosp@T@UHF".transfers_subject_id_log
  ),
  t3 as (
    select * from (
      select distinct
        "subject_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "subject_id"
          order by ts
        )) as during from T1_source
    ) sub
    where during <> 'empty'
      and upper(during) is not null),
  t7 as (
    select * from (
      select distinct
        "subject_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "subject_id"
          order by ts
        )) as during from T1_dest
    ) sub
    where during <> 'empty'
      and upper(during) is not null)
  select
      t7."subject_id",
      t7.during as periode_dest,
      t3.during as periode_source
  from t7
  left join t3 on (
    t7."subject_id" = t3."subject_id"
    and t7.during <@ t3.during)
  where t3."subject_id" is null;
$$ language sql;

-- Foreign key : prescriptions_hadm_id_created -> admissions_created
alter table "mimiciv_hosp@T@UHF"."prescriptions_hadm_id_created"
  add constraint prescriptions_fk0 foreign key ("hadm_id")
    references "mimiciv_hosp@T@UHF"."admissions_created" ("hadm_id")
    on delete restrict;

-- Temporal foreign key constraint : prescriptions_hadm_id_log -> admissions_log
/* QUERYNAME=CkeckTemporalForeignKeyUsingWindowFunction */
create or replace function "mimiciv_hosp@T@UHF".check_tfk_prescriptions_hadm_id_log_admissions_log()
returns table (
    hadm_id INT4,
    periode_dest "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
    periode_source "mimiciv_hosp@T@UHF"."TBE_INTERVAL"
) as $$
  with T1_source (ts, hadm_id) as (
    select
      lower("transaction_time"),
      "hadm_id"
    from "mimiciv_hosp@T@UHF".admissions_log
    union all
    select
      upper("transaction_time"),
      "hadm_id"
    from "mimiciv_hosp@T@UHF".admissions_log
  ),
  T1_dest (ts, hadm_id) as (
    select
      lower("transaction_time"),
      "hadm_id"
    from "mimiciv_hosp@T@UHF".prescriptions_hadm_id_log
    union all
    select
      upper("transaction_time"),
      "hadm_id"
    from "mimiciv_hosp@T@UHF".prescriptions_hadm_id_log
  ),
  t3 as (
    select * from (
      select distinct
        "hadm_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "hadm_id"
          order by ts
        )) as during from T1_source
    ) sub
    where during <> 'empty'
      and upper(during) is not null),
  t7 as (
    select * from (
      select distinct
        "hadm_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "hadm_id"
          order by ts
        )) as during from T1_dest
    ) sub
    where during <> 'empty'
      and upper(during) is not null)
  select
      t7."hadm_id",
      t7.during as periode_dest,
      t3.during as periode_source
  from t7
  left join t3 on (
    t7."hadm_id" = t3."hadm_id"
    and t7.during <@ t3.during)
  where t3."hadm_id" is null;
$$ language sql;

-- Foreign key : prescriptions_subject_id_created -> patients_created
alter table "mimiciv_hosp@T@UHF"."prescriptions_subject_id_created"
  add constraint prescriptions_fk1 foreign key ("subject_id")
    references "mimiciv_hosp@T@UHF"."patients_created" ("subject_id")
    on delete restrict;

-- Temporal foreign key constraint : prescriptions_subject_id_log -> patients_log
/* QUERYNAME=CkeckTemporalForeignKeyUsingWindowFunction */
create or replace function "mimiciv_hosp@T@UHF".check_tfk_prescriptions_subject_id_log_patients_log()
returns table (
    subject_id INT4,
    periode_dest "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
    periode_source "mimiciv_hosp@T@UHF"."TBE_INTERVAL"
) as $$
  with T1_source (ts, subject_id) as (
    select
      lower("transaction_time"),
      "subject_id"
    from "mimiciv_hosp@T@UHF".patients_log
    union all
    select
      upper("transaction_time"),
      "subject_id"
    from "mimiciv_hosp@T@UHF".patients_log
  ),
  T1_dest (ts, subject_id) as (
    select
      lower("transaction_time"),
      "subject_id"
    from "mimiciv_hosp@T@UHF".prescriptions_subject_id_log
    union all
    select
      upper("transaction_time"),
      "subject_id"
    from "mimiciv_hosp@T@UHF".prescriptions_subject_id_log
  ),
  t3 as (
    select * from (
      select distinct
        "subject_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "subject_id"
          order by ts
        )) as during from T1_source
    ) sub
    where during <> 'empty'
      and upper(during) is not null),
  t7 as (
    select * from (
      select distinct
        "subject_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "subject_id"
          order by ts
        )) as during from T1_dest
    ) sub
    where during <> 'empty'
      and upper(during) is not null)
  select
      t7."subject_id",
      t7.during as periode_dest,
      t3.during as periode_source
  from t7
  left join t3 on (
    t7."subject_id" = t3."subject_id"
    and t7.during <@ t3.during)
  where t3."subject_id" is null;
$$ language sql;

