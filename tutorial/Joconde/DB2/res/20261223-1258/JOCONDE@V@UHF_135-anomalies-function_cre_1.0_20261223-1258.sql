/*
-- =========================================================================== A
Schema      : JOCONDE@V@UHF
Creation    : 20261223-1258
Encoding    : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme  : IBM DB2 11.5
Responsable : uhf
Version     : 1.0
Status      : dev
Objet       : Create the constraint functions.
  Assertion that cannot be defined directly using constraints
-- =========================================================================== A
*/

-- Temporal redundancy check for : ARTWORK_history
create or replace function "JOCONDE@V@UHF"."ARTWORK_history_noredundancy_check"
  (ARTID_ VARCHAR(10))
returns boolean
language sql
return not exists (
  select 1
  from "JOCONDE@V@UHF"."ARTWORK_history" r
  where r."ARTID" = ARTID_
    and (
      select count(*)
      from "JOCONDE@V@UHF"."ARTWORK_history" t
      where t."ARTID" = r."ARTID"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal redundancy check for : ARTWORK_TITLE_history
create or replace function "JOCONDE@V@UHF"."ARTWORK_TITLE_history_noredundancy_check"
  (ARTID_ VARCHAR(10), TITLE_ VARCHAR(100))
returns boolean
language sql
return not exists (
  select 1
  from "JOCONDE@V@UHF"."ARTWORK_TITLE_history" r
  where r."ARTID" = ARTID_ and r."TITLE" = TITLE_
    and (
      select count(*)
      from "JOCONDE@V@UHF"."ARTWORK_TITLE_history" t
      where t."ARTID" = r."ARTID"
        and t."TITLE" = r."TITLE"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : ARTWORK_TITLE_history
create or replace function "JOCONDE@V@UHF"."ARTWORK_TITLE_history_nocontradiction_check"
  (ARTID_ VARCHAR(10))
returns boolean
language sql
return not exists (
  select 1
  from "JOCONDE@V@UHF"."ARTWORK_TITLE_history" r
  inner join "JOCONDE@V@UHF"."ARTWORK_TITLE_history" t
    on t."ARTID" = r."ARTID"
   and t."TITLE" <> r."TITLE"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."ARTID" = ARTID_
);

-- Temporal denseness check for : ARTWORK_history -> ARTWORK_TITLE_history
create or replace function "JOCONDE@V@UHF"."ARTWORK_TITLE_history_ARTWORK_history_denseness_check"
  (ARTID_ VARCHAR(10))
returns boolean
language sql
return not exists (
  select 1
  from (
    select seg_start, seg_end
    from (
      select point as seg_start,
             lead(point) over (order by point) as seg_end
      from (
        select "valid_time_start" as point
        from "JOCONDE@V@UHF"."ARTWORK_history"
        where "ARTID" = ARTID_
        union
        select "valid_time_end"
        from "JOCONDE@V@UHF"."ARTWORK_history"
        where "ARTID" = ARTID_
        union
        select "valid_time_start"
        from "JOCONDE@V@UHF"."ARTWORK_TITLE_history"
        where "ARTID" = ARTID_
        union
        select "valid_time_end"
        from "JOCONDE@V@UHF"."ARTWORK_TITLE_history"
        where "ARTID" = ARTID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "JOCONDE@V@UHF"."ARTWORK_history" src
           where src."ARTID" = ARTID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "JOCONDE@V@UHF"."ARTWORK_TITLE_history" dst
           where dst."ARTID" = ARTID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : ARTLOCATION_history
create or replace function "JOCONDE@V@UHF"."ARTLOCATION_history_noredundancy_check"
  (ARTID_ VARCHAR(10))
returns boolean
language sql
return not exists (
  select 1
  from "JOCONDE@V@UHF"."ARTLOCATION_history" r
  where r."ARTID" = ARTID_
    and (
      select count(*)
      from "JOCONDE@V@UHF"."ARTLOCATION_history" t
      where t."ARTID" = r."ARTID"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal redundancy check for : ARTLOCATION_SITE_history
create or replace function "JOCONDE@V@UHF"."ARTLOCATION_SITE_history_noredundancy_check"
  (ARTID_ VARCHAR(10), SITE_ VARCHAR(60))
returns boolean
language sql
return not exists (
  select 1
  from "JOCONDE@V@UHF"."ARTLOCATION_SITE_history" r
  where r."ARTID" = ARTID_ and r."SITE" = SITE_
    and (
      select count(*)
      from "JOCONDE@V@UHF"."ARTLOCATION_SITE_history" t
      where t."ARTID" = r."ARTID"
        and t."SITE" = r."SITE"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : ARTLOCATION_SITE_history
create or replace function "JOCONDE@V@UHF"."ARTLOCATION_SITE_history_nocontradiction_check"
  (ARTID_ VARCHAR(10))
returns boolean
language sql
return not exists (
  select 1
  from "JOCONDE@V@UHF"."ARTLOCATION_SITE_history" r
  inner join "JOCONDE@V@UHF"."ARTLOCATION_SITE_history" t
    on t."ARTID" = r."ARTID"
   and t."SITE" <> r."SITE"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."ARTID" = ARTID_
);

-- Temporal denseness check for : ARTLOCATION_history -> ARTLOCATION_SITE_history
create or replace function "JOCONDE@V@UHF"."ARTLOCATION_SITE_history_ARTLOCATION_history_denseness_check"
  (ARTID_ VARCHAR(10))
returns boolean
language sql
return not exists (
  select 1
  from (
    select seg_start, seg_end
    from (
      select point as seg_start,
             lead(point) over (order by point) as seg_end
      from (
        select "valid_time_start" as point
        from "JOCONDE@V@UHF"."ARTLOCATION_history"
        where "ARTID" = ARTID_
        union
        select "valid_time_end"
        from "JOCONDE@V@UHF"."ARTLOCATION_history"
        where "ARTID" = ARTID_
        union
        select "valid_time_start"
        from "JOCONDE@V@UHF"."ARTLOCATION_SITE_history"
        where "ARTID" = ARTID_
        union
        select "valid_time_end"
        from "JOCONDE@V@UHF"."ARTLOCATION_SITE_history"
        where "ARTID" = ARTID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "JOCONDE@V@UHF"."ARTLOCATION_history" src
           where src."ARTID" = ARTID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "JOCONDE@V@UHF"."ARTLOCATION_SITE_history" dst
           where dst."ARTID" = ARTID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : ARTLOCATION_CITY_history
create or replace function "JOCONDE@V@UHF"."ARTLOCATION_CITY_history_noredundancy_check"
  (ARTID_ VARCHAR(10), CITY_ VARCHAR(60))
returns boolean
language sql
return not exists (
  select 1
  from "JOCONDE@V@UHF"."ARTLOCATION_CITY_history" r
  where r."ARTID" = ARTID_ and r."CITY" = CITY_
    and (
      select count(*)
      from "JOCONDE@V@UHF"."ARTLOCATION_CITY_history" t
      where t."ARTID" = r."ARTID"
        and t."CITY" = r."CITY"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : ARTLOCATION_CITY_history
create or replace function "JOCONDE@V@UHF"."ARTLOCATION_CITY_history_nocontradiction_check"
  (ARTID_ VARCHAR(10))
returns boolean
language sql
return not exists (
  select 1
  from "JOCONDE@V@UHF"."ARTLOCATION_CITY_history" r
  inner join "JOCONDE@V@UHF"."ARTLOCATION_CITY_history" t
    on t."ARTID" = r."ARTID"
   and t."CITY" <> r."CITY"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."ARTID" = ARTID_
);

-- Temporal denseness check for : ARTLOCATION_history -> ARTLOCATION_CITY_history
create or replace function "JOCONDE@V@UHF"."ARTLOCATION_CITY_history_ARTLOCATION_history_denseness_check"
  (ARTID_ VARCHAR(10))
returns boolean
language sql
return not exists (
  select 1
  from (
    select seg_start, seg_end
    from (
      select point as seg_start,
             lead(point) over (order by point) as seg_end
      from (
        select "valid_time_start" as point
        from "JOCONDE@V@UHF"."ARTLOCATION_history"
        where "ARTID" = ARTID_
        union
        select "valid_time_end"
        from "JOCONDE@V@UHF"."ARTLOCATION_history"
        where "ARTID" = ARTID_
        union
        select "valid_time_start"
        from "JOCONDE@V@UHF"."ARTLOCATION_CITY_history"
        where "ARTID" = ARTID_
        union
        select "valid_time_end"
        from "JOCONDE@V@UHF"."ARTLOCATION_CITY_history"
        where "ARTID" = ARTID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "JOCONDE@V@UHF"."ARTLOCATION_history" src
           where src."ARTID" = ARTID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "JOCONDE@V@UHF"."ARTLOCATION_CITY_history" dst
           where dst."ARTID" = ARTID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : ARTOWNER_history
create or replace function "JOCONDE@V@UHF"."ARTOWNER_history_noredundancy_check"
  (ARTID_ VARCHAR(10))
returns boolean
language sql
return not exists (
  select 1
  from "JOCONDE@V@UHF"."ARTOWNER_history" r
  where r."ARTID" = ARTID_
    and (
      select count(*)
      from "JOCONDE@V@UHF"."ARTOWNER_history" t
      where t."ARTID" = r."ARTID"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal redundancy check for : ARTOWNER_NAME_history
create or replace function "JOCONDE@V@UHF"."ARTOWNER_NAME_history_noredundancy_check"
  (ARTID_ VARCHAR(10), NAME_ VARCHAR(60))
returns boolean
language sql
return not exists (
  select 1
  from "JOCONDE@V@UHF"."ARTOWNER_NAME_history" r
  where r."ARTID" = ARTID_ and r."NAME" = NAME_
    and (
      select count(*)
      from "JOCONDE@V@UHF"."ARTOWNER_NAME_history" t
      where t."ARTID" = r."ARTID"
        and t."NAME" = r."NAME"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : ARTOWNER_NAME_history
create or replace function "JOCONDE@V@UHF"."ARTOWNER_NAME_history_nocontradiction_check"
  (ARTID_ VARCHAR(10))
returns boolean
language sql
return not exists (
  select 1
  from "JOCONDE@V@UHF"."ARTOWNER_NAME_history" r
  inner join "JOCONDE@V@UHF"."ARTOWNER_NAME_history" t
    on t."ARTID" = r."ARTID"
   and t."NAME" <> r."NAME"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."ARTID" = ARTID_
);

-- Temporal denseness check for : ARTOWNER_history -> ARTOWNER_NAME_history
create or replace function "JOCONDE@V@UHF"."ARTOWNER_NAME_history_ARTOWNER_history_denseness_check"
  (ARTID_ VARCHAR(10))
returns boolean
language sql
return not exists (
  select 1
  from (
    select seg_start, seg_end
    from (
      select point as seg_start,
             lead(point) over (order by point) as seg_end
      from (
        select "valid_time_start" as point
        from "JOCONDE@V@UHF"."ARTOWNER_history"
        where "ARTID" = ARTID_
        union
        select "valid_time_end"
        from "JOCONDE@V@UHF"."ARTOWNER_history"
        where "ARTID" = ARTID_
        union
        select "valid_time_start"
        from "JOCONDE@V@UHF"."ARTOWNER_NAME_history"
        where "ARTID" = ARTID_
        union
        select "valid_time_end"
        from "JOCONDE@V@UHF"."ARTOWNER_NAME_history"
        where "ARTID" = ARTID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "JOCONDE@V@UHF"."ARTOWNER_history" src
           where src."ARTID" = ARTID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "JOCONDE@V@UHF"."ARTOWNER_NAME_history" dst
           where dst."ARTID" = ARTID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

