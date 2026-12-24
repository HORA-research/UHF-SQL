/*
-- =========================================================================== A
Schema     : joconde@V@DDLM
Creation   : 20261223-1639
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : 
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create the referential key constraint functions
-- =========================================================================== A
*/

-- Temporal foreign key constraint : artlocation_history -> artwork_history
/* QUERYNAME=CkeckTemporalForeignKeyUsingWindowFunction */
create or replace function "joconde@V@DDLM".check_tfk_artlocation_history_artwork_history()
returns table (
    artid VARCHAR(10),
    periode_dest "joconde@V@DDLM"."VBE_INTERVAL",
    periode_source "joconde@V@DDLM"."VBE_INTERVAL"
) as $$
  with T1_source (ts, artid) as (
    select
      lower("valid_time"),
      "artid"
    from "joconde@V@DDLM".artwork_history
    union all
    select
      upper("valid_time"),
      "artid"
    from "joconde@V@DDLM".artwork_history
  ),
  T1_dest (ts, artid) as (
    select
      lower("valid_time"),
      "artid"
    from "joconde@V@DDLM".artlocation_history
    union all
    select
      upper("valid_time"),
      "artid"
    from "joconde@V@DDLM".artlocation_history
  ),
  t3 as (
    select * from (
      select distinct
        "artid",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "artid"
          order by ts
        )) as during from T1_source
    ) sub
    where during <> 'empty'
      and upper(during) is not null),
  t7 as (
    select * from (
      select distinct
        "artid",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "artid"
          order by ts
        )) as during from T1_dest
    ) sub
    where during <> 'empty'
      and upper(during) is not null)
  select
      t7."artid",
      t7.during as periode_dest,
      t3.during as periode_source
  from t7
  left join t3 on (
    t7."artid" = t3."artid"
    and t7.during <@ t3.during)
  where t3."artid" is null;
$$ language sql;

-- Temporal foreign key constraint : artowner_history -> artwork_history
/* QUERYNAME=CkeckTemporalForeignKeyUsingWindowFunction */
create or replace function "joconde@V@DDLM".check_tfk_artowner_history_artwork_history()
returns table (
    artid VARCHAR(10),
    periode_dest "joconde@V@DDLM"."VBE_INTERVAL",
    periode_source "joconde@V@DDLM"."VBE_INTERVAL"
) as $$
  with T1_source (ts, artid) as (
    select
      lower("valid_time"),
      "artid"
    from "joconde@V@DDLM".artwork_history
    union all
    select
      upper("valid_time"),
      "artid"
    from "joconde@V@DDLM".artwork_history
  ),
  T1_dest (ts, artid) as (
    select
      lower("valid_time"),
      "artid"
    from "joconde@V@DDLM".artowner_history
    union all
    select
      upper("valid_time"),
      "artid"
    from "joconde@V@DDLM".artowner_history
  ),
  t3 as (
    select * from (
      select distinct
        "artid",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "artid"
          order by ts
        )) as during from T1_source
    ) sub
    where during <> 'empty'
      and upper(during) is not null),
  t7 as (
    select * from (
      select distinct
        "artid",
        "UHF".uhf_interval(ts, lead(ts) over (
          partition by "artid"
          order by ts
        )) as during from T1_dest
    ) sub
    where during <> 'empty'
      and upper(during) is not null)
  select
      t7."artid",
      t7.during as periode_dest,
      t3.during as periode_source
  from t7
  left join t3 on (
    t7."artid" = t3."artid"
    and t7.during <@ t3.during)
  where t3."artid" is null;
$$ language sql;

