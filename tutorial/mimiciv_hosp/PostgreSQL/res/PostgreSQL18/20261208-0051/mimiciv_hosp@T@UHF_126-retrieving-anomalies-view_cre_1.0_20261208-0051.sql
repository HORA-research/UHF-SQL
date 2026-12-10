/*
-- =========================================================================== A
Schema     : mimiciv_hosp@T@UHF
Creation   : 20261208-0051
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : PostgreSQL 18
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create the retrieving temporal anomalies views.
  Assertion that cannot be defined directly using constraints
-- =========================================================================== A
*/

-- Temporal denseness view for patients_gender_log <-> patients_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_patients_gender_log_patients_log as
  with T1 (Start_ts, End_ts, ts, subject_id, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "subject_id",
      "transaction_time",
      'patients_gender_log' as source
    from "mimiciv_hosp@T@UHF".patients_gender_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "subject_id",
      "transaction_time",
      'patients_gender_log' as source
    from "mimiciv_hosp@T@UHF".patients_gender_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "subject_id",
      "transaction_time",
      'patients_log' as source
    from "mimiciv_hosp@T@UHF".patients_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "subject_id",
      "transaction_time",
      'patients_log' as source
    from "mimiciv_hosp@T@UHF".patients_log
  ),
  T2 as (
    select distinct
      "subject_id",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "subject_id"
        order by ts
      )) as T
    from T1
    window w as (partition by "subject_id" order by ts)
  ),
  anomalies as (
    select
      t21."subject_id",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("subject_id")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "subject_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "subject_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for patients_anchor_age_log <-> patients_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_patients_anchor_age_log_patients_log as
  with T1 (Start_ts, End_ts, ts, subject_id, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "subject_id",
      "transaction_time",
      'patients_anchor_age_log' as source
    from "mimiciv_hosp@T@UHF".patients_anchor_age_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "subject_id",
      "transaction_time",
      'patients_anchor_age_log' as source
    from "mimiciv_hosp@T@UHF".patients_anchor_age_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "subject_id",
      "transaction_time",
      'patients_log' as source
    from "mimiciv_hosp@T@UHF".patients_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "subject_id",
      "transaction_time",
      'patients_log' as source
    from "mimiciv_hosp@T@UHF".patients_log
  ),
  T2 as (
    select distinct
      "subject_id",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "subject_id"
        order by ts
      )) as T
    from T1
    window w as (partition by "subject_id" order by ts)
  ),
  anomalies as (
    select
      t21."subject_id",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("subject_id")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "subject_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "subject_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for patients_anchor_year_log <-> patients_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_patients_anchor_year_log_patients_log as
  with T1 (Start_ts, End_ts, ts, subject_id, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "subject_id",
      "transaction_time",
      'patients_anchor_year_log' as source
    from "mimiciv_hosp@T@UHF".patients_anchor_year_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "subject_id",
      "transaction_time",
      'patients_anchor_year_log' as source
    from "mimiciv_hosp@T@UHF".patients_anchor_year_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "subject_id",
      "transaction_time",
      'patients_log' as source
    from "mimiciv_hosp@T@UHF".patients_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "subject_id",
      "transaction_time",
      'patients_log' as source
    from "mimiciv_hosp@T@UHF".patients_log
  ),
  T2 as (
    select distinct
      "subject_id",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "subject_id"
        order by ts
      )) as T
    from T1
    window w as (partition by "subject_id" order by ts)
  ),
  anomalies as (
    select
      t21."subject_id",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("subject_id")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "subject_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "subject_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for patients_anchor_year_group_log <-> patients_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_patients_anchor_year_group_log_patients_log as
  with T1 (Start_ts, End_ts, ts, subject_id, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "subject_id",
      "transaction_time",
      'patients_anchor_year_group_log' as source
    from "mimiciv_hosp@T@UHF".patients_anchor_year_group_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "subject_id",
      "transaction_time",
      'patients_anchor_year_group_log' as source
    from "mimiciv_hosp@T@UHF".patients_anchor_year_group_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "subject_id",
      "transaction_time",
      'patients_log' as source
    from "mimiciv_hosp@T@UHF".patients_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "subject_id",
      "transaction_time",
      'patients_log' as source
    from "mimiciv_hosp@T@UHF".patients_log
  ),
  T2 as (
    select distinct
      "subject_id",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "subject_id"
        order by ts
      )) as T
    from T1
    window w as (partition by "subject_id" order by ts)
  ),
  anomalies as (
    select
      t21."subject_id",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("subject_id")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "subject_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "subject_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for patients_dod_log <-> patients_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_patients_dod_log_patients_log as
  with T1 (Start_ts, End_ts, ts, subject_id, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "subject_id",
      "transaction_time",
      'patients_dod_log' as source
    from "mimiciv_hosp@T@UHF".patients_dod_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "subject_id",
      "transaction_time",
      'patients_dod_log' as source
    from "mimiciv_hosp@T@UHF".patients_dod_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "subject_id",
      "transaction_time",
      'patients_log' as source
    from "mimiciv_hosp@T@UHF".patients_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "subject_id",
      "transaction_time",
      'patients_log' as source
    from "mimiciv_hosp@T@UHF".patients_log
  ),
  T2 as (
    select distinct
      "subject_id",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "subject_id"
        order by ts
      )) as T
    from T1
    window w as (partition by "subject_id" order by ts)
  ),
  anomalies as (
    select
      t21."subject_id",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("subject_id")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "subject_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "subject_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for admissions_subject_id_log <-> admissions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_admissions_subject_id_log_admissions_log as
  with T1 (Start_ts, End_ts, ts, hadm_id, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_subject_id_log' as source
    from "mimiciv_hosp@T@UHF".admissions_subject_id_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_subject_id_log' as source
    from "mimiciv_hosp@T@UHF".admissions_subject_id_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
  ),
  T2 as (
    select distinct
      "hadm_id",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "hadm_id"
        order by ts
      )) as T
    from T1
    window w as (partition by "hadm_id" order by ts)
  ),
  anomalies as (
    select
      t21."hadm_id",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for admissions_admittime_log <-> admissions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_admissions_admittime_log_admissions_log as
  with T1 (Start_ts, End_ts, ts, hadm_id, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_admittime_log' as source
    from "mimiciv_hosp@T@UHF".admissions_admittime_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_admittime_log' as source
    from "mimiciv_hosp@T@UHF".admissions_admittime_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
  ),
  T2 as (
    select distinct
      "hadm_id",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "hadm_id"
        order by ts
      )) as T
    from T1
    window w as (partition by "hadm_id" order by ts)
  ),
  anomalies as (
    select
      t21."hadm_id",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for admissions_dischtime_log <-> admissions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_admissions_dischtime_log_admissions_log as
  with T1 (Start_ts, End_ts, ts, hadm_id, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_dischtime_log' as source
    from "mimiciv_hosp@T@UHF".admissions_dischtime_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_dischtime_log' as source
    from "mimiciv_hosp@T@UHF".admissions_dischtime_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
  ),
  T2 as (
    select distinct
      "hadm_id",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "hadm_id"
        order by ts
      )) as T
    from T1
    window w as (partition by "hadm_id" order by ts)
  ),
  anomalies as (
    select
      t21."hadm_id",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for admissions_deathtime_log <-> admissions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_admissions_deathtime_log_admissions_log as
  with T1 (Start_ts, End_ts, ts, hadm_id, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_deathtime_log' as source
    from "mimiciv_hosp@T@UHF".admissions_deathtime_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_deathtime_log' as source
    from "mimiciv_hosp@T@UHF".admissions_deathtime_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
  ),
  T2 as (
    select distinct
      "hadm_id",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "hadm_id"
        order by ts
      )) as T
    from T1
    window w as (partition by "hadm_id" order by ts)
  ),
  anomalies as (
    select
      t21."hadm_id",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for admissions_admission_type_log <-> admissions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_admissions_admission_type_log_admissions_log as
  with T1 (Start_ts, End_ts, ts, hadm_id, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_admission_type_log' as source
    from "mimiciv_hosp@T@UHF".admissions_admission_type_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_admission_type_log' as source
    from "mimiciv_hosp@T@UHF".admissions_admission_type_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
  ),
  T2 as (
    select distinct
      "hadm_id",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "hadm_id"
        order by ts
      )) as T
    from T1
    window w as (partition by "hadm_id" order by ts)
  ),
  anomalies as (
    select
      t21."hadm_id",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for admissions_admit_provider_id_log <-> admissions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_admissions_admit_provider_id_log_admissions_log as
  with T1 (Start_ts, End_ts, ts, hadm_id, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_admit_provider_id_log' as source
    from "mimiciv_hosp@T@UHF".admissions_admit_provider_id_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_admit_provider_id_log' as source
    from "mimiciv_hosp@T@UHF".admissions_admit_provider_id_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
  ),
  T2 as (
    select distinct
      "hadm_id",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "hadm_id"
        order by ts
      )) as T
    from T1
    window w as (partition by "hadm_id" order by ts)
  ),
  anomalies as (
    select
      t21."hadm_id",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for admissions_admission_location_log <-> admissions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_admissions_admission_location_log_admissions_log as
  with T1 (Start_ts, End_ts, ts, hadm_id, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_admission_location_log' as source
    from "mimiciv_hosp@T@UHF".admissions_admission_location_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_admission_location_log' as source
    from "mimiciv_hosp@T@UHF".admissions_admission_location_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
  ),
  T2 as (
    select distinct
      "hadm_id",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "hadm_id"
        order by ts
      )) as T
    from T1
    window w as (partition by "hadm_id" order by ts)
  ),
  anomalies as (
    select
      t21."hadm_id",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for admissions_discharge_location_log <-> admissions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_admissions_discharge_location_log_admissions_log as
  with T1 (Start_ts, End_ts, ts, hadm_id, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_discharge_location_log' as source
    from "mimiciv_hosp@T@UHF".admissions_discharge_location_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_discharge_location_log' as source
    from "mimiciv_hosp@T@UHF".admissions_discharge_location_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
  ),
  T2 as (
    select distinct
      "hadm_id",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "hadm_id"
        order by ts
      )) as T
    from T1
    window w as (partition by "hadm_id" order by ts)
  ),
  anomalies as (
    select
      t21."hadm_id",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for admissions_insurance_log <-> admissions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_admissions_insurance_log_admissions_log as
  with T1 (Start_ts, End_ts, ts, hadm_id, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_insurance_log' as source
    from "mimiciv_hosp@T@UHF".admissions_insurance_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_insurance_log' as source
    from "mimiciv_hosp@T@UHF".admissions_insurance_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
  ),
  T2 as (
    select distinct
      "hadm_id",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "hadm_id"
        order by ts
      )) as T
    from T1
    window w as (partition by "hadm_id" order by ts)
  ),
  anomalies as (
    select
      t21."hadm_id",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for admissions_language_log <-> admissions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_admissions_language_log_admissions_log as
  with T1 (Start_ts, End_ts, ts, hadm_id, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_language_log' as source
    from "mimiciv_hosp@T@UHF".admissions_language_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_language_log' as source
    from "mimiciv_hosp@T@UHF".admissions_language_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
  ),
  T2 as (
    select distinct
      "hadm_id",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "hadm_id"
        order by ts
      )) as T
    from T1
    window w as (partition by "hadm_id" order by ts)
  ),
  anomalies as (
    select
      t21."hadm_id",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for admissions_marital_status_log <-> admissions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_admissions_marital_status_log_admissions_log as
  with T1 (Start_ts, End_ts, ts, hadm_id, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_marital_status_log' as source
    from "mimiciv_hosp@T@UHF".admissions_marital_status_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_marital_status_log' as source
    from "mimiciv_hosp@T@UHF".admissions_marital_status_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
  ),
  T2 as (
    select distinct
      "hadm_id",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "hadm_id"
        order by ts
      )) as T
    from T1
    window w as (partition by "hadm_id" order by ts)
  ),
  anomalies as (
    select
      t21."hadm_id",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for admissions_race_log <-> admissions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_admissions_race_log_admissions_log as
  with T1 (Start_ts, End_ts, ts, hadm_id, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_race_log' as source
    from "mimiciv_hosp@T@UHF".admissions_race_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_race_log' as source
    from "mimiciv_hosp@T@UHF".admissions_race_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
  ),
  T2 as (
    select distinct
      "hadm_id",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "hadm_id"
        order by ts
      )) as T
    from T1
    window w as (partition by "hadm_id" order by ts)
  ),
  anomalies as (
    select
      t21."hadm_id",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for admissions_edregtime_log <-> admissions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_admissions_edregtime_log_admissions_log as
  with T1 (Start_ts, End_ts, ts, hadm_id, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_edregtime_log' as source
    from "mimiciv_hosp@T@UHF".admissions_edregtime_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_edregtime_log' as source
    from "mimiciv_hosp@T@UHF".admissions_edregtime_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
  ),
  T2 as (
    select distinct
      "hadm_id",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "hadm_id"
        order by ts
      )) as T
    from T1
    window w as (partition by "hadm_id" order by ts)
  ),
  anomalies as (
    select
      t21."hadm_id",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for admissions_edouttime_log <-> admissions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_admissions_edouttime_log_admissions_log as
  with T1 (Start_ts, End_ts, ts, hadm_id, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_edouttime_log' as source
    from "mimiciv_hosp@T@UHF".admissions_edouttime_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_edouttime_log' as source
    from "mimiciv_hosp@T@UHF".admissions_edouttime_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
  ),
  T2 as (
    select distinct
      "hadm_id",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "hadm_id"
        order by ts
      )) as T
    from T1
    window w as (partition by "hadm_id" order by ts)
  ),
  anomalies as (
    select
      t21."hadm_id",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for admissions_hospital_expire_flag_log <-> admissions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_admissions_hospital_expire_flag_log_admissions_log as
  with T1 (Start_ts, End_ts, ts, hadm_id, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_hospital_expire_flag_log' as source
    from "mimiciv_hosp@T@UHF".admissions_hospital_expire_flag_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_hospital_expire_flag_log' as source
    from "mimiciv_hosp@T@UHF".admissions_hospital_expire_flag_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "hadm_id",
      "transaction_time",
      'admissions_log' as source
    from "mimiciv_hosp@T@UHF".admissions_log
  ),
  T2 as (
    select distinct
      "hadm_id",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "hadm_id"
        order by ts
      )) as T
    from T1
    window w as (partition by "hadm_id" order by ts)
  ),
  anomalies as (
    select
      t21."hadm_id",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for transfers_subject_id_log <-> transfers_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_transfers_subject_id_log_transfers_log as
  with T1 (Start_ts, End_ts, ts, transfer_id, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "transfer_id",
      "transaction_time",
      'transfers_subject_id_log' as source
    from "mimiciv_hosp@T@UHF".transfers_subject_id_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "transfer_id",
      "transaction_time",
      'transfers_subject_id_log' as source
    from "mimiciv_hosp@T@UHF".transfers_subject_id_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "transfer_id",
      "transaction_time",
      'transfers_log' as source
    from "mimiciv_hosp@T@UHF".transfers_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "transfer_id",
      "transaction_time",
      'transfers_log' as source
    from "mimiciv_hosp@T@UHF".transfers_log
  ),
  T2 as (
    select distinct
      "transfer_id",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "transfer_id"
        order by ts
      )) as T
    from T1
    window w as (partition by "transfer_id" order by ts)
  ),
  anomalies as (
    select
      t21."transfer_id",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("transfer_id")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "transfer_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "transfer_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for transfers_hadm_id_log <-> transfers_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_transfers_hadm_id_log_transfers_log as
  with T1 (Start_ts, End_ts, ts, transfer_id, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "transfer_id",
      "transaction_time",
      'transfers_hadm_id_log' as source
    from "mimiciv_hosp@T@UHF".transfers_hadm_id_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "transfer_id",
      "transaction_time",
      'transfers_hadm_id_log' as source
    from "mimiciv_hosp@T@UHF".transfers_hadm_id_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "transfer_id",
      "transaction_time",
      'transfers_log' as source
    from "mimiciv_hosp@T@UHF".transfers_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "transfer_id",
      "transaction_time",
      'transfers_log' as source
    from "mimiciv_hosp@T@UHF".transfers_log
  ),
  T2 as (
    select distinct
      "transfer_id",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "transfer_id"
        order by ts
      )) as T
    from T1
    window w as (partition by "transfer_id" order by ts)
  ),
  anomalies as (
    select
      t21."transfer_id",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("transfer_id")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "transfer_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "transfer_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for transfers_eventtype_log <-> transfers_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_transfers_eventtype_log_transfers_log as
  with T1 (Start_ts, End_ts, ts, transfer_id, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "transfer_id",
      "transaction_time",
      'transfers_eventtype_log' as source
    from "mimiciv_hosp@T@UHF".transfers_eventtype_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "transfer_id",
      "transaction_time",
      'transfers_eventtype_log' as source
    from "mimiciv_hosp@T@UHF".transfers_eventtype_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "transfer_id",
      "transaction_time",
      'transfers_log' as source
    from "mimiciv_hosp@T@UHF".transfers_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "transfer_id",
      "transaction_time",
      'transfers_log' as source
    from "mimiciv_hosp@T@UHF".transfers_log
  ),
  T2 as (
    select distinct
      "transfer_id",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "transfer_id"
        order by ts
      )) as T
    from T1
    window w as (partition by "transfer_id" order by ts)
  ),
  anomalies as (
    select
      t21."transfer_id",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("transfer_id")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "transfer_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "transfer_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for transfers_careunit_log <-> transfers_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_transfers_careunit_log_transfers_log as
  with T1 (Start_ts, End_ts, ts, transfer_id, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "transfer_id",
      "transaction_time",
      'transfers_careunit_log' as source
    from "mimiciv_hosp@T@UHF".transfers_careunit_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "transfer_id",
      "transaction_time",
      'transfers_careunit_log' as source
    from "mimiciv_hosp@T@UHF".transfers_careunit_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "transfer_id",
      "transaction_time",
      'transfers_log' as source
    from "mimiciv_hosp@T@UHF".transfers_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "transfer_id",
      "transaction_time",
      'transfers_log' as source
    from "mimiciv_hosp@T@UHF".transfers_log
  ),
  T2 as (
    select distinct
      "transfer_id",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "transfer_id"
        order by ts
      )) as T
    from T1
    window w as (partition by "transfer_id" order by ts)
  ),
  anomalies as (
    select
      t21."transfer_id",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("transfer_id")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "transfer_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "transfer_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for transfers_intime_log <-> transfers_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_transfers_intime_log_transfers_log as
  with T1 (Start_ts, End_ts, ts, transfer_id, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "transfer_id",
      "transaction_time",
      'transfers_intime_log' as source
    from "mimiciv_hosp@T@UHF".transfers_intime_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "transfer_id",
      "transaction_time",
      'transfers_intime_log' as source
    from "mimiciv_hosp@T@UHF".transfers_intime_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "transfer_id",
      "transaction_time",
      'transfers_log' as source
    from "mimiciv_hosp@T@UHF".transfers_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "transfer_id",
      "transaction_time",
      'transfers_log' as source
    from "mimiciv_hosp@T@UHF".transfers_log
  ),
  T2 as (
    select distinct
      "transfer_id",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "transfer_id"
        order by ts
      )) as T
    from T1
    window w as (partition by "transfer_id" order by ts)
  ),
  anomalies as (
    select
      t21."transfer_id",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("transfer_id")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "transfer_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "transfer_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for transfers_outtime_log <-> transfers_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_transfers_outtime_log_transfers_log as
  with T1 (Start_ts, End_ts, ts, transfer_id, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "transfer_id",
      "transaction_time",
      'transfers_outtime_log' as source
    from "mimiciv_hosp@T@UHF".transfers_outtime_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "transfer_id",
      "transaction_time",
      'transfers_outtime_log' as source
    from "mimiciv_hosp@T@UHF".transfers_outtime_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "transfer_id",
      "transaction_time",
      'transfers_log' as source
    from "mimiciv_hosp@T@UHF".transfers_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "transfer_id",
      "transaction_time",
      'transfers_log' as source
    from "mimiciv_hosp@T@UHF".transfers_log
  ),
  T2 as (
    select distinct
      "transfer_id",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "transfer_id"
        order by ts
      )) as T
    from T1
    window w as (partition by "transfer_id" order by ts)
  ),
  anomalies as (
    select
      t21."transfer_id",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("transfer_id")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "transfer_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "transfer_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for prescriptions_subject_id_log <-> prescriptions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_prescriptions_subject_id_log_prescriptions_log as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_subject_id_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_subject_id_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_subject_id_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_subject_id_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts
      )) as T
    from T1
    window w as (partition by "pharmacy_id", "drug_type", "drug" order by ts)
  ),
  anomalies as (
    select
      t21."pharmacy_id", t21."drug_type", t21."drug",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for prescriptions_hadm_id_log <-> prescriptions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_prescriptions_hadm_id_log_prescriptions_log as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_hadm_id_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_hadm_id_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_hadm_id_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_hadm_id_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts
      )) as T
    from T1
    window w as (partition by "pharmacy_id", "drug_type", "drug" order by ts)
  ),
  anomalies as (
    select
      t21."pharmacy_id", t21."drug_type", t21."drug",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for prescriptions_poe_id_log <-> prescriptions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_prescriptions_poe_id_log_prescriptions_log as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_poe_id_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_poe_id_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_poe_id_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_poe_id_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts
      )) as T
    from T1
    window w as (partition by "pharmacy_id", "drug_type", "drug" order by ts)
  ),
  anomalies as (
    select
      t21."pharmacy_id", t21."drug_type", t21."drug",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for prescriptions_poe_seq_log <-> prescriptions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_prescriptions_poe_seq_log_prescriptions_log as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_poe_seq_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_poe_seq_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_poe_seq_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_poe_seq_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts
      )) as T
    from T1
    window w as (partition by "pharmacy_id", "drug_type", "drug" order by ts)
  ),
  anomalies as (
    select
      t21."pharmacy_id", t21."drug_type", t21."drug",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for prescriptions_order_provider_id_log <-> prescriptions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_prescriptions_order_provider_id_log_prescriptions_log as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_order_provider_id_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_order_provider_id_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_order_provider_id_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_order_provider_id_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts
      )) as T
    from T1
    window w as (partition by "pharmacy_id", "drug_type", "drug" order by ts)
  ),
  anomalies as (
    select
      t21."pharmacy_id", t21."drug_type", t21."drug",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for prescriptions_starttime_log <-> prescriptions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_prescriptions_starttime_log_prescriptions_log as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_starttime_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_starttime_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_starttime_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_starttime_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts
      )) as T
    from T1
    window w as (partition by "pharmacy_id", "drug_type", "drug" order by ts)
  ),
  anomalies as (
    select
      t21."pharmacy_id", t21."drug_type", t21."drug",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for prescriptions_stoptime_log <-> prescriptions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_prescriptions_stoptime_log_prescriptions_log as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_stoptime_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_stoptime_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_stoptime_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_stoptime_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts
      )) as T
    from T1
    window w as (partition by "pharmacy_id", "drug_type", "drug" order by ts)
  ),
  anomalies as (
    select
      t21."pharmacy_id", t21."drug_type", t21."drug",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for prescriptions_formulary_drug_cd_log <-> prescriptions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_prescriptions_formulary_drug_cd_log_prescriptions_log as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_formulary_drug_cd_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_formulary_drug_cd_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_formulary_drug_cd_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_formulary_drug_cd_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts
      )) as T
    from T1
    window w as (partition by "pharmacy_id", "drug_type", "drug" order by ts)
  ),
  anomalies as (
    select
      t21."pharmacy_id", t21."drug_type", t21."drug",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for prescriptions_gsn_log <-> prescriptions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_prescriptions_gsn_log_prescriptions_log as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_gsn_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_gsn_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_gsn_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_gsn_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts
      )) as T
    from T1
    window w as (partition by "pharmacy_id", "drug_type", "drug" order by ts)
  ),
  anomalies as (
    select
      t21."pharmacy_id", t21."drug_type", t21."drug",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for prescriptions_ndc_log <-> prescriptions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_prescriptions_ndc_log_prescriptions_log as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_ndc_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_ndc_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_ndc_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_ndc_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts
      )) as T
    from T1
    window w as (partition by "pharmacy_id", "drug_type", "drug" order by ts)
  ),
  anomalies as (
    select
      t21."pharmacy_id", t21."drug_type", t21."drug",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for prescriptions_prod_strength_log <-> prescriptions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_prescriptions_prod_strength_log_prescriptions_log as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_prod_strength_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_prod_strength_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_prod_strength_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_prod_strength_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts
      )) as T
    from T1
    window w as (partition by "pharmacy_id", "drug_type", "drug" order by ts)
  ),
  anomalies as (
    select
      t21."pharmacy_id", t21."drug_type", t21."drug",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for prescriptions_form_rx_log <-> prescriptions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_prescriptions_form_rx_log_prescriptions_log as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_form_rx_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_form_rx_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_form_rx_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_form_rx_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts
      )) as T
    from T1
    window w as (partition by "pharmacy_id", "drug_type", "drug" order by ts)
  ),
  anomalies as (
    select
      t21."pharmacy_id", t21."drug_type", t21."drug",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for prescriptions_dose_val_rx_log <-> prescriptions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_prescriptions_dose_val_rx_log_prescriptions_log as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_dose_val_rx_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_dose_val_rx_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_dose_val_rx_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_dose_val_rx_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts
      )) as T
    from T1
    window w as (partition by "pharmacy_id", "drug_type", "drug" order by ts)
  ),
  anomalies as (
    select
      t21."pharmacy_id", t21."drug_type", t21."drug",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for prescriptions_dose_unit_rx_log <-> prescriptions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_prescriptions_dose_unit_rx_log_prescriptions_log as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_dose_unit_rx_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_dose_unit_rx_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_dose_unit_rx_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_dose_unit_rx_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts
      )) as T
    from T1
    window w as (partition by "pharmacy_id", "drug_type", "drug" order by ts)
  ),
  anomalies as (
    select
      t21."pharmacy_id", t21."drug_type", t21."drug",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for prescriptions_form_val_disp_log <-> prescriptions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_prescriptions_form_val_disp_log_prescriptions_log as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_form_val_disp_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_form_val_disp_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_form_val_disp_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_form_val_disp_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts
      )) as T
    from T1
    window w as (partition by "pharmacy_id", "drug_type", "drug" order by ts)
  ),
  anomalies as (
    select
      t21."pharmacy_id", t21."drug_type", t21."drug",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for prescriptions_form_unit_disp_log <-> prescriptions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_prescriptions_form_unit_disp_log_prescriptions_log as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_form_unit_disp_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_form_unit_disp_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_form_unit_disp_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_form_unit_disp_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts
      )) as T
    from T1
    window w as (partition by "pharmacy_id", "drug_type", "drug" order by ts)
  ),
  anomalies as (
    select
      t21."pharmacy_id", t21."drug_type", t21."drug",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for prescriptions_doses_per_24_hrs_log <-> prescriptions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_prescriptions_doses_per_24_hrs_log_prescriptions_log as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_doses_per_24_hrs_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_doses_per_24_hrs_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_doses_per_24_hrs_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_doses_per_24_hrs_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts
      )) as T
    from T1
    window w as (partition by "pharmacy_id", "drug_type", "drug" order by ts)
  ),
  anomalies as (
    select
      t21."pharmacy_id", t21."drug_type", t21."drug",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal denseness view for prescriptions_route_log <-> prescriptions_log
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@T@UHF".WF_DenRet_prescriptions_route_log_prescriptions_log as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "transaction_time", source) as (
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_route_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_route_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_route_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_route_log
    union all
    select
      1,
      0,
      lower("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
    union all
    select
      0,
      1,
      upper("transaction_time"),
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      'prescriptions_log' as source
    from "mimiciv_hosp@T@UHF".prescriptions_log
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "transaction_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts
      )) as T
    from T1
    window w as (partition by "pharmacy_id", "drug_type", "drug" order by ts)
  ),
  anomalies as (
    select
      t21."pharmacy_id", t21."drug_type", t21."drug",
      t22.source,
      t21.t,
      t22."transaction_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."transaction_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

