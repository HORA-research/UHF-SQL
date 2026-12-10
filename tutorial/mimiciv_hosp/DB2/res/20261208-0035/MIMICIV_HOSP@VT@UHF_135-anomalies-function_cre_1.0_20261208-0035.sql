/*
-- =========================================================================== A
Schema      : MIMICIV_HOSP@VT@UHF
Creation    : 20261208-0035
Encoding    : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme  : IBM DB2 11.5
Responsable : uhf
Version     : 1.0
Status      : dev
Objet       : Create the constraint functions.
  Assertion that cannot be defined directly using constraints
-- =========================================================================== A
*/

-- Temporal redundancy check for : PATIENTS_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log_noredundancy_check"
  (SUBJECT_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log" r
  where r."SUBJECT_ID" = SUBJECT_ID_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log" t
      where t."SUBJECT_ID" = r."SUBJECT_ID"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal redundancy check for : PATIENTS_GENDER_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_history_log_noredundancy_check"
  (SUBJECT_ID_ INTEGER, GENDER_ CHAR(1))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_history_log" r
  where r."SUBJECT_ID" = SUBJECT_ID_ and r."GENDER" = GENDER_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_history_log" t
      where t."SUBJECT_ID" = r."SUBJECT_ID"
        and t."GENDER" = r."GENDER"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : PATIENTS_GENDER_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_history_log_nocontradiction_check"
  (SUBJECT_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_history_log" t
    on t."SUBJECT_ID" = r."SUBJECT_ID"
   and t."GENDER" <> r."GENDER"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."SUBJECT_ID" = SUBJECT_ID_
);

-- Temporal denseness check for : PATIENTS_history_log -> PATIENTS_GENDER_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_history_log_PATIENTS_history_log_denseness_check"
  (SUBJECT_ID_ INTEGER)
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
        from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log"
        where "SUBJECT_ID" = SUBJECT_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log"
        where "SUBJECT_ID" = SUBJECT_ID_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_history_log"
        where "SUBJECT_ID" = SUBJECT_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_history_log"
        where "SUBJECT_ID" = SUBJECT_ID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log" src
           where src."SUBJECT_ID" = SUBJECT_ID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_history_log" dst
           where dst."SUBJECT_ID" = SUBJECT_ID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : PATIENTS_ANCHOR_AGE_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_history_log_noredundancy_check"
  (SUBJECT_ID_ INTEGER, ANCHOR_AGE_ SMALLINT)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_history_log" r
  where r."SUBJECT_ID" = SUBJECT_ID_ and r."ANCHOR_AGE" = ANCHOR_AGE_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_history_log" t
      where t."SUBJECT_ID" = r."SUBJECT_ID"
        and t."ANCHOR_AGE" = r."ANCHOR_AGE"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : PATIENTS_ANCHOR_AGE_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_history_log_nocontradiction_check"
  (SUBJECT_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_history_log" t
    on t."SUBJECT_ID" = r."SUBJECT_ID"
   and t."ANCHOR_AGE" <> r."ANCHOR_AGE"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."SUBJECT_ID" = SUBJECT_ID_
);

-- Temporal denseness check for : PATIENTS_history_log -> PATIENTS_ANCHOR_AGE_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_history_log_PATIENTS_history_log_denseness_check"
  (SUBJECT_ID_ INTEGER)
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
        from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log"
        where "SUBJECT_ID" = SUBJECT_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log"
        where "SUBJECT_ID" = SUBJECT_ID_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_history_log"
        where "SUBJECT_ID" = SUBJECT_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_history_log"
        where "SUBJECT_ID" = SUBJECT_ID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log" src
           where src."SUBJECT_ID" = SUBJECT_ID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_history_log" dst
           where dst."SUBJECT_ID" = SUBJECT_ID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : PATIENTS_ANCHOR_YEAR_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_history_log_noredundancy_check"
  (SUBJECT_ID_ INTEGER, ANCHOR_YEAR_ SMALLINT)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_history_log" r
  where r."SUBJECT_ID" = SUBJECT_ID_ and r."ANCHOR_YEAR" = ANCHOR_YEAR_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_history_log" t
      where t."SUBJECT_ID" = r."SUBJECT_ID"
        and t."ANCHOR_YEAR" = r."ANCHOR_YEAR"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : PATIENTS_ANCHOR_YEAR_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_history_log_nocontradiction_check"
  (SUBJECT_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_history_log" t
    on t."SUBJECT_ID" = r."SUBJECT_ID"
   and t."ANCHOR_YEAR" <> r."ANCHOR_YEAR"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."SUBJECT_ID" = SUBJECT_ID_
);

-- Temporal denseness check for : PATIENTS_history_log -> PATIENTS_ANCHOR_YEAR_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_history_log_PATIENTS_history_log_denseness_check"
  (SUBJECT_ID_ INTEGER)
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
        from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log"
        where "SUBJECT_ID" = SUBJECT_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log"
        where "SUBJECT_ID" = SUBJECT_ID_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_history_log"
        where "SUBJECT_ID" = SUBJECT_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_history_log"
        where "SUBJECT_ID" = SUBJECT_ID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log" src
           where src."SUBJECT_ID" = SUBJECT_ID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_history_log" dst
           where dst."SUBJECT_ID" = SUBJECT_ID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : PATIENTS_ANCHOR_YEAR_GROUP_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_history_log_noredundancy_check"
  (SUBJECT_ID_ INTEGER, ANCHOR_YEAR_GROUP_ VARCHAR(20))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_history_log" r
  where r."SUBJECT_ID" = SUBJECT_ID_ and r."ANCHOR_YEAR_GROUP" = ANCHOR_YEAR_GROUP_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_history_log" t
      where t."SUBJECT_ID" = r."SUBJECT_ID"
        and t."ANCHOR_YEAR_GROUP" = r."ANCHOR_YEAR_GROUP"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : PATIENTS_ANCHOR_YEAR_GROUP_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_history_log_nocontradiction_check"
  (SUBJECT_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_history_log" t
    on t."SUBJECT_ID" = r."SUBJECT_ID"
   and t."ANCHOR_YEAR_GROUP" <> r."ANCHOR_YEAR_GROUP"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."SUBJECT_ID" = SUBJECT_ID_
);

-- Temporal denseness check for : PATIENTS_history_log -> PATIENTS_ANCHOR_YEAR_GROUP_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_history_log_PATIENTS_history_log_denseness_check"
  (SUBJECT_ID_ INTEGER)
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
        from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log"
        where "SUBJECT_ID" = SUBJECT_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log"
        where "SUBJECT_ID" = SUBJECT_ID_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_history_log"
        where "SUBJECT_ID" = SUBJECT_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_history_log"
        where "SUBJECT_ID" = SUBJECT_ID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log" src
           where src."SUBJECT_ID" = SUBJECT_ID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_history_log" dst
           where dst."SUBJECT_ID" = SUBJECT_ID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : PATIENTS_DOD_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_history_log_noredundancy_check"
  (SUBJECT_ID_ INTEGER, DOD_ DATE)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_history_log" r
  where r."SUBJECT_ID" = SUBJECT_ID_ and r."DOD" = DOD_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_history_log" t
      where t."SUBJECT_ID" = r."SUBJECT_ID"
        and t."DOD" = r."DOD"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : PATIENTS_DOD_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_history_log_nocontradiction_check"
  (SUBJECT_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_history_log" t
    on t."SUBJECT_ID" = r."SUBJECT_ID"
   and t."DOD" <> r."DOD"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."SUBJECT_ID" = SUBJECT_ID_
);

-- Temporal denseness check for : PATIENTS_history_log -> PATIENTS_DOD_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_history_log_PATIENTS_history_log_denseness_check"
  (SUBJECT_ID_ INTEGER)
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
        from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log"
        where "SUBJECT_ID" = SUBJECT_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log"
        where "SUBJECT_ID" = SUBJECT_ID_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_history_log"
        where "SUBJECT_ID" = SUBJECT_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_history_log"
        where "SUBJECT_ID" = SUBJECT_ID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log" src
           where src."SUBJECT_ID" = SUBJECT_ID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_history_log" dst
           where dst."SUBJECT_ID" = SUBJECT_ID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : ADMISSIONS_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log_noredundancy_check"
  (HADM_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" r
  where r."HADM_ID" = HADM_ID_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" t
      where t."HADM_ID" = r."HADM_ID"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal redundancy check for : ADMISSIONS_SUBJECT_ID_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_history_log_noredundancy_check"
  (HADM_ID_ INTEGER, SUBJECT_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_history_log" r
  where r."HADM_ID" = HADM_ID_ and r."SUBJECT_ID" = SUBJECT_ID_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_history_log" t
      where t."HADM_ID" = r."HADM_ID"
        and t."SUBJECT_ID" = r."SUBJECT_ID"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : ADMISSIONS_SUBJECT_ID_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_history_log_nocontradiction_check"
  (HADM_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_history_log" t
    on t."HADM_ID" = r."HADM_ID"
   and t."SUBJECT_ID" <> r."SUBJECT_ID"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."HADM_ID" = HADM_ID_
);

-- Temporal denseness check for : ADMISSIONS_history_log -> ADMISSIONS_SUBJECT_ID_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_history_log_ADMISSIONS_history_log_denseness_check"
  (HADM_ID_ INTEGER)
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
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_history_log"
        where "HADM_ID" = HADM_ID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" src
           where src."HADM_ID" = HADM_ID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_history_log" dst
           where dst."HADM_ID" = HADM_ID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : ADMISSIONS_ADMITTIME_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_history_log_noredundancy_check"
  (HADM_ID_ INTEGER, ADMITTIME_ TIMESTAMP)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_history_log" r
  where r."HADM_ID" = HADM_ID_ and r."ADMITTIME" = ADMITTIME_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_history_log" t
      where t."HADM_ID" = r."HADM_ID"
        and t."ADMITTIME" = r."ADMITTIME"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : ADMISSIONS_ADMITTIME_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_history_log_nocontradiction_check"
  (HADM_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_history_log" t
    on t."HADM_ID" = r."HADM_ID"
   and t."ADMITTIME" <> r."ADMITTIME"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."HADM_ID" = HADM_ID_
);

-- Temporal denseness check for : ADMISSIONS_history_log -> ADMISSIONS_ADMITTIME_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_history_log_ADMISSIONS_history_log_denseness_check"
  (HADM_ID_ INTEGER)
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
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_history_log"
        where "HADM_ID" = HADM_ID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" src
           where src."HADM_ID" = HADM_ID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_history_log" dst
           where dst."HADM_ID" = HADM_ID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : ADMISSIONS_DISCHTIME_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_history_log_noredundancy_check"
  (HADM_ID_ INTEGER, DISCHTIME_ TIMESTAMP)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_history_log" r
  where r."HADM_ID" = HADM_ID_ and r."DISCHTIME" = DISCHTIME_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_history_log" t
      where t."HADM_ID" = r."HADM_ID"
        and t."DISCHTIME" = r."DISCHTIME"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : ADMISSIONS_DISCHTIME_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_history_log_nocontradiction_check"
  (HADM_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_history_log" t
    on t."HADM_ID" = r."HADM_ID"
   and t."DISCHTIME" <> r."DISCHTIME"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."HADM_ID" = HADM_ID_
);

-- Temporal denseness check for : ADMISSIONS_history_log -> ADMISSIONS_DISCHTIME_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_history_log_ADMISSIONS_history_log_denseness_check"
  (HADM_ID_ INTEGER)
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
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_history_log"
        where "HADM_ID" = HADM_ID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" src
           where src."HADM_ID" = HADM_ID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_history_log" dst
           where dst."HADM_ID" = HADM_ID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : ADMISSIONS_DEATHTIME_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_history_log_noredundancy_check"
  (HADM_ID_ INTEGER, DEATHTIME_ TIMESTAMP)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_history_log" r
  where r."HADM_ID" = HADM_ID_ and r."DEATHTIME" = DEATHTIME_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_history_log" t
      where t."HADM_ID" = r."HADM_ID"
        and t."DEATHTIME" = r."DEATHTIME"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : ADMISSIONS_DEATHTIME_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_history_log_nocontradiction_check"
  (HADM_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_history_log" t
    on t."HADM_ID" = r."HADM_ID"
   and t."DEATHTIME" <> r."DEATHTIME"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."HADM_ID" = HADM_ID_
);

-- Temporal denseness check for : ADMISSIONS_history_log -> ADMISSIONS_DEATHTIME_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_history_log_ADMISSIONS_history_log_denseness_check"
  (HADM_ID_ INTEGER)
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
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_history_log"
        where "HADM_ID" = HADM_ID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" src
           where src."HADM_ID" = HADM_ID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_history_log" dst
           where dst."HADM_ID" = HADM_ID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : ADMISSIONS_ADMISSION_TYPE_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_history_log_noredundancy_check"
  (HADM_ID_ INTEGER, ADMISSION_TYPE_ VARCHAR(40))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_history_log" r
  where r."HADM_ID" = HADM_ID_ and r."ADMISSION_TYPE" = ADMISSION_TYPE_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_history_log" t
      where t."HADM_ID" = r."HADM_ID"
        and t."ADMISSION_TYPE" = r."ADMISSION_TYPE"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : ADMISSIONS_ADMISSION_TYPE_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_history_log_nocontradiction_check"
  (HADM_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_history_log" t
    on t."HADM_ID" = r."HADM_ID"
   and t."ADMISSION_TYPE" <> r."ADMISSION_TYPE"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."HADM_ID" = HADM_ID_
);

-- Temporal denseness check for : ADMISSIONS_history_log -> ADMISSIONS_ADMISSION_TYPE_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_history_log_ADMISSIONS_history_log_denseness_check"
  (HADM_ID_ INTEGER)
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
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_history_log"
        where "HADM_ID" = HADM_ID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" src
           where src."HADM_ID" = HADM_ID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_history_log" dst
           where dst."HADM_ID" = HADM_ID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : ADMISSIONS_ADMIT_PROVIDER_ID_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_history_log_noredundancy_check"
  (HADM_ID_ INTEGER, ADMIT_PROVIDER_ID_ VARCHAR(10))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_history_log" r
  where r."HADM_ID" = HADM_ID_ and r."ADMIT_PROVIDER_ID" = ADMIT_PROVIDER_ID_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_history_log" t
      where t."HADM_ID" = r."HADM_ID"
        and t."ADMIT_PROVIDER_ID" = r."ADMIT_PROVIDER_ID"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : ADMISSIONS_ADMIT_PROVIDER_ID_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_history_log_nocontradiction_check"
  (HADM_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_history_log" t
    on t."HADM_ID" = r."HADM_ID"
   and t."ADMIT_PROVIDER_ID" <> r."ADMIT_PROVIDER_ID"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."HADM_ID" = HADM_ID_
);

-- Temporal denseness check for : ADMISSIONS_history_log -> ADMISSIONS_ADMIT_PROVIDER_ID_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_history_log_ADMISSIONS_history_log_denseness_check"
  (HADM_ID_ INTEGER)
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
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_history_log"
        where "HADM_ID" = HADM_ID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" src
           where src."HADM_ID" = HADM_ID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_history_log" dst
           where dst."HADM_ID" = HADM_ID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : ADMISSIONS_ADMISSION_LOCATION_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_history_log_noredundancy_check"
  (HADM_ID_ INTEGER, ADMISSION_LOCATION_ VARCHAR(60))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_history_log" r
  where r."HADM_ID" = HADM_ID_ and r."ADMISSION_LOCATION" = ADMISSION_LOCATION_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_history_log" t
      where t."HADM_ID" = r."HADM_ID"
        and t."ADMISSION_LOCATION" = r."ADMISSION_LOCATION"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : ADMISSIONS_ADMISSION_LOCATION_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_history_log_nocontradiction_check"
  (HADM_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_history_log" t
    on t."HADM_ID" = r."HADM_ID"
   and t."ADMISSION_LOCATION" <> r."ADMISSION_LOCATION"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."HADM_ID" = HADM_ID_
);

-- Temporal denseness check for : ADMISSIONS_history_log -> ADMISSIONS_ADMISSION_LOCATION_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_history_log_ADMISSIONS_history_log_denseness_check"
  (HADM_ID_ INTEGER)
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
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_history_log"
        where "HADM_ID" = HADM_ID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" src
           where src."HADM_ID" = HADM_ID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_history_log" dst
           where dst."HADM_ID" = HADM_ID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : ADMISSIONS_DISCHARGE_LOCATION_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_history_log_noredundancy_check"
  (HADM_ID_ INTEGER, DISCHARGE_LOCATION_ VARCHAR(60))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_history_log" r
  where r."HADM_ID" = HADM_ID_ and r."DISCHARGE_LOCATION" = DISCHARGE_LOCATION_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_history_log" t
      where t."HADM_ID" = r."HADM_ID"
        and t."DISCHARGE_LOCATION" = r."DISCHARGE_LOCATION"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : ADMISSIONS_DISCHARGE_LOCATION_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_history_log_nocontradiction_check"
  (HADM_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_history_log" t
    on t."HADM_ID" = r."HADM_ID"
   and t."DISCHARGE_LOCATION" <> r."DISCHARGE_LOCATION"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."HADM_ID" = HADM_ID_
);

-- Temporal denseness check for : ADMISSIONS_history_log -> ADMISSIONS_DISCHARGE_LOCATION_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_history_log_ADMISSIONS_history_log_denseness_check"
  (HADM_ID_ INTEGER)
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
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_history_log"
        where "HADM_ID" = HADM_ID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" src
           where src."HADM_ID" = HADM_ID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_history_log" dst
           where dst."HADM_ID" = HADM_ID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : ADMISSIONS_INSURANCE_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_history_log_noredundancy_check"
  (HADM_ID_ INTEGER, INSURANCE_ VARCHAR(255))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_history_log" r
  where r."HADM_ID" = HADM_ID_ and r."INSURANCE" = INSURANCE_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_history_log" t
      where t."HADM_ID" = r."HADM_ID"
        and t."INSURANCE" = r."INSURANCE"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : ADMISSIONS_INSURANCE_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_history_log_nocontradiction_check"
  (HADM_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_history_log" t
    on t."HADM_ID" = r."HADM_ID"
   and t."INSURANCE" <> r."INSURANCE"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."HADM_ID" = HADM_ID_
);

-- Temporal denseness check for : ADMISSIONS_history_log -> ADMISSIONS_INSURANCE_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_history_log_ADMISSIONS_history_log_denseness_check"
  (HADM_ID_ INTEGER)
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
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_history_log"
        where "HADM_ID" = HADM_ID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" src
           where src."HADM_ID" = HADM_ID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_history_log" dst
           where dst."HADM_ID" = HADM_ID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : ADMISSIONS_LANGUAGE_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_history_log_noredundancy_check"
  (HADM_ID_ INTEGER, LANGUAGE_ VARCHAR(25))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_history_log" r
  where r."HADM_ID" = HADM_ID_ and r."LANGUAGE" = LANGUAGE_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_history_log" t
      where t."HADM_ID" = r."HADM_ID"
        and t."LANGUAGE" = r."LANGUAGE"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : ADMISSIONS_LANGUAGE_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_history_log_nocontradiction_check"
  (HADM_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_history_log" t
    on t."HADM_ID" = r."HADM_ID"
   and t."LANGUAGE" <> r."LANGUAGE"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."HADM_ID" = HADM_ID_
);

-- Temporal denseness check for : ADMISSIONS_history_log -> ADMISSIONS_LANGUAGE_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_history_log_ADMISSIONS_history_log_denseness_check"
  (HADM_ID_ INTEGER)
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
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_history_log"
        where "HADM_ID" = HADM_ID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" src
           where src."HADM_ID" = HADM_ID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_history_log" dst
           where dst."HADM_ID" = HADM_ID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : ADMISSIONS_MARITAL_STATUS_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_history_log_noredundancy_check"
  (HADM_ID_ INTEGER, MARITAL_STATUS_ VARCHAR(30))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_history_log" r
  where r."HADM_ID" = HADM_ID_ and r."MARITAL_STATUS" = MARITAL_STATUS_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_history_log" t
      where t."HADM_ID" = r."HADM_ID"
        and t."MARITAL_STATUS" = r."MARITAL_STATUS"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : ADMISSIONS_MARITAL_STATUS_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_history_log_nocontradiction_check"
  (HADM_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_history_log" t
    on t."HADM_ID" = r."HADM_ID"
   and t."MARITAL_STATUS" <> r."MARITAL_STATUS"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."HADM_ID" = HADM_ID_
);

-- Temporal denseness check for : ADMISSIONS_history_log -> ADMISSIONS_MARITAL_STATUS_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_history_log_ADMISSIONS_history_log_denseness_check"
  (HADM_ID_ INTEGER)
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
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_history_log"
        where "HADM_ID" = HADM_ID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" src
           where src."HADM_ID" = HADM_ID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_history_log" dst
           where dst."HADM_ID" = HADM_ID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : ADMISSIONS_RACE_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_history_log_noredundancy_check"
  (HADM_ID_ INTEGER, RACE_ VARCHAR(80))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_history_log" r
  where r."HADM_ID" = HADM_ID_ and r."RACE" = RACE_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_history_log" t
      where t."HADM_ID" = r."HADM_ID"
        and t."RACE" = r."RACE"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : ADMISSIONS_RACE_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_history_log_nocontradiction_check"
  (HADM_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_history_log" t
    on t."HADM_ID" = r."HADM_ID"
   and t."RACE" <> r."RACE"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."HADM_ID" = HADM_ID_
);

-- Temporal denseness check for : ADMISSIONS_history_log -> ADMISSIONS_RACE_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_history_log_ADMISSIONS_history_log_denseness_check"
  (HADM_ID_ INTEGER)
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
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_history_log"
        where "HADM_ID" = HADM_ID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" src
           where src."HADM_ID" = HADM_ID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_history_log" dst
           where dst."HADM_ID" = HADM_ID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : ADMISSIONS_EDREGTIME_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_history_log_noredundancy_check"
  (HADM_ID_ INTEGER, EDREGTIME_ TIMESTAMP)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_history_log" r
  where r."HADM_ID" = HADM_ID_ and r."EDREGTIME" = EDREGTIME_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_history_log" t
      where t."HADM_ID" = r."HADM_ID"
        and t."EDREGTIME" = r."EDREGTIME"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : ADMISSIONS_EDREGTIME_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_history_log_nocontradiction_check"
  (HADM_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_history_log" t
    on t."HADM_ID" = r."HADM_ID"
   and t."EDREGTIME" <> r."EDREGTIME"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."HADM_ID" = HADM_ID_
);

-- Temporal denseness check for : ADMISSIONS_history_log -> ADMISSIONS_EDREGTIME_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_history_log_ADMISSIONS_history_log_denseness_check"
  (HADM_ID_ INTEGER)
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
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_history_log"
        where "HADM_ID" = HADM_ID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" src
           where src."HADM_ID" = HADM_ID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_history_log" dst
           where dst."HADM_ID" = HADM_ID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : ADMISSIONS_EDOUTTIME_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_history_log_noredundancy_check"
  (HADM_ID_ INTEGER, EDOUTTIME_ TIMESTAMP)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_history_log" r
  where r."HADM_ID" = HADM_ID_ and r."EDOUTTIME" = EDOUTTIME_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_history_log" t
      where t."HADM_ID" = r."HADM_ID"
        and t."EDOUTTIME" = r."EDOUTTIME"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : ADMISSIONS_EDOUTTIME_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_history_log_nocontradiction_check"
  (HADM_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_history_log" t
    on t."HADM_ID" = r."HADM_ID"
   and t."EDOUTTIME" <> r."EDOUTTIME"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."HADM_ID" = HADM_ID_
);

-- Temporal denseness check for : ADMISSIONS_history_log -> ADMISSIONS_EDOUTTIME_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_history_log_ADMISSIONS_history_log_denseness_check"
  (HADM_ID_ INTEGER)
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
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_history_log"
        where "HADM_ID" = HADM_ID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" src
           where src."HADM_ID" = HADM_ID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_history_log" dst
           where dst."HADM_ID" = HADM_ID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log_noredundancy_check"
  (HADM_ID_ INTEGER, HOSPITAL_EXPIRE_FLAG_ SMALLINT)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log" r
  where r."HADM_ID" = HADM_ID_ and r."HOSPITAL_EXPIRE_FLAG" = HOSPITAL_EXPIRE_FLAG_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log" t
      where t."HADM_ID" = r."HADM_ID"
        and t."HOSPITAL_EXPIRE_FLAG" = r."HOSPITAL_EXPIRE_FLAG"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log_nocontradiction_check"
  (HADM_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log" t
    on t."HADM_ID" = r."HADM_ID"
   and t."HOSPITAL_EXPIRE_FLAG" <> r."HOSPITAL_EXPIRE_FLAG"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."HADM_ID" = HADM_ID_
);

-- Temporal denseness check for : ADMISSIONS_history_log -> ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log_ADMISSIONS_history_log_denseness_check"
  (HADM_ID_ INTEGER)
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
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log"
        where "HADM_ID" = HADM_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log"
        where "HADM_ID" = HADM_ID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" src
           where src."HADM_ID" = HADM_ID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log" dst
           where dst."HADM_ID" = HADM_ID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : TRANSFERS_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log_noredundancy_check"
  (TRANSFER_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log" r
  where r."TRANSFER_ID" = TRANSFER_ID_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log" t
      where t."TRANSFER_ID" = r."TRANSFER_ID"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal redundancy check for : TRANSFERS_SUBJECT_ID_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_history_log_noredundancy_check"
  (TRANSFER_ID_ INTEGER, SUBJECT_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_history_log" r
  where r."TRANSFER_ID" = TRANSFER_ID_ and r."SUBJECT_ID" = SUBJECT_ID_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_history_log" t
      where t."TRANSFER_ID" = r."TRANSFER_ID"
        and t."SUBJECT_ID" = r."SUBJECT_ID"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : TRANSFERS_SUBJECT_ID_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_history_log_nocontradiction_check"
  (TRANSFER_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_history_log" t
    on t."TRANSFER_ID" = r."TRANSFER_ID"
   and t."SUBJECT_ID" <> r."SUBJECT_ID"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."TRANSFER_ID" = TRANSFER_ID_
);

-- Temporal denseness check for : TRANSFERS_history_log -> TRANSFERS_SUBJECT_ID_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_history_log_TRANSFERS_history_log_denseness_check"
  (TRANSFER_ID_ INTEGER)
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
        from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log"
        where "TRANSFER_ID" = TRANSFER_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log"
        where "TRANSFER_ID" = TRANSFER_ID_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_history_log"
        where "TRANSFER_ID" = TRANSFER_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_history_log"
        where "TRANSFER_ID" = TRANSFER_ID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log" src
           where src."TRANSFER_ID" = TRANSFER_ID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_history_log" dst
           where dst."TRANSFER_ID" = TRANSFER_ID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : TRANSFERS_HADM_ID_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_history_log_noredundancy_check"
  (TRANSFER_ID_ INTEGER, HADM_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_history_log" r
  where r."TRANSFER_ID" = TRANSFER_ID_ and r."HADM_ID" = HADM_ID_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_history_log" t
      where t."TRANSFER_ID" = r."TRANSFER_ID"
        and t."HADM_ID" = r."HADM_ID"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : TRANSFERS_HADM_ID_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_history_log_nocontradiction_check"
  (TRANSFER_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_history_log" t
    on t."TRANSFER_ID" = r."TRANSFER_ID"
   and t."HADM_ID" <> r."HADM_ID"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."TRANSFER_ID" = TRANSFER_ID_
);

-- Temporal denseness check for : TRANSFERS_history_log -> TRANSFERS_HADM_ID_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_history_log_TRANSFERS_history_log_denseness_check"
  (TRANSFER_ID_ INTEGER)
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
        from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log"
        where "TRANSFER_ID" = TRANSFER_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log"
        where "TRANSFER_ID" = TRANSFER_ID_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_history_log"
        where "TRANSFER_ID" = TRANSFER_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_history_log"
        where "TRANSFER_ID" = TRANSFER_ID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log" src
           where src."TRANSFER_ID" = TRANSFER_ID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_history_log" dst
           where dst."TRANSFER_ID" = TRANSFER_ID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : TRANSFERS_EVENTTYPE_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_history_log_noredundancy_check"
  (TRANSFER_ID_ INTEGER, EVENTTYPE_ VARCHAR(10))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_history_log" r
  where r."TRANSFER_ID" = TRANSFER_ID_ and r."EVENTTYPE" = EVENTTYPE_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_history_log" t
      where t."TRANSFER_ID" = r."TRANSFER_ID"
        and t."EVENTTYPE" = r."EVENTTYPE"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : TRANSFERS_EVENTTYPE_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_history_log_nocontradiction_check"
  (TRANSFER_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_history_log" t
    on t."TRANSFER_ID" = r."TRANSFER_ID"
   and t."EVENTTYPE" <> r."EVENTTYPE"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."TRANSFER_ID" = TRANSFER_ID_
);

-- Temporal denseness check for : TRANSFERS_history_log -> TRANSFERS_EVENTTYPE_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_history_log_TRANSFERS_history_log_denseness_check"
  (TRANSFER_ID_ INTEGER)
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
        from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log"
        where "TRANSFER_ID" = TRANSFER_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log"
        where "TRANSFER_ID" = TRANSFER_ID_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_history_log"
        where "TRANSFER_ID" = TRANSFER_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_history_log"
        where "TRANSFER_ID" = TRANSFER_ID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log" src
           where src."TRANSFER_ID" = TRANSFER_ID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_history_log" dst
           where dst."TRANSFER_ID" = TRANSFER_ID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : TRANSFERS_CAREUNIT_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_history_log_noredundancy_check"
  (TRANSFER_ID_ INTEGER, CAREUNIT_ VARCHAR(255))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_history_log" r
  where r."TRANSFER_ID" = TRANSFER_ID_ and r."CAREUNIT" = CAREUNIT_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_history_log" t
      where t."TRANSFER_ID" = r."TRANSFER_ID"
        and t."CAREUNIT" = r."CAREUNIT"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : TRANSFERS_CAREUNIT_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_history_log_nocontradiction_check"
  (TRANSFER_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_history_log" t
    on t."TRANSFER_ID" = r."TRANSFER_ID"
   and t."CAREUNIT" <> r."CAREUNIT"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."TRANSFER_ID" = TRANSFER_ID_
);

-- Temporal denseness check for : TRANSFERS_history_log -> TRANSFERS_CAREUNIT_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_history_log_TRANSFERS_history_log_denseness_check"
  (TRANSFER_ID_ INTEGER)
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
        from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log"
        where "TRANSFER_ID" = TRANSFER_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log"
        where "TRANSFER_ID" = TRANSFER_ID_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_history_log"
        where "TRANSFER_ID" = TRANSFER_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_history_log"
        where "TRANSFER_ID" = TRANSFER_ID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log" src
           where src."TRANSFER_ID" = TRANSFER_ID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_history_log" dst
           where dst."TRANSFER_ID" = TRANSFER_ID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : TRANSFERS_INTIME_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_history_log_noredundancy_check"
  (TRANSFER_ID_ INTEGER, INTIME_ TIMESTAMP)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_history_log" r
  where r."TRANSFER_ID" = TRANSFER_ID_ and r."INTIME" = INTIME_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_history_log" t
      where t."TRANSFER_ID" = r."TRANSFER_ID"
        and t."INTIME" = r."INTIME"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : TRANSFERS_INTIME_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_history_log_nocontradiction_check"
  (TRANSFER_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_history_log" t
    on t."TRANSFER_ID" = r."TRANSFER_ID"
   and t."INTIME" <> r."INTIME"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."TRANSFER_ID" = TRANSFER_ID_
);

-- Temporal denseness check for : TRANSFERS_history_log -> TRANSFERS_INTIME_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_history_log_TRANSFERS_history_log_denseness_check"
  (TRANSFER_ID_ INTEGER)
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
        from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log"
        where "TRANSFER_ID" = TRANSFER_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log"
        where "TRANSFER_ID" = TRANSFER_ID_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_history_log"
        where "TRANSFER_ID" = TRANSFER_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_history_log"
        where "TRANSFER_ID" = TRANSFER_ID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log" src
           where src."TRANSFER_ID" = TRANSFER_ID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_history_log" dst
           where dst."TRANSFER_ID" = TRANSFER_ID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : TRANSFERS_OUTTIME_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_history_log_noredundancy_check"
  (TRANSFER_ID_ INTEGER, OUTTIME_ TIMESTAMP)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_history_log" r
  where r."TRANSFER_ID" = TRANSFER_ID_ and r."OUTTIME" = OUTTIME_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_history_log" t
      where t."TRANSFER_ID" = r."TRANSFER_ID"
        and t."OUTTIME" = r."OUTTIME"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : TRANSFERS_OUTTIME_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_history_log_nocontradiction_check"
  (TRANSFER_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_history_log" t
    on t."TRANSFER_ID" = r."TRANSFER_ID"
   and t."OUTTIME" <> r."OUTTIME"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."TRANSFER_ID" = TRANSFER_ID_
);

-- Temporal denseness check for : TRANSFERS_history_log -> TRANSFERS_OUTTIME_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_history_log_TRANSFERS_history_log_denseness_check"
  (TRANSFER_ID_ INTEGER)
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
        from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log"
        where "TRANSFER_ID" = TRANSFER_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log"
        where "TRANSFER_ID" = TRANSFER_ID_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_history_log"
        where "TRANSFER_ID" = TRANSFER_ID_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_history_log"
        where "TRANSFER_ID" = TRANSFER_ID_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log" src
           where src."TRANSFER_ID" = TRANSFER_ID_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_history_log" dst
           where dst."TRANSFER_ID" = TRANSFER_ID_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : PRESCRIPTIONS_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log_noredundancy_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" r
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" t
      where t."PHARMACY_ID" = r."PHARMACY_ID"
        and t."DRUG_TYPE" = r."DRUG_TYPE"
        and t."DRUG" = r."DRUG"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal redundancy check for : PRESCRIPTIONS_SUBJECT_ID_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_history_log_noredundancy_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255), SUBJECT_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_history_log" r
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_ and r."SUBJECT_ID" = SUBJECT_ID_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_history_log" t
      where t."PHARMACY_ID" = r."PHARMACY_ID"
        and t."DRUG_TYPE" = r."DRUG_TYPE"
        and t."DRUG" = r."DRUG"
        and t."SUBJECT_ID" = r."SUBJECT_ID"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : PRESCRIPTIONS_SUBJECT_ID_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_history_log_nocontradiction_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_history_log" t
    on t."PHARMACY_ID" = r."PHARMACY_ID"
   and t."DRUG_TYPE" = r."DRUG_TYPE"
   and t."DRUG" = r."DRUG"
   and t."SUBJECT_ID" <> r."SUBJECT_ID"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_
);

-- Temporal denseness check for : PRESCRIPTIONS_history_log -> PRESCRIPTIONS_SUBJECT_ID_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_history_log_PRESCRIPTIONS_history_log_denseness_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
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
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" src
           where src."PHARMACY_ID" = PHARMACY_ID_ and src."DRUG_TYPE" = DRUG_TYPE_ and src."DRUG" = DRUG_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_history_log" dst
           where dst."PHARMACY_ID" = PHARMACY_ID_ and dst."DRUG_TYPE" = DRUG_TYPE_ and dst."DRUG" = DRUG_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : PRESCRIPTIONS_HADM_ID_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_history_log_noredundancy_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255), HADM_ID_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_history_log" r
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_ and r."HADM_ID" = HADM_ID_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_history_log" t
      where t."PHARMACY_ID" = r."PHARMACY_ID"
        and t."DRUG_TYPE" = r."DRUG_TYPE"
        and t."DRUG" = r."DRUG"
        and t."HADM_ID" = r."HADM_ID"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : PRESCRIPTIONS_HADM_ID_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_history_log_nocontradiction_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_history_log" t
    on t."PHARMACY_ID" = r."PHARMACY_ID"
   and t."DRUG_TYPE" = r."DRUG_TYPE"
   and t."DRUG" = r."DRUG"
   and t."HADM_ID" <> r."HADM_ID"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_
);

-- Temporal denseness check for : PRESCRIPTIONS_history_log -> PRESCRIPTIONS_HADM_ID_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_history_log_PRESCRIPTIONS_history_log_denseness_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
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
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" src
           where src."PHARMACY_ID" = PHARMACY_ID_ and src."DRUG_TYPE" = DRUG_TYPE_ and src."DRUG" = DRUG_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_history_log" dst
           where dst."PHARMACY_ID" = PHARMACY_ID_ and dst."DRUG_TYPE" = DRUG_TYPE_ and dst."DRUG" = DRUG_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : PRESCRIPTIONS_POE_ID_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_history_log_noredundancy_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255), POE_ID_ VARCHAR(25))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_history_log" r
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_ and r."POE_ID" = POE_ID_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_history_log" t
      where t."PHARMACY_ID" = r."PHARMACY_ID"
        and t."DRUG_TYPE" = r."DRUG_TYPE"
        and t."DRUG" = r."DRUG"
        and t."POE_ID" = r."POE_ID"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : PRESCRIPTIONS_POE_ID_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_history_log_nocontradiction_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_history_log" t
    on t."PHARMACY_ID" = r."PHARMACY_ID"
   and t."DRUG_TYPE" = r."DRUG_TYPE"
   and t."DRUG" = r."DRUG"
   and t."POE_ID" <> r."POE_ID"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_
);

-- Temporal denseness check for : PRESCRIPTIONS_history_log -> PRESCRIPTIONS_POE_ID_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_history_log_PRESCRIPTIONS_history_log_denseness_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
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
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" src
           where src."PHARMACY_ID" = PHARMACY_ID_ and src."DRUG_TYPE" = DRUG_TYPE_ and src."DRUG" = DRUG_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_history_log" dst
           where dst."PHARMACY_ID" = PHARMACY_ID_ and dst."DRUG_TYPE" = DRUG_TYPE_ and dst."DRUG" = DRUG_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : PRESCRIPTIONS_POE_SEQ_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_history_log_noredundancy_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255), POE_SEQ_ INTEGER)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_history_log" r
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_ and r."POE_SEQ" = POE_SEQ_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_history_log" t
      where t."PHARMACY_ID" = r."PHARMACY_ID"
        and t."DRUG_TYPE" = r."DRUG_TYPE"
        and t."DRUG" = r."DRUG"
        and t."POE_SEQ" = r."POE_SEQ"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : PRESCRIPTIONS_POE_SEQ_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_history_log_nocontradiction_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_history_log" t
    on t."PHARMACY_ID" = r."PHARMACY_ID"
   and t."DRUG_TYPE" = r."DRUG_TYPE"
   and t."DRUG" = r."DRUG"
   and t."POE_SEQ" <> r."POE_SEQ"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_
);

-- Temporal denseness check for : PRESCRIPTIONS_history_log -> PRESCRIPTIONS_POE_SEQ_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_history_log_PRESCRIPTIONS_history_log_denseness_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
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
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" src
           where src."PHARMACY_ID" = PHARMACY_ID_ and src."DRUG_TYPE" = DRUG_TYPE_ and src."DRUG" = DRUG_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_history_log" dst
           where dst."PHARMACY_ID" = PHARMACY_ID_ and dst."DRUG_TYPE" = DRUG_TYPE_ and dst."DRUG" = DRUG_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log_noredundancy_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255), ORDER_PROVIDER_ID_ VARCHAR(10))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log" r
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_ and r."ORDER_PROVIDER_ID" = ORDER_PROVIDER_ID_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log" t
      where t."PHARMACY_ID" = r."PHARMACY_ID"
        and t."DRUG_TYPE" = r."DRUG_TYPE"
        and t."DRUG" = r."DRUG"
        and t."ORDER_PROVIDER_ID" = r."ORDER_PROVIDER_ID"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log_nocontradiction_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log" t
    on t."PHARMACY_ID" = r."PHARMACY_ID"
   and t."DRUG_TYPE" = r."DRUG_TYPE"
   and t."DRUG" = r."DRUG"
   and t."ORDER_PROVIDER_ID" <> r."ORDER_PROVIDER_ID"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_
);

-- Temporal denseness check for : PRESCRIPTIONS_history_log -> PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log_PRESCRIPTIONS_history_log_denseness_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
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
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" src
           where src."PHARMACY_ID" = PHARMACY_ID_ and src."DRUG_TYPE" = DRUG_TYPE_ and src."DRUG" = DRUG_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log" dst
           where dst."PHARMACY_ID" = PHARMACY_ID_ and dst."DRUG_TYPE" = DRUG_TYPE_ and dst."DRUG" = DRUG_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : PRESCRIPTIONS_STARTTIME_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_history_log_noredundancy_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255), STARTTIME_ TIMESTAMP)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_history_log" r
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_ and r."STARTTIME" = STARTTIME_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_history_log" t
      where t."PHARMACY_ID" = r."PHARMACY_ID"
        and t."DRUG_TYPE" = r."DRUG_TYPE"
        and t."DRUG" = r."DRUG"
        and t."STARTTIME" = r."STARTTIME"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : PRESCRIPTIONS_STARTTIME_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_history_log_nocontradiction_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_history_log" t
    on t."PHARMACY_ID" = r."PHARMACY_ID"
   and t."DRUG_TYPE" = r."DRUG_TYPE"
   and t."DRUG" = r."DRUG"
   and t."STARTTIME" <> r."STARTTIME"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_
);

-- Temporal denseness check for : PRESCRIPTIONS_history_log -> PRESCRIPTIONS_STARTTIME_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_history_log_PRESCRIPTIONS_history_log_denseness_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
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
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" src
           where src."PHARMACY_ID" = PHARMACY_ID_ and src."DRUG_TYPE" = DRUG_TYPE_ and src."DRUG" = DRUG_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_history_log" dst
           where dst."PHARMACY_ID" = PHARMACY_ID_ and dst."DRUG_TYPE" = DRUG_TYPE_ and dst."DRUG" = DRUG_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : PRESCRIPTIONS_STOPTIME_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_history_log_noredundancy_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255), STOPTIME_ TIMESTAMP)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_history_log" r
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_ and r."STOPTIME" = STOPTIME_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_history_log" t
      where t."PHARMACY_ID" = r."PHARMACY_ID"
        and t."DRUG_TYPE" = r."DRUG_TYPE"
        and t."DRUG" = r."DRUG"
        and t."STOPTIME" = r."STOPTIME"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : PRESCRIPTIONS_STOPTIME_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_history_log_nocontradiction_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_history_log" t
    on t."PHARMACY_ID" = r."PHARMACY_ID"
   and t."DRUG_TYPE" = r."DRUG_TYPE"
   and t."DRUG" = r."DRUG"
   and t."STOPTIME" <> r."STOPTIME"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_
);

-- Temporal denseness check for : PRESCRIPTIONS_history_log -> PRESCRIPTIONS_STOPTIME_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_history_log_PRESCRIPTIONS_history_log_denseness_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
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
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" src
           where src."PHARMACY_ID" = PHARMACY_ID_ and src."DRUG_TYPE" = DRUG_TYPE_ and src."DRUG" = DRUG_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_history_log" dst
           where dst."PHARMACY_ID" = PHARMACY_ID_ and dst."DRUG_TYPE" = DRUG_TYPE_ and dst."DRUG" = DRUG_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log_noredundancy_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255), FORMULARY_DRUG_CD_ VARCHAR(50))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log" r
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_ and r."FORMULARY_DRUG_CD" = FORMULARY_DRUG_CD_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log" t
      where t."PHARMACY_ID" = r."PHARMACY_ID"
        and t."DRUG_TYPE" = r."DRUG_TYPE"
        and t."DRUG" = r."DRUG"
        and t."FORMULARY_DRUG_CD" = r."FORMULARY_DRUG_CD"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log_nocontradiction_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log" t
    on t."PHARMACY_ID" = r."PHARMACY_ID"
   and t."DRUG_TYPE" = r."DRUG_TYPE"
   and t."DRUG" = r."DRUG"
   and t."FORMULARY_DRUG_CD" <> r."FORMULARY_DRUG_CD"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_
);

-- Temporal denseness check for : PRESCRIPTIONS_history_log -> PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log_PRESCRIPTIONS_history_log_denseness_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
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
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" src
           where src."PHARMACY_ID" = PHARMACY_ID_ and src."DRUG_TYPE" = DRUG_TYPE_ and src."DRUG" = DRUG_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log" dst
           where dst."PHARMACY_ID" = PHARMACY_ID_ and dst."DRUG_TYPE" = DRUG_TYPE_ and dst."DRUG" = DRUG_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : PRESCRIPTIONS_GSN_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_history_log_noredundancy_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255), GSN_ VARCHAR(255))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_history_log" r
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_ and r."GSN" = GSN_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_history_log" t
      where t."PHARMACY_ID" = r."PHARMACY_ID"
        and t."DRUG_TYPE" = r."DRUG_TYPE"
        and t."DRUG" = r."DRUG"
        and t."GSN" = r."GSN"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : PRESCRIPTIONS_GSN_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_history_log_nocontradiction_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_history_log" t
    on t."PHARMACY_ID" = r."PHARMACY_ID"
   and t."DRUG_TYPE" = r."DRUG_TYPE"
   and t."DRUG" = r."DRUG"
   and t."GSN" <> r."GSN"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_
);

-- Temporal denseness check for : PRESCRIPTIONS_history_log -> PRESCRIPTIONS_GSN_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_history_log_PRESCRIPTIONS_history_log_denseness_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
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
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" src
           where src."PHARMACY_ID" = PHARMACY_ID_ and src."DRUG_TYPE" = DRUG_TYPE_ and src."DRUG" = DRUG_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_history_log" dst
           where dst."PHARMACY_ID" = PHARMACY_ID_ and dst."DRUG_TYPE" = DRUG_TYPE_ and dst."DRUG" = DRUG_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : PRESCRIPTIONS_NDC_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_history_log_noredundancy_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255), NDC_ VARCHAR(25))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_history_log" r
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_ and r."NDC" = NDC_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_history_log" t
      where t."PHARMACY_ID" = r."PHARMACY_ID"
        and t."DRUG_TYPE" = r."DRUG_TYPE"
        and t."DRUG" = r."DRUG"
        and t."NDC" = r."NDC"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : PRESCRIPTIONS_NDC_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_history_log_nocontradiction_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_history_log" t
    on t."PHARMACY_ID" = r."PHARMACY_ID"
   and t."DRUG_TYPE" = r."DRUG_TYPE"
   and t."DRUG" = r."DRUG"
   and t."NDC" <> r."NDC"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_
);

-- Temporal denseness check for : PRESCRIPTIONS_history_log -> PRESCRIPTIONS_NDC_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_history_log_PRESCRIPTIONS_history_log_denseness_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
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
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" src
           where src."PHARMACY_ID" = PHARMACY_ID_ and src."DRUG_TYPE" = DRUG_TYPE_ and src."DRUG" = DRUG_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_history_log" dst
           where dst."PHARMACY_ID" = PHARMACY_ID_ and dst."DRUG_TYPE" = DRUG_TYPE_ and dst."DRUG" = DRUG_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : PRESCRIPTIONS_PROD_STRENGTH_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_history_log_noredundancy_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255), PROD_STRENGTH_ VARCHAR(255))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_history_log" r
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_ and r."PROD_STRENGTH" = PROD_STRENGTH_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_history_log" t
      where t."PHARMACY_ID" = r."PHARMACY_ID"
        and t."DRUG_TYPE" = r."DRUG_TYPE"
        and t."DRUG" = r."DRUG"
        and t."PROD_STRENGTH" = r."PROD_STRENGTH"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : PRESCRIPTIONS_PROD_STRENGTH_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_history_log_nocontradiction_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_history_log" t
    on t."PHARMACY_ID" = r."PHARMACY_ID"
   and t."DRUG_TYPE" = r."DRUG_TYPE"
   and t."DRUG" = r."DRUG"
   and t."PROD_STRENGTH" <> r."PROD_STRENGTH"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_
);

-- Temporal denseness check for : PRESCRIPTIONS_history_log -> PRESCRIPTIONS_PROD_STRENGTH_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_history_log_PRESCRIPTIONS_history_log_denseness_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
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
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" src
           where src."PHARMACY_ID" = PHARMACY_ID_ and src."DRUG_TYPE" = DRUG_TYPE_ and src."DRUG" = DRUG_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_history_log" dst
           where dst."PHARMACY_ID" = PHARMACY_ID_ and dst."DRUG_TYPE" = DRUG_TYPE_ and dst."DRUG" = DRUG_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : PRESCRIPTIONS_FORM_RX_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_history_log_noredundancy_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255), FORM_RX_ VARCHAR(25))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_history_log" r
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_ and r."FORM_RX" = FORM_RX_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_history_log" t
      where t."PHARMACY_ID" = r."PHARMACY_ID"
        and t."DRUG_TYPE" = r."DRUG_TYPE"
        and t."DRUG" = r."DRUG"
        and t."FORM_RX" = r."FORM_RX"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : PRESCRIPTIONS_FORM_RX_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_history_log_nocontradiction_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_history_log" t
    on t."PHARMACY_ID" = r."PHARMACY_ID"
   and t."DRUG_TYPE" = r."DRUG_TYPE"
   and t."DRUG" = r."DRUG"
   and t."FORM_RX" <> r."FORM_RX"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_
);

-- Temporal denseness check for : PRESCRIPTIONS_history_log -> PRESCRIPTIONS_FORM_RX_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_history_log_PRESCRIPTIONS_history_log_denseness_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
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
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" src
           where src."PHARMACY_ID" = PHARMACY_ID_ and src."DRUG_TYPE" = DRUG_TYPE_ and src."DRUG" = DRUG_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_history_log" dst
           where dst."PHARMACY_ID" = PHARMACY_ID_ and dst."DRUG_TYPE" = DRUG_TYPE_ and dst."DRUG" = DRUG_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : PRESCRIPTIONS_DOSE_VAL_RX_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_history_log_noredundancy_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255), DOSE_VAL_RX_ VARCHAR(100))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_history_log" r
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_ and r."DOSE_VAL_RX" = DOSE_VAL_RX_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_history_log" t
      where t."PHARMACY_ID" = r."PHARMACY_ID"
        and t."DRUG_TYPE" = r."DRUG_TYPE"
        and t."DRUG" = r."DRUG"
        and t."DOSE_VAL_RX" = r."DOSE_VAL_RX"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : PRESCRIPTIONS_DOSE_VAL_RX_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_history_log_nocontradiction_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_history_log" t
    on t."PHARMACY_ID" = r."PHARMACY_ID"
   and t."DRUG_TYPE" = r."DRUG_TYPE"
   and t."DRUG" = r."DRUG"
   and t."DOSE_VAL_RX" <> r."DOSE_VAL_RX"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_
);

-- Temporal denseness check for : PRESCRIPTIONS_history_log -> PRESCRIPTIONS_DOSE_VAL_RX_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_history_log_PRESCRIPTIONS_history_log_denseness_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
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
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" src
           where src."PHARMACY_ID" = PHARMACY_ID_ and src."DRUG_TYPE" = DRUG_TYPE_ and src."DRUG" = DRUG_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_history_log" dst
           where dst."PHARMACY_ID" = PHARMACY_ID_ and dst."DRUG_TYPE" = DRUG_TYPE_ and dst."DRUG" = DRUG_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : PRESCRIPTIONS_DOSE_UNIT_RX_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_history_log_noredundancy_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255), DOSE_UNIT_RX_ VARCHAR(50))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_history_log" r
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_ and r."DOSE_UNIT_RX" = DOSE_UNIT_RX_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_history_log" t
      where t."PHARMACY_ID" = r."PHARMACY_ID"
        and t."DRUG_TYPE" = r."DRUG_TYPE"
        and t."DRUG" = r."DRUG"
        and t."DOSE_UNIT_RX" = r."DOSE_UNIT_RX"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : PRESCRIPTIONS_DOSE_UNIT_RX_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_history_log_nocontradiction_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_history_log" t
    on t."PHARMACY_ID" = r."PHARMACY_ID"
   and t."DRUG_TYPE" = r."DRUG_TYPE"
   and t."DRUG" = r."DRUG"
   and t."DOSE_UNIT_RX" <> r."DOSE_UNIT_RX"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_
);

-- Temporal denseness check for : PRESCRIPTIONS_history_log -> PRESCRIPTIONS_DOSE_UNIT_RX_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_history_log_PRESCRIPTIONS_history_log_denseness_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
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
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" src
           where src."PHARMACY_ID" = PHARMACY_ID_ and src."DRUG_TYPE" = DRUG_TYPE_ and src."DRUG" = DRUG_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_history_log" dst
           where dst."PHARMACY_ID" = PHARMACY_ID_ and dst."DRUG_TYPE" = DRUG_TYPE_ and dst."DRUG" = DRUG_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : PRESCRIPTIONS_FORM_VAL_DISP_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_history_log_noredundancy_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255), FORM_VAL_DISP_ VARCHAR(50))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_history_log" r
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_ and r."FORM_VAL_DISP" = FORM_VAL_DISP_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_history_log" t
      where t."PHARMACY_ID" = r."PHARMACY_ID"
        and t."DRUG_TYPE" = r."DRUG_TYPE"
        and t."DRUG" = r."DRUG"
        and t."FORM_VAL_DISP" = r."FORM_VAL_DISP"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : PRESCRIPTIONS_FORM_VAL_DISP_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_history_log_nocontradiction_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_history_log" t
    on t."PHARMACY_ID" = r."PHARMACY_ID"
   and t."DRUG_TYPE" = r."DRUG_TYPE"
   and t."DRUG" = r."DRUG"
   and t."FORM_VAL_DISP" <> r."FORM_VAL_DISP"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_
);

-- Temporal denseness check for : PRESCRIPTIONS_history_log -> PRESCRIPTIONS_FORM_VAL_DISP_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_history_log_PRESCRIPTIONS_history_log_denseness_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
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
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" src
           where src."PHARMACY_ID" = PHARMACY_ID_ and src."DRUG_TYPE" = DRUG_TYPE_ and src."DRUG" = DRUG_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_history_log" dst
           where dst."PHARMACY_ID" = PHARMACY_ID_ and dst."DRUG_TYPE" = DRUG_TYPE_ and dst."DRUG" = DRUG_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : PRESCRIPTIONS_FORM_UNIT_DISP_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_history_log_noredundancy_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255), FORM_UNIT_DISP_ VARCHAR(50))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_history_log" r
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_ and r."FORM_UNIT_DISP" = FORM_UNIT_DISP_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_history_log" t
      where t."PHARMACY_ID" = r."PHARMACY_ID"
        and t."DRUG_TYPE" = r."DRUG_TYPE"
        and t."DRUG" = r."DRUG"
        and t."FORM_UNIT_DISP" = r."FORM_UNIT_DISP"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : PRESCRIPTIONS_FORM_UNIT_DISP_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_history_log_nocontradiction_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_history_log" t
    on t."PHARMACY_ID" = r."PHARMACY_ID"
   and t."DRUG_TYPE" = r."DRUG_TYPE"
   and t."DRUG" = r."DRUG"
   and t."FORM_UNIT_DISP" <> r."FORM_UNIT_DISP"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_
);

-- Temporal denseness check for : PRESCRIPTIONS_history_log -> PRESCRIPTIONS_FORM_UNIT_DISP_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_history_log_PRESCRIPTIONS_history_log_denseness_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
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
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" src
           where src."PHARMACY_ID" = PHARMACY_ID_ and src."DRUG_TYPE" = DRUG_TYPE_ and src."DRUG" = DRUG_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_history_log" dst
           where dst."PHARMACY_ID" = PHARMACY_ID_ and dst."DRUG_TYPE" = DRUG_TYPE_ and dst."DRUG" = DRUG_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : PRESCRIPTIONS_DOSES_PER_24_HRS_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_history_log_noredundancy_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255), DOSES_PER_24_HRS_ REAL)
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_history_log" r
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_ and r."DOSES_PER_24_HRS" = DOSES_PER_24_HRS_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_history_log" t
      where t."PHARMACY_ID" = r."PHARMACY_ID"
        and t."DRUG_TYPE" = r."DRUG_TYPE"
        and t."DRUG" = r."DRUG"
        and t."DOSES_PER_24_HRS" = r."DOSES_PER_24_HRS"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : PRESCRIPTIONS_DOSES_PER_24_HRS_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_history_log_nocontradiction_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_history_log" t
    on t."PHARMACY_ID" = r."PHARMACY_ID"
   and t."DRUG_TYPE" = r."DRUG_TYPE"
   and t."DRUG" = r."DRUG"
   and t."DOSES_PER_24_HRS" <> r."DOSES_PER_24_HRS"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_
);

-- Temporal denseness check for : PRESCRIPTIONS_history_log -> PRESCRIPTIONS_DOSES_PER_24_HRS_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_history_log_PRESCRIPTIONS_history_log_denseness_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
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
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" src
           where src."PHARMACY_ID" = PHARMACY_ID_ and src."DRUG_TYPE" = DRUG_TYPE_ and src."DRUG" = DRUG_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_history_log" dst
           where dst."PHARMACY_ID" = PHARMACY_ID_ and dst."DRUG_TYPE" = DRUG_TYPE_ and dst."DRUG" = DRUG_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

-- Temporal redundancy check for : PRESCRIPTIONS_ROUTE_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_history_log_noredundancy_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255), ROUTE_ VARCHAR(50))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_history_log" r
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_ and r."ROUTE" = ROUTE_
    and (
      select count(*)
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_history_log" t
      where t."PHARMACY_ID" = r."PHARMACY_ID"
        and t."DRUG_TYPE" = r."DRUG_TYPE"
        and t."DRUG" = r."DRUG"
        and t."ROUTE" = r."ROUTE"
        and t."valid_time_start" < r."valid_time_end"
        and r."valid_time_start" < t."valid_time_end"
    ) > 1
);

-- Temporal contradiction check for : PRESCRIPTIONS_ROUTE_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_history_log_nocontradiction_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
returns boolean
language sql
return not exists (
  select 1
  from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_history_log" r
  inner join "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_history_log" t
    on t."PHARMACY_ID" = r."PHARMACY_ID"
   and t."DRUG_TYPE" = r."DRUG_TYPE"
   and t."DRUG" = r."DRUG"
   and t."ROUTE" <> r."ROUTE"
   and t."valid_time_start" < r."valid_time_end"
   and r."valid_time_start" < t."valid_time_end"
  where r."PHARMACY_ID" = PHARMACY_ID_ and r."DRUG_TYPE" = DRUG_TYPE_ and r."DRUG" = DRUG_
);

-- Temporal denseness check for : PRESCRIPTIONS_history_log -> PRESCRIPTIONS_ROUTE_history_log
create or replace function "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_history_log_PRESCRIPTIONS_history_log_denseness_check"
  (PHARMACY_ID_ INTEGER, DRUG_TYPE_ VARCHAR(20), DRUG_ VARCHAR(255))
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
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_start"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
        union
        select "valid_time_end"
        from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_history_log"
        where "PHARMACY_ID" = PHARMACY_ID_ and "DRUG_TYPE" = DRUG_TYPE_ and "DRUG" = DRUG_
      ) points
    ) segments
    where seg_end is not null
      and seg_start < seg_end
  ) seg
  where (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" src
           where src."PHARMACY_ID" = PHARMACY_ID_ and src."DRUG_TYPE" = DRUG_TYPE_ and src."DRUG" = DRUG_
             and src."valid_time_start" <= seg.seg_start
             and src."valid_time_end" >= seg.seg_end) then 1 else 0 end)
      + (case when exists (
           select 1
           from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_history_log" dst
           where dst."PHARMACY_ID" = PHARMACY_ID_ and dst."DRUG_TYPE" = DRUG_TYPE_ and dst."DRUG" = DRUG_
             and dst."valid_time_start" <= seg.seg_start
             and dst."valid_time_end" >= seg.seg_end) then 1 else 0 end) = 1
);

