/*
-- =========================================================================== A
Schema      : JOCONDE@V@UHF
Creation    : 20261223-1258
Encoding    : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme  : IBM DB2 11.5
Responsable : uhf
Version     : 1.0
Status      : dev
Objet       : Create the retrieving temporal anomalies views.
  Assertion that cannot be defined directly using constraints
-- =========================================================================== A
*/

-- Temporal redundancy anomaly view for : ARTWORK_history
create or replace view "JOCONDE@V@UHF".WF_RedRet_ARTWORK_history as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "ARTID"
      from "JOCONDE@V@UHF"."ARTWORK_history"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "ARTID"
      from "JOCONDE@V@UHF"."ARTWORK_history"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "ARTID"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "ARTID"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "ARTID"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "ARTID",
        point as "valid_time_start",
        lead(point) over (
          partition by "ARTID"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "ARTID",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal redundancy anomaly view for : ARTWORK_TITLE_history
create or replace view "JOCONDE@V@UHF".WF_RedRet_ARTWORK_TITLE_history as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "ARTID", "TITLE"
      from "JOCONDE@V@UHF"."ARTWORK_TITLE_history"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "ARTID", "TITLE"
      from "JOCONDE@V@UHF"."ARTWORK_TITLE_history"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "ARTID", "TITLE"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "ARTID", "TITLE"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "ARTID", "TITLE"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "ARTID", "TITLE",
        point as "valid_time_start",
        lead(point) over (
          partition by "ARTID", "TITLE"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "ARTID", "TITLE",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : ARTWORK_TITLE_history
create or replace view "JOCONDE@V@UHF".WF_ConRet_ARTWORK_TITLE_history as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "ARTID"
      from "JOCONDE@V@UHF"."ARTWORK_TITLE_history"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "ARTID"
      from "JOCONDE@V@UHF"."ARTWORK_TITLE_history"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "ARTID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "ARTID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "ARTID"
      from T1
    ),
    segments as
    (
      select
        "ARTID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "ARTID",
          point as seg_start,
          lead(point) over (
            partition by "ARTID"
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
        r."ARTID",
        r.seg_start,
        r.seg_end,
        cast(s."TITLE" as varchar(254)) as val
      from "JOCONDE@V@UHF"."ARTWORK_TITLE_history" as s
      inner join segments r
        on s."ARTID" = r."ARTID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "ARTID",
    listagg(val, ', ') within group (order by val) as "TITLE_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "ARTID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for ARTWORK_TITLE_history <-> ARTWORK_history
create or replace view "JOCONDE@V@UHF".WF_DenRet_ARTWORK_TITLE_history_ARTWORK_history as
  with boundary_points as
    (
      select "ARTID",
             "valid_time_start" as point
      from "JOCONDE@V@UHF"."ARTWORK_TITLE_history"
      union
      select "ARTID",
             "valid_time_end"
      from "JOCONDE@V@UHF"."ARTWORK_TITLE_history"
      union
      select "ARTID",
             "valid_time_start"
      from "JOCONDE@V@UHF"."ARTWORK_history"
      union
      select "ARTID",
             "valid_time_end"
      from "JOCONDE@V@UHF"."ARTWORK_history"
    ),
    segments as
    (
      select "ARTID",
             point as seg_start,
             lead(point) over (
               partition by "ARTID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."ARTID",
             seg.seg_start,
             seg.seg_end,
             'ARTWORK_TITLE_history' as source
      from segments seg
      inner join "JOCONDE@V@UHF"."ARTWORK_TITLE_history" t
        on t."ARTID" = seg."ARTID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."ARTID",
             seg.seg_start,
             seg.seg_end,
             'ARTWORK_history' as source
      from segments seg
      inner join "JOCONDE@V@UHF"."ARTWORK_history" t
        on t."ARTID" = seg."ARTID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "ARTID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "ARTID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : ARTLOCATION_history
create or replace view "JOCONDE@V@UHF".WF_RedRet_ARTLOCATION_history as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "ARTID"
      from "JOCONDE@V@UHF"."ARTLOCATION_history"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "ARTID"
      from "JOCONDE@V@UHF"."ARTLOCATION_history"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "ARTID"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "ARTID"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "ARTID"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "ARTID",
        point as "valid_time_start",
        lead(point) over (
          partition by "ARTID"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "ARTID",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal redundancy anomaly view for : ARTLOCATION_SITE_history
create or replace view "JOCONDE@V@UHF".WF_RedRet_ARTLOCATION_SITE_history as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "ARTID", "SITE"
      from "JOCONDE@V@UHF"."ARTLOCATION_SITE_history"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "ARTID", "SITE"
      from "JOCONDE@V@UHF"."ARTLOCATION_SITE_history"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "ARTID", "SITE"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "ARTID", "SITE"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "ARTID", "SITE"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "ARTID", "SITE",
        point as "valid_time_start",
        lead(point) over (
          partition by "ARTID", "SITE"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "ARTID", "SITE",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : ARTLOCATION_SITE_history
create or replace view "JOCONDE@V@UHF".WF_ConRet_ARTLOCATION_SITE_history as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "ARTID"
      from "JOCONDE@V@UHF"."ARTLOCATION_SITE_history"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "ARTID"
      from "JOCONDE@V@UHF"."ARTLOCATION_SITE_history"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "ARTID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "ARTID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "ARTID"
      from T1
    ),
    segments as
    (
      select
        "ARTID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "ARTID",
          point as seg_start,
          lead(point) over (
            partition by "ARTID"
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
        r."ARTID",
        r.seg_start,
        r.seg_end,
        cast(s."SITE" as varchar(254)) as val
      from "JOCONDE@V@UHF"."ARTLOCATION_SITE_history" as s
      inner join segments r
        on s."ARTID" = r."ARTID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "ARTID",
    listagg(val, ', ') within group (order by val) as "SITE_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "ARTID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for ARTLOCATION_SITE_history <-> ARTLOCATION_history
create or replace view "JOCONDE@V@UHF".WF_DenRet_ARTLOCATION_SITE_history_ARTLOCATION_history as
  with boundary_points as
    (
      select "ARTID",
             "valid_time_start" as point
      from "JOCONDE@V@UHF"."ARTLOCATION_SITE_history"
      union
      select "ARTID",
             "valid_time_end"
      from "JOCONDE@V@UHF"."ARTLOCATION_SITE_history"
      union
      select "ARTID",
             "valid_time_start"
      from "JOCONDE@V@UHF"."ARTLOCATION_history"
      union
      select "ARTID",
             "valid_time_end"
      from "JOCONDE@V@UHF"."ARTLOCATION_history"
    ),
    segments as
    (
      select "ARTID",
             point as seg_start,
             lead(point) over (
               partition by "ARTID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."ARTID",
             seg.seg_start,
             seg.seg_end,
             'ARTLOCATION_SITE_history' as source
      from segments seg
      inner join "JOCONDE@V@UHF"."ARTLOCATION_SITE_history" t
        on t."ARTID" = seg."ARTID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."ARTID",
             seg.seg_start,
             seg.seg_end,
             'ARTLOCATION_history' as source
      from segments seg
      inner join "JOCONDE@V@UHF"."ARTLOCATION_history" t
        on t."ARTID" = seg."ARTID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "ARTID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "ARTID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : ARTLOCATION_CITY_history
create or replace view "JOCONDE@V@UHF".WF_RedRet_ARTLOCATION_CITY_history as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "ARTID", "CITY"
      from "JOCONDE@V@UHF"."ARTLOCATION_CITY_history"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "ARTID", "CITY"
      from "JOCONDE@V@UHF"."ARTLOCATION_CITY_history"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "ARTID", "CITY"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "ARTID", "CITY"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "ARTID", "CITY"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "ARTID", "CITY",
        point as "valid_time_start",
        lead(point) over (
          partition by "ARTID", "CITY"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "ARTID", "CITY",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : ARTLOCATION_CITY_history
create or replace view "JOCONDE@V@UHF".WF_ConRet_ARTLOCATION_CITY_history as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "ARTID"
      from "JOCONDE@V@UHF"."ARTLOCATION_CITY_history"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "ARTID"
      from "JOCONDE@V@UHF"."ARTLOCATION_CITY_history"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "ARTID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "ARTID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "ARTID"
      from T1
    ),
    segments as
    (
      select
        "ARTID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "ARTID",
          point as seg_start,
          lead(point) over (
            partition by "ARTID"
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
        r."ARTID",
        r.seg_start,
        r.seg_end,
        cast(s."CITY" as varchar(254)) as val
      from "JOCONDE@V@UHF"."ARTLOCATION_CITY_history" as s
      inner join segments r
        on s."ARTID" = r."ARTID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "ARTID",
    listagg(val, ', ') within group (order by val) as "CITY_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "ARTID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for ARTLOCATION_CITY_history <-> ARTLOCATION_history
create or replace view "JOCONDE@V@UHF".WF_DenRet_ARTLOCATION_CITY_history_ARTLOCATION_history as
  with boundary_points as
    (
      select "ARTID",
             "valid_time_start" as point
      from "JOCONDE@V@UHF"."ARTLOCATION_CITY_history"
      union
      select "ARTID",
             "valid_time_end"
      from "JOCONDE@V@UHF"."ARTLOCATION_CITY_history"
      union
      select "ARTID",
             "valid_time_start"
      from "JOCONDE@V@UHF"."ARTLOCATION_history"
      union
      select "ARTID",
             "valid_time_end"
      from "JOCONDE@V@UHF"."ARTLOCATION_history"
    ),
    segments as
    (
      select "ARTID",
             point as seg_start,
             lead(point) over (
               partition by "ARTID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."ARTID",
             seg.seg_start,
             seg.seg_end,
             'ARTLOCATION_CITY_history' as source
      from segments seg
      inner join "JOCONDE@V@UHF"."ARTLOCATION_CITY_history" t
        on t."ARTID" = seg."ARTID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."ARTID",
             seg.seg_start,
             seg.seg_end,
             'ARTLOCATION_history' as source
      from segments seg
      inner join "JOCONDE@V@UHF"."ARTLOCATION_history" t
        on t."ARTID" = seg."ARTID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "ARTID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "ARTID", seg_start, seg_end having count(*) = 1;

-- Temporal redundancy anomaly view for : ARTOWNER_history
create or replace view "JOCONDE@V@UHF".WF_RedRet_ARTOWNER_history as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "ARTID"
      from "JOCONDE@V@UHF"."ARTOWNER_history"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "ARTID"
      from "JOCONDE@V@UHF"."ARTOWNER_history"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "ARTID"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "ARTID"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "ARTID"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "ARTID",
        point as "valid_time_start",
        lead(point) over (
          partition by "ARTID"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "ARTID",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal redundancy anomaly view for : ARTOWNER_NAME_history
create or replace view "JOCONDE@V@UHF".WF_RedRet_ARTOWNER_NAME_history as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "ARTID", "NAME"
      from "JOCONDE@V@UHF"."ARTOWNER_NAME_history"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "ARTID", "NAME"
      from "JOCONDE@V@UHF"."ARTOWNER_NAME_history"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "ARTID", "NAME"
          order by point, end_flag
          rows unbounded preceding
        )
        -
        sum(end_flag) over (
          partition by "ARTID", "NAME"
          order by point, end_flag
          rows unbounded preceding
        ) as coverage_count,
        point,
        end_flag,
        "ARTID", "NAME"
      from T1
    ),
    segments as
    (
      select
        coverage_count,
        "ARTID", "NAME",
        point as "valid_time_start",
        lead(point) over (
          partition by "ARTID", "NAME"
          order by point, end_flag
        ) as "valid_time_end"
      from T2
    )
  select
    "ARTID", "NAME",
    "valid_time_start",
    "valid_time_end",
    coverage_count as "duplicate_count"
  from segments
  where coverage_count > 1
    and "valid_time_end" is not null
    and "valid_time_start" < "valid_time_end";

-- Temporal contradiction anomaly view for : ARTOWNER_NAME_history
create or replace view "JOCONDE@V@UHF".WF_ConRet_ARTOWNER_NAME_history as
  with T1 as
    (
      select
        1 as start_flag,
        0 as end_flag,
        "valid_time_start" as point,
        "ARTID"
      from "JOCONDE@V@UHF"."ARTOWNER_NAME_history"
      union all
      select
        0 as start_flag,
        1 as end_flag,
        "valid_time_end" as point,
        "ARTID"
      from "JOCONDE@V@UHF"."ARTOWNER_NAME_history"
    ),
    T2 as
    (
      select
        sum(start_flag) over (
          partition by "ARTID"
          order by point, end_flag
          rows unbounded preceding
        )
        - sum(end_flag) over (
          partition by "ARTID"
          order by point, end_flag
          rows unbounded preceding
        ) as crt_total,
        point,
        end_flag,
        "ARTID"
      from T1
    ),
    segments as
    (
      select
        "ARTID",
        seg_start,
        seg_end
      from (
        select
          crt_total,
          "ARTID",
          point as seg_start,
          lead(point) over (
            partition by "ARTID"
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
        r."ARTID",
        r.seg_start,
        r.seg_end,
        cast(s."NAME" as varchar(254)) as val
      from "JOCONDE@V@UHF"."ARTOWNER_NAME_history" as s
      inner join segments r
        on s."ARTID" = r."ARTID"
       and s."valid_time_start" <= r.seg_start
       and s."valid_time_end" >= r.seg_end
    )
  select
    "ARTID",
    listagg(val, ', ') within group (order by val) as "NAME_contradictions",
    seg_start as "contradictions_start",
    seg_end as "contradictions_end"
  from segment_values
  group by "ARTID", seg_start, seg_end having count(*) > 1;

-- Temporal denseness view for ARTOWNER_NAME_history <-> ARTOWNER_history
create or replace view "JOCONDE@V@UHF".WF_DenRet_ARTOWNER_NAME_history_ARTOWNER_history as
  with boundary_points as
    (
      select "ARTID",
             "valid_time_start" as point
      from "JOCONDE@V@UHF"."ARTOWNER_NAME_history"
      union
      select "ARTID",
             "valid_time_end"
      from "JOCONDE@V@UHF"."ARTOWNER_NAME_history"
      union
      select "ARTID",
             "valid_time_start"
      from "JOCONDE@V@UHF"."ARTOWNER_history"
      union
      select "ARTID",
             "valid_time_end"
      from "JOCONDE@V@UHF"."ARTOWNER_history"
    ),
    segments as
    (
      select "ARTID",
             point as seg_start,
             lead(point) over (
               partition by "ARTID"
               order by point
             ) as seg_end
      from boundary_points
    ),
    covered as
    (
      select seg."ARTID",
             seg.seg_start,
             seg.seg_end,
             'ARTOWNER_NAME_history' as source
      from segments seg
      inner join "JOCONDE@V@UHF"."ARTOWNER_NAME_history" t
        on t."ARTID" = seg."ARTID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
      union
      select seg."ARTID",
             seg.seg_start,
             seg.seg_end,
             'ARTOWNER_history' as source
      from segments seg
      inner join "JOCONDE@V@UHF"."ARTOWNER_history" t
        on t."ARTID" = seg."ARTID"
       and t."valid_time_start" <= seg.seg_start
       and t."valid_time_end" >= seg.seg_end
      where seg.seg_end is not null
    )
  select "ARTID",
         seg_start as "valid_time_start",
         seg_end as "valid_time_end",
         listagg(source, ', ') within group (order by source) as sources
  from covered
  group by "ARTID", seg_start, seg_end having count(*) = 1;

