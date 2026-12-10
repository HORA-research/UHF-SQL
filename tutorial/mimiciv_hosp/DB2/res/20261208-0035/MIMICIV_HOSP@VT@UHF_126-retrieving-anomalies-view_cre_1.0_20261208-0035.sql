/*
-- =========================================================================== A
Schema      : MIMICIV_HOSP@VT@UHF
Creation    : 20261208-0035
Encoding    : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme  : IBM DB2 11.5
Responsable : uhf
Version     : 1.0
Status      : dev
Objet       : Create the retrieving temporal anomalies views.
  Assertion that cannot be defined directly using constraints
-- =========================================================================== A
*/

-- Temporal redundancy anomaly view for : PATIENTS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_PATIENTS_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "SUBJECT_ID"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "SUBJECT_ID"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "SUBJECT_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "SUBJECT_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "SUBJECT_ID"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "SUBJECT_ID",
        point as "valid_time_start",
        lead(point) over (
          partition by "SUBJECT_ID"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "SUBJECT_ID",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal redundancy anomaly view for : PATIENTS_GENDER_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_PATIENTS_GENDER_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "SUBJECT_ID", "GENDER"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "SUBJECT_ID", "GENDER"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "SUBJECT_ID", "GENDER"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "SUBJECT_ID", "GENDER"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "SUBJECT_ID", "GENDER"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "SUBJECT_ID", "GENDER",
        point as "valid_time_start",
        lead(point) over (
          partition by "SUBJECT_ID", "GENDER"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "SUBJECT_ID", "GENDER",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : PATIENTS_GENDER_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_PATIENTS_GENDER_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "SUBJECT_ID"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "SUBJECT_ID"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "SUBJECT_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "SUBJECT_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "SUBJECT_ID"
      from T1
    ),
    segments as
    (
      select
        "SUBJECT_ID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "SUBJECT_ID",
          point as seg_start,
          lead(point) over (
            partition by "SUBJECT_ID"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."SUBJECT_ID",
        r.seg_start,
        r.seg_end,
        cast(s."GENDER" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_history_log" as s
      inner join segments r
        on s."SUBJECT_ID" = r."SUBJECT_ID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "SUBJECT_ID",
    listagg(val, ', ') within group (order by val) as "GENDER_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "SUBJECT_ID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for PATIENTS_GENDER_history_log <-> PATIENTS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_PATIENTS_GENDER_history_log_PATIENTS_history_log as
  with boundary_points as
    (
      select "SUBJECT_ID",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_history_log"
      union
      select "SUBJECT_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_history_log"
      union
      select "SUBJECT_ID",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log"
      union
      select "SUBJECT_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log"
    ),
    segments as
    (
      select "SUBJECT_ID",
             point as seg_start,
             lead(point) over (
               partition by "SUBJECT_ID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."SUBJECT_ID",
             seg.seg_start,
             seg.seg_end,
             'PATIENTS_GENDER_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_history_log" t
        on t."SUBJECT_ID" = seg."SUBJECT_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."SUBJECT_ID",
             seg.seg_start,
             seg.seg_end,
             'PATIENTS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log" t
        on t."SUBJECT_ID" = seg."SUBJECT_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "SUBJECT_ID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "SUBJECT_ID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : PATIENTS_ANCHOR_AGE_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_PATIENTS_ANCHOR_AGE_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "SUBJECT_ID", "ANCHOR_AGE"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "SUBJECT_ID", "ANCHOR_AGE"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "SUBJECT_ID", "ANCHOR_AGE"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "SUBJECT_ID", "ANCHOR_AGE"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "SUBJECT_ID", "ANCHOR_AGE"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "SUBJECT_ID", "ANCHOR_AGE",
        point as "valid_time_start",
        lead(point) over (
          partition by "SUBJECT_ID", "ANCHOR_AGE"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "SUBJECT_ID", "ANCHOR_AGE",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : PATIENTS_ANCHOR_AGE_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_PATIENTS_ANCHOR_AGE_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "SUBJECT_ID"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "SUBJECT_ID"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "SUBJECT_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "SUBJECT_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "SUBJECT_ID"
      from T1
    ),
    segments as
    (
      select
        "SUBJECT_ID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "SUBJECT_ID",
          point as seg_start,
          lead(point) over (
            partition by "SUBJECT_ID"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."SUBJECT_ID",
        r.seg_start,
        r.seg_end,
        cast(s."ANCHOR_AGE" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_history_log" as s
      inner join segments r
        on s."SUBJECT_ID" = r."SUBJECT_ID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "SUBJECT_ID",
    listagg(val, ', ') within group (order by val) as "ANCHOR_AGE_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "SUBJECT_ID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for PATIENTS_ANCHOR_AGE_history_log <-> PATIENTS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_PATIENTS_ANCHOR_AGE_history_log_PATIENTS_history_log as
  with boundary_points as
    (
      select "SUBJECT_ID",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_history_log"
      union
      select "SUBJECT_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_history_log"
      union
      select "SUBJECT_ID",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log"
      union
      select "SUBJECT_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log"
    ),
    segments as
    (
      select "SUBJECT_ID",
             point as seg_start,
             lead(point) over (
               partition by "SUBJECT_ID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."SUBJECT_ID",
             seg.seg_start,
             seg.seg_end,
             'PATIENTS_ANCHOR_AGE_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_history_log" t
        on t."SUBJECT_ID" = seg."SUBJECT_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."SUBJECT_ID",
             seg.seg_start,
             seg.seg_end,
             'PATIENTS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log" t
        on t."SUBJECT_ID" = seg."SUBJECT_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "SUBJECT_ID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "SUBJECT_ID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : PATIENTS_ANCHOR_YEAR_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_PATIENTS_ANCHOR_YEAR_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "SUBJECT_ID", "ANCHOR_YEAR"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "SUBJECT_ID", "ANCHOR_YEAR"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "SUBJECT_ID", "ANCHOR_YEAR"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "SUBJECT_ID", "ANCHOR_YEAR"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "SUBJECT_ID", "ANCHOR_YEAR"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "SUBJECT_ID", "ANCHOR_YEAR",
        point as "valid_time_start",
        lead(point) over (
          partition by "SUBJECT_ID", "ANCHOR_YEAR"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "SUBJECT_ID", "ANCHOR_YEAR",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : PATIENTS_ANCHOR_YEAR_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_PATIENTS_ANCHOR_YEAR_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "SUBJECT_ID"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "SUBJECT_ID"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "SUBJECT_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "SUBJECT_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "SUBJECT_ID"
      from T1
    ),
    segments as
    (
      select
        "SUBJECT_ID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "SUBJECT_ID",
          point as seg_start,
          lead(point) over (
            partition by "SUBJECT_ID"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."SUBJECT_ID",
        r.seg_start,
        r.seg_end,
        cast(s."ANCHOR_YEAR" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_history_log" as s
      inner join segments r
        on s."SUBJECT_ID" = r."SUBJECT_ID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "SUBJECT_ID",
    listagg(val, ', ') within group (order by val) as "ANCHOR_YEAR_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "SUBJECT_ID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for PATIENTS_ANCHOR_YEAR_history_log <-> PATIENTS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_PATIENTS_ANCHOR_YEAR_history_log_PATIENTS_history_log as
  with boundary_points as
    (
      select "SUBJECT_ID",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_history_log"
      union
      select "SUBJECT_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_history_log"
      union
      select "SUBJECT_ID",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log"
      union
      select "SUBJECT_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log"
    ),
    segments as
    (
      select "SUBJECT_ID",
             point as seg_start,
             lead(point) over (
               partition by "SUBJECT_ID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."SUBJECT_ID",
             seg.seg_start,
             seg.seg_end,
             'PATIENTS_ANCHOR_YEAR_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_history_log" t
        on t."SUBJECT_ID" = seg."SUBJECT_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."SUBJECT_ID",
             seg.seg_start,
             seg.seg_end,
             'PATIENTS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log" t
        on t."SUBJECT_ID" = seg."SUBJECT_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "SUBJECT_ID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "SUBJECT_ID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : PATIENTS_ANCHOR_YEAR_GROUP_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_PATIENTS_ANCHOR_YEAR_GROUP_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "SUBJECT_ID", "ANCHOR_YEAR_GROUP"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "SUBJECT_ID", "ANCHOR_YEAR_GROUP"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "SUBJECT_ID", "ANCHOR_YEAR_GROUP"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "SUBJECT_ID", "ANCHOR_YEAR_GROUP"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "SUBJECT_ID", "ANCHOR_YEAR_GROUP"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "SUBJECT_ID", "ANCHOR_YEAR_GROUP",
        point as "valid_time_start",
        lead(point) over (
          partition by "SUBJECT_ID", "ANCHOR_YEAR_GROUP"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "SUBJECT_ID", "ANCHOR_YEAR_GROUP",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : PATIENTS_ANCHOR_YEAR_GROUP_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_PATIENTS_ANCHOR_YEAR_GROUP_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "SUBJECT_ID"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "SUBJECT_ID"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "SUBJECT_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "SUBJECT_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "SUBJECT_ID"
      from T1
    ),
    segments as
    (
      select
        "SUBJECT_ID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "SUBJECT_ID",
          point as seg_start,
          lead(point) over (
            partition by "SUBJECT_ID"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."SUBJECT_ID",
        r.seg_start,
        r.seg_end,
        cast(s."ANCHOR_YEAR_GROUP" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_history_log" as s
      inner join segments r
        on s."SUBJECT_ID" = r."SUBJECT_ID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "SUBJECT_ID",
    listagg(val, ', ') within group (order by val) as "ANCHOR_YEAR_GROUP_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "SUBJECT_ID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for PATIENTS_ANCHOR_YEAR_GROUP_history_log <-> PATIENTS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_PATIENTS_ANCHOR_YEAR_GROUP_history_log_PATIENTS_history_log as
  with boundary_points as
    (
      select "SUBJECT_ID",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_history_log"
      union
      select "SUBJECT_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_history_log"
      union
      select "SUBJECT_ID",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log"
      union
      select "SUBJECT_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log"
    ),
    segments as
    (
      select "SUBJECT_ID",
             point as seg_start,
             lead(point) over (
               partition by "SUBJECT_ID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."SUBJECT_ID",
             seg.seg_start,
             seg.seg_end,
             'PATIENTS_ANCHOR_YEAR_GROUP_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_history_log" t
        on t."SUBJECT_ID" = seg."SUBJECT_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."SUBJECT_ID",
             seg.seg_start,
             seg.seg_end,
             'PATIENTS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log" t
        on t."SUBJECT_ID" = seg."SUBJECT_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "SUBJECT_ID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "SUBJECT_ID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : PATIENTS_DOD_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_PATIENTS_DOD_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "SUBJECT_ID", "DOD"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "SUBJECT_ID", "DOD"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "SUBJECT_ID", "DOD"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "SUBJECT_ID", "DOD"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "SUBJECT_ID", "DOD"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "SUBJECT_ID", "DOD",
        point as "valid_time_start",
        lead(point) over (
          partition by "SUBJECT_ID", "DOD"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "SUBJECT_ID", "DOD",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : PATIENTS_DOD_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_PATIENTS_DOD_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "SUBJECT_ID"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "SUBJECT_ID"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "SUBJECT_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "SUBJECT_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "SUBJECT_ID"
      from T1
    ),
    segments as
    (
      select
        "SUBJECT_ID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "SUBJECT_ID",
          point as seg_start,
          lead(point) over (
            partition by "SUBJECT_ID"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."SUBJECT_ID",
        r.seg_start,
        r.seg_end,
        cast(s."DOD" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_history_log" as s
      inner join segments r
        on s."SUBJECT_ID" = r."SUBJECT_ID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "SUBJECT_ID",
    listagg(val, ', ') within group (order by val) as "DOD_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "SUBJECT_ID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for PATIENTS_DOD_history_log <-> PATIENTS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_PATIENTS_DOD_history_log_PATIENTS_history_log as
  with boundary_points as
    (
      select "SUBJECT_ID",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_history_log"
      union
      select "SUBJECT_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_history_log"
      union
      select "SUBJECT_ID",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log"
      union
      select "SUBJECT_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log"
    ),
    segments as
    (
      select "SUBJECT_ID",
             point as seg_start,
             lead(point) over (
               partition by "SUBJECT_ID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."SUBJECT_ID",
             seg.seg_start,
             seg.seg_end,
             'PATIENTS_DOD_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_history_log" t
        on t."SUBJECT_ID" = seg."SUBJECT_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."SUBJECT_ID",
             seg.seg_start,
             seg.seg_end,
             'PATIENTS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log" t
        on t."SUBJECT_ID" = seg."SUBJECT_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "SUBJECT_ID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "SUBJECT_ID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : ADMISSIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_ADMISSIONS_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "HADM_ID"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "HADM_ID",
        point as "valid_time_start",
        lead(point) over (
          partition by "HADM_ID"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "HADM_ID",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal redundancy anomaly view for : ADMISSIONS_SUBJECT_ID_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_ADMISSIONS_SUBJECT_ID_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID", "SUBJECT_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID", "SUBJECT_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID", "SUBJECT_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "HADM_ID", "SUBJECT_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "HADM_ID", "SUBJECT_ID"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "HADM_ID", "SUBJECT_ID",
        point as "valid_time_start",
        lead(point) over (
          partition by "HADM_ID", "SUBJECT_ID"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "HADM_ID", "SUBJECT_ID",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : ADMISSIONS_SUBJECT_ID_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_ADMISSIONS_SUBJECT_ID_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "HADM_ID"
      from T1
    ),
    segments as
    (
      select
        "HADM_ID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "HADM_ID",
          point as seg_start,
          lead(point) over (
            partition by "HADM_ID"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."HADM_ID",
        r.seg_start,
        r.seg_end,
        cast(s."SUBJECT_ID" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_history_log" as s
      inner join segments r
        on s."HADM_ID" = r."HADM_ID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "HADM_ID",
    listagg(val, ', ') within group (order by val) as "SUBJECT_ID_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "HADM_ID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for ADMISSIONS_SUBJECT_ID_history_log <-> ADMISSIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_ADMISSIONS_SUBJECT_ID_history_log_ADMISSIONS_history_log as
  with boundary_points as
    (
      select "HADM_ID",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_history_log"
      union
      select "HADM_ID",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
    ),
    segments as
    (
      select "HADM_ID",
             point as seg_start,
             lead(point) over (
               partition by "HADM_ID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_SUBJECT_ID_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "HADM_ID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "HADM_ID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : ADMISSIONS_ADMITTIME_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_ADMISSIONS_ADMITTIME_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID", "ADMITTIME"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID", "ADMITTIME"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID", "ADMITTIME"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "HADM_ID", "ADMITTIME"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "HADM_ID", "ADMITTIME"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "HADM_ID", "ADMITTIME",
        point as "valid_time_start",
        lead(point) over (
          partition by "HADM_ID", "ADMITTIME"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "HADM_ID", "ADMITTIME",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : ADMISSIONS_ADMITTIME_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_ADMISSIONS_ADMITTIME_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "HADM_ID"
      from T1
    ),
    segments as
    (
      select
        "HADM_ID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "HADM_ID",
          point as seg_start,
          lead(point) over (
            partition by "HADM_ID"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."HADM_ID",
        r.seg_start,
        r.seg_end,
        cast(s."ADMITTIME" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_history_log" as s
      inner join segments r
        on s."HADM_ID" = r."HADM_ID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "HADM_ID",
    listagg(val, ', ') within group (order by val) as "ADMITTIME_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "HADM_ID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for ADMISSIONS_ADMITTIME_history_log <-> ADMISSIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_ADMISSIONS_ADMITTIME_history_log_ADMISSIONS_history_log as
  with boundary_points as
    (
      select "HADM_ID",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_history_log"
      union
      select "HADM_ID",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
    ),
    segments as
    (
      select "HADM_ID",
             point as seg_start,
             lead(point) over (
               partition by "HADM_ID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_ADMITTIME_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "HADM_ID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "HADM_ID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : ADMISSIONS_DISCHTIME_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_ADMISSIONS_DISCHTIME_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID", "DISCHTIME"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID", "DISCHTIME"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID", "DISCHTIME"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "HADM_ID", "DISCHTIME"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "HADM_ID", "DISCHTIME"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "HADM_ID", "DISCHTIME",
        point as "valid_time_start",
        lead(point) over (
          partition by "HADM_ID", "DISCHTIME"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "HADM_ID", "DISCHTIME",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : ADMISSIONS_DISCHTIME_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_ADMISSIONS_DISCHTIME_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "HADM_ID"
      from T1
    ),
    segments as
    (
      select
        "HADM_ID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "HADM_ID",
          point as seg_start,
          lead(point) over (
            partition by "HADM_ID"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."HADM_ID",
        r.seg_start,
        r.seg_end,
        cast(s."DISCHTIME" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_history_log" as s
      inner join segments r
        on s."HADM_ID" = r."HADM_ID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "HADM_ID",
    listagg(val, ', ') within group (order by val) as "DISCHTIME_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "HADM_ID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for ADMISSIONS_DISCHTIME_history_log <-> ADMISSIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_ADMISSIONS_DISCHTIME_history_log_ADMISSIONS_history_log as
  with boundary_points as
    (
      select "HADM_ID",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_history_log"
      union
      select "HADM_ID",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
    ),
    segments as
    (
      select "HADM_ID",
             point as seg_start,
             lead(point) over (
               partition by "HADM_ID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_DISCHTIME_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "HADM_ID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "HADM_ID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : ADMISSIONS_DEATHTIME_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_ADMISSIONS_DEATHTIME_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID", "DEATHTIME"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID", "DEATHTIME"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID", "DEATHTIME"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "HADM_ID", "DEATHTIME"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "HADM_ID", "DEATHTIME"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "HADM_ID", "DEATHTIME",
        point as "valid_time_start",
        lead(point) over (
          partition by "HADM_ID", "DEATHTIME"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "HADM_ID", "DEATHTIME",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : ADMISSIONS_DEATHTIME_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_ADMISSIONS_DEATHTIME_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "HADM_ID"
      from T1
    ),
    segments as
    (
      select
        "HADM_ID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "HADM_ID",
          point as seg_start,
          lead(point) over (
            partition by "HADM_ID"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."HADM_ID",
        r.seg_start,
        r.seg_end,
        cast(s."DEATHTIME" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_history_log" as s
      inner join segments r
        on s."HADM_ID" = r."HADM_ID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "HADM_ID",
    listagg(val, ', ') within group (order by val) as "DEATHTIME_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "HADM_ID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for ADMISSIONS_DEATHTIME_history_log <-> ADMISSIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_ADMISSIONS_DEATHTIME_history_log_ADMISSIONS_history_log as
  with boundary_points as
    (
      select "HADM_ID",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_history_log"
      union
      select "HADM_ID",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
    ),
    segments as
    (
      select "HADM_ID",
             point as seg_start,
             lead(point) over (
               partition by "HADM_ID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_DEATHTIME_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "HADM_ID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "HADM_ID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : ADMISSIONS_ADMISSION_TYPE_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_ADMISSIONS_ADMISSION_TYPE_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID", "ADMISSION_TYPE"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID", "ADMISSION_TYPE"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID", "ADMISSION_TYPE"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "HADM_ID", "ADMISSION_TYPE"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "HADM_ID", "ADMISSION_TYPE"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "HADM_ID", "ADMISSION_TYPE",
        point as "valid_time_start",
        lead(point) over (
          partition by "HADM_ID", "ADMISSION_TYPE"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "HADM_ID", "ADMISSION_TYPE",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : ADMISSIONS_ADMISSION_TYPE_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_ADMISSIONS_ADMISSION_TYPE_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "HADM_ID"
      from T1
    ),
    segments as
    (
      select
        "HADM_ID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "HADM_ID",
          point as seg_start,
          lead(point) over (
            partition by "HADM_ID"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."HADM_ID",
        r.seg_start,
        r.seg_end,
        cast(s."ADMISSION_TYPE" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_history_log" as s
      inner join segments r
        on s."HADM_ID" = r."HADM_ID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "HADM_ID",
    listagg(val, ', ') within group (order by val) as "ADMISSION_TYPE_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "HADM_ID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for ADMISSIONS_ADMISSION_TYPE_history_log <-> ADMISSIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_ADMISSIONS_ADMISSION_TYPE_history_log_ADMISSIONS_history_log as
  with boundary_points as
    (
      select "HADM_ID",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_history_log"
      union
      select "HADM_ID",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
    ),
    segments as
    (
      select "HADM_ID",
             point as seg_start,
             lead(point) over (
               partition by "HADM_ID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_ADMISSION_TYPE_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "HADM_ID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "HADM_ID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : ADMISSIONS_ADMIT_PROVIDER_ID_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_ADMISSIONS_ADMIT_PROVIDER_ID_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID", "ADMIT_PROVIDER_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID", "ADMIT_PROVIDER_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID", "ADMIT_PROVIDER_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "HADM_ID", "ADMIT_PROVIDER_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "HADM_ID", "ADMIT_PROVIDER_ID"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "HADM_ID", "ADMIT_PROVIDER_ID",
        point as "valid_time_start",
        lead(point) over (
          partition by "HADM_ID", "ADMIT_PROVIDER_ID"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "HADM_ID", "ADMIT_PROVIDER_ID",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : ADMISSIONS_ADMIT_PROVIDER_ID_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_ADMISSIONS_ADMIT_PROVIDER_ID_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "HADM_ID"
      from T1
    ),
    segments as
    (
      select
        "HADM_ID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "HADM_ID",
          point as seg_start,
          lead(point) over (
            partition by "HADM_ID"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."HADM_ID",
        r.seg_start,
        r.seg_end,
        cast(s."ADMIT_PROVIDER_ID" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_history_log" as s
      inner join segments r
        on s."HADM_ID" = r."HADM_ID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "HADM_ID",
    listagg(val, ', ') within group (order by val) as "ADMIT_PROVIDER_ID_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "HADM_ID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for ADMISSIONS_ADMIT_PROVIDER_ID_history_log <-> ADMISSIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_ADMISSIONS_ADMIT_PROVIDER_ID_history_log_ADMISSIONS_history_log as
  with boundary_points as
    (
      select "HADM_ID",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_history_log"
      union
      select "HADM_ID",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
    ),
    segments as
    (
      select "HADM_ID",
             point as seg_start,
             lead(point) over (
               partition by "HADM_ID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_ADMIT_PROVIDER_ID_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "HADM_ID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "HADM_ID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : ADMISSIONS_ADMISSION_LOCATION_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_ADMISSIONS_ADMISSION_LOCATION_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID", "ADMISSION_LOCATION"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID", "ADMISSION_LOCATION"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID", "ADMISSION_LOCATION"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "HADM_ID", "ADMISSION_LOCATION"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "HADM_ID", "ADMISSION_LOCATION"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "HADM_ID", "ADMISSION_LOCATION",
        point as "valid_time_start",
        lead(point) over (
          partition by "HADM_ID", "ADMISSION_LOCATION"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "HADM_ID", "ADMISSION_LOCATION",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : ADMISSIONS_ADMISSION_LOCATION_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_ADMISSIONS_ADMISSION_LOCATION_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "HADM_ID"
      from T1
    ),
    segments as
    (
      select
        "HADM_ID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "HADM_ID",
          point as seg_start,
          lead(point) over (
            partition by "HADM_ID"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."HADM_ID",
        r.seg_start,
        r.seg_end,
        cast(s."ADMISSION_LOCATION" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_history_log" as s
      inner join segments r
        on s."HADM_ID" = r."HADM_ID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "HADM_ID",
    listagg(val, ', ') within group (order by val) as "ADMISSION_LOCATION_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "HADM_ID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for ADMISSIONS_ADMISSION_LOCATION_history_log <-> ADMISSIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_ADMISSIONS_ADMISSION_LOCATION_history_log_ADMISSIONS_history_log as
  with boundary_points as
    (
      select "HADM_ID",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_history_log"
      union
      select "HADM_ID",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
    ),
    segments as
    (
      select "HADM_ID",
             point as seg_start,
             lead(point) over (
               partition by "HADM_ID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_ADMISSION_LOCATION_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "HADM_ID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "HADM_ID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : ADMISSIONS_DISCHARGE_LOCATION_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_ADMISSIONS_DISCHARGE_LOCATION_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID", "DISCHARGE_LOCATION"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID", "DISCHARGE_LOCATION"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID", "DISCHARGE_LOCATION"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "HADM_ID", "DISCHARGE_LOCATION"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "HADM_ID", "DISCHARGE_LOCATION"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "HADM_ID", "DISCHARGE_LOCATION",
        point as "valid_time_start",
        lead(point) over (
          partition by "HADM_ID", "DISCHARGE_LOCATION"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "HADM_ID", "DISCHARGE_LOCATION",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : ADMISSIONS_DISCHARGE_LOCATION_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_ADMISSIONS_DISCHARGE_LOCATION_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "HADM_ID"
      from T1
    ),
    segments as
    (
      select
        "HADM_ID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "HADM_ID",
          point as seg_start,
          lead(point) over (
            partition by "HADM_ID"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."HADM_ID",
        r.seg_start,
        r.seg_end,
        cast(s."DISCHARGE_LOCATION" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_history_log" as s
      inner join segments r
        on s."HADM_ID" = r."HADM_ID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "HADM_ID",
    listagg(val, ', ') within group (order by val) as "DISCHARGE_LOCATION_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "HADM_ID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for ADMISSIONS_DISCHARGE_LOCATION_history_log <-> ADMISSIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_ADMISSIONS_DISCHARGE_LOCATION_history_log_ADMISSIONS_history_log as
  with boundary_points as
    (
      select "HADM_ID",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_history_log"
      union
      select "HADM_ID",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
    ),
    segments as
    (
      select "HADM_ID",
             point as seg_start,
             lead(point) over (
               partition by "HADM_ID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_DISCHARGE_LOCATION_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "HADM_ID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "HADM_ID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : ADMISSIONS_INSURANCE_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_ADMISSIONS_INSURANCE_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID", "INSURANCE"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID", "INSURANCE"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID", "INSURANCE"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "HADM_ID", "INSURANCE"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "HADM_ID", "INSURANCE"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "HADM_ID", "INSURANCE",
        point as "valid_time_start",
        lead(point) over (
          partition by "HADM_ID", "INSURANCE"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "HADM_ID", "INSURANCE",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : ADMISSIONS_INSURANCE_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_ADMISSIONS_INSURANCE_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "HADM_ID"
      from T1
    ),
    segments as
    (
      select
        "HADM_ID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "HADM_ID",
          point as seg_start,
          lead(point) over (
            partition by "HADM_ID"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."HADM_ID",
        r.seg_start,
        r.seg_end,
        cast(s."INSURANCE" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_history_log" as s
      inner join segments r
        on s."HADM_ID" = r."HADM_ID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "HADM_ID",
    listagg(val, ', ') within group (order by val) as "INSURANCE_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "HADM_ID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for ADMISSIONS_INSURANCE_history_log <-> ADMISSIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_ADMISSIONS_INSURANCE_history_log_ADMISSIONS_history_log as
  with boundary_points as
    (
      select "HADM_ID",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_history_log"
      union
      select "HADM_ID",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
    ),
    segments as
    (
      select "HADM_ID",
             point as seg_start,
             lead(point) over (
               partition by "HADM_ID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_INSURANCE_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "HADM_ID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "HADM_ID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : ADMISSIONS_LANGUAGE_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_ADMISSIONS_LANGUAGE_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID", "LANGUAGE"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID", "LANGUAGE"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID", "LANGUAGE"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "HADM_ID", "LANGUAGE"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "HADM_ID", "LANGUAGE"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "HADM_ID", "LANGUAGE",
        point as "valid_time_start",
        lead(point) over (
          partition by "HADM_ID", "LANGUAGE"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "HADM_ID", "LANGUAGE",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : ADMISSIONS_LANGUAGE_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_ADMISSIONS_LANGUAGE_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "HADM_ID"
      from T1
    ),
    segments as
    (
      select
        "HADM_ID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "HADM_ID",
          point as seg_start,
          lead(point) over (
            partition by "HADM_ID"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."HADM_ID",
        r.seg_start,
        r.seg_end,
        cast(s."LANGUAGE" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_history_log" as s
      inner join segments r
        on s."HADM_ID" = r."HADM_ID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "HADM_ID",
    listagg(val, ', ') within group (order by val) as "LANGUAGE_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "HADM_ID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for ADMISSIONS_LANGUAGE_history_log <-> ADMISSIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_ADMISSIONS_LANGUAGE_history_log_ADMISSIONS_history_log as
  with boundary_points as
    (
      select "HADM_ID",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_history_log"
      union
      select "HADM_ID",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
    ),
    segments as
    (
      select "HADM_ID",
             point as seg_start,
             lead(point) over (
               partition by "HADM_ID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_LANGUAGE_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "HADM_ID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "HADM_ID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : ADMISSIONS_MARITAL_STATUS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_ADMISSIONS_MARITAL_STATUS_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID", "MARITAL_STATUS"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID", "MARITAL_STATUS"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID", "MARITAL_STATUS"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "HADM_ID", "MARITAL_STATUS"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "HADM_ID", "MARITAL_STATUS"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "HADM_ID", "MARITAL_STATUS",
        point as "valid_time_start",
        lead(point) over (
          partition by "HADM_ID", "MARITAL_STATUS"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "HADM_ID", "MARITAL_STATUS",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : ADMISSIONS_MARITAL_STATUS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_ADMISSIONS_MARITAL_STATUS_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "HADM_ID"
      from T1
    ),
    segments as
    (
      select
        "HADM_ID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "HADM_ID",
          point as seg_start,
          lead(point) over (
            partition by "HADM_ID"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."HADM_ID",
        r.seg_start,
        r.seg_end,
        cast(s."MARITAL_STATUS" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_history_log" as s
      inner join segments r
        on s."HADM_ID" = r."HADM_ID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "HADM_ID",
    listagg(val, ', ') within group (order by val) as "MARITAL_STATUS_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "HADM_ID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for ADMISSIONS_MARITAL_STATUS_history_log <-> ADMISSIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_ADMISSIONS_MARITAL_STATUS_history_log_ADMISSIONS_history_log as
  with boundary_points as
    (
      select "HADM_ID",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_history_log"
      union
      select "HADM_ID",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
    ),
    segments as
    (
      select "HADM_ID",
             point as seg_start,
             lead(point) over (
               partition by "HADM_ID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_MARITAL_STATUS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "HADM_ID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "HADM_ID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : ADMISSIONS_RACE_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_ADMISSIONS_RACE_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID", "RACE"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID", "RACE"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID", "RACE"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "HADM_ID", "RACE"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "HADM_ID", "RACE"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "HADM_ID", "RACE",
        point as "valid_time_start",
        lead(point) over (
          partition by "HADM_ID", "RACE"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "HADM_ID", "RACE",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : ADMISSIONS_RACE_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_ADMISSIONS_RACE_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "HADM_ID"
      from T1
    ),
    segments as
    (
      select
        "HADM_ID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "HADM_ID",
          point as seg_start,
          lead(point) over (
            partition by "HADM_ID"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."HADM_ID",
        r.seg_start,
        r.seg_end,
        cast(s."RACE" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_history_log" as s
      inner join segments r
        on s."HADM_ID" = r."HADM_ID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "HADM_ID",
    listagg(val, ', ') within group (order by val) as "RACE_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "HADM_ID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for ADMISSIONS_RACE_history_log <-> ADMISSIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_ADMISSIONS_RACE_history_log_ADMISSIONS_history_log as
  with boundary_points as
    (
      select "HADM_ID",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_history_log"
      union
      select "HADM_ID",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
    ),
    segments as
    (
      select "HADM_ID",
             point as seg_start,
             lead(point) over (
               partition by "HADM_ID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_RACE_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "HADM_ID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "HADM_ID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : ADMISSIONS_EDREGTIME_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_ADMISSIONS_EDREGTIME_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID", "EDREGTIME"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID", "EDREGTIME"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID", "EDREGTIME"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "HADM_ID", "EDREGTIME"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "HADM_ID", "EDREGTIME"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "HADM_ID", "EDREGTIME",
        point as "valid_time_start",
        lead(point) over (
          partition by "HADM_ID", "EDREGTIME"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "HADM_ID", "EDREGTIME",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : ADMISSIONS_EDREGTIME_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_ADMISSIONS_EDREGTIME_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "HADM_ID"
      from T1
    ),
    segments as
    (
      select
        "HADM_ID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "HADM_ID",
          point as seg_start,
          lead(point) over (
            partition by "HADM_ID"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."HADM_ID",
        r.seg_start,
        r.seg_end,
        cast(s."EDREGTIME" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_history_log" as s
      inner join segments r
        on s."HADM_ID" = r."HADM_ID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "HADM_ID",
    listagg(val, ', ') within group (order by val) as "EDREGTIME_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "HADM_ID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for ADMISSIONS_EDREGTIME_history_log <-> ADMISSIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_ADMISSIONS_EDREGTIME_history_log_ADMISSIONS_history_log as
  with boundary_points as
    (
      select "HADM_ID",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_history_log"
      union
      select "HADM_ID",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
    ),
    segments as
    (
      select "HADM_ID",
             point as seg_start,
             lead(point) over (
               partition by "HADM_ID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_EDREGTIME_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "HADM_ID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "HADM_ID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : ADMISSIONS_EDOUTTIME_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_ADMISSIONS_EDOUTTIME_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID", "EDOUTTIME"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID", "EDOUTTIME"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID", "EDOUTTIME"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "HADM_ID", "EDOUTTIME"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "HADM_ID", "EDOUTTIME"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "HADM_ID", "EDOUTTIME",
        point as "valid_time_start",
        lead(point) over (
          partition by "HADM_ID", "EDOUTTIME"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "HADM_ID", "EDOUTTIME",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : ADMISSIONS_EDOUTTIME_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_ADMISSIONS_EDOUTTIME_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "HADM_ID"
      from T1
    ),
    segments as
    (
      select
        "HADM_ID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "HADM_ID",
          point as seg_start,
          lead(point) over (
            partition by "HADM_ID"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."HADM_ID",
        r.seg_start,
        r.seg_end,
        cast(s."EDOUTTIME" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_history_log" as s
      inner join segments r
        on s."HADM_ID" = r."HADM_ID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "HADM_ID",
    listagg(val, ', ') within group (order by val) as "EDOUTTIME_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "HADM_ID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for ADMISSIONS_EDOUTTIME_history_log <-> ADMISSIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_ADMISSIONS_EDOUTTIME_history_log_ADMISSIONS_history_log as
  with boundary_points as
    (
      select "HADM_ID",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_history_log"
      union
      select "HADM_ID",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
    ),
    segments as
    (
      select "HADM_ID",
             point as seg_start,
             lead(point) over (
               partition by "HADM_ID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_EDOUTTIME_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "HADM_ID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "HADM_ID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID", "HOSPITAL_EXPIRE_FLAG"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID", "HOSPITAL_EXPIRE_FLAG"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID", "HOSPITAL_EXPIRE_FLAG"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "HADM_ID", "HOSPITAL_EXPIRE_FLAG"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "HADM_ID", "HOSPITAL_EXPIRE_FLAG"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "HADM_ID", "HOSPITAL_EXPIRE_FLAG",
        point as "valid_time_start",
        lead(point) over (
          partition by "HADM_ID", "HOSPITAL_EXPIRE_FLAG"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "HADM_ID", "HOSPITAL_EXPIRE_FLAG",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "HADM_ID"
      from T1
    ),
    segments as
    (
      select
        "HADM_ID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "HADM_ID",
          point as seg_start,
          lead(point) over (
            partition by "HADM_ID"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."HADM_ID",
        r.seg_start,
        r.seg_end,
        cast(s."HOSPITAL_EXPIRE_FLAG" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log" as s
      inner join segments r
        on s."HADM_ID" = r."HADM_ID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "HADM_ID",
    listagg(val, ', ') within group (order by val) as "HOSPITAL_EXPIRE_FLAG_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "HADM_ID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log <-> ADMISSIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log_ADMISSIONS_history_log as
  with boundary_points as
    (
      select "HADM_ID",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log"
      union
      select "HADM_ID",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
      union
      select "HADM_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
    ),
    segments as
    (
      select "HADM_ID",
             point as seg_start,
             lead(point) over (
               partition by "HADM_ID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."HADM_ID",
             seg.seg_start,
             seg.seg_end,
             'ADMISSIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" t
        on t."HADM_ID" = seg."HADM_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "HADM_ID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "HADM_ID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : TRANSFERS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_TRANSFERS_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "TRANSFER_ID"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "TRANSFER_ID"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "TRANSFER_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "TRANSFER_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "TRANSFER_ID"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "TRANSFER_ID",
        point as "valid_time_start",
        lead(point) over (
          partition by "TRANSFER_ID"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "TRANSFER_ID",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal redundancy anomaly view for : TRANSFERS_SUBJECT_ID_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_TRANSFERS_SUBJECT_ID_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "TRANSFER_ID", "SUBJECT_ID"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "TRANSFER_ID", "SUBJECT_ID"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "TRANSFER_ID", "SUBJECT_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "TRANSFER_ID", "SUBJECT_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "TRANSFER_ID", "SUBJECT_ID"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "TRANSFER_ID", "SUBJECT_ID",
        point as "valid_time_start",
        lead(point) over (
          partition by "TRANSFER_ID", "SUBJECT_ID"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "TRANSFER_ID", "SUBJECT_ID",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : TRANSFERS_SUBJECT_ID_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_TRANSFERS_SUBJECT_ID_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "TRANSFER_ID"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "TRANSFER_ID"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "TRANSFER_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "TRANSFER_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "TRANSFER_ID"
      from T1
    ),
    segments as
    (
      select
        "TRANSFER_ID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "TRANSFER_ID",
          point as seg_start,
          lead(point) over (
            partition by "TRANSFER_ID"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."TRANSFER_ID",
        r.seg_start,
        r.seg_end,
        cast(s."SUBJECT_ID" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_history_log" as s
      inner join segments r
        on s."TRANSFER_ID" = r."TRANSFER_ID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "TRANSFER_ID",
    listagg(val, ', ') within group (order by val) as "SUBJECT_ID_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "TRANSFER_ID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for TRANSFERS_SUBJECT_ID_history_log <-> TRANSFERS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_TRANSFERS_SUBJECT_ID_history_log_TRANSFERS_history_log as
  with boundary_points as
    (
      select "TRANSFER_ID",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_history_log"
      union
      select "TRANSFER_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_history_log"
      union
      select "TRANSFER_ID",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log"
      union
      select "TRANSFER_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log"
    ),
    segments as
    (
      select "TRANSFER_ID",
             point as seg_start,
             lead(point) over (
               partition by "TRANSFER_ID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."TRANSFER_ID",
             seg.seg_start,
             seg.seg_end,
             'TRANSFERS_SUBJECT_ID_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_history_log" t
        on t."TRANSFER_ID" = seg."TRANSFER_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."TRANSFER_ID",
             seg.seg_start,
             seg.seg_end,
             'TRANSFERS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log" t
        on t."TRANSFER_ID" = seg."TRANSFER_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "TRANSFER_ID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "TRANSFER_ID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : TRANSFERS_HADM_ID_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_TRANSFERS_HADM_ID_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "TRANSFER_ID", "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "TRANSFER_ID", "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "TRANSFER_ID", "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "TRANSFER_ID", "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "TRANSFER_ID", "HADM_ID"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "TRANSFER_ID", "HADM_ID",
        point as "valid_time_start",
        lead(point) over (
          partition by "TRANSFER_ID", "HADM_ID"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "TRANSFER_ID", "HADM_ID",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : TRANSFERS_HADM_ID_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_TRANSFERS_HADM_ID_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "TRANSFER_ID"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "TRANSFER_ID"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "TRANSFER_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "TRANSFER_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "TRANSFER_ID"
      from T1
    ),
    segments as
    (
      select
        "TRANSFER_ID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "TRANSFER_ID",
          point as seg_start,
          lead(point) over (
            partition by "TRANSFER_ID"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."TRANSFER_ID",
        r.seg_start,
        r.seg_end,
        cast(s."HADM_ID" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_history_log" as s
      inner join segments r
        on s."TRANSFER_ID" = r."TRANSFER_ID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "TRANSFER_ID",
    listagg(val, ', ') within group (order by val) as "HADM_ID_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "TRANSFER_ID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for TRANSFERS_HADM_ID_history_log <-> TRANSFERS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_TRANSFERS_HADM_ID_history_log_TRANSFERS_history_log as
  with boundary_points as
    (
      select "TRANSFER_ID",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_history_log"
      union
      select "TRANSFER_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_history_log"
      union
      select "TRANSFER_ID",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log"
      union
      select "TRANSFER_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log"
    ),
    segments as
    (
      select "TRANSFER_ID",
             point as seg_start,
             lead(point) over (
               partition by "TRANSFER_ID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."TRANSFER_ID",
             seg.seg_start,
             seg.seg_end,
             'TRANSFERS_HADM_ID_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_history_log" t
        on t."TRANSFER_ID" = seg."TRANSFER_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."TRANSFER_ID",
             seg.seg_start,
             seg.seg_end,
             'TRANSFERS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log" t
        on t."TRANSFER_ID" = seg."TRANSFER_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "TRANSFER_ID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "TRANSFER_ID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : TRANSFERS_EVENTTYPE_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_TRANSFERS_EVENTTYPE_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "TRANSFER_ID", "EVENTTYPE"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "TRANSFER_ID", "EVENTTYPE"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "TRANSFER_ID", "EVENTTYPE"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "TRANSFER_ID", "EVENTTYPE"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "TRANSFER_ID", "EVENTTYPE"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "TRANSFER_ID", "EVENTTYPE",
        point as "valid_time_start",
        lead(point) over (
          partition by "TRANSFER_ID", "EVENTTYPE"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "TRANSFER_ID", "EVENTTYPE",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : TRANSFERS_EVENTTYPE_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_TRANSFERS_EVENTTYPE_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "TRANSFER_ID"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "TRANSFER_ID"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "TRANSFER_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "TRANSFER_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "TRANSFER_ID"
      from T1
    ),
    segments as
    (
      select
        "TRANSFER_ID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "TRANSFER_ID",
          point as seg_start,
          lead(point) over (
            partition by "TRANSFER_ID"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."TRANSFER_ID",
        r.seg_start,
        r.seg_end,
        cast(s."EVENTTYPE" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_history_log" as s
      inner join segments r
        on s."TRANSFER_ID" = r."TRANSFER_ID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "TRANSFER_ID",
    listagg(val, ', ') within group (order by val) as "EVENTTYPE_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "TRANSFER_ID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for TRANSFERS_EVENTTYPE_history_log <-> TRANSFERS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_TRANSFERS_EVENTTYPE_history_log_TRANSFERS_history_log as
  with boundary_points as
    (
      select "TRANSFER_ID",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_history_log"
      union
      select "TRANSFER_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_history_log"
      union
      select "TRANSFER_ID",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log"
      union
      select "TRANSFER_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log"
    ),
    segments as
    (
      select "TRANSFER_ID",
             point as seg_start,
             lead(point) over (
               partition by "TRANSFER_ID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."TRANSFER_ID",
             seg.seg_start,
             seg.seg_end,
             'TRANSFERS_EVENTTYPE_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_history_log" t
        on t."TRANSFER_ID" = seg."TRANSFER_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."TRANSFER_ID",
             seg.seg_start,
             seg.seg_end,
             'TRANSFERS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log" t
        on t."TRANSFER_ID" = seg."TRANSFER_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "TRANSFER_ID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "TRANSFER_ID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : TRANSFERS_CAREUNIT_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_TRANSFERS_CAREUNIT_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "TRANSFER_ID", "CAREUNIT"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "TRANSFER_ID", "CAREUNIT"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "TRANSFER_ID", "CAREUNIT"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "TRANSFER_ID", "CAREUNIT"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "TRANSFER_ID", "CAREUNIT"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "TRANSFER_ID", "CAREUNIT",
        point as "valid_time_start",
        lead(point) over (
          partition by "TRANSFER_ID", "CAREUNIT"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "TRANSFER_ID", "CAREUNIT",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : TRANSFERS_CAREUNIT_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_TRANSFERS_CAREUNIT_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "TRANSFER_ID"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "TRANSFER_ID"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "TRANSFER_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "TRANSFER_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "TRANSFER_ID"
      from T1
    ),
    segments as
    (
      select
        "TRANSFER_ID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "TRANSFER_ID",
          point as seg_start,
          lead(point) over (
            partition by "TRANSFER_ID"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."TRANSFER_ID",
        r.seg_start,
        r.seg_end,
        cast(s."CAREUNIT" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_history_log" as s
      inner join segments r
        on s."TRANSFER_ID" = r."TRANSFER_ID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "TRANSFER_ID",
    listagg(val, ', ') within group (order by val) as "CAREUNIT_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "TRANSFER_ID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for TRANSFERS_CAREUNIT_history_log <-> TRANSFERS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_TRANSFERS_CAREUNIT_history_log_TRANSFERS_history_log as
  with boundary_points as
    (
      select "TRANSFER_ID",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_history_log"
      union
      select "TRANSFER_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_history_log"
      union
      select "TRANSFER_ID",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log"
      union
      select "TRANSFER_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log"
    ),
    segments as
    (
      select "TRANSFER_ID",
             point as seg_start,
             lead(point) over (
               partition by "TRANSFER_ID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."TRANSFER_ID",
             seg.seg_start,
             seg.seg_end,
             'TRANSFERS_CAREUNIT_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_history_log" t
        on t."TRANSFER_ID" = seg."TRANSFER_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."TRANSFER_ID",
             seg.seg_start,
             seg.seg_end,
             'TRANSFERS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log" t
        on t."TRANSFER_ID" = seg."TRANSFER_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "TRANSFER_ID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "TRANSFER_ID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : TRANSFERS_INTIME_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_TRANSFERS_INTIME_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "TRANSFER_ID", "INTIME"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "TRANSFER_ID", "INTIME"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "TRANSFER_ID", "INTIME"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "TRANSFER_ID", "INTIME"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "TRANSFER_ID", "INTIME"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "TRANSFER_ID", "INTIME",
        point as "valid_time_start",
        lead(point) over (
          partition by "TRANSFER_ID", "INTIME"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "TRANSFER_ID", "INTIME",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : TRANSFERS_INTIME_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_TRANSFERS_INTIME_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "TRANSFER_ID"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "TRANSFER_ID"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "TRANSFER_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "TRANSFER_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "TRANSFER_ID"
      from T1
    ),
    segments as
    (
      select
        "TRANSFER_ID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "TRANSFER_ID",
          point as seg_start,
          lead(point) over (
            partition by "TRANSFER_ID"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."TRANSFER_ID",
        r.seg_start,
        r.seg_end,
        cast(s."INTIME" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_history_log" as s
      inner join segments r
        on s."TRANSFER_ID" = r."TRANSFER_ID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "TRANSFER_ID",
    listagg(val, ', ') within group (order by val) as "INTIME_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "TRANSFER_ID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for TRANSFERS_INTIME_history_log <-> TRANSFERS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_TRANSFERS_INTIME_history_log_TRANSFERS_history_log as
  with boundary_points as
    (
      select "TRANSFER_ID",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_history_log"
      union
      select "TRANSFER_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_history_log"
      union
      select "TRANSFER_ID",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log"
      union
      select "TRANSFER_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log"
    ),
    segments as
    (
      select "TRANSFER_ID",
             point as seg_start,
             lead(point) over (
               partition by "TRANSFER_ID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."TRANSFER_ID",
             seg.seg_start,
             seg.seg_end,
             'TRANSFERS_INTIME_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_history_log" t
        on t."TRANSFER_ID" = seg."TRANSFER_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."TRANSFER_ID",
             seg.seg_start,
             seg.seg_end,
             'TRANSFERS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log" t
        on t."TRANSFER_ID" = seg."TRANSFER_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "TRANSFER_ID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "TRANSFER_ID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : TRANSFERS_OUTTIME_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_TRANSFERS_OUTTIME_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "TRANSFER_ID", "OUTTIME"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "TRANSFER_ID", "OUTTIME"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "TRANSFER_ID", "OUTTIME"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "TRANSFER_ID", "OUTTIME"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "TRANSFER_ID", "OUTTIME"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "TRANSFER_ID", "OUTTIME",
        point as "valid_time_start",
        lead(point) over (
          partition by "TRANSFER_ID", "OUTTIME"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "TRANSFER_ID", "OUTTIME",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : TRANSFERS_OUTTIME_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_TRANSFERS_OUTTIME_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "TRANSFER_ID"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "TRANSFER_ID"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "TRANSFER_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "TRANSFER_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "TRANSFER_ID"
      from T1
    ),
    segments as
    (
      select
        "TRANSFER_ID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "TRANSFER_ID",
          point as seg_start,
          lead(point) over (
            partition by "TRANSFER_ID"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."TRANSFER_ID",
        r.seg_start,
        r.seg_end,
        cast(s."OUTTIME" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_history_log" as s
      inner join segments r
        on s."TRANSFER_ID" = r."TRANSFER_ID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "TRANSFER_ID",
    listagg(val, ', ') within group (order by val) as "OUTTIME_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "TRANSFER_ID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for TRANSFERS_OUTTIME_history_log <-> TRANSFERS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_TRANSFERS_OUTTIME_history_log_TRANSFERS_history_log as
  with boundary_points as
    (
      select "TRANSFER_ID",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_history_log"
      union
      select "TRANSFER_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_history_log"
      union
      select "TRANSFER_ID",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log"
      union
      select "TRANSFER_ID",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log"
    ),
    segments as
    (
      select "TRANSFER_ID",
             point as seg_start,
             lead(point) over (
               partition by "TRANSFER_ID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."TRANSFER_ID",
             seg.seg_start,
             seg.seg_end,
             'TRANSFERS_OUTTIME_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_history_log" t
        on t."TRANSFER_ID" = seg."TRANSFER_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."TRANSFER_ID",
             seg.seg_start,
             seg.seg_end,
             'TRANSFERS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log" t
        on t."TRANSFER_ID" = seg."TRANSFER_ID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "TRANSFER_ID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "TRANSFER_ID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : PRESCRIPTIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_PRESCRIPTIONS_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG",
        point as "valid_time_start",
        lead(point) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal redundancy anomaly view for : PRESCRIPTIONS_SUBJECT_ID_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_PRESCRIPTIONS_SUBJECT_ID_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "SUBJECT_ID"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "SUBJECT_ID"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "SUBJECT_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "SUBJECT_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "SUBJECT_ID"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "SUBJECT_ID",
        point as "valid_time_start",
        lead(point) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "SUBJECT_ID"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG", "SUBJECT_ID",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : PRESCRIPTIONS_SUBJECT_ID_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_PRESCRIPTIONS_SUBJECT_ID_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from T1
    ),
    segments as
    (
      select
        "PHARMACY_ID", "DRUG_TYPE", "DRUG",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "PHARMACY_ID", "DRUG_TYPE", "DRUG",
          point as seg_start,
          lead(point) over (
            partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."PHARMACY_ID", r."DRUG_TYPE", r."DRUG",
        r.seg_start,
        r.seg_end,
        cast(s."SUBJECT_ID" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_history_log" as s
      inner join segments r
        on s."PHARMACY_ID" = r."PHARMACY_ID" and s."DRUG_TYPE" = r."DRUG_TYPE" and s."DRUG" = r."DRUG"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG",
    listagg(val, ', ') within group (order by val) as "SUBJECT_ID_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for PRESCRIPTIONS_SUBJECT_ID_history_log <-> PRESCRIPTIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_PRESCRIPTIONS_SUBJECT_ID_history_log_PRESCRIPTIONS_history_log as
  with boundary_points as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
    ),
    segments as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             point as seg_start,
             lead(point) over (
               partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_SUBJECT_ID_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : PRESCRIPTIONS_HADM_ID_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_PRESCRIPTIONS_HADM_ID_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "HADM_ID"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "HADM_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "HADM_ID"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "HADM_ID",
        point as "valid_time_start",
        lead(point) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "HADM_ID"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG", "HADM_ID",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : PRESCRIPTIONS_HADM_ID_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_PRESCRIPTIONS_HADM_ID_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from T1
    ),
    segments as
    (
      select
        "PHARMACY_ID", "DRUG_TYPE", "DRUG",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "PHARMACY_ID", "DRUG_TYPE", "DRUG",
          point as seg_start,
          lead(point) over (
            partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."PHARMACY_ID", r."DRUG_TYPE", r."DRUG",
        r.seg_start,
        r.seg_end,
        cast(s."HADM_ID" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_history_log" as s
      inner join segments r
        on s."PHARMACY_ID" = r."PHARMACY_ID" and s."DRUG_TYPE" = r."DRUG_TYPE" and s."DRUG" = r."DRUG"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG",
    listagg(val, ', ') within group (order by val) as "HADM_ID_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for PRESCRIPTIONS_HADM_ID_history_log <-> PRESCRIPTIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_PRESCRIPTIONS_HADM_ID_history_log_PRESCRIPTIONS_history_log as
  with boundary_points as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
    ),
    segments as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             point as seg_start,
             lead(point) over (
               partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_HADM_ID_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : PRESCRIPTIONS_POE_ID_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_PRESCRIPTIONS_POE_ID_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_ID"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_ID"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_ID"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_ID",
        point as "valid_time_start",
        lead(point) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_ID"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_ID",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : PRESCRIPTIONS_POE_ID_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_PRESCRIPTIONS_POE_ID_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from T1
    ),
    segments as
    (
      select
        "PHARMACY_ID", "DRUG_TYPE", "DRUG",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "PHARMACY_ID", "DRUG_TYPE", "DRUG",
          point as seg_start,
          lead(point) over (
            partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."PHARMACY_ID", r."DRUG_TYPE", r."DRUG",
        r.seg_start,
        r.seg_end,
        cast(s."POE_ID" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_history_log" as s
      inner join segments r
        on s."PHARMACY_ID" = r."PHARMACY_ID" and s."DRUG_TYPE" = r."DRUG_TYPE" and s."DRUG" = r."DRUG"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG",
    listagg(val, ', ') within group (order by val) as "POE_ID_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for PRESCRIPTIONS_POE_ID_history_log <-> PRESCRIPTIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_PRESCRIPTIONS_POE_ID_history_log_PRESCRIPTIONS_history_log as
  with boundary_points as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
    ),
    segments as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             point as seg_start,
             lead(point) over (
               partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_POE_ID_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : PRESCRIPTIONS_POE_SEQ_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_PRESCRIPTIONS_POE_SEQ_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_SEQ"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_SEQ"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_SEQ"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_SEQ"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_SEQ"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_SEQ",
        point as "valid_time_start",
        lead(point) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_SEQ"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_SEQ",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : PRESCRIPTIONS_POE_SEQ_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_PRESCRIPTIONS_POE_SEQ_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from T1
    ),
    segments as
    (
      select
        "PHARMACY_ID", "DRUG_TYPE", "DRUG",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "PHARMACY_ID", "DRUG_TYPE", "DRUG",
          point as seg_start,
          lead(point) over (
            partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."PHARMACY_ID", r."DRUG_TYPE", r."DRUG",
        r.seg_start,
        r.seg_end,
        cast(s."POE_SEQ" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_history_log" as s
      inner join segments r
        on s."PHARMACY_ID" = r."PHARMACY_ID" and s."DRUG_TYPE" = r."DRUG_TYPE" and s."DRUG" = r."DRUG"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG",
    listagg(val, ', ') within group (order by val) as "POE_SEQ_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for PRESCRIPTIONS_POE_SEQ_history_log <-> PRESCRIPTIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_PRESCRIPTIONS_POE_SEQ_history_log_PRESCRIPTIONS_history_log as
  with boundary_points as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
    ),
    segments as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             point as seg_start,
             lead(point) over (
               partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_POE_SEQ_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ORDER_PROVIDER_ID"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ORDER_PROVIDER_ID"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ORDER_PROVIDER_ID"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ORDER_PROVIDER_ID"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ORDER_PROVIDER_ID"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ORDER_PROVIDER_ID",
        point as "valid_time_start",
        lead(point) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ORDER_PROVIDER_ID"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ORDER_PROVIDER_ID",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from T1
    ),
    segments as
    (
      select
        "PHARMACY_ID", "DRUG_TYPE", "DRUG",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "PHARMACY_ID", "DRUG_TYPE", "DRUG",
          point as seg_start,
          lead(point) over (
            partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."PHARMACY_ID", r."DRUG_TYPE", r."DRUG",
        r.seg_start,
        r.seg_end,
        cast(s."ORDER_PROVIDER_ID" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log" as s
      inner join segments r
        on s."PHARMACY_ID" = r."PHARMACY_ID" and s."DRUG_TYPE" = r."DRUG_TYPE" and s."DRUG" = r."DRUG"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG",
    listagg(val, ', ') within group (order by val) as "ORDER_PROVIDER_ID_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log <-> PRESCRIPTIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log_PRESCRIPTIONS_history_log as
  with boundary_points as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
    ),
    segments as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             point as seg_start,
             lead(point) over (
               partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : PRESCRIPTIONS_STARTTIME_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_PRESCRIPTIONS_STARTTIME_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STARTTIME"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STARTTIME"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STARTTIME"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STARTTIME"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STARTTIME"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STARTTIME",
        point as "valid_time_start",
        lead(point) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STARTTIME"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STARTTIME",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : PRESCRIPTIONS_STARTTIME_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_PRESCRIPTIONS_STARTTIME_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from T1
    ),
    segments as
    (
      select
        "PHARMACY_ID", "DRUG_TYPE", "DRUG",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "PHARMACY_ID", "DRUG_TYPE", "DRUG",
          point as seg_start,
          lead(point) over (
            partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."PHARMACY_ID", r."DRUG_TYPE", r."DRUG",
        r.seg_start,
        r.seg_end,
        cast(s."STARTTIME" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_history_log" as s
      inner join segments r
        on s."PHARMACY_ID" = r."PHARMACY_ID" and s."DRUG_TYPE" = r."DRUG_TYPE" and s."DRUG" = r."DRUG"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG",
    listagg(val, ', ') within group (order by val) as "STARTTIME_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for PRESCRIPTIONS_STARTTIME_history_log <-> PRESCRIPTIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_PRESCRIPTIONS_STARTTIME_history_log_PRESCRIPTIONS_history_log as
  with boundary_points as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
    ),
    segments as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             point as seg_start,
             lead(point) over (
               partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_STARTTIME_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : PRESCRIPTIONS_STOPTIME_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_PRESCRIPTIONS_STOPTIME_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STOPTIME"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STOPTIME"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STOPTIME"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STOPTIME"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STOPTIME"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STOPTIME",
        point as "valid_time_start",
        lead(point) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STOPTIME"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STOPTIME",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : PRESCRIPTIONS_STOPTIME_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_PRESCRIPTIONS_STOPTIME_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from T1
    ),
    segments as
    (
      select
        "PHARMACY_ID", "DRUG_TYPE", "DRUG",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "PHARMACY_ID", "DRUG_TYPE", "DRUG",
          point as seg_start,
          lead(point) over (
            partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."PHARMACY_ID", r."DRUG_TYPE", r."DRUG",
        r.seg_start,
        r.seg_end,
        cast(s."STOPTIME" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_history_log" as s
      inner join segments r
        on s."PHARMACY_ID" = r."PHARMACY_ID" and s."DRUG_TYPE" = r."DRUG_TYPE" and s."DRUG" = r."DRUG"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG",
    listagg(val, ', ') within group (order by val) as "STOPTIME_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for PRESCRIPTIONS_STOPTIME_history_log <-> PRESCRIPTIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_PRESCRIPTIONS_STOPTIME_history_log_PRESCRIPTIONS_history_log as
  with boundary_points as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
    ),
    segments as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             point as seg_start,
             lead(point) over (
               partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_STOPTIME_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORMULARY_DRUG_CD"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORMULARY_DRUG_CD"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORMULARY_DRUG_CD"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORMULARY_DRUG_CD"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORMULARY_DRUG_CD"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORMULARY_DRUG_CD",
        point as "valid_time_start",
        lead(point) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORMULARY_DRUG_CD"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORMULARY_DRUG_CD",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from T1
    ),
    segments as
    (
      select
        "PHARMACY_ID", "DRUG_TYPE", "DRUG",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "PHARMACY_ID", "DRUG_TYPE", "DRUG",
          point as seg_start,
          lead(point) over (
            partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."PHARMACY_ID", r."DRUG_TYPE", r."DRUG",
        r.seg_start,
        r.seg_end,
        cast(s."FORMULARY_DRUG_CD" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log" as s
      inner join segments r
        on s."PHARMACY_ID" = r."PHARMACY_ID" and s."DRUG_TYPE" = r."DRUG_TYPE" and s."DRUG" = r."DRUG"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG",
    listagg(val, ', ') within group (order by val) as "FORMULARY_DRUG_CD_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log <-> PRESCRIPTIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log_PRESCRIPTIONS_history_log as
  with boundary_points as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
    ),
    segments as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             point as seg_start,
             lead(point) over (
               partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : PRESCRIPTIONS_GSN_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_PRESCRIPTIONS_GSN_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "GSN"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "GSN"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "GSN"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "GSN"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "GSN"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "GSN",
        point as "valid_time_start",
        lead(point) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "GSN"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG", "GSN",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : PRESCRIPTIONS_GSN_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_PRESCRIPTIONS_GSN_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from T1
    ),
    segments as
    (
      select
        "PHARMACY_ID", "DRUG_TYPE", "DRUG",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "PHARMACY_ID", "DRUG_TYPE", "DRUG",
          point as seg_start,
          lead(point) over (
            partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."PHARMACY_ID", r."DRUG_TYPE", r."DRUG",
        r.seg_start,
        r.seg_end,
        cast(s."GSN" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_history_log" as s
      inner join segments r
        on s."PHARMACY_ID" = r."PHARMACY_ID" and s."DRUG_TYPE" = r."DRUG_TYPE" and s."DRUG" = r."DRUG"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG",
    listagg(val, ', ') within group (order by val) as "GSN_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for PRESCRIPTIONS_GSN_history_log <-> PRESCRIPTIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_PRESCRIPTIONS_GSN_history_log_PRESCRIPTIONS_history_log as
  with boundary_points as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
    ),
    segments as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             point as seg_start,
             lead(point) over (
               partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_GSN_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : PRESCRIPTIONS_NDC_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_PRESCRIPTIONS_NDC_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "NDC"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "NDC"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "NDC"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "NDC"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "NDC"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "NDC",
        point as "valid_time_start",
        lead(point) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "NDC"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG", "NDC",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : PRESCRIPTIONS_NDC_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_PRESCRIPTIONS_NDC_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from T1
    ),
    segments as
    (
      select
        "PHARMACY_ID", "DRUG_TYPE", "DRUG",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "PHARMACY_ID", "DRUG_TYPE", "DRUG",
          point as seg_start,
          lead(point) over (
            partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."PHARMACY_ID", r."DRUG_TYPE", r."DRUG",
        r.seg_start,
        r.seg_end,
        cast(s."NDC" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_history_log" as s
      inner join segments r
        on s."PHARMACY_ID" = r."PHARMACY_ID" and s."DRUG_TYPE" = r."DRUG_TYPE" and s."DRUG" = r."DRUG"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG",
    listagg(val, ', ') within group (order by val) as "NDC_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for PRESCRIPTIONS_NDC_history_log <-> PRESCRIPTIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_PRESCRIPTIONS_NDC_history_log_PRESCRIPTIONS_history_log as
  with boundary_points as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
    ),
    segments as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             point as seg_start,
             lead(point) over (
               partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_NDC_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : PRESCRIPTIONS_PROD_STRENGTH_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_PRESCRIPTIONS_PROD_STRENGTH_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "PROD_STRENGTH"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "PROD_STRENGTH"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "PROD_STRENGTH"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "PROD_STRENGTH"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "PROD_STRENGTH"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "PROD_STRENGTH",
        point as "valid_time_start",
        lead(point) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "PROD_STRENGTH"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG", "PROD_STRENGTH",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : PRESCRIPTIONS_PROD_STRENGTH_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_PRESCRIPTIONS_PROD_STRENGTH_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from T1
    ),
    segments as
    (
      select
        "PHARMACY_ID", "DRUG_TYPE", "DRUG",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "PHARMACY_ID", "DRUG_TYPE", "DRUG",
          point as seg_start,
          lead(point) over (
            partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."PHARMACY_ID", r."DRUG_TYPE", r."DRUG",
        r.seg_start,
        r.seg_end,
        cast(s."PROD_STRENGTH" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_history_log" as s
      inner join segments r
        on s."PHARMACY_ID" = r."PHARMACY_ID" and s."DRUG_TYPE" = r."DRUG_TYPE" and s."DRUG" = r."DRUG"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG",
    listagg(val, ', ') within group (order by val) as "PROD_STRENGTH_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for PRESCRIPTIONS_PROD_STRENGTH_history_log <-> PRESCRIPTIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_PRESCRIPTIONS_PROD_STRENGTH_history_log_PRESCRIPTIONS_history_log as
  with boundary_points as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
    ),
    segments as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             point as seg_start,
             lead(point) over (
               partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_PROD_STRENGTH_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : PRESCRIPTIONS_FORM_RX_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_PRESCRIPTIONS_FORM_RX_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_RX"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_RX"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_RX"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_RX"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_RX"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_RX",
        point as "valid_time_start",
        lead(point) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_RX"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_RX",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : PRESCRIPTIONS_FORM_RX_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_PRESCRIPTIONS_FORM_RX_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from T1
    ),
    segments as
    (
      select
        "PHARMACY_ID", "DRUG_TYPE", "DRUG",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "PHARMACY_ID", "DRUG_TYPE", "DRUG",
          point as seg_start,
          lead(point) over (
            partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."PHARMACY_ID", r."DRUG_TYPE", r."DRUG",
        r.seg_start,
        r.seg_end,
        cast(s."FORM_RX" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_history_log" as s
      inner join segments r
        on s."PHARMACY_ID" = r."PHARMACY_ID" and s."DRUG_TYPE" = r."DRUG_TYPE" and s."DRUG" = r."DRUG"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG",
    listagg(val, ', ') within group (order by val) as "FORM_RX_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for PRESCRIPTIONS_FORM_RX_history_log <-> PRESCRIPTIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_PRESCRIPTIONS_FORM_RX_history_log_PRESCRIPTIONS_history_log as
  with boundary_points as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
    ),
    segments as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             point as seg_start,
             lead(point) over (
               partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_FORM_RX_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : PRESCRIPTIONS_DOSE_VAL_RX_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_PRESCRIPTIONS_DOSE_VAL_RX_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_VAL_RX"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_VAL_RX"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_VAL_RX"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_VAL_RX"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_VAL_RX"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_VAL_RX",
        point as "valid_time_start",
        lead(point) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_VAL_RX"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_VAL_RX",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : PRESCRIPTIONS_DOSE_VAL_RX_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_PRESCRIPTIONS_DOSE_VAL_RX_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from T1
    ),
    segments as
    (
      select
        "PHARMACY_ID", "DRUG_TYPE", "DRUG",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "PHARMACY_ID", "DRUG_TYPE", "DRUG",
          point as seg_start,
          lead(point) over (
            partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."PHARMACY_ID", r."DRUG_TYPE", r."DRUG",
        r.seg_start,
        r.seg_end,
        cast(s."DOSE_VAL_RX" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_history_log" as s
      inner join segments r
        on s."PHARMACY_ID" = r."PHARMACY_ID" and s."DRUG_TYPE" = r."DRUG_TYPE" and s."DRUG" = r."DRUG"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG",
    listagg(val, ', ') within group (order by val) as "DOSE_VAL_RX_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for PRESCRIPTIONS_DOSE_VAL_RX_history_log <-> PRESCRIPTIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_PRESCRIPTIONS_DOSE_VAL_RX_history_log_PRESCRIPTIONS_history_log as
  with boundary_points as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
    ),
    segments as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             point as seg_start,
             lead(point) over (
               partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_DOSE_VAL_RX_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : PRESCRIPTIONS_DOSE_UNIT_RX_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_PRESCRIPTIONS_DOSE_UNIT_RX_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_UNIT_RX"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_UNIT_RX"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_UNIT_RX"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_UNIT_RX"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_UNIT_RX"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_UNIT_RX",
        point as "valid_time_start",
        lead(point) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_UNIT_RX"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_UNIT_RX",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : PRESCRIPTIONS_DOSE_UNIT_RX_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_PRESCRIPTIONS_DOSE_UNIT_RX_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from T1
    ),
    segments as
    (
      select
        "PHARMACY_ID", "DRUG_TYPE", "DRUG",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "PHARMACY_ID", "DRUG_TYPE", "DRUG",
          point as seg_start,
          lead(point) over (
            partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."PHARMACY_ID", r."DRUG_TYPE", r."DRUG",
        r.seg_start,
        r.seg_end,
        cast(s."DOSE_UNIT_RX" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_history_log" as s
      inner join segments r
        on s."PHARMACY_ID" = r."PHARMACY_ID" and s."DRUG_TYPE" = r."DRUG_TYPE" and s."DRUG" = r."DRUG"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG",
    listagg(val, ', ') within group (order by val) as "DOSE_UNIT_RX_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for PRESCRIPTIONS_DOSE_UNIT_RX_history_log <-> PRESCRIPTIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_PRESCRIPTIONS_DOSE_UNIT_RX_history_log_PRESCRIPTIONS_history_log as
  with boundary_points as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
    ),
    segments as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             point as seg_start,
             lead(point) over (
               partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_DOSE_UNIT_RX_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : PRESCRIPTIONS_FORM_VAL_DISP_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_PRESCRIPTIONS_FORM_VAL_DISP_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_VAL_DISP"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_VAL_DISP"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_VAL_DISP"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_VAL_DISP"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_VAL_DISP"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_VAL_DISP",
        point as "valid_time_start",
        lead(point) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_VAL_DISP"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_VAL_DISP",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : PRESCRIPTIONS_FORM_VAL_DISP_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_PRESCRIPTIONS_FORM_VAL_DISP_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from T1
    ),
    segments as
    (
      select
        "PHARMACY_ID", "DRUG_TYPE", "DRUG",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "PHARMACY_ID", "DRUG_TYPE", "DRUG",
          point as seg_start,
          lead(point) over (
            partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."PHARMACY_ID", r."DRUG_TYPE", r."DRUG",
        r.seg_start,
        r.seg_end,
        cast(s."FORM_VAL_DISP" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_history_log" as s
      inner join segments r
        on s."PHARMACY_ID" = r."PHARMACY_ID" and s."DRUG_TYPE" = r."DRUG_TYPE" and s."DRUG" = r."DRUG"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG",
    listagg(val, ', ') within group (order by val) as "FORM_VAL_DISP_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for PRESCRIPTIONS_FORM_VAL_DISP_history_log <-> PRESCRIPTIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_PRESCRIPTIONS_FORM_VAL_DISP_history_log_PRESCRIPTIONS_history_log as
  with boundary_points as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
    ),
    segments as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             point as seg_start,
             lead(point) over (
               partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_FORM_VAL_DISP_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : PRESCRIPTIONS_FORM_UNIT_DISP_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_PRESCRIPTIONS_FORM_UNIT_DISP_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_UNIT_DISP"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_UNIT_DISP"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_UNIT_DISP"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_UNIT_DISP"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_UNIT_DISP"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_UNIT_DISP",
        point as "valid_time_start",
        lead(point) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_UNIT_DISP"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_UNIT_DISP",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : PRESCRIPTIONS_FORM_UNIT_DISP_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_PRESCRIPTIONS_FORM_UNIT_DISP_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from T1
    ),
    segments as
    (
      select
        "PHARMACY_ID", "DRUG_TYPE", "DRUG",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "PHARMACY_ID", "DRUG_TYPE", "DRUG",
          point as seg_start,
          lead(point) over (
            partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."PHARMACY_ID", r."DRUG_TYPE", r."DRUG",
        r.seg_start,
        r.seg_end,
        cast(s."FORM_UNIT_DISP" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_history_log" as s
      inner join segments r
        on s."PHARMACY_ID" = r."PHARMACY_ID" and s."DRUG_TYPE" = r."DRUG_TYPE" and s."DRUG" = r."DRUG"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG",
    listagg(val, ', ') within group (order by val) as "FORM_UNIT_DISP_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for PRESCRIPTIONS_FORM_UNIT_DISP_history_log <-> PRESCRIPTIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_PRESCRIPTIONS_FORM_UNIT_DISP_history_log_PRESCRIPTIONS_history_log as
  with boundary_points as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
    ),
    segments as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             point as seg_start,
             lead(point) over (
               partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_FORM_UNIT_DISP_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : PRESCRIPTIONS_DOSES_PER_24_HRS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_PRESCRIPTIONS_DOSES_PER_24_HRS_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSES_PER_24_HRS"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSES_PER_24_HRS"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSES_PER_24_HRS"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSES_PER_24_HRS"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSES_PER_24_HRS"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSES_PER_24_HRS",
        point as "valid_time_start",
        lead(point) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSES_PER_24_HRS"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSES_PER_24_HRS",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : PRESCRIPTIONS_DOSES_PER_24_HRS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_PRESCRIPTIONS_DOSES_PER_24_HRS_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from T1
    ),
    segments as
    (
      select
        "PHARMACY_ID", "DRUG_TYPE", "DRUG",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "PHARMACY_ID", "DRUG_TYPE", "DRUG",
          point as seg_start,
          lead(point) over (
            partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."PHARMACY_ID", r."DRUG_TYPE", r."DRUG",
        r.seg_start,
        r.seg_end,
        cast(s."DOSES_PER_24_HRS" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_history_log" as s
      inner join segments r
        on s."PHARMACY_ID" = r."PHARMACY_ID" and s."DRUG_TYPE" = r."DRUG_TYPE" and s."DRUG" = r."DRUG"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG",
    listagg(val, ', ') within group (order by val) as "DOSES_PER_24_HRS_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for PRESCRIPTIONS_DOSES_PER_24_HRS_history_log <-> PRESCRIPTIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_PRESCRIPTIONS_DOSES_PER_24_HRS_history_log_PRESCRIPTIONS_history_log as
  with boundary_points as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
    ),
    segments as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             point as seg_start,
             lead(point) over (
               partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_DOSES_PER_24_HRS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : PRESCRIPTIONS_ROUTE_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_RedRet_PRESCRIPTIONS_ROUTE_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ROUTE"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ROUTE"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ROUTE"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ROUTE"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ROUTE"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ROUTE",
        point as "valid_time_start",
        lead(point) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ROUTE"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ROUTE",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : PRESCRIPTIONS_ROUTE_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_ConRet_PRESCRIPTIONS_ROUTE_history_log as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_history_log"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_history_log"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "PHARMACY_ID", "DRUG_TYPE", "DRUG"
      from T1
    ),
    segments as
    (
      select
        "PHARMACY_ID", "DRUG_TYPE", "DRUG",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "PHARMACY_ID", "DRUG_TYPE", "DRUG",
          point as seg_start,
          lead(point) over (
            partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
            order by point, end_flag
          ) as seg_end
        from T2
      ) tt
      where crt_total > 0
        and seg_end is not null
        and seg_start < seg_end
    ),
    segment_values as
    (
      select distinct
        r."PHARMACY_ID", r."DRUG_TYPE", r."DRUG",
        r.seg_start,
        r.seg_end,
        cast(s."ROUTE" as varchar(254)) as val
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_history_log" as s
      inner join segments r
        on s."PHARMACY_ID" = r."PHARMACY_ID" and s."DRUG_TYPE" = r."DRUG_TYPE" and s."DRUG" = r."DRUG"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "PHARMACY_ID", "DRUG_TYPE", "DRUG",
    listagg(val, ', ') within group (order by val) as "ROUTE_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for PRESCRIPTIONS_ROUTE_history_log <-> PRESCRIPTIONS_history_log
create or replace view "MIMICIV_HOSP@VT@UHF".WF_DenRet_PRESCRIPTIONS_ROUTE_history_log_PRESCRIPTIONS_history_log as
  with boundary_points as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start" as point
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
    ),
    segments as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             point as seg_start,
             lead(point) over (
               partition by "PHARMACY_ID", "DRUG_TYPE", "DRUG"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_ROUTE_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."PHARMACY_ID", seg."DRUG_TYPE", seg."DRUG",
             seg.seg_start,
             seg.seg_end,
             'PRESCRIPTIONS_history_log' as source
      from segments seg
      inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" t
        on t."PHARMACY_ID" = seg."PHARMACY_ID" and t."DRUG_TYPE" = seg."DRUG_TYPE" and t."DRUG" = seg."DRUG"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "PHARMACY_ID", "DRUG_TYPE", "DRUG", seg_start, seg_end having count(*) = 1;

