/*
-- =========================================================================== A
Schema     : mimiciv_hosp@V@UHF
Creation   : 20261208-0043
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : PostgreSQL 17
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create the retrieving temporal anomalies views.
  Assertion that cannot be defined directly using constraints
-- =========================================================================== A
*/

-- Temporal redundancy view for : patients_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_patients_history as
  with T1 (Start_ts, End_ts, ts, subject_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "subject_id"
    from "mimiciv_hosp@V@UHF".patients_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "subject_id"
    from "mimiciv_hosp@V@UHF".patients_history
  ),
  T2 (Crt_Total_ts, ts, subject_id) as (
    select
      sum(Start_ts) over (partition by "subject_id" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "subject_id" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "subject_id"
    from T1
  )
  select
    "subject_id",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "subject_id",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "subject_id" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : patients_gender_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_patients_gender_history as
  with T1 (Start_ts, End_ts, ts, subject_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "subject_id"
    from "mimiciv_hosp@V@UHF".patients_gender_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "subject_id"
    from "mimiciv_hosp@V@UHF".patients_gender_history
  ),
  T2 (Crt_Total_ts, ts, subject_id) as (
    select
      sum(Start_ts) over (
        partition by "subject_id"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "subject_id"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "subject_id"
    from T1
  )
  select
    r."subject_id",
    array_agg(distinct s."gender") as gender_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".patients_gender_history as s
  inner join (
    select
      "subject_id",
      contradictions
    from (
      select
        Crt_Total_ts,
        "subject_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "subject_id"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."subject_id" = r."subject_id"
    and r.contradictions <@ s."valid_time"
  )
  group by r."subject_id", r.contradictions
  having count(distinct s."gender") > 1;

-- Temporal denseness view for patients_gender_history <-> patients_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_patients_gender_history_patients_history as
  with T1 (Start_ts, End_ts, ts, subject_id, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "subject_id",
      "valid_time",
      'patients_gender_history' as source
    from "mimiciv_hosp@V@UHF".patients_gender_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "subject_id",
      "valid_time",
      'patients_gender_history' as source
    from "mimiciv_hosp@V@UHF".patients_gender_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "subject_id",
      "valid_time",
      'patients_history' as source
    from "mimiciv_hosp@V@UHF".patients_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "subject_id",
      "valid_time",
      'patients_history' as source
    from "mimiciv_hosp@V@UHF".patients_history
  ),
  T2 as (
    select distinct
      "subject_id",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("subject_id")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "subject_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "subject_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : patients_gender_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_patients_gender_history as
  with T1 (Start_ts, End_ts, ts, subject_id, gender) as (
    select
      1,
      0,
      lower("valid_time"),
      "subject_id", "gender"
    from "mimiciv_hosp@V@UHF".patients_gender_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "subject_id", "gender"
    from "mimiciv_hosp@V@UHF".patients_gender_history
  ),
  T2 (Crt_Total_ts, ts, subject_id, gender) as (
    select
      sum(Start_ts) over (partition by "subject_id", "gender" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "subject_id", "gender" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "subject_id", "gender"
    from T1
  )
  select
    "subject_id", "gender",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "subject_id", "gender",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "subject_id", "gender" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : patients_anchor_age_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_patients_anchor_age_history as
  with T1 (Start_ts, End_ts, ts, subject_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "subject_id"
    from "mimiciv_hosp@V@UHF".patients_anchor_age_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "subject_id"
    from "mimiciv_hosp@V@UHF".patients_anchor_age_history
  ),
  T2 (Crt_Total_ts, ts, subject_id) as (
    select
      sum(Start_ts) over (
        partition by "subject_id"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "subject_id"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "subject_id"
    from T1
  )
  select
    r."subject_id",
    array_agg(distinct s."anchor_age") as anchor_age_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".patients_anchor_age_history as s
  inner join (
    select
      "subject_id",
      contradictions
    from (
      select
        Crt_Total_ts,
        "subject_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "subject_id"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."subject_id" = r."subject_id"
    and r.contradictions <@ s."valid_time"
  )
  group by r."subject_id", r.contradictions
  having count(distinct s."anchor_age") > 1;

-- Temporal denseness view for patients_anchor_age_history <-> patients_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_patients_anchor_age_history_patients_history as
  with T1 (Start_ts, End_ts, ts, subject_id, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "subject_id",
      "valid_time",
      'patients_anchor_age_history' as source
    from "mimiciv_hosp@V@UHF".patients_anchor_age_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "subject_id",
      "valid_time",
      'patients_anchor_age_history' as source
    from "mimiciv_hosp@V@UHF".patients_anchor_age_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "subject_id",
      "valid_time",
      'patients_history' as source
    from "mimiciv_hosp@V@UHF".patients_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "subject_id",
      "valid_time",
      'patients_history' as source
    from "mimiciv_hosp@V@UHF".patients_history
  ),
  T2 as (
    select distinct
      "subject_id",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("subject_id")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "subject_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "subject_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : patients_anchor_age_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_patients_anchor_age_history as
  with T1 (Start_ts, End_ts, ts, subject_id, anchor_age) as (
    select
      1,
      0,
      lower("valid_time"),
      "subject_id", "anchor_age"
    from "mimiciv_hosp@V@UHF".patients_anchor_age_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "subject_id", "anchor_age"
    from "mimiciv_hosp@V@UHF".patients_anchor_age_history
  ),
  T2 (Crt_Total_ts, ts, subject_id, anchor_age) as (
    select
      sum(Start_ts) over (partition by "subject_id", "anchor_age" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "subject_id", "anchor_age" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "subject_id", "anchor_age"
    from T1
  )
  select
    "subject_id", "anchor_age",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "subject_id", "anchor_age",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "subject_id", "anchor_age" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : patients_anchor_year_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_patients_anchor_year_history as
  with T1 (Start_ts, End_ts, ts, subject_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "subject_id"
    from "mimiciv_hosp@V@UHF".patients_anchor_year_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "subject_id"
    from "mimiciv_hosp@V@UHF".patients_anchor_year_history
  ),
  T2 (Crt_Total_ts, ts, subject_id) as (
    select
      sum(Start_ts) over (
        partition by "subject_id"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "subject_id"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "subject_id"
    from T1
  )
  select
    r."subject_id",
    array_agg(distinct s."anchor_year") as anchor_year_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".patients_anchor_year_history as s
  inner join (
    select
      "subject_id",
      contradictions
    from (
      select
        Crt_Total_ts,
        "subject_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "subject_id"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."subject_id" = r."subject_id"
    and r.contradictions <@ s."valid_time"
  )
  group by r."subject_id", r.contradictions
  having count(distinct s."anchor_year") > 1;

-- Temporal denseness view for patients_anchor_year_history <-> patients_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_patients_anchor_year_history_patients_history as
  with T1 (Start_ts, End_ts, ts, subject_id, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "subject_id",
      "valid_time",
      'patients_anchor_year_history' as source
    from "mimiciv_hosp@V@UHF".patients_anchor_year_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "subject_id",
      "valid_time",
      'patients_anchor_year_history' as source
    from "mimiciv_hosp@V@UHF".patients_anchor_year_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "subject_id",
      "valid_time",
      'patients_history' as source
    from "mimiciv_hosp@V@UHF".patients_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "subject_id",
      "valid_time",
      'patients_history' as source
    from "mimiciv_hosp@V@UHF".patients_history
  ),
  T2 as (
    select distinct
      "subject_id",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("subject_id")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "subject_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "subject_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : patients_anchor_year_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_patients_anchor_year_history as
  with T1 (Start_ts, End_ts, ts, subject_id, anchor_year) as (
    select
      1,
      0,
      lower("valid_time"),
      "subject_id", "anchor_year"
    from "mimiciv_hosp@V@UHF".patients_anchor_year_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "subject_id", "anchor_year"
    from "mimiciv_hosp@V@UHF".patients_anchor_year_history
  ),
  T2 (Crt_Total_ts, ts, subject_id, anchor_year) as (
    select
      sum(Start_ts) over (partition by "subject_id", "anchor_year" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "subject_id", "anchor_year" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "subject_id", "anchor_year"
    from T1
  )
  select
    "subject_id", "anchor_year",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "subject_id", "anchor_year",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "subject_id", "anchor_year" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : patients_anchor_year_group_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_patients_anchor_year_group_history as
  with T1 (Start_ts, End_ts, ts, subject_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "subject_id"
    from "mimiciv_hosp@V@UHF".patients_anchor_year_group_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "subject_id"
    from "mimiciv_hosp@V@UHF".patients_anchor_year_group_history
  ),
  T2 (Crt_Total_ts, ts, subject_id) as (
    select
      sum(Start_ts) over (
        partition by "subject_id"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "subject_id"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "subject_id"
    from T1
  )
  select
    r."subject_id",
    array_agg(distinct s."anchor_year_group") as anchor_year_group_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".patients_anchor_year_group_history as s
  inner join (
    select
      "subject_id",
      contradictions
    from (
      select
        Crt_Total_ts,
        "subject_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "subject_id"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."subject_id" = r."subject_id"
    and r.contradictions <@ s."valid_time"
  )
  group by r."subject_id", r.contradictions
  having count(distinct s."anchor_year_group") > 1;

-- Temporal denseness view for patients_anchor_year_group_history <-> patients_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_patients_anchor_year_group_history_patients_history as
  with T1 (Start_ts, End_ts, ts, subject_id, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "subject_id",
      "valid_time",
      'patients_anchor_year_group_history' as source
    from "mimiciv_hosp@V@UHF".patients_anchor_year_group_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "subject_id",
      "valid_time",
      'patients_anchor_year_group_history' as source
    from "mimiciv_hosp@V@UHF".patients_anchor_year_group_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "subject_id",
      "valid_time",
      'patients_history' as source
    from "mimiciv_hosp@V@UHF".patients_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "subject_id",
      "valid_time",
      'patients_history' as source
    from "mimiciv_hosp@V@UHF".patients_history
  ),
  T2 as (
    select distinct
      "subject_id",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("subject_id")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "subject_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "subject_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : patients_anchor_year_group_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_patients_anchor_year_group_history as
  with T1 (Start_ts, End_ts, ts, subject_id, anchor_year_group) as (
    select
      1,
      0,
      lower("valid_time"),
      "subject_id", "anchor_year_group"
    from "mimiciv_hosp@V@UHF".patients_anchor_year_group_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "subject_id", "anchor_year_group"
    from "mimiciv_hosp@V@UHF".patients_anchor_year_group_history
  ),
  T2 (Crt_Total_ts, ts, subject_id, anchor_year_group) as (
    select
      sum(Start_ts) over (partition by "subject_id", "anchor_year_group" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "subject_id", "anchor_year_group" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "subject_id", "anchor_year_group"
    from T1
  )
  select
    "subject_id", "anchor_year_group",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "subject_id", "anchor_year_group",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "subject_id", "anchor_year_group" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : patients_dod_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_patients_dod_history as
  with T1 (Start_ts, End_ts, ts, subject_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "subject_id"
    from "mimiciv_hosp@V@UHF".patients_dod_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "subject_id"
    from "mimiciv_hosp@V@UHF".patients_dod_history
  ),
  T2 (Crt_Total_ts, ts, subject_id) as (
    select
      sum(Start_ts) over (
        partition by "subject_id"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "subject_id"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "subject_id"
    from T1
  )
  select
    r."subject_id",
    array_agg(distinct s."dod") as dod_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".patients_dod_history as s
  inner join (
    select
      "subject_id",
      contradictions
    from (
      select
        Crt_Total_ts,
        "subject_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "subject_id"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."subject_id" = r."subject_id"
    and r.contradictions <@ s."valid_time"
  )
  group by r."subject_id", r.contradictions
  having count(distinct s."dod") > 1;

-- Temporal denseness view for patients_dod_history <-> patients_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_patients_dod_history_patients_history as
  with T1 (Start_ts, End_ts, ts, subject_id, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "subject_id",
      "valid_time",
      'patients_dod_history' as source
    from "mimiciv_hosp@V@UHF".patients_dod_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "subject_id",
      "valid_time",
      'patients_dod_history' as source
    from "mimiciv_hosp@V@UHF".patients_dod_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "subject_id",
      "valid_time",
      'patients_history' as source
    from "mimiciv_hosp@V@UHF".patients_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "subject_id",
      "valid_time",
      'patients_history' as source
    from "mimiciv_hosp@V@UHF".patients_history
  ),
  T2 as (
    select distinct
      "subject_id",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("subject_id")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "subject_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "subject_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : patients_dod_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_patients_dod_history as
  with T1 (Start_ts, End_ts, ts, subject_id, dod) as (
    select
      1,
      0,
      lower("valid_time"),
      "subject_id", "dod"
    from "mimiciv_hosp@V@UHF".patients_dod_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "subject_id", "dod"
    from "mimiciv_hosp@V@UHF".patients_dod_history
  ),
  T2 (Crt_Total_ts, ts, subject_id, dod) as (
    select
      sum(Start_ts) over (partition by "subject_id", "dod" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "subject_id", "dod" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "subject_id", "dod"
    from T1
  )
  select
    "subject_id", "dod",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "subject_id", "dod",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "subject_id", "dod" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal redundancy view for : admissions_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_admissions_history as
  with T1 (Start_ts, End_ts, ts, hadm_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id) as (
    select
      sum(Start_ts) over (partition by "hadm_id" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "hadm_id" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "hadm_id"
    from T1
  )
  select
    "hadm_id",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "hadm_id",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "hadm_id" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : admissions_subject_id_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_admissions_subject_id_history as
  with T1 (Start_ts, End_ts, ts, hadm_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_subject_id_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_subject_id_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id) as (
    select
      sum(Start_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "hadm_id"
    from T1
  )
  select
    r."hadm_id",
    array_agg(distinct s."subject_id") as subject_id_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".admissions_subject_id_history as s
  inner join (
    select
      "hadm_id",
      contradictions
    from (
      select
        Crt_Total_ts,
        "hadm_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "hadm_id"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."hadm_id" = r."hadm_id"
    and r.contradictions <@ s."valid_time"
  )
  group by r."hadm_id", r.contradictions
  having count(distinct s."subject_id") > 1;

-- Temporal denseness view for admissions_subject_id_history <-> admissions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_admissions_subject_id_history_admissions_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_subject_id_history' as source
    from "mimiciv_hosp@V@UHF".admissions_subject_id_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_subject_id_history' as source
    from "mimiciv_hosp@V@UHF".admissions_subject_id_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
  ),
  T2 as (
    select distinct
      "hadm_id",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : admissions_subject_id_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_admissions_subject_id_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, subject_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id", "subject_id"
    from "mimiciv_hosp@V@UHF".admissions_subject_id_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id", "subject_id"
    from "mimiciv_hosp@V@UHF".admissions_subject_id_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id, subject_id) as (
    select
      sum(Start_ts) over (partition by "hadm_id", "subject_id" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "hadm_id", "subject_id" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "hadm_id", "subject_id"
    from T1
  )
  select
    "hadm_id", "subject_id",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "hadm_id", "subject_id",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "hadm_id", "subject_id" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : admissions_admittime_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_admissions_admittime_history as
  with T1 (Start_ts, End_ts, ts, hadm_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_admittime_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_admittime_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id) as (
    select
      sum(Start_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "hadm_id"
    from T1
  )
  select
    r."hadm_id",
    array_agg(distinct s."admittime") as admittime_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".admissions_admittime_history as s
  inner join (
    select
      "hadm_id",
      contradictions
    from (
      select
        Crt_Total_ts,
        "hadm_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "hadm_id"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."hadm_id" = r."hadm_id"
    and r.contradictions <@ s."valid_time"
  )
  group by r."hadm_id", r.contradictions
  having count(distinct s."admittime") > 1;

-- Temporal denseness view for admissions_admittime_history <-> admissions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_admissions_admittime_history_admissions_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_admittime_history' as source
    from "mimiciv_hosp@V@UHF".admissions_admittime_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_admittime_history' as source
    from "mimiciv_hosp@V@UHF".admissions_admittime_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
  ),
  T2 as (
    select distinct
      "hadm_id",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : admissions_admittime_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_admissions_admittime_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, admittime) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id", "admittime"
    from "mimiciv_hosp@V@UHF".admissions_admittime_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id", "admittime"
    from "mimiciv_hosp@V@UHF".admissions_admittime_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id, admittime) as (
    select
      sum(Start_ts) over (partition by "hadm_id", "admittime" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "hadm_id", "admittime" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "hadm_id", "admittime"
    from T1
  )
  select
    "hadm_id", "admittime",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "hadm_id", "admittime",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "hadm_id", "admittime" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : admissions_dischtime_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_admissions_dischtime_history as
  with T1 (Start_ts, End_ts, ts, hadm_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_dischtime_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_dischtime_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id) as (
    select
      sum(Start_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "hadm_id"
    from T1
  )
  select
    r."hadm_id",
    array_agg(distinct s."dischtime") as dischtime_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".admissions_dischtime_history as s
  inner join (
    select
      "hadm_id",
      contradictions
    from (
      select
        Crt_Total_ts,
        "hadm_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "hadm_id"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."hadm_id" = r."hadm_id"
    and r.contradictions <@ s."valid_time"
  )
  group by r."hadm_id", r.contradictions
  having count(distinct s."dischtime") > 1;

-- Temporal denseness view for admissions_dischtime_history <-> admissions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_admissions_dischtime_history_admissions_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_dischtime_history' as source
    from "mimiciv_hosp@V@UHF".admissions_dischtime_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_dischtime_history' as source
    from "mimiciv_hosp@V@UHF".admissions_dischtime_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
  ),
  T2 as (
    select distinct
      "hadm_id",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : admissions_dischtime_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_admissions_dischtime_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, dischtime) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id", "dischtime"
    from "mimiciv_hosp@V@UHF".admissions_dischtime_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id", "dischtime"
    from "mimiciv_hosp@V@UHF".admissions_dischtime_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id, dischtime) as (
    select
      sum(Start_ts) over (partition by "hadm_id", "dischtime" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "hadm_id", "dischtime" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "hadm_id", "dischtime"
    from T1
  )
  select
    "hadm_id", "dischtime",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "hadm_id", "dischtime",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "hadm_id", "dischtime" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : admissions_deathtime_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_admissions_deathtime_history as
  with T1 (Start_ts, End_ts, ts, hadm_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_deathtime_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_deathtime_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id) as (
    select
      sum(Start_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "hadm_id"
    from T1
  )
  select
    r."hadm_id",
    array_agg(distinct s."deathtime") as deathtime_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".admissions_deathtime_history as s
  inner join (
    select
      "hadm_id",
      contradictions
    from (
      select
        Crt_Total_ts,
        "hadm_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "hadm_id"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."hadm_id" = r."hadm_id"
    and r.contradictions <@ s."valid_time"
  )
  group by r."hadm_id", r.contradictions
  having count(distinct s."deathtime") > 1;

-- Temporal denseness view for admissions_deathtime_history <-> admissions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_admissions_deathtime_history_admissions_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_deathtime_history' as source
    from "mimiciv_hosp@V@UHF".admissions_deathtime_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_deathtime_history' as source
    from "mimiciv_hosp@V@UHF".admissions_deathtime_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
  ),
  T2 as (
    select distinct
      "hadm_id",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : admissions_deathtime_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_admissions_deathtime_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, deathtime) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id", "deathtime"
    from "mimiciv_hosp@V@UHF".admissions_deathtime_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id", "deathtime"
    from "mimiciv_hosp@V@UHF".admissions_deathtime_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id, deathtime) as (
    select
      sum(Start_ts) over (partition by "hadm_id", "deathtime" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "hadm_id", "deathtime" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "hadm_id", "deathtime"
    from T1
  )
  select
    "hadm_id", "deathtime",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "hadm_id", "deathtime",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "hadm_id", "deathtime" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : admissions_admission_type_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_admissions_admission_type_history as
  with T1 (Start_ts, End_ts, ts, hadm_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_admission_type_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_admission_type_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id) as (
    select
      sum(Start_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "hadm_id"
    from T1
  )
  select
    r."hadm_id",
    array_agg(distinct s."admission_type") as admission_type_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".admissions_admission_type_history as s
  inner join (
    select
      "hadm_id",
      contradictions
    from (
      select
        Crt_Total_ts,
        "hadm_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "hadm_id"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."hadm_id" = r."hadm_id"
    and r.contradictions <@ s."valid_time"
  )
  group by r."hadm_id", r.contradictions
  having count(distinct s."admission_type") > 1;

-- Temporal denseness view for admissions_admission_type_history <-> admissions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_admissions_admission_type_history_admissions_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_admission_type_history' as source
    from "mimiciv_hosp@V@UHF".admissions_admission_type_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_admission_type_history' as source
    from "mimiciv_hosp@V@UHF".admissions_admission_type_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
  ),
  T2 as (
    select distinct
      "hadm_id",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : admissions_admission_type_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_admissions_admission_type_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, admission_type) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id", "admission_type"
    from "mimiciv_hosp@V@UHF".admissions_admission_type_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id", "admission_type"
    from "mimiciv_hosp@V@UHF".admissions_admission_type_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id, admission_type) as (
    select
      sum(Start_ts) over (partition by "hadm_id", "admission_type" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "hadm_id", "admission_type" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "hadm_id", "admission_type"
    from T1
  )
  select
    "hadm_id", "admission_type",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "hadm_id", "admission_type",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "hadm_id", "admission_type" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : admissions_admit_provider_id_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_admissions_admit_provider_id_history as
  with T1 (Start_ts, End_ts, ts, hadm_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_admit_provider_id_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_admit_provider_id_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id) as (
    select
      sum(Start_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "hadm_id"
    from T1
  )
  select
    r."hadm_id",
    array_agg(distinct s."admit_provider_id") as admit_provider_id_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".admissions_admit_provider_id_history as s
  inner join (
    select
      "hadm_id",
      contradictions
    from (
      select
        Crt_Total_ts,
        "hadm_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "hadm_id"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."hadm_id" = r."hadm_id"
    and r.contradictions <@ s."valid_time"
  )
  group by r."hadm_id", r.contradictions
  having count(distinct s."admit_provider_id") > 1;

-- Temporal denseness view for admissions_admit_provider_id_history <-> admissions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_admissions_admit_provider_id_history_admissions_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_admit_provider_id_history' as source
    from "mimiciv_hosp@V@UHF".admissions_admit_provider_id_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_admit_provider_id_history' as source
    from "mimiciv_hosp@V@UHF".admissions_admit_provider_id_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
  ),
  T2 as (
    select distinct
      "hadm_id",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : admissions_admit_provider_id_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_admissions_admit_provider_id_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, admit_provider_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id", "admit_provider_id"
    from "mimiciv_hosp@V@UHF".admissions_admit_provider_id_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id", "admit_provider_id"
    from "mimiciv_hosp@V@UHF".admissions_admit_provider_id_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id, admit_provider_id) as (
    select
      sum(Start_ts) over (partition by "hadm_id", "admit_provider_id" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "hadm_id", "admit_provider_id" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "hadm_id", "admit_provider_id"
    from T1
  )
  select
    "hadm_id", "admit_provider_id",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "hadm_id", "admit_provider_id",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "hadm_id", "admit_provider_id" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : admissions_admission_location_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_admissions_admission_location_history as
  with T1 (Start_ts, End_ts, ts, hadm_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_admission_location_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_admission_location_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id) as (
    select
      sum(Start_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "hadm_id"
    from T1
  )
  select
    r."hadm_id",
    array_agg(distinct s."admission_location") as admission_location_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".admissions_admission_location_history as s
  inner join (
    select
      "hadm_id",
      contradictions
    from (
      select
        Crt_Total_ts,
        "hadm_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "hadm_id"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."hadm_id" = r."hadm_id"
    and r.contradictions <@ s."valid_time"
  )
  group by r."hadm_id", r.contradictions
  having count(distinct s."admission_location") > 1;

-- Temporal denseness view for admissions_admission_location_history <-> admissions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_admissions_admission_location_history_admissions_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_admission_location_history' as source
    from "mimiciv_hosp@V@UHF".admissions_admission_location_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_admission_location_history' as source
    from "mimiciv_hosp@V@UHF".admissions_admission_location_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
  ),
  T2 as (
    select distinct
      "hadm_id",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : admissions_admission_location_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_admissions_admission_location_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, admission_location) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id", "admission_location"
    from "mimiciv_hosp@V@UHF".admissions_admission_location_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id", "admission_location"
    from "mimiciv_hosp@V@UHF".admissions_admission_location_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id, admission_location) as (
    select
      sum(Start_ts) over (partition by "hadm_id", "admission_location" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "hadm_id", "admission_location" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "hadm_id", "admission_location"
    from T1
  )
  select
    "hadm_id", "admission_location",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "hadm_id", "admission_location",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "hadm_id", "admission_location" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : admissions_discharge_location_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_admissions_discharge_location_history as
  with T1 (Start_ts, End_ts, ts, hadm_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_discharge_location_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_discharge_location_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id) as (
    select
      sum(Start_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "hadm_id"
    from T1
  )
  select
    r."hadm_id",
    array_agg(distinct s."discharge_location") as discharge_location_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".admissions_discharge_location_history as s
  inner join (
    select
      "hadm_id",
      contradictions
    from (
      select
        Crt_Total_ts,
        "hadm_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "hadm_id"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."hadm_id" = r."hadm_id"
    and r.contradictions <@ s."valid_time"
  )
  group by r."hadm_id", r.contradictions
  having count(distinct s."discharge_location") > 1;

-- Temporal denseness view for admissions_discharge_location_history <-> admissions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_admissions_discharge_location_history_admissions_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_discharge_location_history' as source
    from "mimiciv_hosp@V@UHF".admissions_discharge_location_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_discharge_location_history' as source
    from "mimiciv_hosp@V@UHF".admissions_discharge_location_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
  ),
  T2 as (
    select distinct
      "hadm_id",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : admissions_discharge_location_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_admissions_discharge_location_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, discharge_location) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id", "discharge_location"
    from "mimiciv_hosp@V@UHF".admissions_discharge_location_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id", "discharge_location"
    from "mimiciv_hosp@V@UHF".admissions_discharge_location_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id, discharge_location) as (
    select
      sum(Start_ts) over (partition by "hadm_id", "discharge_location" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "hadm_id", "discharge_location" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "hadm_id", "discharge_location"
    from T1
  )
  select
    "hadm_id", "discharge_location",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "hadm_id", "discharge_location",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "hadm_id", "discharge_location" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : admissions_insurance_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_admissions_insurance_history as
  with T1 (Start_ts, End_ts, ts, hadm_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_insurance_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_insurance_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id) as (
    select
      sum(Start_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "hadm_id"
    from T1
  )
  select
    r."hadm_id",
    array_agg(distinct s."insurance") as insurance_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".admissions_insurance_history as s
  inner join (
    select
      "hadm_id",
      contradictions
    from (
      select
        Crt_Total_ts,
        "hadm_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "hadm_id"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."hadm_id" = r."hadm_id"
    and r.contradictions <@ s."valid_time"
  )
  group by r."hadm_id", r.contradictions
  having count(distinct s."insurance") > 1;

-- Temporal denseness view for admissions_insurance_history <-> admissions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_admissions_insurance_history_admissions_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_insurance_history' as source
    from "mimiciv_hosp@V@UHF".admissions_insurance_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_insurance_history' as source
    from "mimiciv_hosp@V@UHF".admissions_insurance_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
  ),
  T2 as (
    select distinct
      "hadm_id",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : admissions_insurance_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_admissions_insurance_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, insurance) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id", "insurance"
    from "mimiciv_hosp@V@UHF".admissions_insurance_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id", "insurance"
    from "mimiciv_hosp@V@UHF".admissions_insurance_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id, insurance) as (
    select
      sum(Start_ts) over (partition by "hadm_id", "insurance" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "hadm_id", "insurance" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "hadm_id", "insurance"
    from T1
  )
  select
    "hadm_id", "insurance",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "hadm_id", "insurance",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "hadm_id", "insurance" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : admissions_language_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_admissions_language_history as
  with T1 (Start_ts, End_ts, ts, hadm_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_language_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_language_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id) as (
    select
      sum(Start_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "hadm_id"
    from T1
  )
  select
    r."hadm_id",
    array_agg(distinct s."language") as language_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".admissions_language_history as s
  inner join (
    select
      "hadm_id",
      contradictions
    from (
      select
        Crt_Total_ts,
        "hadm_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "hadm_id"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."hadm_id" = r."hadm_id"
    and r.contradictions <@ s."valid_time"
  )
  group by r."hadm_id", r.contradictions
  having count(distinct s."language") > 1;

-- Temporal denseness view for admissions_language_history <-> admissions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_admissions_language_history_admissions_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_language_history' as source
    from "mimiciv_hosp@V@UHF".admissions_language_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_language_history' as source
    from "mimiciv_hosp@V@UHF".admissions_language_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
  ),
  T2 as (
    select distinct
      "hadm_id",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : admissions_language_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_admissions_language_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, language) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id", "language"
    from "mimiciv_hosp@V@UHF".admissions_language_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id", "language"
    from "mimiciv_hosp@V@UHF".admissions_language_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id, language) as (
    select
      sum(Start_ts) over (partition by "hadm_id", "language" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "hadm_id", "language" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "hadm_id", "language"
    from T1
  )
  select
    "hadm_id", "language",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "hadm_id", "language",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "hadm_id", "language" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : admissions_marital_status_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_admissions_marital_status_history as
  with T1 (Start_ts, End_ts, ts, hadm_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_marital_status_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_marital_status_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id) as (
    select
      sum(Start_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "hadm_id"
    from T1
  )
  select
    r."hadm_id",
    array_agg(distinct s."marital_status") as marital_status_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".admissions_marital_status_history as s
  inner join (
    select
      "hadm_id",
      contradictions
    from (
      select
        Crt_Total_ts,
        "hadm_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "hadm_id"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."hadm_id" = r."hadm_id"
    and r.contradictions <@ s."valid_time"
  )
  group by r."hadm_id", r.contradictions
  having count(distinct s."marital_status") > 1;

-- Temporal denseness view for admissions_marital_status_history <-> admissions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_admissions_marital_status_history_admissions_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_marital_status_history' as source
    from "mimiciv_hosp@V@UHF".admissions_marital_status_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_marital_status_history' as source
    from "mimiciv_hosp@V@UHF".admissions_marital_status_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
  ),
  T2 as (
    select distinct
      "hadm_id",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : admissions_marital_status_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_admissions_marital_status_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, marital_status) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id", "marital_status"
    from "mimiciv_hosp@V@UHF".admissions_marital_status_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id", "marital_status"
    from "mimiciv_hosp@V@UHF".admissions_marital_status_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id, marital_status) as (
    select
      sum(Start_ts) over (partition by "hadm_id", "marital_status" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "hadm_id", "marital_status" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "hadm_id", "marital_status"
    from T1
  )
  select
    "hadm_id", "marital_status",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "hadm_id", "marital_status",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "hadm_id", "marital_status" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : admissions_race_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_admissions_race_history as
  with T1 (Start_ts, End_ts, ts, hadm_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_race_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_race_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id) as (
    select
      sum(Start_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "hadm_id"
    from T1
  )
  select
    r."hadm_id",
    array_agg(distinct s."race") as race_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".admissions_race_history as s
  inner join (
    select
      "hadm_id",
      contradictions
    from (
      select
        Crt_Total_ts,
        "hadm_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "hadm_id"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."hadm_id" = r."hadm_id"
    and r.contradictions <@ s."valid_time"
  )
  group by r."hadm_id", r.contradictions
  having count(distinct s."race") > 1;

-- Temporal denseness view for admissions_race_history <-> admissions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_admissions_race_history_admissions_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_race_history' as source
    from "mimiciv_hosp@V@UHF".admissions_race_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_race_history' as source
    from "mimiciv_hosp@V@UHF".admissions_race_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
  ),
  T2 as (
    select distinct
      "hadm_id",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : admissions_race_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_admissions_race_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, race) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id", "race"
    from "mimiciv_hosp@V@UHF".admissions_race_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id", "race"
    from "mimiciv_hosp@V@UHF".admissions_race_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id, race) as (
    select
      sum(Start_ts) over (partition by "hadm_id", "race" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "hadm_id", "race" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "hadm_id", "race"
    from T1
  )
  select
    "hadm_id", "race",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "hadm_id", "race",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "hadm_id", "race" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : admissions_edregtime_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_admissions_edregtime_history as
  with T1 (Start_ts, End_ts, ts, hadm_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_edregtime_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_edregtime_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id) as (
    select
      sum(Start_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "hadm_id"
    from T1
  )
  select
    r."hadm_id",
    array_agg(distinct s."edregtime") as edregtime_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".admissions_edregtime_history as s
  inner join (
    select
      "hadm_id",
      contradictions
    from (
      select
        Crt_Total_ts,
        "hadm_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "hadm_id"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."hadm_id" = r."hadm_id"
    and r.contradictions <@ s."valid_time"
  )
  group by r."hadm_id", r.contradictions
  having count(distinct s."edregtime") > 1;

-- Temporal denseness view for admissions_edregtime_history <-> admissions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_admissions_edregtime_history_admissions_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_edregtime_history' as source
    from "mimiciv_hosp@V@UHF".admissions_edregtime_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_edregtime_history' as source
    from "mimiciv_hosp@V@UHF".admissions_edregtime_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
  ),
  T2 as (
    select distinct
      "hadm_id",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : admissions_edregtime_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_admissions_edregtime_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, edregtime) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id", "edregtime"
    from "mimiciv_hosp@V@UHF".admissions_edregtime_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id", "edregtime"
    from "mimiciv_hosp@V@UHF".admissions_edregtime_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id, edregtime) as (
    select
      sum(Start_ts) over (partition by "hadm_id", "edregtime" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "hadm_id", "edregtime" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "hadm_id", "edregtime"
    from T1
  )
  select
    "hadm_id", "edregtime",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "hadm_id", "edregtime",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "hadm_id", "edregtime" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : admissions_edouttime_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_admissions_edouttime_history as
  with T1 (Start_ts, End_ts, ts, hadm_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_edouttime_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_edouttime_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id) as (
    select
      sum(Start_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "hadm_id"
    from T1
  )
  select
    r."hadm_id",
    array_agg(distinct s."edouttime") as edouttime_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".admissions_edouttime_history as s
  inner join (
    select
      "hadm_id",
      contradictions
    from (
      select
        Crt_Total_ts,
        "hadm_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "hadm_id"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."hadm_id" = r."hadm_id"
    and r.contradictions <@ s."valid_time"
  )
  group by r."hadm_id", r.contradictions
  having count(distinct s."edouttime") > 1;

-- Temporal denseness view for admissions_edouttime_history <-> admissions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_admissions_edouttime_history_admissions_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_edouttime_history' as source
    from "mimiciv_hosp@V@UHF".admissions_edouttime_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_edouttime_history' as source
    from "mimiciv_hosp@V@UHF".admissions_edouttime_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
  ),
  T2 as (
    select distinct
      "hadm_id",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : admissions_edouttime_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_admissions_edouttime_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, edouttime) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id", "edouttime"
    from "mimiciv_hosp@V@UHF".admissions_edouttime_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id", "edouttime"
    from "mimiciv_hosp@V@UHF".admissions_edouttime_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id, edouttime) as (
    select
      sum(Start_ts) over (partition by "hadm_id", "edouttime" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "hadm_id", "edouttime" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "hadm_id", "edouttime"
    from T1
  )
  select
    "hadm_id", "edouttime",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "hadm_id", "edouttime",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "hadm_id", "edouttime" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : admissions_hospital_expire_flag_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_admissions_hospital_expire_flag_history as
  with T1 (Start_ts, End_ts, ts, hadm_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_hospital_expire_flag_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id"
    from "mimiciv_hosp@V@UHF".admissions_hospital_expire_flag_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id) as (
    select
      sum(Start_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "hadm_id"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "hadm_id"
    from T1
  )
  select
    r."hadm_id",
    array_agg(distinct s."hospital_expire_flag") as hospital_expire_flag_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".admissions_hospital_expire_flag_history as s
  inner join (
    select
      "hadm_id",
      contradictions
    from (
      select
        Crt_Total_ts,
        "hadm_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "hadm_id"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."hadm_id" = r."hadm_id"
    and r.contradictions <@ s."valid_time"
  )
  group by r."hadm_id", r.contradictions
  having count(distinct s."hospital_expire_flag") > 1;

-- Temporal denseness view for admissions_hospital_expire_flag_history <-> admissions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_admissions_hospital_expire_flag_history_admissions_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_hospital_expire_flag_history' as source
    from "mimiciv_hosp@V@UHF".admissions_hospital_expire_flag_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_hospital_expire_flag_history' as source
    from "mimiciv_hosp@V@UHF".admissions_hospital_expire_flag_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id",
      "valid_time",
      'admissions_history' as source
    from "mimiciv_hosp@V@UHF".admissions_history
  ),
  T2 as (
    select distinct
      "hadm_id",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("hadm_id")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "hadm_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "hadm_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : admissions_hospital_expire_flag_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_admissions_hospital_expire_flag_history as
  with T1 (Start_ts, End_ts, ts, hadm_id, hospital_expire_flag) as (
    select
      1,
      0,
      lower("valid_time"),
      "hadm_id", "hospital_expire_flag"
    from "mimiciv_hosp@V@UHF".admissions_hospital_expire_flag_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "hadm_id", "hospital_expire_flag"
    from "mimiciv_hosp@V@UHF".admissions_hospital_expire_flag_history
  ),
  T2 (Crt_Total_ts, ts, hadm_id, hospital_expire_flag) as (
    select
      sum(Start_ts) over (partition by "hadm_id", "hospital_expire_flag" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "hadm_id", "hospital_expire_flag" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "hadm_id", "hospital_expire_flag"
    from T1
  )
  select
    "hadm_id", "hospital_expire_flag",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "hadm_id", "hospital_expire_flag",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "hadm_id", "hospital_expire_flag" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal redundancy view for : transfers_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_transfers_history as
  with T1 (Start_ts, End_ts, ts, transfer_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "transfer_id"
    from "mimiciv_hosp@V@UHF".transfers_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "transfer_id"
    from "mimiciv_hosp@V@UHF".transfers_history
  ),
  T2 (Crt_Total_ts, ts, transfer_id) as (
    select
      sum(Start_ts) over (partition by "transfer_id" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "transfer_id" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "transfer_id"
    from T1
  )
  select
    "transfer_id",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "transfer_id",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "transfer_id" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : transfers_subject_id_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_transfers_subject_id_history as
  with T1 (Start_ts, End_ts, ts, transfer_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "transfer_id"
    from "mimiciv_hosp@V@UHF".transfers_subject_id_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "transfer_id"
    from "mimiciv_hosp@V@UHF".transfers_subject_id_history
  ),
  T2 (Crt_Total_ts, ts, transfer_id) as (
    select
      sum(Start_ts) over (
        partition by "transfer_id"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "transfer_id"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "transfer_id"
    from T1
  )
  select
    r."transfer_id",
    array_agg(distinct s."subject_id") as subject_id_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".transfers_subject_id_history as s
  inner join (
    select
      "transfer_id",
      contradictions
    from (
      select
        Crt_Total_ts,
        "transfer_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "transfer_id"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."transfer_id" = r."transfer_id"
    and r.contradictions <@ s."valid_time"
  )
  group by r."transfer_id", r.contradictions
  having count(distinct s."subject_id") > 1;

-- Temporal denseness view for transfers_subject_id_history <-> transfers_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_transfers_subject_id_history_transfers_history as
  with T1 (Start_ts, End_ts, ts, transfer_id, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "transfer_id",
      "valid_time",
      'transfers_subject_id_history' as source
    from "mimiciv_hosp@V@UHF".transfers_subject_id_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "transfer_id",
      "valid_time",
      'transfers_subject_id_history' as source
    from "mimiciv_hosp@V@UHF".transfers_subject_id_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "transfer_id",
      "valid_time",
      'transfers_history' as source
    from "mimiciv_hosp@V@UHF".transfers_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "transfer_id",
      "valid_time",
      'transfers_history' as source
    from "mimiciv_hosp@V@UHF".transfers_history
  ),
  T2 as (
    select distinct
      "transfer_id",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("transfer_id")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "transfer_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "transfer_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : transfers_subject_id_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_transfers_subject_id_history as
  with T1 (Start_ts, End_ts, ts, transfer_id, subject_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "transfer_id", "subject_id"
    from "mimiciv_hosp@V@UHF".transfers_subject_id_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "transfer_id", "subject_id"
    from "mimiciv_hosp@V@UHF".transfers_subject_id_history
  ),
  T2 (Crt_Total_ts, ts, transfer_id, subject_id) as (
    select
      sum(Start_ts) over (partition by "transfer_id", "subject_id" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "transfer_id", "subject_id" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "transfer_id", "subject_id"
    from T1
  )
  select
    "transfer_id", "subject_id",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "transfer_id", "subject_id",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "transfer_id", "subject_id" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : transfers_hadm_id_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_transfers_hadm_id_history as
  with T1 (Start_ts, End_ts, ts, transfer_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "transfer_id"
    from "mimiciv_hosp@V@UHF".transfers_hadm_id_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "transfer_id"
    from "mimiciv_hosp@V@UHF".transfers_hadm_id_history
  ),
  T2 (Crt_Total_ts, ts, transfer_id) as (
    select
      sum(Start_ts) over (
        partition by "transfer_id"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "transfer_id"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "transfer_id"
    from T1
  )
  select
    r."transfer_id",
    array_agg(distinct s."hadm_id") as hadm_id_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".transfers_hadm_id_history as s
  inner join (
    select
      "transfer_id",
      contradictions
    from (
      select
        Crt_Total_ts,
        "transfer_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "transfer_id"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."transfer_id" = r."transfer_id"
    and r.contradictions <@ s."valid_time"
  )
  group by r."transfer_id", r.contradictions
  having count(distinct s."hadm_id") > 1;

-- Temporal denseness view for transfers_hadm_id_history <-> transfers_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_transfers_hadm_id_history_transfers_history as
  with T1 (Start_ts, End_ts, ts, transfer_id, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "transfer_id",
      "valid_time",
      'transfers_hadm_id_history' as source
    from "mimiciv_hosp@V@UHF".transfers_hadm_id_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "transfer_id",
      "valid_time",
      'transfers_hadm_id_history' as source
    from "mimiciv_hosp@V@UHF".transfers_hadm_id_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "transfer_id",
      "valid_time",
      'transfers_history' as source
    from "mimiciv_hosp@V@UHF".transfers_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "transfer_id",
      "valid_time",
      'transfers_history' as source
    from "mimiciv_hosp@V@UHF".transfers_history
  ),
  T2 as (
    select distinct
      "transfer_id",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("transfer_id")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "transfer_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "transfer_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : transfers_hadm_id_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_transfers_hadm_id_history as
  with T1 (Start_ts, End_ts, ts, transfer_id, hadm_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "transfer_id", "hadm_id"
    from "mimiciv_hosp@V@UHF".transfers_hadm_id_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "transfer_id", "hadm_id"
    from "mimiciv_hosp@V@UHF".transfers_hadm_id_history
  ),
  T2 (Crt_Total_ts, ts, transfer_id, hadm_id) as (
    select
      sum(Start_ts) over (partition by "transfer_id", "hadm_id" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "transfer_id", "hadm_id" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "transfer_id", "hadm_id"
    from T1
  )
  select
    "transfer_id", "hadm_id",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "transfer_id", "hadm_id",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "transfer_id", "hadm_id" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : transfers_eventtype_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_transfers_eventtype_history as
  with T1 (Start_ts, End_ts, ts, transfer_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "transfer_id"
    from "mimiciv_hosp@V@UHF".transfers_eventtype_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "transfer_id"
    from "mimiciv_hosp@V@UHF".transfers_eventtype_history
  ),
  T2 (Crt_Total_ts, ts, transfer_id) as (
    select
      sum(Start_ts) over (
        partition by "transfer_id"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "transfer_id"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "transfer_id"
    from T1
  )
  select
    r."transfer_id",
    array_agg(distinct s."eventtype") as eventtype_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".transfers_eventtype_history as s
  inner join (
    select
      "transfer_id",
      contradictions
    from (
      select
        Crt_Total_ts,
        "transfer_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "transfer_id"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."transfer_id" = r."transfer_id"
    and r.contradictions <@ s."valid_time"
  )
  group by r."transfer_id", r.contradictions
  having count(distinct s."eventtype") > 1;

-- Temporal denseness view for transfers_eventtype_history <-> transfers_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_transfers_eventtype_history_transfers_history as
  with T1 (Start_ts, End_ts, ts, transfer_id, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "transfer_id",
      "valid_time",
      'transfers_eventtype_history' as source
    from "mimiciv_hosp@V@UHF".transfers_eventtype_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "transfer_id",
      "valid_time",
      'transfers_eventtype_history' as source
    from "mimiciv_hosp@V@UHF".transfers_eventtype_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "transfer_id",
      "valid_time",
      'transfers_history' as source
    from "mimiciv_hosp@V@UHF".transfers_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "transfer_id",
      "valid_time",
      'transfers_history' as source
    from "mimiciv_hosp@V@UHF".transfers_history
  ),
  T2 as (
    select distinct
      "transfer_id",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("transfer_id")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "transfer_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "transfer_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : transfers_eventtype_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_transfers_eventtype_history as
  with T1 (Start_ts, End_ts, ts, transfer_id, eventtype) as (
    select
      1,
      0,
      lower("valid_time"),
      "transfer_id", "eventtype"
    from "mimiciv_hosp@V@UHF".transfers_eventtype_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "transfer_id", "eventtype"
    from "mimiciv_hosp@V@UHF".transfers_eventtype_history
  ),
  T2 (Crt_Total_ts, ts, transfer_id, eventtype) as (
    select
      sum(Start_ts) over (partition by "transfer_id", "eventtype" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "transfer_id", "eventtype" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "transfer_id", "eventtype"
    from T1
  )
  select
    "transfer_id", "eventtype",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "transfer_id", "eventtype",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "transfer_id", "eventtype" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : transfers_careunit_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_transfers_careunit_history as
  with T1 (Start_ts, End_ts, ts, transfer_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "transfer_id"
    from "mimiciv_hosp@V@UHF".transfers_careunit_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "transfer_id"
    from "mimiciv_hosp@V@UHF".transfers_careunit_history
  ),
  T2 (Crt_Total_ts, ts, transfer_id) as (
    select
      sum(Start_ts) over (
        partition by "transfer_id"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "transfer_id"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "transfer_id"
    from T1
  )
  select
    r."transfer_id",
    array_agg(distinct s."careunit") as careunit_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".transfers_careunit_history as s
  inner join (
    select
      "transfer_id",
      contradictions
    from (
      select
        Crt_Total_ts,
        "transfer_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "transfer_id"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."transfer_id" = r."transfer_id"
    and r.contradictions <@ s."valid_time"
  )
  group by r."transfer_id", r.contradictions
  having count(distinct s."careunit") > 1;

-- Temporal denseness view for transfers_careunit_history <-> transfers_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_transfers_careunit_history_transfers_history as
  with T1 (Start_ts, End_ts, ts, transfer_id, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "transfer_id",
      "valid_time",
      'transfers_careunit_history' as source
    from "mimiciv_hosp@V@UHF".transfers_careunit_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "transfer_id",
      "valid_time",
      'transfers_careunit_history' as source
    from "mimiciv_hosp@V@UHF".transfers_careunit_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "transfer_id",
      "valid_time",
      'transfers_history' as source
    from "mimiciv_hosp@V@UHF".transfers_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "transfer_id",
      "valid_time",
      'transfers_history' as source
    from "mimiciv_hosp@V@UHF".transfers_history
  ),
  T2 as (
    select distinct
      "transfer_id",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("transfer_id")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "transfer_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "transfer_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : transfers_careunit_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_transfers_careunit_history as
  with T1 (Start_ts, End_ts, ts, transfer_id, careunit) as (
    select
      1,
      0,
      lower("valid_time"),
      "transfer_id", "careunit"
    from "mimiciv_hosp@V@UHF".transfers_careunit_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "transfer_id", "careunit"
    from "mimiciv_hosp@V@UHF".transfers_careunit_history
  ),
  T2 (Crt_Total_ts, ts, transfer_id, careunit) as (
    select
      sum(Start_ts) over (partition by "transfer_id", "careunit" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "transfer_id", "careunit" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "transfer_id", "careunit"
    from T1
  )
  select
    "transfer_id", "careunit",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "transfer_id", "careunit",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "transfer_id", "careunit" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : transfers_intime_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_transfers_intime_history as
  with T1 (Start_ts, End_ts, ts, transfer_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "transfer_id"
    from "mimiciv_hosp@V@UHF".transfers_intime_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "transfer_id"
    from "mimiciv_hosp@V@UHF".transfers_intime_history
  ),
  T2 (Crt_Total_ts, ts, transfer_id) as (
    select
      sum(Start_ts) over (
        partition by "transfer_id"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "transfer_id"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "transfer_id"
    from T1
  )
  select
    r."transfer_id",
    array_agg(distinct s."intime") as intime_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".transfers_intime_history as s
  inner join (
    select
      "transfer_id",
      contradictions
    from (
      select
        Crt_Total_ts,
        "transfer_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "transfer_id"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."transfer_id" = r."transfer_id"
    and r.contradictions <@ s."valid_time"
  )
  group by r."transfer_id", r.contradictions
  having count(distinct s."intime") > 1;

-- Temporal denseness view for transfers_intime_history <-> transfers_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_transfers_intime_history_transfers_history as
  with T1 (Start_ts, End_ts, ts, transfer_id, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "transfer_id",
      "valid_time",
      'transfers_intime_history' as source
    from "mimiciv_hosp@V@UHF".transfers_intime_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "transfer_id",
      "valid_time",
      'transfers_intime_history' as source
    from "mimiciv_hosp@V@UHF".transfers_intime_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "transfer_id",
      "valid_time",
      'transfers_history' as source
    from "mimiciv_hosp@V@UHF".transfers_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "transfer_id",
      "valid_time",
      'transfers_history' as source
    from "mimiciv_hosp@V@UHF".transfers_history
  ),
  T2 as (
    select distinct
      "transfer_id",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("transfer_id")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "transfer_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "transfer_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : transfers_intime_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_transfers_intime_history as
  with T1 (Start_ts, End_ts, ts, transfer_id, intime) as (
    select
      1,
      0,
      lower("valid_time"),
      "transfer_id", "intime"
    from "mimiciv_hosp@V@UHF".transfers_intime_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "transfer_id", "intime"
    from "mimiciv_hosp@V@UHF".transfers_intime_history
  ),
  T2 (Crt_Total_ts, ts, transfer_id, intime) as (
    select
      sum(Start_ts) over (partition by "transfer_id", "intime" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "transfer_id", "intime" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "transfer_id", "intime"
    from T1
  )
  select
    "transfer_id", "intime",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "transfer_id", "intime",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "transfer_id", "intime" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : transfers_outtime_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_transfers_outtime_history as
  with T1 (Start_ts, End_ts, ts, transfer_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "transfer_id"
    from "mimiciv_hosp@V@UHF".transfers_outtime_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "transfer_id"
    from "mimiciv_hosp@V@UHF".transfers_outtime_history
  ),
  T2 (Crt_Total_ts, ts, transfer_id) as (
    select
      sum(Start_ts) over (
        partition by "transfer_id"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "transfer_id"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "transfer_id"
    from T1
  )
  select
    r."transfer_id",
    array_agg(distinct s."outtime") as outtime_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".transfers_outtime_history as s
  inner join (
    select
      "transfer_id",
      contradictions
    from (
      select
        Crt_Total_ts,
        "transfer_id",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "transfer_id"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."transfer_id" = r."transfer_id"
    and r.contradictions <@ s."valid_time"
  )
  group by r."transfer_id", r.contradictions
  having count(distinct s."outtime") > 1;

-- Temporal denseness view for transfers_outtime_history <-> transfers_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_transfers_outtime_history_transfers_history as
  with T1 (Start_ts, End_ts, ts, transfer_id, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "transfer_id",
      "valid_time",
      'transfers_outtime_history' as source
    from "mimiciv_hosp@V@UHF".transfers_outtime_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "transfer_id",
      "valid_time",
      'transfers_outtime_history' as source
    from "mimiciv_hosp@V@UHF".transfers_outtime_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "transfer_id",
      "valid_time",
      'transfers_history' as source
    from "mimiciv_hosp@V@UHF".transfers_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "transfer_id",
      "valid_time",
      'transfers_history' as source
    from "mimiciv_hosp@V@UHF".transfers_history
  ),
  T2 as (
    select distinct
      "transfer_id",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("transfer_id")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "transfer_id",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "transfer_id", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : transfers_outtime_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_transfers_outtime_history as
  with T1 (Start_ts, End_ts, ts, transfer_id, outtime) as (
    select
      1,
      0,
      lower("valid_time"),
      "transfer_id", "outtime"
    from "mimiciv_hosp@V@UHF".transfers_outtime_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "transfer_id", "outtime"
    from "mimiciv_hosp@V@UHF".transfers_outtime_history
  ),
  T2 (Crt_Total_ts, ts, transfer_id, outtime) as (
    select
      sum(Start_ts) over (partition by "transfer_id", "outtime" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "transfer_id", "outtime" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "transfer_id", "outtime"
    from T1
  )
  select
    "transfer_id", "outtime",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "transfer_id", "outtime",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "transfer_id", "outtime" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal redundancy view for : prescriptions_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_prescriptions_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      sum(Start_ts) over (partition by "pharmacy_id", "drug_type", "drug" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "pharmacy_id", "drug_type", "drug" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug"
    from T1
  )
  select
    "pharmacy_id", "drug_type", "drug",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "pharmacy_id", "drug_type", "drug",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "pharmacy_id", "drug_type", "drug" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : prescriptions_subject_id_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_prescriptions_subject_id_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_subject_id_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_subject_id_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      sum(Start_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug"
    from T1
  )
  select
    r."pharmacy_id", r."drug_type", r."drug",
    array_agg(distinct s."subject_id") as subject_id_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".prescriptions_subject_id_history as s
  inner join (
    select
      "pharmacy_id", "drug_type", "drug",
      contradictions
    from (
      select
        Crt_Total_ts,
        "pharmacy_id", "drug_type", "drug",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "pharmacy_id", "drug_type", "drug"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."pharmacy_id" = r."pharmacy_id"
        and s."drug_type" = r."drug_type"
        and s."drug" = r."drug"
    and r.contradictions <@ s."valid_time"
  )
  group by r."pharmacy_id", r."drug_type", r."drug", r.contradictions
  having count(distinct s."subject_id") > 1;

-- Temporal denseness view for prescriptions_subject_id_history <-> prescriptions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_prescriptions_subject_id_history_prescriptions_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_subject_id_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_subject_id_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_subject_id_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_subject_id_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : prescriptions_subject_id_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_prescriptions_subject_id_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, subject_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug", "subject_id"
    from "mimiciv_hosp@V@UHF".prescriptions_subject_id_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug", "subject_id"
    from "mimiciv_hosp@V@UHF".prescriptions_subject_id_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug, subject_id) as (
    select
      sum(Start_ts) over (partition by "pharmacy_id", "drug_type", "drug", "subject_id" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "pharmacy_id", "drug_type", "drug", "subject_id" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug", "subject_id"
    from T1
  )
  select
    "pharmacy_id", "drug_type", "drug", "subject_id",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "pharmacy_id", "drug_type", "drug", "subject_id",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "pharmacy_id", "drug_type", "drug", "subject_id" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : prescriptions_hadm_id_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_prescriptions_hadm_id_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_hadm_id_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_hadm_id_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      sum(Start_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug"
    from T1
  )
  select
    r."pharmacy_id", r."drug_type", r."drug",
    array_agg(distinct s."hadm_id") as hadm_id_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".prescriptions_hadm_id_history as s
  inner join (
    select
      "pharmacy_id", "drug_type", "drug",
      contradictions
    from (
      select
        Crt_Total_ts,
        "pharmacy_id", "drug_type", "drug",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "pharmacy_id", "drug_type", "drug"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."pharmacy_id" = r."pharmacy_id"
        and s."drug_type" = r."drug_type"
        and s."drug" = r."drug"
    and r.contradictions <@ s."valid_time"
  )
  group by r."pharmacy_id", r."drug_type", r."drug", r.contradictions
  having count(distinct s."hadm_id") > 1;

-- Temporal denseness view for prescriptions_hadm_id_history <-> prescriptions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_prescriptions_hadm_id_history_prescriptions_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_hadm_id_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_hadm_id_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_hadm_id_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_hadm_id_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : prescriptions_hadm_id_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_prescriptions_hadm_id_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, hadm_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug", "hadm_id"
    from "mimiciv_hosp@V@UHF".prescriptions_hadm_id_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug", "hadm_id"
    from "mimiciv_hosp@V@UHF".prescriptions_hadm_id_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug, hadm_id) as (
    select
      sum(Start_ts) over (partition by "pharmacy_id", "drug_type", "drug", "hadm_id" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "pharmacy_id", "drug_type", "drug", "hadm_id" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug", "hadm_id"
    from T1
  )
  select
    "pharmacy_id", "drug_type", "drug", "hadm_id",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "pharmacy_id", "drug_type", "drug", "hadm_id",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "pharmacy_id", "drug_type", "drug", "hadm_id" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : prescriptions_poe_id_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_prescriptions_poe_id_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_poe_id_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_poe_id_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      sum(Start_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug"
    from T1
  )
  select
    r."pharmacy_id", r."drug_type", r."drug",
    array_agg(distinct s."poe_id") as poe_id_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".prescriptions_poe_id_history as s
  inner join (
    select
      "pharmacy_id", "drug_type", "drug",
      contradictions
    from (
      select
        Crt_Total_ts,
        "pharmacy_id", "drug_type", "drug",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "pharmacy_id", "drug_type", "drug"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."pharmacy_id" = r."pharmacy_id"
        and s."drug_type" = r."drug_type"
        and s."drug" = r."drug"
    and r.contradictions <@ s."valid_time"
  )
  group by r."pharmacy_id", r."drug_type", r."drug", r.contradictions
  having count(distinct s."poe_id") > 1;

-- Temporal denseness view for prescriptions_poe_id_history <-> prescriptions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_prescriptions_poe_id_history_prescriptions_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_poe_id_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_poe_id_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_poe_id_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_poe_id_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : prescriptions_poe_id_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_prescriptions_poe_id_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, poe_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug", "poe_id"
    from "mimiciv_hosp@V@UHF".prescriptions_poe_id_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug", "poe_id"
    from "mimiciv_hosp@V@UHF".prescriptions_poe_id_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug, poe_id) as (
    select
      sum(Start_ts) over (partition by "pharmacy_id", "drug_type", "drug", "poe_id" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "pharmacy_id", "drug_type", "drug", "poe_id" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug", "poe_id"
    from T1
  )
  select
    "pharmacy_id", "drug_type", "drug", "poe_id",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "pharmacy_id", "drug_type", "drug", "poe_id",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "pharmacy_id", "drug_type", "drug", "poe_id" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : prescriptions_poe_seq_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_prescriptions_poe_seq_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_poe_seq_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_poe_seq_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      sum(Start_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug"
    from T1
  )
  select
    r."pharmacy_id", r."drug_type", r."drug",
    array_agg(distinct s."poe_seq") as poe_seq_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".prescriptions_poe_seq_history as s
  inner join (
    select
      "pharmacy_id", "drug_type", "drug",
      contradictions
    from (
      select
        Crt_Total_ts,
        "pharmacy_id", "drug_type", "drug",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "pharmacy_id", "drug_type", "drug"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."pharmacy_id" = r."pharmacy_id"
        and s."drug_type" = r."drug_type"
        and s."drug" = r."drug"
    and r.contradictions <@ s."valid_time"
  )
  group by r."pharmacy_id", r."drug_type", r."drug", r.contradictions
  having count(distinct s."poe_seq") > 1;

-- Temporal denseness view for prescriptions_poe_seq_history <-> prescriptions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_prescriptions_poe_seq_history_prescriptions_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_poe_seq_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_poe_seq_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_poe_seq_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_poe_seq_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : prescriptions_poe_seq_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_prescriptions_poe_seq_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, poe_seq) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug", "poe_seq"
    from "mimiciv_hosp@V@UHF".prescriptions_poe_seq_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug", "poe_seq"
    from "mimiciv_hosp@V@UHF".prescriptions_poe_seq_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug, poe_seq) as (
    select
      sum(Start_ts) over (partition by "pharmacy_id", "drug_type", "drug", "poe_seq" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "pharmacy_id", "drug_type", "drug", "poe_seq" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug", "poe_seq"
    from T1
  )
  select
    "pharmacy_id", "drug_type", "drug", "poe_seq",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "pharmacy_id", "drug_type", "drug", "poe_seq",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "pharmacy_id", "drug_type", "drug", "poe_seq" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : prescriptions_order_provider_id_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_prescriptions_order_provider_id_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_order_provider_id_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_order_provider_id_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      sum(Start_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug"
    from T1
  )
  select
    r."pharmacy_id", r."drug_type", r."drug",
    array_agg(distinct s."order_provider_id") as order_provider_id_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".prescriptions_order_provider_id_history as s
  inner join (
    select
      "pharmacy_id", "drug_type", "drug",
      contradictions
    from (
      select
        Crt_Total_ts,
        "pharmacy_id", "drug_type", "drug",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "pharmacy_id", "drug_type", "drug"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."pharmacy_id" = r."pharmacy_id"
        and s."drug_type" = r."drug_type"
        and s."drug" = r."drug"
    and r.contradictions <@ s."valid_time"
  )
  group by r."pharmacy_id", r."drug_type", r."drug", r.contradictions
  having count(distinct s."order_provider_id") > 1;

-- Temporal denseness view for prescriptions_order_provider_id_history <-> prescriptions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_prescriptions_order_provider_id_history_prescriptions_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_order_provider_id_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_order_provider_id_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_order_provider_id_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_order_provider_id_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : prescriptions_order_provider_id_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_prescriptions_order_provider_id_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, order_provider_id) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug", "order_provider_id"
    from "mimiciv_hosp@V@UHF".prescriptions_order_provider_id_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug", "order_provider_id"
    from "mimiciv_hosp@V@UHF".prescriptions_order_provider_id_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug, order_provider_id) as (
    select
      sum(Start_ts) over (partition by "pharmacy_id", "drug_type", "drug", "order_provider_id" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "pharmacy_id", "drug_type", "drug", "order_provider_id" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug", "order_provider_id"
    from T1
  )
  select
    "pharmacy_id", "drug_type", "drug", "order_provider_id",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "pharmacy_id", "drug_type", "drug", "order_provider_id",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "pharmacy_id", "drug_type", "drug", "order_provider_id" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : prescriptions_starttime_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_prescriptions_starttime_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_starttime_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_starttime_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      sum(Start_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug"
    from T1
  )
  select
    r."pharmacy_id", r."drug_type", r."drug",
    array_agg(distinct s."starttime") as starttime_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".prescriptions_starttime_history as s
  inner join (
    select
      "pharmacy_id", "drug_type", "drug",
      contradictions
    from (
      select
        Crt_Total_ts,
        "pharmacy_id", "drug_type", "drug",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "pharmacy_id", "drug_type", "drug"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."pharmacy_id" = r."pharmacy_id"
        and s."drug_type" = r."drug_type"
        and s."drug" = r."drug"
    and r.contradictions <@ s."valid_time"
  )
  group by r."pharmacy_id", r."drug_type", r."drug", r.contradictions
  having count(distinct s."starttime") > 1;

-- Temporal denseness view for prescriptions_starttime_history <-> prescriptions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_prescriptions_starttime_history_prescriptions_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_starttime_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_starttime_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_starttime_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_starttime_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : prescriptions_starttime_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_prescriptions_starttime_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, starttime) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug", "starttime"
    from "mimiciv_hosp@V@UHF".prescriptions_starttime_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug", "starttime"
    from "mimiciv_hosp@V@UHF".prescriptions_starttime_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug, starttime) as (
    select
      sum(Start_ts) over (partition by "pharmacy_id", "drug_type", "drug", "starttime" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "pharmacy_id", "drug_type", "drug", "starttime" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug", "starttime"
    from T1
  )
  select
    "pharmacy_id", "drug_type", "drug", "starttime",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "pharmacy_id", "drug_type", "drug", "starttime",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "pharmacy_id", "drug_type", "drug", "starttime" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : prescriptions_stoptime_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_prescriptions_stoptime_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_stoptime_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_stoptime_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      sum(Start_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug"
    from T1
  )
  select
    r."pharmacy_id", r."drug_type", r."drug",
    array_agg(distinct s."stoptime") as stoptime_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".prescriptions_stoptime_history as s
  inner join (
    select
      "pharmacy_id", "drug_type", "drug",
      contradictions
    from (
      select
        Crt_Total_ts,
        "pharmacy_id", "drug_type", "drug",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "pharmacy_id", "drug_type", "drug"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."pharmacy_id" = r."pharmacy_id"
        and s."drug_type" = r."drug_type"
        and s."drug" = r."drug"
    and r.contradictions <@ s."valid_time"
  )
  group by r."pharmacy_id", r."drug_type", r."drug", r.contradictions
  having count(distinct s."stoptime") > 1;

-- Temporal denseness view for prescriptions_stoptime_history <-> prescriptions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_prescriptions_stoptime_history_prescriptions_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_stoptime_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_stoptime_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_stoptime_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_stoptime_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : prescriptions_stoptime_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_prescriptions_stoptime_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, stoptime) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug", "stoptime"
    from "mimiciv_hosp@V@UHF".prescriptions_stoptime_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug", "stoptime"
    from "mimiciv_hosp@V@UHF".prescriptions_stoptime_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug, stoptime) as (
    select
      sum(Start_ts) over (partition by "pharmacy_id", "drug_type", "drug", "stoptime" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "pharmacy_id", "drug_type", "drug", "stoptime" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug", "stoptime"
    from T1
  )
  select
    "pharmacy_id", "drug_type", "drug", "stoptime",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "pharmacy_id", "drug_type", "drug", "stoptime",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "pharmacy_id", "drug_type", "drug", "stoptime" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : prescriptions_formulary_drug_cd_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_prescriptions_formulary_drug_cd_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_formulary_drug_cd_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_formulary_drug_cd_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      sum(Start_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug"
    from T1
  )
  select
    r."pharmacy_id", r."drug_type", r."drug",
    array_agg(distinct s."formulary_drug_cd") as formulary_drug_cd_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".prescriptions_formulary_drug_cd_history as s
  inner join (
    select
      "pharmacy_id", "drug_type", "drug",
      contradictions
    from (
      select
        Crt_Total_ts,
        "pharmacy_id", "drug_type", "drug",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "pharmacy_id", "drug_type", "drug"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."pharmacy_id" = r."pharmacy_id"
        and s."drug_type" = r."drug_type"
        and s."drug" = r."drug"
    and r.contradictions <@ s."valid_time"
  )
  group by r."pharmacy_id", r."drug_type", r."drug", r.contradictions
  having count(distinct s."formulary_drug_cd") > 1;

-- Temporal denseness view for prescriptions_formulary_drug_cd_history <-> prescriptions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_prescriptions_formulary_drug_cd_history_prescriptions_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_formulary_drug_cd_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_formulary_drug_cd_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_formulary_drug_cd_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_formulary_drug_cd_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : prescriptions_formulary_drug_cd_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_prescriptions_formulary_drug_cd_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, formulary_drug_cd) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug", "formulary_drug_cd"
    from "mimiciv_hosp@V@UHF".prescriptions_formulary_drug_cd_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug", "formulary_drug_cd"
    from "mimiciv_hosp@V@UHF".prescriptions_formulary_drug_cd_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug, formulary_drug_cd) as (
    select
      sum(Start_ts) over (partition by "pharmacy_id", "drug_type", "drug", "formulary_drug_cd" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "pharmacy_id", "drug_type", "drug", "formulary_drug_cd" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug", "formulary_drug_cd"
    from T1
  )
  select
    "pharmacy_id", "drug_type", "drug", "formulary_drug_cd",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "pharmacy_id", "drug_type", "drug", "formulary_drug_cd",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "pharmacy_id", "drug_type", "drug", "formulary_drug_cd" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : prescriptions_gsn_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_prescriptions_gsn_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_gsn_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_gsn_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      sum(Start_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug"
    from T1
  )
  select
    r."pharmacy_id", r."drug_type", r."drug",
    array_agg(distinct s."gsn") as gsn_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".prescriptions_gsn_history as s
  inner join (
    select
      "pharmacy_id", "drug_type", "drug",
      contradictions
    from (
      select
        Crt_Total_ts,
        "pharmacy_id", "drug_type", "drug",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "pharmacy_id", "drug_type", "drug"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."pharmacy_id" = r."pharmacy_id"
        and s."drug_type" = r."drug_type"
        and s."drug" = r."drug"
    and r.contradictions <@ s."valid_time"
  )
  group by r."pharmacy_id", r."drug_type", r."drug", r.contradictions
  having count(distinct s."gsn") > 1;

-- Temporal denseness view for prescriptions_gsn_history <-> prescriptions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_prescriptions_gsn_history_prescriptions_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_gsn_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_gsn_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_gsn_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_gsn_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : prescriptions_gsn_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_prescriptions_gsn_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, gsn) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug", "gsn"
    from "mimiciv_hosp@V@UHF".prescriptions_gsn_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug", "gsn"
    from "mimiciv_hosp@V@UHF".prescriptions_gsn_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug, gsn) as (
    select
      sum(Start_ts) over (partition by "pharmacy_id", "drug_type", "drug", "gsn" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "pharmacy_id", "drug_type", "drug", "gsn" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug", "gsn"
    from T1
  )
  select
    "pharmacy_id", "drug_type", "drug", "gsn",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "pharmacy_id", "drug_type", "drug", "gsn",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "pharmacy_id", "drug_type", "drug", "gsn" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : prescriptions_ndc_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_prescriptions_ndc_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_ndc_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_ndc_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      sum(Start_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug"
    from T1
  )
  select
    r."pharmacy_id", r."drug_type", r."drug",
    array_agg(distinct s."ndc") as ndc_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".prescriptions_ndc_history as s
  inner join (
    select
      "pharmacy_id", "drug_type", "drug",
      contradictions
    from (
      select
        Crt_Total_ts,
        "pharmacy_id", "drug_type", "drug",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "pharmacy_id", "drug_type", "drug"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."pharmacy_id" = r."pharmacy_id"
        and s."drug_type" = r."drug_type"
        and s."drug" = r."drug"
    and r.contradictions <@ s."valid_time"
  )
  group by r."pharmacy_id", r."drug_type", r."drug", r.contradictions
  having count(distinct s."ndc") > 1;

-- Temporal denseness view for prescriptions_ndc_history <-> prescriptions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_prescriptions_ndc_history_prescriptions_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_ndc_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_ndc_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_ndc_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_ndc_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : prescriptions_ndc_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_prescriptions_ndc_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, ndc) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug", "ndc"
    from "mimiciv_hosp@V@UHF".prescriptions_ndc_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug", "ndc"
    from "mimiciv_hosp@V@UHF".prescriptions_ndc_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug, ndc) as (
    select
      sum(Start_ts) over (partition by "pharmacy_id", "drug_type", "drug", "ndc" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "pharmacy_id", "drug_type", "drug", "ndc" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug", "ndc"
    from T1
  )
  select
    "pharmacy_id", "drug_type", "drug", "ndc",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "pharmacy_id", "drug_type", "drug", "ndc",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "pharmacy_id", "drug_type", "drug", "ndc" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : prescriptions_prod_strength_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_prescriptions_prod_strength_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_prod_strength_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_prod_strength_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      sum(Start_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug"
    from T1
  )
  select
    r."pharmacy_id", r."drug_type", r."drug",
    array_agg(distinct s."prod_strength") as prod_strength_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".prescriptions_prod_strength_history as s
  inner join (
    select
      "pharmacy_id", "drug_type", "drug",
      contradictions
    from (
      select
        Crt_Total_ts,
        "pharmacy_id", "drug_type", "drug",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "pharmacy_id", "drug_type", "drug"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."pharmacy_id" = r."pharmacy_id"
        and s."drug_type" = r."drug_type"
        and s."drug" = r."drug"
    and r.contradictions <@ s."valid_time"
  )
  group by r."pharmacy_id", r."drug_type", r."drug", r.contradictions
  having count(distinct s."prod_strength") > 1;

-- Temporal denseness view for prescriptions_prod_strength_history <-> prescriptions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_prescriptions_prod_strength_history_prescriptions_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_prod_strength_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_prod_strength_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_prod_strength_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_prod_strength_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : prescriptions_prod_strength_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_prescriptions_prod_strength_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, prod_strength) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug", "prod_strength"
    from "mimiciv_hosp@V@UHF".prescriptions_prod_strength_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug", "prod_strength"
    from "mimiciv_hosp@V@UHF".prescriptions_prod_strength_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug, prod_strength) as (
    select
      sum(Start_ts) over (partition by "pharmacy_id", "drug_type", "drug", "prod_strength" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "pharmacy_id", "drug_type", "drug", "prod_strength" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug", "prod_strength"
    from T1
  )
  select
    "pharmacy_id", "drug_type", "drug", "prod_strength",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "pharmacy_id", "drug_type", "drug", "prod_strength",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "pharmacy_id", "drug_type", "drug", "prod_strength" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : prescriptions_form_rx_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_prescriptions_form_rx_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_form_rx_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_form_rx_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      sum(Start_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug"
    from T1
  )
  select
    r."pharmacy_id", r."drug_type", r."drug",
    array_agg(distinct s."form_rx") as form_rx_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".prescriptions_form_rx_history as s
  inner join (
    select
      "pharmacy_id", "drug_type", "drug",
      contradictions
    from (
      select
        Crt_Total_ts,
        "pharmacy_id", "drug_type", "drug",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "pharmacy_id", "drug_type", "drug"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."pharmacy_id" = r."pharmacy_id"
        and s."drug_type" = r."drug_type"
        and s."drug" = r."drug"
    and r.contradictions <@ s."valid_time"
  )
  group by r."pharmacy_id", r."drug_type", r."drug", r.contradictions
  having count(distinct s."form_rx") > 1;

-- Temporal denseness view for prescriptions_form_rx_history <-> prescriptions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_prescriptions_form_rx_history_prescriptions_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_form_rx_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_form_rx_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_form_rx_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_form_rx_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : prescriptions_form_rx_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_prescriptions_form_rx_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, form_rx) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug", "form_rx"
    from "mimiciv_hosp@V@UHF".prescriptions_form_rx_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug", "form_rx"
    from "mimiciv_hosp@V@UHF".prescriptions_form_rx_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug, form_rx) as (
    select
      sum(Start_ts) over (partition by "pharmacy_id", "drug_type", "drug", "form_rx" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "pharmacy_id", "drug_type", "drug", "form_rx" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug", "form_rx"
    from T1
  )
  select
    "pharmacy_id", "drug_type", "drug", "form_rx",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "pharmacy_id", "drug_type", "drug", "form_rx",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "pharmacy_id", "drug_type", "drug", "form_rx" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : prescriptions_dose_val_rx_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_prescriptions_dose_val_rx_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_dose_val_rx_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_dose_val_rx_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      sum(Start_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug"
    from T1
  )
  select
    r."pharmacy_id", r."drug_type", r."drug",
    array_agg(distinct s."dose_val_rx") as dose_val_rx_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".prescriptions_dose_val_rx_history as s
  inner join (
    select
      "pharmacy_id", "drug_type", "drug",
      contradictions
    from (
      select
        Crt_Total_ts,
        "pharmacy_id", "drug_type", "drug",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "pharmacy_id", "drug_type", "drug"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."pharmacy_id" = r."pharmacy_id"
        and s."drug_type" = r."drug_type"
        and s."drug" = r."drug"
    and r.contradictions <@ s."valid_time"
  )
  group by r."pharmacy_id", r."drug_type", r."drug", r.contradictions
  having count(distinct s."dose_val_rx") > 1;

-- Temporal denseness view for prescriptions_dose_val_rx_history <-> prescriptions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_prescriptions_dose_val_rx_history_prescriptions_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_dose_val_rx_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_dose_val_rx_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_dose_val_rx_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_dose_val_rx_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : prescriptions_dose_val_rx_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_prescriptions_dose_val_rx_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, dose_val_rx) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug", "dose_val_rx"
    from "mimiciv_hosp@V@UHF".prescriptions_dose_val_rx_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug", "dose_val_rx"
    from "mimiciv_hosp@V@UHF".prescriptions_dose_val_rx_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug, dose_val_rx) as (
    select
      sum(Start_ts) over (partition by "pharmacy_id", "drug_type", "drug", "dose_val_rx" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "pharmacy_id", "drug_type", "drug", "dose_val_rx" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug", "dose_val_rx"
    from T1
  )
  select
    "pharmacy_id", "drug_type", "drug", "dose_val_rx",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "pharmacy_id", "drug_type", "drug", "dose_val_rx",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "pharmacy_id", "drug_type", "drug", "dose_val_rx" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : prescriptions_dose_unit_rx_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_prescriptions_dose_unit_rx_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_dose_unit_rx_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_dose_unit_rx_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      sum(Start_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug"
    from T1
  )
  select
    r."pharmacy_id", r."drug_type", r."drug",
    array_agg(distinct s."dose_unit_rx") as dose_unit_rx_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".prescriptions_dose_unit_rx_history as s
  inner join (
    select
      "pharmacy_id", "drug_type", "drug",
      contradictions
    from (
      select
        Crt_Total_ts,
        "pharmacy_id", "drug_type", "drug",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "pharmacy_id", "drug_type", "drug"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."pharmacy_id" = r."pharmacy_id"
        and s."drug_type" = r."drug_type"
        and s."drug" = r."drug"
    and r.contradictions <@ s."valid_time"
  )
  group by r."pharmacy_id", r."drug_type", r."drug", r.contradictions
  having count(distinct s."dose_unit_rx") > 1;

-- Temporal denseness view for prescriptions_dose_unit_rx_history <-> prescriptions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_prescriptions_dose_unit_rx_history_prescriptions_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_dose_unit_rx_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_dose_unit_rx_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_dose_unit_rx_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_dose_unit_rx_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : prescriptions_dose_unit_rx_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_prescriptions_dose_unit_rx_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, dose_unit_rx) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug", "dose_unit_rx"
    from "mimiciv_hosp@V@UHF".prescriptions_dose_unit_rx_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug", "dose_unit_rx"
    from "mimiciv_hosp@V@UHF".prescriptions_dose_unit_rx_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug, dose_unit_rx) as (
    select
      sum(Start_ts) over (partition by "pharmacy_id", "drug_type", "drug", "dose_unit_rx" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "pharmacy_id", "drug_type", "drug", "dose_unit_rx" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug", "dose_unit_rx"
    from T1
  )
  select
    "pharmacy_id", "drug_type", "drug", "dose_unit_rx",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "pharmacy_id", "drug_type", "drug", "dose_unit_rx",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "pharmacy_id", "drug_type", "drug", "dose_unit_rx" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : prescriptions_form_val_disp_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_prescriptions_form_val_disp_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_form_val_disp_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_form_val_disp_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      sum(Start_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug"
    from T1
  )
  select
    r."pharmacy_id", r."drug_type", r."drug",
    array_agg(distinct s."form_val_disp") as form_val_disp_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".prescriptions_form_val_disp_history as s
  inner join (
    select
      "pharmacy_id", "drug_type", "drug",
      contradictions
    from (
      select
        Crt_Total_ts,
        "pharmacy_id", "drug_type", "drug",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "pharmacy_id", "drug_type", "drug"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."pharmacy_id" = r."pharmacy_id"
        and s."drug_type" = r."drug_type"
        and s."drug" = r."drug"
    and r.contradictions <@ s."valid_time"
  )
  group by r."pharmacy_id", r."drug_type", r."drug", r.contradictions
  having count(distinct s."form_val_disp") > 1;

-- Temporal denseness view for prescriptions_form_val_disp_history <-> prescriptions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_prescriptions_form_val_disp_history_prescriptions_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_form_val_disp_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_form_val_disp_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_form_val_disp_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_form_val_disp_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : prescriptions_form_val_disp_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_prescriptions_form_val_disp_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, form_val_disp) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug", "form_val_disp"
    from "mimiciv_hosp@V@UHF".prescriptions_form_val_disp_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug", "form_val_disp"
    from "mimiciv_hosp@V@UHF".prescriptions_form_val_disp_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug, form_val_disp) as (
    select
      sum(Start_ts) over (partition by "pharmacy_id", "drug_type", "drug", "form_val_disp" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "pharmacy_id", "drug_type", "drug", "form_val_disp" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug", "form_val_disp"
    from T1
  )
  select
    "pharmacy_id", "drug_type", "drug", "form_val_disp",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "pharmacy_id", "drug_type", "drug", "form_val_disp",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "pharmacy_id", "drug_type", "drug", "form_val_disp" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : prescriptions_form_unit_disp_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_prescriptions_form_unit_disp_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_form_unit_disp_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_form_unit_disp_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      sum(Start_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug"
    from T1
  )
  select
    r."pharmacy_id", r."drug_type", r."drug",
    array_agg(distinct s."form_unit_disp") as form_unit_disp_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".prescriptions_form_unit_disp_history as s
  inner join (
    select
      "pharmacy_id", "drug_type", "drug",
      contradictions
    from (
      select
        Crt_Total_ts,
        "pharmacy_id", "drug_type", "drug",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "pharmacy_id", "drug_type", "drug"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."pharmacy_id" = r."pharmacy_id"
        and s."drug_type" = r."drug_type"
        and s."drug" = r."drug"
    and r.contradictions <@ s."valid_time"
  )
  group by r."pharmacy_id", r."drug_type", r."drug", r.contradictions
  having count(distinct s."form_unit_disp") > 1;

-- Temporal denseness view for prescriptions_form_unit_disp_history <-> prescriptions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_prescriptions_form_unit_disp_history_prescriptions_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_form_unit_disp_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_form_unit_disp_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_form_unit_disp_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_form_unit_disp_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : prescriptions_form_unit_disp_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_prescriptions_form_unit_disp_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, form_unit_disp) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug", "form_unit_disp"
    from "mimiciv_hosp@V@UHF".prescriptions_form_unit_disp_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug", "form_unit_disp"
    from "mimiciv_hosp@V@UHF".prescriptions_form_unit_disp_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug, form_unit_disp) as (
    select
      sum(Start_ts) over (partition by "pharmacy_id", "drug_type", "drug", "form_unit_disp" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "pharmacy_id", "drug_type", "drug", "form_unit_disp" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug", "form_unit_disp"
    from T1
  )
  select
    "pharmacy_id", "drug_type", "drug", "form_unit_disp",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "pharmacy_id", "drug_type", "drug", "form_unit_disp",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "pharmacy_id", "drug_type", "drug", "form_unit_disp" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : prescriptions_doses_per_24_hrs_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_prescriptions_doses_per_24_hrs_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_doses_per_24_hrs_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_doses_per_24_hrs_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      sum(Start_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug"
    from T1
  )
  select
    r."pharmacy_id", r."drug_type", r."drug",
    array_agg(distinct s."doses_per_24_hrs") as doses_per_24_hrs_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".prescriptions_doses_per_24_hrs_history as s
  inner join (
    select
      "pharmacy_id", "drug_type", "drug",
      contradictions
    from (
      select
        Crt_Total_ts,
        "pharmacy_id", "drug_type", "drug",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "pharmacy_id", "drug_type", "drug"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."pharmacy_id" = r."pharmacy_id"
        and s."drug_type" = r."drug_type"
        and s."drug" = r."drug"
    and r.contradictions <@ s."valid_time"
  )
  group by r."pharmacy_id", r."drug_type", r."drug", r.contradictions
  having count(distinct s."doses_per_24_hrs") > 1;

-- Temporal denseness view for prescriptions_doses_per_24_hrs_history <-> prescriptions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_prescriptions_doses_per_24_hrs_history_prescriptions_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_doses_per_24_hrs_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_doses_per_24_hrs_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_doses_per_24_hrs_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_doses_per_24_hrs_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : prescriptions_doses_per_24_hrs_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_prescriptions_doses_per_24_hrs_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, doses_per_24_hrs) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug", "doses_per_24_hrs"
    from "mimiciv_hosp@V@UHF".prescriptions_doses_per_24_hrs_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug", "doses_per_24_hrs"
    from "mimiciv_hosp@V@UHF".prescriptions_doses_per_24_hrs_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug, doses_per_24_hrs) as (
    select
      sum(Start_ts) over (partition by "pharmacy_id", "drug_type", "drug", "doses_per_24_hrs" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "pharmacy_id", "drug_type", "drug", "doses_per_24_hrs" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug", "doses_per_24_hrs"
    from T1
  )
  select
    "pharmacy_id", "drug_type", "drug", "doses_per_24_hrs",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "pharmacy_id", "drug_type", "drug", "doses_per_24_hrs",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "pharmacy_id", "drug_type", "drug", "doses_per_24_hrs" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : prescriptions_route_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_ConRet_prescriptions_route_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_route_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug"
    from "mimiciv_hosp@V@UHF".prescriptions_route_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug) as (
    select
      sum(Start_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "pharmacy_id", "drug_type", "drug"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug"
    from T1
  )
  select
    r."pharmacy_id", r."drug_type", r."drug",
    array_agg(distinct s."route") as route_contradictions,
    r.contradictions
  from "mimiciv_hosp@V@UHF".prescriptions_route_history as s
  inner join (
    select
      "pharmacy_id", "drug_type", "drug",
      contradictions
    from (
      select
        Crt_Total_ts,
        "pharmacy_id", "drug_type", "drug",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "pharmacy_id", "drug_type", "drug"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."pharmacy_id" = r."pharmacy_id"
        and s."drug_type" = r."drug_type"
        and s."drug" = r."drug"
    and r.contradictions <@ s."valid_time"
  )
  group by r."pharmacy_id", r."drug_type", r."drug", r.contradictions
  having count(distinct s."route") > 1;

-- Temporal denseness view for prescriptions_route_history <-> prescriptions_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_DenRet_prescriptions_route_history_prescriptions_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_route_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_route_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_route_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_route_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
      'prescriptions_history' as source
    from "mimiciv_hosp@V@UHF".prescriptions_history
  ),
  T2 as (
    select distinct
      "pharmacy_id", "drug_type", "drug",
      "valid_time",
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
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("pharmacy_id", "drug_type", "drug")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "pharmacy_id", "drug_type", "drug",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "pharmacy_id", "drug_type", "drug", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : prescriptions_route_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "mimiciv_hosp@V@UHF".WF_RedRet_prescriptions_route_history as
  with T1 (Start_ts, End_ts, ts, pharmacy_id, drug_type, drug, route) as (
    select
      1,
      0,
      lower("valid_time"),
      "pharmacy_id", "drug_type", "drug", "route"
    from "mimiciv_hosp@V@UHF".prescriptions_route_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "pharmacy_id", "drug_type", "drug", "route"
    from "mimiciv_hosp@V@UHF".prescriptions_route_history
  ),
  T2 (Crt_Total_ts, ts, pharmacy_id, drug_type, drug, route) as (
    select
      sum(Start_ts) over (partition by "pharmacy_id", "drug_type", "drug", "route" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "pharmacy_id", "drug_type", "drug", "route" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "pharmacy_id", "drug_type", "drug", "route"
    from T1
  )
  select
    "pharmacy_id", "drug_type", "drug", "route",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "pharmacy_id", "drug_type", "drug", "route",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "pharmacy_id", "drug_type", "drug", "route" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

