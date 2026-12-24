/*
-- =========================================================================== A
Schema     : joconde@V@UHF
Creation   : 20261223-1239
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : PostgreSQL 17
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create the retrieving temporal anomalies views.
  Assertion that cannot be defined directly using constraints
-- =========================================================================== A
*/

-- Temporal redundancy view for : artwork_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "joconde@V@UHF".WF_RedRet_artwork_history as
  with T1 (Start_ts, End_ts, ts, artid) as (
    select
      1,
      0,
      lower("valid_time"),
      "artid"
    from "joconde@V@UHF".artwork_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "artid"
    from "joconde@V@UHF".artwork_history
  ),
  T2 (Crt_Total_ts, ts, artid) as (
    select
      sum(Start_ts) over (partition by "artid" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "artid" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "artid"
    from T1
  )
  select
    "artid",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "artid",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "artid" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : artwork_title_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "joconde@V@UHF".WF_ConRet_artwork_title_history as
  with T1 (Start_ts, End_ts, ts, artid) as (
    select
      1,
      0,
      lower("valid_time"),
      "artid"
    from "joconde@V@UHF".artwork_title_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "artid"
    from "joconde@V@UHF".artwork_title_history
  ),
  T2 (Crt_Total_ts, ts, artid) as (
    select
      sum(Start_ts) over (
        partition by "artid"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "artid"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "artid"
    from T1
  )
  select
    r."artid",
    array_agg(distinct s."title") as title_contradictions,
    r.contradictions
  from "joconde@V@UHF".artwork_title_history as s
  inner join (
    select
      "artid",
      contradictions
    from (
      select
        Crt_Total_ts,
        "artid",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "artid"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."artid" = r."artid"
    and r.contradictions <@ s."valid_time"
  )
  group by r."artid", r.contradictions
  having count(distinct s."title") > 1;

-- Temporal denseness view for artwork_title_history <-> artwork_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "joconde@V@UHF".WF_DenRet_artwork_title_history_artwork_history as
  with T1 (Start_ts, End_ts, ts, artid, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "artid",
      "valid_time",
      'artwork_title_history' as source
    from "joconde@V@UHF".artwork_title_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "artid",
      "valid_time",
      'artwork_title_history' as source
    from "joconde@V@UHF".artwork_title_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "artid",
      "valid_time",
      'artwork_history' as source
    from "joconde@V@UHF".artwork_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "artid",
      "valid_time",
      'artwork_history' as source
    from "joconde@V@UHF".artwork_history
  ),
  T2 as (
    select distinct
      "artid",
      "valid_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "artid"
        order by ts
      )) as T
    from T1
    window w as (partition by "artid" order by ts)
  ),
  anomalies as (
    select
      t21."artid",
      t22.source,
      t21.t,
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("artid")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "artid",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "artid", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : artwork_title_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "joconde@V@UHF".WF_RedRet_artwork_title_history as
  with T1 (Start_ts, End_ts, ts, artid, title) as (
    select
      1,
      0,
      lower("valid_time"),
      "artid", "title"
    from "joconde@V@UHF".artwork_title_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "artid", "title"
    from "joconde@V@UHF".artwork_title_history
  ),
  T2 (Crt_Total_ts, ts, artid, title) as (
    select
      sum(Start_ts) over (partition by "artid", "title" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "artid", "title" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "artid", "title"
    from T1
  )
  select
    "artid", "title",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "artid", "title",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "artid", "title" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal redundancy view for : artlocation_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "joconde@V@UHF".WF_RedRet_artlocation_history as
  with T1 (Start_ts, End_ts, ts, artid) as (
    select
      1,
      0,
      lower("valid_time"),
      "artid"
    from "joconde@V@UHF".artlocation_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "artid"
    from "joconde@V@UHF".artlocation_history
  ),
  T2 (Crt_Total_ts, ts, artid) as (
    select
      sum(Start_ts) over (partition by "artid" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "artid" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "artid"
    from T1
  )
  select
    "artid",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "artid",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "artid" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : artlocation_site_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "joconde@V@UHF".WF_ConRet_artlocation_site_history as
  with T1 (Start_ts, End_ts, ts, artid) as (
    select
      1,
      0,
      lower("valid_time"),
      "artid"
    from "joconde@V@UHF".artlocation_site_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "artid"
    from "joconde@V@UHF".artlocation_site_history
  ),
  T2 (Crt_Total_ts, ts, artid) as (
    select
      sum(Start_ts) over (
        partition by "artid"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "artid"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "artid"
    from T1
  )
  select
    r."artid",
    array_agg(distinct s."site") as site_contradictions,
    r.contradictions
  from "joconde@V@UHF".artlocation_site_history as s
  inner join (
    select
      "artid",
      contradictions
    from (
      select
        Crt_Total_ts,
        "artid",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "artid"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."artid" = r."artid"
    and r.contradictions <@ s."valid_time"
  )
  group by r."artid", r.contradictions
  having count(distinct s."site") > 1;

-- Temporal denseness view for artlocation_site_history <-> artlocation_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "joconde@V@UHF".WF_DenRet_artlocation_site_history_artlocation_history as
  with T1 (Start_ts, End_ts, ts, artid, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "artid",
      "valid_time",
      'artlocation_site_history' as source
    from "joconde@V@UHF".artlocation_site_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "artid",
      "valid_time",
      'artlocation_site_history' as source
    from "joconde@V@UHF".artlocation_site_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "artid",
      "valid_time",
      'artlocation_history' as source
    from "joconde@V@UHF".artlocation_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "artid",
      "valid_time",
      'artlocation_history' as source
    from "joconde@V@UHF".artlocation_history
  ),
  T2 as (
    select distinct
      "artid",
      "valid_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "artid"
        order by ts
      )) as T
    from T1
    window w as (partition by "artid" order by ts)
  ),
  anomalies as (
    select
      t21."artid",
      t22.source,
      t21.t,
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("artid")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "artid",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "artid", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : artlocation_site_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "joconde@V@UHF".WF_RedRet_artlocation_site_history as
  with T1 (Start_ts, End_ts, ts, artid, site) as (
    select
      1,
      0,
      lower("valid_time"),
      "artid", "site"
    from "joconde@V@UHF".artlocation_site_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "artid", "site"
    from "joconde@V@UHF".artlocation_site_history
  ),
  T2 (Crt_Total_ts, ts, artid, site) as (
    select
      sum(Start_ts) over (partition by "artid", "site" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "artid", "site" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "artid", "site"
    from T1
  )
  select
    "artid", "site",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "artid", "site",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "artid", "site" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : artlocation_city_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "joconde@V@UHF".WF_ConRet_artlocation_city_history as
  with T1 (Start_ts, End_ts, ts, artid) as (
    select
      1,
      0,
      lower("valid_time"),
      "artid"
    from "joconde@V@UHF".artlocation_city_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "artid"
    from "joconde@V@UHF".artlocation_city_history
  ),
  T2 (Crt_Total_ts, ts, artid) as (
    select
      sum(Start_ts) over (
        partition by "artid"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "artid"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "artid"
    from T1
  )
  select
    r."artid",
    array_agg(distinct s."city") as city_contradictions,
    r.contradictions
  from "joconde@V@UHF".artlocation_city_history as s
  inner join (
    select
      "artid",
      contradictions
    from (
      select
        Crt_Total_ts,
        "artid",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "artid"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."artid" = r."artid"
    and r.contradictions <@ s."valid_time"
  )
  group by r."artid", r.contradictions
  having count(distinct s."city") > 1;

-- Temporal denseness view for artlocation_city_history <-> artlocation_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "joconde@V@UHF".WF_DenRet_artlocation_city_history_artlocation_history as
  with T1 (Start_ts, End_ts, ts, artid, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "artid",
      "valid_time",
      'artlocation_city_history' as source
    from "joconde@V@UHF".artlocation_city_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "artid",
      "valid_time",
      'artlocation_city_history' as source
    from "joconde@V@UHF".artlocation_city_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "artid",
      "valid_time",
      'artlocation_history' as source
    from "joconde@V@UHF".artlocation_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "artid",
      "valid_time",
      'artlocation_history' as source
    from "joconde@V@UHF".artlocation_history
  ),
  T2 as (
    select distinct
      "artid",
      "valid_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "artid"
        order by ts
      )) as T
    from T1
    window w as (partition by "artid" order by ts)
  ),
  anomalies as (
    select
      t21."artid",
      t22.source,
      t21.t,
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("artid")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "artid",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "artid", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : artlocation_city_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "joconde@V@UHF".WF_RedRet_artlocation_city_history as
  with T1 (Start_ts, End_ts, ts, artid, city) as (
    select
      1,
      0,
      lower("valid_time"),
      "artid", "city"
    from "joconde@V@UHF".artlocation_city_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "artid", "city"
    from "joconde@V@UHF".artlocation_city_history
  ),
  T2 (Crt_Total_ts, ts, artid, city) as (
    select
      sum(Start_ts) over (partition by "artid", "city" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "artid", "city" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "artid", "city"
    from T1
  )
  select
    "artid", "city",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "artid", "city",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "artid", "city" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal redundancy view for : artowner_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "joconde@V@UHF".WF_RedRet_artowner_history as
  with T1 (Start_ts, End_ts, ts, artid) as (
    select
      1,
      0,
      lower("valid_time"),
      "artid"
    from "joconde@V@UHF".artowner_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "artid"
    from "joconde@V@UHF".artowner_history
  ),
  T2 (Crt_Total_ts, ts, artid) as (
    select
      sum(Start_ts) over (partition by "artid" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "artid" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "artid"
    from T1
  )
  select
    "artid",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "artid",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "artid" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

-- Temporal contradiction view for : artowner_name_history
/* QUERYNAME=ContradictionWindowFunction */
create or replace view "joconde@V@UHF".WF_ConRet_artowner_name_history as
  with T1 (Start_ts, End_ts, ts, artid) as (
    select
      1,
      0,
      lower("valid_time"),
      "artid"
    from "joconde@V@UHF".artowner_name_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "artid"
    from "joconde@V@UHF".artowner_name_history
  ),
  T2 (Crt_Total_ts, ts, artid) as (
    select
      sum(Start_ts) over (
        partition by "artid"
        order by ts, End_ts
        rows unbounded preceding
      )
      - sum(End_ts) over (
        partition by "artid"
        order by ts, End_ts
        rows unbounded preceding
      ) as Crt_Total_ts,
      ts,
      "artid"
    from T1
  )
  select
    r."artid",
    array_agg(distinct s."name") as name_contradictions,
    r.contradictions
  from "joconde@V@UHF".artowner_name_history as s
  inner join (
    select
      "artid",
      contradictions
    from (
      select
        Crt_Total_ts,
        "artid",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "artid"
          order by ts
        )) as contradictions
      from T2
    ) tt
    where Crt_Total_ts > 0
      and contradictions <> 'empty'
      and upper(contradictions) is not null
  ) r
  on (
    s."artid" = r."artid"
    and r.contradictions <@ s."valid_time"
  )
  group by r."artid", r.contradictions
  having count(distinct s."name") > 1;

-- Temporal denseness view for artowner_name_history <-> artowner_history
/* QUERYNAME=DensenessWindowFunction */
create or replace view "joconde@V@UHF".WF_DenRet_artowner_name_history_artowner_history as
  with T1 (Start_ts, End_ts, ts, artid, "valid_time", source) as (
    select
      1,
      0,
      lower("valid_time"),
      "artid",
      "valid_time",
      'artowner_name_history' as source
    from "joconde@V@UHF".artowner_name_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "artid",
      "valid_time",
      'artowner_name_history' as source
    from "joconde@V@UHF".artowner_name_history
    union all
    select
      1,
      0,
      lower("valid_time"),
      "artid",
      "valid_time",
      'artowner_history' as source
    from "joconde@V@UHF".artowner_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "artid",
      "valid_time",
      'artowner_history' as source
    from "joconde@V@UHF".artowner_history
  ),
  T2 as (
    select distinct
      "artid",
      "valid_time",
      source,
      "UHF".uhf_interval(ts, lead(ts) over (
        partition by "artid"
        order by ts
      )) as T
    from T1
    window w as (partition by "artid" order by ts)
  ),
  anomalies as (
    select
      t21."artid",
      t22.source,
      t21.t,
      t22."valid_time"
    from T2 as t21
    join T2 as t22 using ("artid")
    where
      t21.t <@ t22."valid_time"
      and t21.t <> 'empty'
  )
  select
    "artid",
    T,
    array_agg(distinct source) as sources
  from anomalies
  group by "artid", T
  having array_length(array_agg(distinct source), 1) = 1;

-- Temporal redundancy view for : artowner_name_history
/* QUERYNAME=RedundancyWindowFunction */
create or replace view "joconde@V@UHF".WF_RedRet_artowner_name_history as
  with T1 (Start_ts, End_ts, ts, artid, name) as (
    select
      1,
      0,
      lower("valid_time"),
      "artid", "name"
    from "joconde@V@UHF".artowner_name_history
    union all
    select
      0,
      1,
      upper("valid_time"),
      "artid", "name"
    from "joconde@V@UHF".artowner_name_history
  ),
  T2 (Crt_Total_ts, ts, artid, name) as (
    select
      sum(Start_ts) over (partition by "artid", "name" order by ts, End_ts rows unbounded preceding)
      - sum(End_ts) over (partition by "artid", "name" order by ts, End_ts rows unbounded preceding) as Crt_Total_ts,
      ts,
      "artid", "name"
    from T1
  )
  select
    "artid", "name",
    redundancies,
    Crt_Total_ts
  from
  (
    select
      Crt_Total_ts,
      "artid", "name",
      "UHF".uhf_interval(ts, lead(ts) over (partition by "artid", "name" order by ts )) as redundancies
    from T2
  ) tt
  where Crt_Total_ts >1 and redundancies <> 'empty' and upper(redundancies) is not null;

