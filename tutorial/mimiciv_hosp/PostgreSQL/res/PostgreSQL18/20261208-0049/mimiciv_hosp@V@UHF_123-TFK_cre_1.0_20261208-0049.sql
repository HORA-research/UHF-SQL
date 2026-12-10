/*
-- =========================================================================== A
Schema     : mimiciv_hosp@V@UHF
Creation   : 20261208-0049
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : PostgreSQL 18
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create the referential key constraint functions
-- =========================================================================== A
*/

-- Temporal foreign key constraint : admissions_subject_id_history -> patients_history
/* QUERYNAME=CkeckTemporalForeignKeyUsingWindowFunction */
create or replace function "mimiciv_hosp@V@UHF".check_tfk_admissions_subject_id_history_patients_history()
returns table (
    subject_id INT4,
    periode_dest "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
    periode_source "mimiciv_hosp@V@UHF"."VBE_INTERVAL"
) as $$
  with T1_source (ts, subject_id) as (
    select
      lower("valid_time"),
      "subject_id"
    from "mimiciv_hosp@V@UHF".patients_history
    union all
    select
      upper("valid_time"),
      "subject_id"
    from "mimiciv_hosp@V@UHF".patients_history
  ),
  T1_dest (ts, subject_id) as (
    select
      lower("valid_time"),
      "subject_id"
    from "mimiciv_hosp@V@UHF".admissions_subject_id_history
    union all
    select
      upper("valid_time"),
      "subject_id"
    from "mimiciv_hosp@V@UHF".admissions_subject_id_history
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

-- Temporal foreign key constraint : transfers_subject_id_history -> patients_history
/* QUERYNAME=CkeckTemporalForeignKeyUsingWindowFunction */
create or replace function "mimiciv_hosp@V@UHF".check_tfk_transfers_subject_id_history_patients_history()
returns table (
    subject_id INT4,
    periode_dest "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
    periode_source "mimiciv_hosp@V@UHF"."VBE_INTERVAL"
) as $$
  with T1_source (ts, subject_id) as (
    select
      lower("valid_time"),
      "subject_id"
    from "mimiciv_hosp@V@UHF".patients_history
    union all
    select
      upper("valid_time"),
      "subject_id"
    from "mimiciv_hosp@V@UHF".patients_history
  ),
  T1_dest (ts, subject_id) as (
    select
      lower("valid_time"),
      "subject_id"
    from "mimiciv_hosp@V@UHF".transfers_subject_id_history
    union all
    select
      upper("valid_time"),
      "subject_id"
    from "mimiciv_hosp@V@UHF".transfers_subject_id_history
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

-- Temporal foreign key constraint : prescriptions_hadm_id_history -> admissions_history
/* QUERYNAME=CkeckTemporalForeignKeyUsingWindowFunction */
create or replace function "mimiciv_hosp@V@UHF".check_tfk_prescriptions_hadm_id_history_admissions_history()
returns table (
    hadm_id INT4,
    periode_dest "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
    periode_source "mimiciv_hosp@V@UHF"."VBE_INTERVAL"
) as $$
  with T1_source (ts, hadm_id) as (
    select
      lower("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_history
    union all
    select
      upper("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_history
  ),
  T1_dest (ts, hadm_id) as (
    select
      lower("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".prescriptions_hadm_id_history
    union all
    select
      upper("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".prescriptions_hadm_id_history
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

-- Temporal foreign key constraint : prescriptions_subject_id_history -> patients_history
/* QUERYNAME=CkeckTemporalForeignKeyUsingWindowFunction */
create or replace function "mimiciv_hosp@V@UHF".check_tfk_prescriptions_subject_id_history_patients_history()
returns table (
    subject_id INT4,
    periode_dest "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
    periode_source "mimiciv_hosp@V@UHF"."VBE_INTERVAL"
) as $$
  with T1_source (ts, subject_id) as (
    select
      lower("valid_time"),
      "subject_id"
    from "mimiciv_hosp@V@UHF".patients_history
    union all
    select
      upper("valid_time"),
      "subject_id"
    from "mimiciv_hosp@V@UHF".patients_history
  ),
  T1_dest (ts, subject_id) as (
    select
      lower("valid_time"),
      "subject_id"
    from "mimiciv_hosp@V@UHF".prescriptions_subject_id_history
    union all
    select
      upper("valid_time"),
      "subject_id"
    from "mimiciv_hosp@V@UHF".prescriptions_subject_id_history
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

