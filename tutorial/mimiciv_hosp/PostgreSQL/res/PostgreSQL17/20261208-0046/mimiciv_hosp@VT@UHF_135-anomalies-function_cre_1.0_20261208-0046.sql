/*
-- =========================================================================== A
Schema     : mimiciv_hosp@VT@UHF
Creation   : 20261208-0046
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : PostgreSQL 17
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create the constraint functions.
  Assertion that cannot be defined directly using constraints
-- =========================================================================== A
*/

-- Temporal redundancy check for : patients_history_log
create or replace function "mimiciv_hosp@VT@UHF".patients_history_log_noredundancy_check
  (subject_id_ INT4)
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "subject_id"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".patients_history_log
      where "subject_id" = subject_id_
    ),
    anomalies as
      (
        select "subject_id"
             , point
             , count(*) as count
        from unpack
        group by "subject_id", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'patients_history_log relation has no redundancies';
    return true;
  else
    raise warning 'patients_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : patients_gender_history_log
create or replace function "mimiciv_hosp@VT@UHF".patients_gender_history_log_nocontradiction_check
  (subject_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "subject_id"
        , "gender"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".patients_gender_history_log
      where "subject_id" = subject_id_
    ),
  anomalies as
    (
      select "subject_id"
           , point
           , array_agg(distinct "gender") as contradictions
      from unpack
      group by "subject_id", point
      having count("gender") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'patients_gender_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'patients_gender_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : patients_gender_history_log -> patients_history_log
create or replace function "mimiciv_hosp@VT@UHF".patients_gender_history_log_patients_history_log_denseness_check
  (subject_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "subject_id"
           , "UHF".unfold("valid_time") as point
           , 'patients_gender_history_log' as source
      from "mimiciv_hosp@VT@UHF".patients_gender_history_log
      where "subject_id" = subject_id_
      union
      select "subject_id"
           , "UHF".unfold("valid_time") as point
           , 'patients_history_log' as source
      from "mimiciv_hosp@VT@UHF".patients_history_log
      where "subject_id" = subject_id_
    ),
    anomalies as
    (
      select "subject_id"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "subject_id", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'patients_gender_history_log and patients_history_log are dense';
    return true;
  else
    raise warning 'patients_gender_history_log and patients_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : patients_gender_history_log
create or replace function "mimiciv_hosp@VT@UHF".patients_gender_history_log_noredundancy_check
  (subject_id_ INT4, gender_ BPCHAR(1))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "subject_id", "gender"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".patients_gender_history_log
      where "subject_id" = subject_id_ and "gender" = gender_
    ),
    anomalies as
      (
        select "subject_id", "gender"
             , point
             , count(*) as count
        from unpack
        group by "subject_id", "gender", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'patients_gender_history_log relation has no redundancies';
    return true;
  else
    raise warning 'patients_gender_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : patients_anchor_age_history_log
create or replace function "mimiciv_hosp@VT@UHF".patients_anchor_age_history_log_nocontradiction_check
  (subject_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "subject_id"
        , "anchor_age"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".patients_anchor_age_history_log
      where "subject_id" = subject_id_
    ),
  anomalies as
    (
      select "subject_id"
           , point
           , array_agg(distinct "anchor_age") as contradictions
      from unpack
      group by "subject_id", point
      having count("anchor_age") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'patients_anchor_age_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'patients_anchor_age_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : patients_anchor_age_history_log -> patients_history_log
create or replace function "mimiciv_hosp@VT@UHF".patients_anchor_age_history_log_patients_history_log_denseness_check
  (subject_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "subject_id"
           , "UHF".unfold("valid_time") as point
           , 'patients_anchor_age_history_log' as source
      from "mimiciv_hosp@VT@UHF".patients_anchor_age_history_log
      where "subject_id" = subject_id_
      union
      select "subject_id"
           , "UHF".unfold("valid_time") as point
           , 'patients_history_log' as source
      from "mimiciv_hosp@VT@UHF".patients_history_log
      where "subject_id" = subject_id_
    ),
    anomalies as
    (
      select "subject_id"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "subject_id", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'patients_anchor_age_history_log and patients_history_log are dense';
    return true;
  else
    raise warning 'patients_anchor_age_history_log and patients_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : patients_anchor_age_history_log
create or replace function "mimiciv_hosp@VT@UHF".patients_anchor_age_history_log_noredundancy_check
  (subject_id_ INT4, anchor_age_ INT2)
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "subject_id", "anchor_age"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".patients_anchor_age_history_log
      where "subject_id" = subject_id_ and "anchor_age" = anchor_age_
    ),
    anomalies as
      (
        select "subject_id", "anchor_age"
             , point
             , count(*) as count
        from unpack
        group by "subject_id", "anchor_age", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'patients_anchor_age_history_log relation has no redundancies';
    return true;
  else
    raise warning 'patients_anchor_age_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : patients_anchor_year_history_log
create or replace function "mimiciv_hosp@VT@UHF".patients_anchor_year_history_log_nocontradiction_check
  (subject_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "subject_id"
        , "anchor_year"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".patients_anchor_year_history_log
      where "subject_id" = subject_id_
    ),
  anomalies as
    (
      select "subject_id"
           , point
           , array_agg(distinct "anchor_year") as contradictions
      from unpack
      group by "subject_id", point
      having count("anchor_year") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'patients_anchor_year_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'patients_anchor_year_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : patients_anchor_year_history_log -> patients_history_log
create or replace function "mimiciv_hosp@VT@UHF".patients_anchor_year_history_log_patients_history_log_denseness_check
  (subject_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "subject_id"
           , "UHF".unfold("valid_time") as point
           , 'patients_anchor_year_history_log' as source
      from "mimiciv_hosp@VT@UHF".patients_anchor_year_history_log
      where "subject_id" = subject_id_
      union
      select "subject_id"
           , "UHF".unfold("valid_time") as point
           , 'patients_history_log' as source
      from "mimiciv_hosp@VT@UHF".patients_history_log
      where "subject_id" = subject_id_
    ),
    anomalies as
    (
      select "subject_id"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "subject_id", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'patients_anchor_year_history_log and patients_history_log are dense';
    return true;
  else
    raise warning 'patients_anchor_year_history_log and patients_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : patients_anchor_year_history_log
create or replace function "mimiciv_hosp@VT@UHF".patients_anchor_year_history_log_noredundancy_check
  (subject_id_ INT4, anchor_year_ INT2)
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "subject_id", "anchor_year"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".patients_anchor_year_history_log
      where "subject_id" = subject_id_ and "anchor_year" = anchor_year_
    ),
    anomalies as
      (
        select "subject_id", "anchor_year"
             , point
             , count(*) as count
        from unpack
        group by "subject_id", "anchor_year", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'patients_anchor_year_history_log relation has no redundancies';
    return true;
  else
    raise warning 'patients_anchor_year_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : patients_anchor_year_group_history_log
create or replace function "mimiciv_hosp@VT@UHF".patients_anchor_year_group_history_log_nocontradiction_check
  (subject_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "subject_id"
        , "anchor_year_group"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".patients_anchor_year_group_history_log
      where "subject_id" = subject_id_
    ),
  anomalies as
    (
      select "subject_id"
           , point
           , array_agg(distinct "anchor_year_group") as contradictions
      from unpack
      group by "subject_id", point
      having count("anchor_year_group") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'patients_anchor_year_group_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'patients_anchor_year_group_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : patients_anchor_year_group_history_log -> patients_history_log
create or replace function "mimiciv_hosp@VT@UHF".patients_anchor_year_group_history_log_patients_history_log_denseness_check
  (subject_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "subject_id"
           , "UHF".unfold("valid_time") as point
           , 'patients_anchor_year_group_history_log' as source
      from "mimiciv_hosp@VT@UHF".patients_anchor_year_group_history_log
      where "subject_id" = subject_id_
      union
      select "subject_id"
           , "UHF".unfold("valid_time") as point
           , 'patients_history_log' as source
      from "mimiciv_hosp@VT@UHF".patients_history_log
      where "subject_id" = subject_id_
    ),
    anomalies as
    (
      select "subject_id"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "subject_id", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'patients_anchor_year_group_history_log and patients_history_log are dense';
    return true;
  else
    raise warning 'patients_anchor_year_group_history_log and patients_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : patients_anchor_year_group_history_log
create or replace function "mimiciv_hosp@VT@UHF".patients_anchor_year_group_history_log_noredundancy_check
  (subject_id_ INT4, anchor_year_group_ VARCHAR(20))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "subject_id", "anchor_year_group"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".patients_anchor_year_group_history_log
      where "subject_id" = subject_id_ and "anchor_year_group" = anchor_year_group_
    ),
    anomalies as
      (
        select "subject_id", "anchor_year_group"
             , point
             , count(*) as count
        from unpack
        group by "subject_id", "anchor_year_group", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'patients_anchor_year_group_history_log relation has no redundancies';
    return true;
  else
    raise warning 'patients_anchor_year_group_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : patients_dod_history_log
create or replace function "mimiciv_hosp@VT@UHF".patients_dod_history_log_nocontradiction_check
  (subject_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "subject_id"
        , "dod"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".patients_dod_history_log
      where "subject_id" = subject_id_
    ),
  anomalies as
    (
      select "subject_id"
           , point
           , array_agg(distinct "dod") as contradictions
      from unpack
      group by "subject_id", point
      having count("dod") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'patients_dod_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'patients_dod_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : patients_dod_history_log -> patients_history_log
create or replace function "mimiciv_hosp@VT@UHF".patients_dod_history_log_patients_history_log_denseness_check
  (subject_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "subject_id"
           , "UHF".unfold("valid_time") as point
           , 'patients_dod_history_log' as source
      from "mimiciv_hosp@VT@UHF".patients_dod_history_log
      where "subject_id" = subject_id_
      union
      select "subject_id"
           , "UHF".unfold("valid_time") as point
           , 'patients_history_log' as source
      from "mimiciv_hosp@VT@UHF".patients_history_log
      where "subject_id" = subject_id_
    ),
    anomalies as
    (
      select "subject_id"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "subject_id", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'patients_dod_history_log and patients_history_log are dense';
    return true;
  else
    raise warning 'patients_dod_history_log and patients_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : patients_dod_history_log
create or replace function "mimiciv_hosp@VT@UHF".patients_dod_history_log_noredundancy_check
  (subject_id_ INT4, dod_ DATE)
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "subject_id", "dod"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".patients_dod_history_log
      where "subject_id" = subject_id_ and "dod" = dod_
    ),
    anomalies as
      (
        select "subject_id", "dod"
             , point
             , count(*) as count
        from unpack
        group by "subject_id", "dod", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'patients_dod_history_log relation has no redundancies';
    return true;
  else
    raise warning 'patients_dod_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : admissions_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_history_log_noredundancy_check
  (hadm_id_ INT4)
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_history_log
      where "hadm_id" = hadm_id_
    ),
    anomalies as
      (
        select "hadm_id"
             , point
             , count(*) as count
        from unpack
        group by "hadm_id", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_history_log relation has no redundancies';
    return true;
  else
    raise warning 'admissions_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : admissions_subject_id_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_subject_id_history_log_nocontradiction_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
        , "subject_id"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_subject_id_history_log
      where "hadm_id" = hadm_id_
    ),
  anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct "subject_id") as contradictions
      from unpack
      group by "hadm_id", point
      having count("subject_id") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_subject_id_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'admissions_subject_id_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_subject_id_history_log -> admissions_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_subject_id_history_log_admissions_history_log_denseness_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_subject_id_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_subject_id_history_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_history_log
      where "hadm_id" = hadm_id_
    ),
    anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "hadm_id", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_subject_id_history_log and admissions_history_log are dense';
    return true;
  else
    raise warning 'admissions_subject_id_history_log and admissions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : admissions_subject_id_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_subject_id_history_log_noredundancy_check
  (hadm_id_ INT4, subject_id_ INT4)
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id", "subject_id"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_subject_id_history_log
      where "hadm_id" = hadm_id_ and "subject_id" = subject_id_
    ),
    anomalies as
      (
        select "hadm_id", "subject_id"
             , point
             , count(*) as count
        from unpack
        group by "hadm_id", "subject_id", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_subject_id_history_log relation has no redundancies';
    return true;
  else
    raise warning 'admissions_subject_id_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : admissions_admittime_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_admittime_history_log_nocontradiction_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
        , "admittime"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_admittime_history_log
      where "hadm_id" = hadm_id_
    ),
  anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct "admittime") as contradictions
      from unpack
      group by "hadm_id", point
      having count("admittime") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_admittime_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'admissions_admittime_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_admittime_history_log -> admissions_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_admittime_history_log_admissions_history_log_denseness_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_admittime_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_admittime_history_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_history_log
      where "hadm_id" = hadm_id_
    ),
    anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "hadm_id", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_admittime_history_log and admissions_history_log are dense';
    return true;
  else
    raise warning 'admissions_admittime_history_log and admissions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : admissions_admittime_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_admittime_history_log_noredundancy_check
  (hadm_id_ INT4, admittime_ TIMESTAMP)
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id", "admittime"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_admittime_history_log
      where "hadm_id" = hadm_id_ and "admittime" = admittime_
    ),
    anomalies as
      (
        select "hadm_id", "admittime"
             , point
             , count(*) as count
        from unpack
        group by "hadm_id", "admittime", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_admittime_history_log relation has no redundancies';
    return true;
  else
    raise warning 'admissions_admittime_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : admissions_dischtime_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_dischtime_history_log_nocontradiction_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
        , "dischtime"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_dischtime_history_log
      where "hadm_id" = hadm_id_
    ),
  anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct "dischtime") as contradictions
      from unpack
      group by "hadm_id", point
      having count("dischtime") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_dischtime_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'admissions_dischtime_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_dischtime_history_log -> admissions_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_dischtime_history_log_admissions_history_log_denseness_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_dischtime_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_dischtime_history_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_history_log
      where "hadm_id" = hadm_id_
    ),
    anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "hadm_id", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_dischtime_history_log and admissions_history_log are dense';
    return true;
  else
    raise warning 'admissions_dischtime_history_log and admissions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : admissions_dischtime_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_dischtime_history_log_noredundancy_check
  (hadm_id_ INT4, dischtime_ TIMESTAMP)
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id", "dischtime"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_dischtime_history_log
      where "hadm_id" = hadm_id_ and "dischtime" = dischtime_
    ),
    anomalies as
      (
        select "hadm_id", "dischtime"
             , point
             , count(*) as count
        from unpack
        group by "hadm_id", "dischtime", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_dischtime_history_log relation has no redundancies';
    return true;
  else
    raise warning 'admissions_dischtime_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : admissions_deathtime_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_deathtime_history_log_nocontradiction_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
        , "deathtime"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_deathtime_history_log
      where "hadm_id" = hadm_id_
    ),
  anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct "deathtime") as contradictions
      from unpack
      group by "hadm_id", point
      having count("deathtime") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_deathtime_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'admissions_deathtime_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_deathtime_history_log -> admissions_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_deathtime_history_log_admissions_history_log_denseness_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_deathtime_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_deathtime_history_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_history_log
      where "hadm_id" = hadm_id_
    ),
    anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "hadm_id", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_deathtime_history_log and admissions_history_log are dense';
    return true;
  else
    raise warning 'admissions_deathtime_history_log and admissions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : admissions_deathtime_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_deathtime_history_log_noredundancy_check
  (hadm_id_ INT4, deathtime_ TIMESTAMP)
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id", "deathtime"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_deathtime_history_log
      where "hadm_id" = hadm_id_ and "deathtime" = deathtime_
    ),
    anomalies as
      (
        select "hadm_id", "deathtime"
             , point
             , count(*) as count
        from unpack
        group by "hadm_id", "deathtime", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_deathtime_history_log relation has no redundancies';
    return true;
  else
    raise warning 'admissions_deathtime_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : admissions_admission_type_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_admission_type_history_log_nocontradiction_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
        , "admission_type"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_admission_type_history_log
      where "hadm_id" = hadm_id_
    ),
  anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct "admission_type") as contradictions
      from unpack
      group by "hadm_id", point
      having count("admission_type") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_admission_type_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'admissions_admission_type_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_admission_type_history_log -> admissions_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_admission_type_history_log_admissions_history_log_denseness_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_admission_type_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_admission_type_history_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_history_log
      where "hadm_id" = hadm_id_
    ),
    anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "hadm_id", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_admission_type_history_log and admissions_history_log are dense';
    return true;
  else
    raise warning 'admissions_admission_type_history_log and admissions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : admissions_admission_type_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_admission_type_history_log_noredundancy_check
  (hadm_id_ INT4, admission_type_ VARCHAR(40))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id", "admission_type"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_admission_type_history_log
      where "hadm_id" = hadm_id_ and "admission_type" = admission_type_
    ),
    anomalies as
      (
        select "hadm_id", "admission_type"
             , point
             , count(*) as count
        from unpack
        group by "hadm_id", "admission_type", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_admission_type_history_log relation has no redundancies';
    return true;
  else
    raise warning 'admissions_admission_type_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : admissions_admit_provider_id_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_admit_provider_id_history_log_nocontradiction_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
        , "admit_provider_id"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_admit_provider_id_history_log
      where "hadm_id" = hadm_id_
    ),
  anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct "admit_provider_id") as contradictions
      from unpack
      group by "hadm_id", point
      having count("admit_provider_id") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_admit_provider_id_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'admissions_admit_provider_id_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_admit_provider_id_history_log -> admissions_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_admit_provider_id_history_log_admissions_history_log_denseness_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_admit_provider_id_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_admit_provider_id_history_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_history_log
      where "hadm_id" = hadm_id_
    ),
    anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "hadm_id", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_admit_provider_id_history_log and admissions_history_log are dense';
    return true;
  else
    raise warning 'admissions_admit_provider_id_history_log and admissions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : admissions_admit_provider_id_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_admit_provider_id_history_log_noredundancy_check
  (hadm_id_ INT4, admit_provider_id_ VARCHAR(10))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id", "admit_provider_id"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_admit_provider_id_history_log
      where "hadm_id" = hadm_id_ and "admit_provider_id" = admit_provider_id_
    ),
    anomalies as
      (
        select "hadm_id", "admit_provider_id"
             , point
             , count(*) as count
        from unpack
        group by "hadm_id", "admit_provider_id", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_admit_provider_id_history_log relation has no redundancies';
    return true;
  else
    raise warning 'admissions_admit_provider_id_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : admissions_admission_location_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_admission_location_history_log_nocontradiction_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
        , "admission_location"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_admission_location_history_log
      where "hadm_id" = hadm_id_
    ),
  anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct "admission_location") as contradictions
      from unpack
      group by "hadm_id", point
      having count("admission_location") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_admission_location_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'admissions_admission_location_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_admission_location_history_log -> admissions_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_admission_location_history_log_admissions_history_log_denseness_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_admission_location_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_admission_location_history_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_history_log
      where "hadm_id" = hadm_id_
    ),
    anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "hadm_id", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_admission_location_history_log and admissions_history_log are dense';
    return true;
  else
    raise warning 'admissions_admission_location_history_log and admissions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : admissions_admission_location_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_admission_location_history_log_noredundancy_check
  (hadm_id_ INT4, admission_location_ VARCHAR(60))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id", "admission_location"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_admission_location_history_log
      where "hadm_id" = hadm_id_ and "admission_location" = admission_location_
    ),
    anomalies as
      (
        select "hadm_id", "admission_location"
             , point
             , count(*) as count
        from unpack
        group by "hadm_id", "admission_location", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_admission_location_history_log relation has no redundancies';
    return true;
  else
    raise warning 'admissions_admission_location_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : admissions_discharge_location_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_discharge_location_history_log_nocontradiction_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
        , "discharge_location"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_discharge_location_history_log
      where "hadm_id" = hadm_id_
    ),
  anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct "discharge_location") as contradictions
      from unpack
      group by "hadm_id", point
      having count("discharge_location") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_discharge_location_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'admissions_discharge_location_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_discharge_location_history_log -> admissions_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_discharge_location_history_log_admissions_history_log_denseness_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_discharge_location_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_discharge_location_history_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_history_log
      where "hadm_id" = hadm_id_
    ),
    anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "hadm_id", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_discharge_location_history_log and admissions_history_log are dense';
    return true;
  else
    raise warning 'admissions_discharge_location_history_log and admissions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : admissions_discharge_location_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_discharge_location_history_log_noredundancy_check
  (hadm_id_ INT4, discharge_location_ VARCHAR(60))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id", "discharge_location"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_discharge_location_history_log
      where "hadm_id" = hadm_id_ and "discharge_location" = discharge_location_
    ),
    anomalies as
      (
        select "hadm_id", "discharge_location"
             , point
             , count(*) as count
        from unpack
        group by "hadm_id", "discharge_location", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_discharge_location_history_log relation has no redundancies';
    return true;
  else
    raise warning 'admissions_discharge_location_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : admissions_insurance_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_insurance_history_log_nocontradiction_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
        , "insurance"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_insurance_history_log
      where "hadm_id" = hadm_id_
    ),
  anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct "insurance") as contradictions
      from unpack
      group by "hadm_id", point
      having count("insurance") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_insurance_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'admissions_insurance_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_insurance_history_log -> admissions_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_insurance_history_log_admissions_history_log_denseness_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_insurance_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_insurance_history_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_history_log
      where "hadm_id" = hadm_id_
    ),
    anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "hadm_id", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_insurance_history_log and admissions_history_log are dense';
    return true;
  else
    raise warning 'admissions_insurance_history_log and admissions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : admissions_insurance_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_insurance_history_log_noredundancy_check
  (hadm_id_ INT4, insurance_ VARCHAR(255))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id", "insurance"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_insurance_history_log
      where "hadm_id" = hadm_id_ and "insurance" = insurance_
    ),
    anomalies as
      (
        select "hadm_id", "insurance"
             , point
             , count(*) as count
        from unpack
        group by "hadm_id", "insurance", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_insurance_history_log relation has no redundancies';
    return true;
  else
    raise warning 'admissions_insurance_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : admissions_language_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_language_history_log_nocontradiction_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
        , "language"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_language_history_log
      where "hadm_id" = hadm_id_
    ),
  anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct "language") as contradictions
      from unpack
      group by "hadm_id", point
      having count("language") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_language_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'admissions_language_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_language_history_log -> admissions_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_language_history_log_admissions_history_log_denseness_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_language_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_language_history_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_history_log
      where "hadm_id" = hadm_id_
    ),
    anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "hadm_id", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_language_history_log and admissions_history_log are dense';
    return true;
  else
    raise warning 'admissions_language_history_log and admissions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : admissions_language_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_language_history_log_noredundancy_check
  (hadm_id_ INT4, language_ VARCHAR(25))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id", "language"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_language_history_log
      where "hadm_id" = hadm_id_ and "language" = language_
    ),
    anomalies as
      (
        select "hadm_id", "language"
             , point
             , count(*) as count
        from unpack
        group by "hadm_id", "language", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_language_history_log relation has no redundancies';
    return true;
  else
    raise warning 'admissions_language_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : admissions_marital_status_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_marital_status_history_log_nocontradiction_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
        , "marital_status"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_marital_status_history_log
      where "hadm_id" = hadm_id_
    ),
  anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct "marital_status") as contradictions
      from unpack
      group by "hadm_id", point
      having count("marital_status") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_marital_status_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'admissions_marital_status_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_marital_status_history_log -> admissions_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_marital_status_history_log_admissions_history_log_denseness_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_marital_status_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_marital_status_history_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_history_log
      where "hadm_id" = hadm_id_
    ),
    anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "hadm_id", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_marital_status_history_log and admissions_history_log are dense';
    return true;
  else
    raise warning 'admissions_marital_status_history_log and admissions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : admissions_marital_status_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_marital_status_history_log_noredundancy_check
  (hadm_id_ INT4, marital_status_ VARCHAR(30))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id", "marital_status"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_marital_status_history_log
      where "hadm_id" = hadm_id_ and "marital_status" = marital_status_
    ),
    anomalies as
      (
        select "hadm_id", "marital_status"
             , point
             , count(*) as count
        from unpack
        group by "hadm_id", "marital_status", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_marital_status_history_log relation has no redundancies';
    return true;
  else
    raise warning 'admissions_marital_status_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : admissions_race_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_race_history_log_nocontradiction_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
        , "race"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_race_history_log
      where "hadm_id" = hadm_id_
    ),
  anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct "race") as contradictions
      from unpack
      group by "hadm_id", point
      having count("race") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_race_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'admissions_race_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_race_history_log -> admissions_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_race_history_log_admissions_history_log_denseness_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_race_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_race_history_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_history_log
      where "hadm_id" = hadm_id_
    ),
    anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "hadm_id", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_race_history_log and admissions_history_log are dense';
    return true;
  else
    raise warning 'admissions_race_history_log and admissions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : admissions_race_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_race_history_log_noredundancy_check
  (hadm_id_ INT4, race_ VARCHAR(80))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id", "race"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_race_history_log
      where "hadm_id" = hadm_id_ and "race" = race_
    ),
    anomalies as
      (
        select "hadm_id", "race"
             , point
             , count(*) as count
        from unpack
        group by "hadm_id", "race", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_race_history_log relation has no redundancies';
    return true;
  else
    raise warning 'admissions_race_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : admissions_edregtime_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_edregtime_history_log_nocontradiction_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
        , "edregtime"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_edregtime_history_log
      where "hadm_id" = hadm_id_
    ),
  anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct "edregtime") as contradictions
      from unpack
      group by "hadm_id", point
      having count("edregtime") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_edregtime_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'admissions_edregtime_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_edregtime_history_log -> admissions_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_edregtime_history_log_admissions_history_log_denseness_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_edregtime_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_edregtime_history_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_history_log
      where "hadm_id" = hadm_id_
    ),
    anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "hadm_id", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_edregtime_history_log and admissions_history_log are dense';
    return true;
  else
    raise warning 'admissions_edregtime_history_log and admissions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : admissions_edregtime_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_edregtime_history_log_noredundancy_check
  (hadm_id_ INT4, edregtime_ TIMESTAMP)
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id", "edregtime"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_edregtime_history_log
      where "hadm_id" = hadm_id_ and "edregtime" = edregtime_
    ),
    anomalies as
      (
        select "hadm_id", "edregtime"
             , point
             , count(*) as count
        from unpack
        group by "hadm_id", "edregtime", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_edregtime_history_log relation has no redundancies';
    return true;
  else
    raise warning 'admissions_edregtime_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : admissions_edouttime_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_edouttime_history_log_nocontradiction_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
        , "edouttime"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_edouttime_history_log
      where "hadm_id" = hadm_id_
    ),
  anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct "edouttime") as contradictions
      from unpack
      group by "hadm_id", point
      having count("edouttime") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_edouttime_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'admissions_edouttime_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_edouttime_history_log -> admissions_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_edouttime_history_log_admissions_history_log_denseness_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_edouttime_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_edouttime_history_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_history_log
      where "hadm_id" = hadm_id_
    ),
    anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "hadm_id", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_edouttime_history_log and admissions_history_log are dense';
    return true;
  else
    raise warning 'admissions_edouttime_history_log and admissions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : admissions_edouttime_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_edouttime_history_log_noredundancy_check
  (hadm_id_ INT4, edouttime_ TIMESTAMP)
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id", "edouttime"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_edouttime_history_log
      where "hadm_id" = hadm_id_ and "edouttime" = edouttime_
    ),
    anomalies as
      (
        select "hadm_id", "edouttime"
             , point
             , count(*) as count
        from unpack
        group by "hadm_id", "edouttime", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_edouttime_history_log relation has no redundancies';
    return true;
  else
    raise warning 'admissions_edouttime_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : admissions_hospital_expire_flag_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_hospital_expire_flag_history_log_nocontradiction_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
        , "hospital_expire_flag"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_hospital_expire_flag_history_log
      where "hadm_id" = hadm_id_
    ),
  anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct "hospital_expire_flag") as contradictions
      from unpack
      group by "hadm_id", point
      having count("hospital_expire_flag") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_hospital_expire_flag_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'admissions_hospital_expire_flag_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_hospital_expire_flag_history_log -> admissions_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_hospital_expire_flag_history_log_admissions_history_log_denseness_check
  (hadm_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_hospital_expire_flag_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_hospital_expire_flag_history_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("valid_time") as point
           , 'admissions_history_log' as source
      from "mimiciv_hosp@VT@UHF".admissions_history_log
      where "hadm_id" = hadm_id_
    ),
    anomalies as
    (
      select "hadm_id"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "hadm_id", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_hospital_expire_flag_history_log and admissions_history_log are dense';
    return true;
  else
    raise warning 'admissions_hospital_expire_flag_history_log and admissions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : admissions_hospital_expire_flag_history_log
create or replace function "mimiciv_hosp@VT@UHF".admissions_hospital_expire_flag_history_log_noredundancy_check
  (hadm_id_ INT4, hospital_expire_flag_ INT2)
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "hadm_id", "hospital_expire_flag"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".admissions_hospital_expire_flag_history_log
      where "hadm_id" = hadm_id_ and "hospital_expire_flag" = hospital_expire_flag_
    ),
    anomalies as
      (
        select "hadm_id", "hospital_expire_flag"
             , point
             , count(*) as count
        from unpack
        group by "hadm_id", "hospital_expire_flag", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'admissions_hospital_expire_flag_history_log relation has no redundancies';
    return true;
  else
    raise warning 'admissions_hospital_expire_flag_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : transfers_history_log
create or replace function "mimiciv_hosp@VT@UHF".transfers_history_log_noredundancy_check
  (transfer_id_ INT4)
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "transfer_id"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".transfers_history_log
      where "transfer_id" = transfer_id_
    ),
    anomalies as
      (
        select "transfer_id"
             , point
             , count(*) as count
        from unpack
        group by "transfer_id", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'transfers_history_log relation has no redundancies';
    return true;
  else
    raise warning 'transfers_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : transfers_subject_id_history_log
create or replace function "mimiciv_hosp@VT@UHF".transfers_subject_id_history_log_nocontradiction_check
  (transfer_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "transfer_id"
        , "subject_id"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".transfers_subject_id_history_log
      where "transfer_id" = transfer_id_
    ),
  anomalies as
    (
      select "transfer_id"
           , point
           , array_agg(distinct "subject_id") as contradictions
      from unpack
      group by "transfer_id", point
      having count("subject_id") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'transfers_subject_id_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'transfers_subject_id_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : transfers_subject_id_history_log -> transfers_history_log
create or replace function "mimiciv_hosp@VT@UHF".transfers_subject_id_history_log_transfers_history_log_denseness_check
  (transfer_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "transfer_id"
           , "UHF".unfold("valid_time") as point
           , 'transfers_subject_id_history_log' as source
      from "mimiciv_hosp@VT@UHF".transfers_subject_id_history_log
      where "transfer_id" = transfer_id_
      union
      select "transfer_id"
           , "UHF".unfold("valid_time") as point
           , 'transfers_history_log' as source
      from "mimiciv_hosp@VT@UHF".transfers_history_log
      where "transfer_id" = transfer_id_
    ),
    anomalies as
    (
      select "transfer_id"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "transfer_id", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'transfers_subject_id_history_log and transfers_history_log are dense';
    return true;
  else
    raise warning 'transfers_subject_id_history_log and transfers_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : transfers_subject_id_history_log
create or replace function "mimiciv_hosp@VT@UHF".transfers_subject_id_history_log_noredundancy_check
  (transfer_id_ INT4, subject_id_ INT4)
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "transfer_id", "subject_id"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".transfers_subject_id_history_log
      where "transfer_id" = transfer_id_ and "subject_id" = subject_id_
    ),
    anomalies as
      (
        select "transfer_id", "subject_id"
             , point
             , count(*) as count
        from unpack
        group by "transfer_id", "subject_id", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'transfers_subject_id_history_log relation has no redundancies';
    return true;
  else
    raise warning 'transfers_subject_id_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : transfers_hadm_id_history_log
create or replace function "mimiciv_hosp@VT@UHF".transfers_hadm_id_history_log_nocontradiction_check
  (transfer_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "transfer_id"
        , "hadm_id"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".transfers_hadm_id_history_log
      where "transfer_id" = transfer_id_
    ),
  anomalies as
    (
      select "transfer_id"
           , point
           , array_agg(distinct "hadm_id") as contradictions
      from unpack
      group by "transfer_id", point
      having count("hadm_id") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'transfers_hadm_id_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'transfers_hadm_id_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : transfers_hadm_id_history_log -> transfers_history_log
create or replace function "mimiciv_hosp@VT@UHF".transfers_hadm_id_history_log_transfers_history_log_denseness_check
  (transfer_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "transfer_id"
           , "UHF".unfold("valid_time") as point
           , 'transfers_hadm_id_history_log' as source
      from "mimiciv_hosp@VT@UHF".transfers_hadm_id_history_log
      where "transfer_id" = transfer_id_
      union
      select "transfer_id"
           , "UHF".unfold("valid_time") as point
           , 'transfers_history_log' as source
      from "mimiciv_hosp@VT@UHF".transfers_history_log
      where "transfer_id" = transfer_id_
    ),
    anomalies as
    (
      select "transfer_id"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "transfer_id", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'transfers_hadm_id_history_log and transfers_history_log are dense';
    return true;
  else
    raise warning 'transfers_hadm_id_history_log and transfers_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : transfers_hadm_id_history_log
create or replace function "mimiciv_hosp@VT@UHF".transfers_hadm_id_history_log_noredundancy_check
  (transfer_id_ INT4, hadm_id_ INT4)
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "transfer_id", "hadm_id"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".transfers_hadm_id_history_log
      where "transfer_id" = transfer_id_ and "hadm_id" = hadm_id_
    ),
    anomalies as
      (
        select "transfer_id", "hadm_id"
             , point
             , count(*) as count
        from unpack
        group by "transfer_id", "hadm_id", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'transfers_hadm_id_history_log relation has no redundancies';
    return true;
  else
    raise warning 'transfers_hadm_id_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : transfers_eventtype_history_log
create or replace function "mimiciv_hosp@VT@UHF".transfers_eventtype_history_log_nocontradiction_check
  (transfer_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "transfer_id"
        , "eventtype"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".transfers_eventtype_history_log
      where "transfer_id" = transfer_id_
    ),
  anomalies as
    (
      select "transfer_id"
           , point
           , array_agg(distinct "eventtype") as contradictions
      from unpack
      group by "transfer_id", point
      having count("eventtype") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'transfers_eventtype_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'transfers_eventtype_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : transfers_eventtype_history_log -> transfers_history_log
create or replace function "mimiciv_hosp@VT@UHF".transfers_eventtype_history_log_transfers_history_log_denseness_check
  (transfer_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "transfer_id"
           , "UHF".unfold("valid_time") as point
           , 'transfers_eventtype_history_log' as source
      from "mimiciv_hosp@VT@UHF".transfers_eventtype_history_log
      where "transfer_id" = transfer_id_
      union
      select "transfer_id"
           , "UHF".unfold("valid_time") as point
           , 'transfers_history_log' as source
      from "mimiciv_hosp@VT@UHF".transfers_history_log
      where "transfer_id" = transfer_id_
    ),
    anomalies as
    (
      select "transfer_id"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "transfer_id", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'transfers_eventtype_history_log and transfers_history_log are dense';
    return true;
  else
    raise warning 'transfers_eventtype_history_log and transfers_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : transfers_eventtype_history_log
create or replace function "mimiciv_hosp@VT@UHF".transfers_eventtype_history_log_noredundancy_check
  (transfer_id_ INT4, eventtype_ VARCHAR(10))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "transfer_id", "eventtype"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".transfers_eventtype_history_log
      where "transfer_id" = transfer_id_ and "eventtype" = eventtype_
    ),
    anomalies as
      (
        select "transfer_id", "eventtype"
             , point
             , count(*) as count
        from unpack
        group by "transfer_id", "eventtype", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'transfers_eventtype_history_log relation has no redundancies';
    return true;
  else
    raise warning 'transfers_eventtype_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : transfers_careunit_history_log
create or replace function "mimiciv_hosp@VT@UHF".transfers_careunit_history_log_nocontradiction_check
  (transfer_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "transfer_id"
        , "careunit"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".transfers_careunit_history_log
      where "transfer_id" = transfer_id_
    ),
  anomalies as
    (
      select "transfer_id"
           , point
           , array_agg(distinct "careunit") as contradictions
      from unpack
      group by "transfer_id", point
      having count("careunit") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'transfers_careunit_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'transfers_careunit_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : transfers_careunit_history_log -> transfers_history_log
create or replace function "mimiciv_hosp@VT@UHF".transfers_careunit_history_log_transfers_history_log_denseness_check
  (transfer_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "transfer_id"
           , "UHF".unfold("valid_time") as point
           , 'transfers_careunit_history_log' as source
      from "mimiciv_hosp@VT@UHF".transfers_careunit_history_log
      where "transfer_id" = transfer_id_
      union
      select "transfer_id"
           , "UHF".unfold("valid_time") as point
           , 'transfers_history_log' as source
      from "mimiciv_hosp@VT@UHF".transfers_history_log
      where "transfer_id" = transfer_id_
    ),
    anomalies as
    (
      select "transfer_id"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "transfer_id", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'transfers_careunit_history_log and transfers_history_log are dense';
    return true;
  else
    raise warning 'transfers_careunit_history_log and transfers_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : transfers_careunit_history_log
create or replace function "mimiciv_hosp@VT@UHF".transfers_careunit_history_log_noredundancy_check
  (transfer_id_ INT4, careunit_ VARCHAR(255))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "transfer_id", "careunit"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".transfers_careunit_history_log
      where "transfer_id" = transfer_id_ and "careunit" = careunit_
    ),
    anomalies as
      (
        select "transfer_id", "careunit"
             , point
             , count(*) as count
        from unpack
        group by "transfer_id", "careunit", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'transfers_careunit_history_log relation has no redundancies';
    return true;
  else
    raise warning 'transfers_careunit_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : transfers_intime_history_log
create or replace function "mimiciv_hosp@VT@UHF".transfers_intime_history_log_nocontradiction_check
  (transfer_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "transfer_id"
        , "intime"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".transfers_intime_history_log
      where "transfer_id" = transfer_id_
    ),
  anomalies as
    (
      select "transfer_id"
           , point
           , array_agg(distinct "intime") as contradictions
      from unpack
      group by "transfer_id", point
      having count("intime") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'transfers_intime_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'transfers_intime_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : transfers_intime_history_log -> transfers_history_log
create or replace function "mimiciv_hosp@VT@UHF".transfers_intime_history_log_transfers_history_log_denseness_check
  (transfer_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "transfer_id"
           , "UHF".unfold("valid_time") as point
           , 'transfers_intime_history_log' as source
      from "mimiciv_hosp@VT@UHF".transfers_intime_history_log
      where "transfer_id" = transfer_id_
      union
      select "transfer_id"
           , "UHF".unfold("valid_time") as point
           , 'transfers_history_log' as source
      from "mimiciv_hosp@VT@UHF".transfers_history_log
      where "transfer_id" = transfer_id_
    ),
    anomalies as
    (
      select "transfer_id"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "transfer_id", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'transfers_intime_history_log and transfers_history_log are dense';
    return true;
  else
    raise warning 'transfers_intime_history_log and transfers_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : transfers_intime_history_log
create or replace function "mimiciv_hosp@VT@UHF".transfers_intime_history_log_noredundancy_check
  (transfer_id_ INT4, intime_ TIMESTAMP)
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "transfer_id", "intime"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".transfers_intime_history_log
      where "transfer_id" = transfer_id_ and "intime" = intime_
    ),
    anomalies as
      (
        select "transfer_id", "intime"
             , point
             , count(*) as count
        from unpack
        group by "transfer_id", "intime", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'transfers_intime_history_log relation has no redundancies';
    return true;
  else
    raise warning 'transfers_intime_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : transfers_outtime_history_log
create or replace function "mimiciv_hosp@VT@UHF".transfers_outtime_history_log_nocontradiction_check
  (transfer_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "transfer_id"
        , "outtime"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".transfers_outtime_history_log
      where "transfer_id" = transfer_id_
    ),
  anomalies as
    (
      select "transfer_id"
           , point
           , array_agg(distinct "outtime") as contradictions
      from unpack
      group by "transfer_id", point
      having count("outtime") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'transfers_outtime_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'transfers_outtime_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : transfers_outtime_history_log -> transfers_history_log
create or replace function "mimiciv_hosp@VT@UHF".transfers_outtime_history_log_transfers_history_log_denseness_check
  (transfer_id_ INT4)
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "transfer_id"
           , "UHF".unfold("valid_time") as point
           , 'transfers_outtime_history_log' as source
      from "mimiciv_hosp@VT@UHF".transfers_outtime_history_log
      where "transfer_id" = transfer_id_
      union
      select "transfer_id"
           , "UHF".unfold("valid_time") as point
           , 'transfers_history_log' as source
      from "mimiciv_hosp@VT@UHF".transfers_history_log
      where "transfer_id" = transfer_id_
    ),
    anomalies as
    (
      select "transfer_id"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "transfer_id", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'transfers_outtime_history_log and transfers_history_log are dense';
    return true;
  else
    raise warning 'transfers_outtime_history_log and transfers_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : transfers_outtime_history_log
create or replace function "mimiciv_hosp@VT@UHF".transfers_outtime_history_log_noredundancy_check
  (transfer_id_ INT4, outtime_ TIMESTAMP)
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "transfer_id", "outtime"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".transfers_outtime_history_log
      where "transfer_id" = transfer_id_ and "outtime" = outtime_
    ),
    anomalies as
      (
        select "transfer_id", "outtime"
             , point
             , count(*) as count
        from unpack
        group by "transfer_id", "outtime", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'transfers_outtime_history_log relation has no redundancies';
    return true;
  else
    raise warning 'transfers_outtime_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : prescriptions_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_history_log_noredundancy_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
    anomalies as
      (
        select "pharmacy_id", "drug_type", "drug"
             , point
             , count(*) as count
        from unpack
        group by "pharmacy_id", "drug_type", "drug", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_history_log relation has no redundancies';
    return true;
  else
    raise warning 'prescriptions_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : prescriptions_subject_id_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_subject_id_history_log_nocontradiction_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
        , "subject_id"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_subject_id_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
  anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct "subject_id") as contradictions
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
      having count("subject_id") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_subject_id_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'prescriptions_subject_id_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_subject_id_history_log -> prescriptions_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_subject_id_history_log_prescriptions_history_log_denseness_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_subject_id_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_subject_id_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
    anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_subject_id_history_log and prescriptions_history_log are dense';
    return true;
  else
    raise warning 'prescriptions_subject_id_history_log and prescriptions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : prescriptions_subject_id_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_subject_id_history_log_noredundancy_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255), subject_id_ INT4)
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug", "subject_id"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_subject_id_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_ and "subject_id" = subject_id_
    ),
    anomalies as
      (
        select "pharmacy_id", "drug_type", "drug", "subject_id"
             , point
             , count(*) as count
        from unpack
        group by "pharmacy_id", "drug_type", "drug", "subject_id", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_subject_id_history_log relation has no redundancies';
    return true;
  else
    raise warning 'prescriptions_subject_id_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : prescriptions_hadm_id_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_hadm_id_history_log_nocontradiction_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
        , "hadm_id"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_hadm_id_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
  anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct "hadm_id") as contradictions
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
      having count("hadm_id") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_hadm_id_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'prescriptions_hadm_id_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_hadm_id_history_log -> prescriptions_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_hadm_id_history_log_prescriptions_history_log_denseness_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_hadm_id_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_hadm_id_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
    anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_hadm_id_history_log and prescriptions_history_log are dense';
    return true;
  else
    raise warning 'prescriptions_hadm_id_history_log and prescriptions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : prescriptions_hadm_id_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_hadm_id_history_log_noredundancy_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255), hadm_id_ INT4)
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug", "hadm_id"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_hadm_id_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_ and "hadm_id" = hadm_id_
    ),
    anomalies as
      (
        select "pharmacy_id", "drug_type", "drug", "hadm_id"
             , point
             , count(*) as count
        from unpack
        group by "pharmacy_id", "drug_type", "drug", "hadm_id", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_hadm_id_history_log relation has no redundancies';
    return true;
  else
    raise warning 'prescriptions_hadm_id_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : prescriptions_poe_id_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_poe_id_history_log_nocontradiction_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
        , "poe_id"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_poe_id_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
  anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct "poe_id") as contradictions
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
      having count("poe_id") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_poe_id_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'prescriptions_poe_id_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_poe_id_history_log -> prescriptions_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_poe_id_history_log_prescriptions_history_log_denseness_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_poe_id_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_poe_id_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
    anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_poe_id_history_log and prescriptions_history_log are dense';
    return true;
  else
    raise warning 'prescriptions_poe_id_history_log and prescriptions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : prescriptions_poe_id_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_poe_id_history_log_noredundancy_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255), poe_id_ VARCHAR(25))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug", "poe_id"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_poe_id_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_ and "poe_id" = poe_id_
    ),
    anomalies as
      (
        select "pharmacy_id", "drug_type", "drug", "poe_id"
             , point
             , count(*) as count
        from unpack
        group by "pharmacy_id", "drug_type", "drug", "poe_id", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_poe_id_history_log relation has no redundancies';
    return true;
  else
    raise warning 'prescriptions_poe_id_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : prescriptions_poe_seq_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_poe_seq_history_log_nocontradiction_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
        , "poe_seq"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_poe_seq_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
  anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct "poe_seq") as contradictions
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
      having count("poe_seq") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_poe_seq_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'prescriptions_poe_seq_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_poe_seq_history_log -> prescriptions_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_poe_seq_history_log_prescriptions_history_log_denseness_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_poe_seq_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_poe_seq_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
    anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_poe_seq_history_log and prescriptions_history_log are dense';
    return true;
  else
    raise warning 'prescriptions_poe_seq_history_log and prescriptions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : prescriptions_poe_seq_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_poe_seq_history_log_noredundancy_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255), poe_seq_ INT4)
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug", "poe_seq"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_poe_seq_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_ and "poe_seq" = poe_seq_
    ),
    anomalies as
      (
        select "pharmacy_id", "drug_type", "drug", "poe_seq"
             , point
             , count(*) as count
        from unpack
        group by "pharmacy_id", "drug_type", "drug", "poe_seq", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_poe_seq_history_log relation has no redundancies';
    return true;
  else
    raise warning 'prescriptions_poe_seq_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : prescriptions_order_provider_id_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_order_provider_id_history_log_nocontradiction_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
        , "order_provider_id"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_order_provider_id_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
  anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct "order_provider_id") as contradictions
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
      having count("order_provider_id") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_order_provider_id_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'prescriptions_order_provider_id_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_order_provider_id_history_log -> prescriptions_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_order_provider_id_history_log_prescriptions_history_log_denseness_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_order_provider_id_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_order_provider_id_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
    anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_order_provider_id_history_log and prescriptions_history_log are dense';
    return true;
  else
    raise warning 'prescriptions_order_provider_id_history_log and prescriptions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : prescriptions_order_provider_id_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_order_provider_id_history_log_noredundancy_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255), order_provider_id_ VARCHAR(10))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug", "order_provider_id"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_order_provider_id_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_ and "order_provider_id" = order_provider_id_
    ),
    anomalies as
      (
        select "pharmacy_id", "drug_type", "drug", "order_provider_id"
             , point
             , count(*) as count
        from unpack
        group by "pharmacy_id", "drug_type", "drug", "order_provider_id", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_order_provider_id_history_log relation has no redundancies';
    return true;
  else
    raise warning 'prescriptions_order_provider_id_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : prescriptions_starttime_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_starttime_history_log_nocontradiction_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
        , "starttime"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_starttime_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
  anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct "starttime") as contradictions
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
      having count("starttime") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_starttime_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'prescriptions_starttime_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_starttime_history_log -> prescriptions_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_starttime_history_log_prescriptions_history_log_denseness_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_starttime_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_starttime_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
    anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_starttime_history_log and prescriptions_history_log are dense';
    return true;
  else
    raise warning 'prescriptions_starttime_history_log and prescriptions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : prescriptions_starttime_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_starttime_history_log_noredundancy_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255), starttime_ TIMESTAMP)
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug", "starttime"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_starttime_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_ and "starttime" = starttime_
    ),
    anomalies as
      (
        select "pharmacy_id", "drug_type", "drug", "starttime"
             , point
             , count(*) as count
        from unpack
        group by "pharmacy_id", "drug_type", "drug", "starttime", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_starttime_history_log relation has no redundancies';
    return true;
  else
    raise warning 'prescriptions_starttime_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : prescriptions_stoptime_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_stoptime_history_log_nocontradiction_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
        , "stoptime"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_stoptime_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
  anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct "stoptime") as contradictions
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
      having count("stoptime") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_stoptime_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'prescriptions_stoptime_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_stoptime_history_log -> prescriptions_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_stoptime_history_log_prescriptions_history_log_denseness_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_stoptime_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_stoptime_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
    anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_stoptime_history_log and prescriptions_history_log are dense';
    return true;
  else
    raise warning 'prescriptions_stoptime_history_log and prescriptions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : prescriptions_stoptime_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_stoptime_history_log_noredundancy_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255), stoptime_ TIMESTAMP)
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug", "stoptime"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_stoptime_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_ and "stoptime" = stoptime_
    ),
    anomalies as
      (
        select "pharmacy_id", "drug_type", "drug", "stoptime"
             , point
             , count(*) as count
        from unpack
        group by "pharmacy_id", "drug_type", "drug", "stoptime", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_stoptime_history_log relation has no redundancies';
    return true;
  else
    raise warning 'prescriptions_stoptime_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : prescriptions_formulary_drug_cd_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_formulary_drug_cd_history_log_nocontradiction_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
        , "formulary_drug_cd"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_formulary_drug_cd_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
  anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct "formulary_drug_cd") as contradictions
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
      having count("formulary_drug_cd") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_formulary_drug_cd_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'prescriptions_formulary_drug_cd_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_formulary_drug_cd_history_log -> prescriptions_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_formulary_drug_cd_history_log_prescriptions_history_log_denseness_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_formulary_drug_cd_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_formulary_drug_cd_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
    anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_formulary_drug_cd_history_log and prescriptions_history_log are dense';
    return true;
  else
    raise warning 'prescriptions_formulary_drug_cd_history_log and prescriptions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : prescriptions_formulary_drug_cd_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_formulary_drug_cd_history_log_noredundancy_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255), formulary_drug_cd_ VARCHAR(50))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug", "formulary_drug_cd"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_formulary_drug_cd_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_ and "formulary_drug_cd" = formulary_drug_cd_
    ),
    anomalies as
      (
        select "pharmacy_id", "drug_type", "drug", "formulary_drug_cd"
             , point
             , count(*) as count
        from unpack
        group by "pharmacy_id", "drug_type", "drug", "formulary_drug_cd", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_formulary_drug_cd_history_log relation has no redundancies';
    return true;
  else
    raise warning 'prescriptions_formulary_drug_cd_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : prescriptions_gsn_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_gsn_history_log_nocontradiction_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
        , "gsn"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_gsn_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
  anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct "gsn") as contradictions
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
      having count("gsn") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_gsn_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'prescriptions_gsn_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_gsn_history_log -> prescriptions_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_gsn_history_log_prescriptions_history_log_denseness_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_gsn_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_gsn_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
    anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_gsn_history_log and prescriptions_history_log are dense';
    return true;
  else
    raise warning 'prescriptions_gsn_history_log and prescriptions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : prescriptions_gsn_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_gsn_history_log_noredundancy_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255), gsn_ VARCHAR(255))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug", "gsn"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_gsn_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_ and "gsn" = gsn_
    ),
    anomalies as
      (
        select "pharmacy_id", "drug_type", "drug", "gsn"
             , point
             , count(*) as count
        from unpack
        group by "pharmacy_id", "drug_type", "drug", "gsn", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_gsn_history_log relation has no redundancies';
    return true;
  else
    raise warning 'prescriptions_gsn_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : prescriptions_ndc_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_ndc_history_log_nocontradiction_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
        , "ndc"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_ndc_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
  anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct "ndc") as contradictions
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
      having count("ndc") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_ndc_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'prescriptions_ndc_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_ndc_history_log -> prescriptions_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_ndc_history_log_prescriptions_history_log_denseness_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_ndc_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_ndc_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
    anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_ndc_history_log and prescriptions_history_log are dense';
    return true;
  else
    raise warning 'prescriptions_ndc_history_log and prescriptions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : prescriptions_ndc_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_ndc_history_log_noredundancy_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255), ndc_ VARCHAR(25))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug", "ndc"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_ndc_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_ and "ndc" = ndc_
    ),
    anomalies as
      (
        select "pharmacy_id", "drug_type", "drug", "ndc"
             , point
             , count(*) as count
        from unpack
        group by "pharmacy_id", "drug_type", "drug", "ndc", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_ndc_history_log relation has no redundancies';
    return true;
  else
    raise warning 'prescriptions_ndc_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : prescriptions_prod_strength_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_prod_strength_history_log_nocontradiction_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
        , "prod_strength"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_prod_strength_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
  anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct "prod_strength") as contradictions
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
      having count("prod_strength") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_prod_strength_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'prescriptions_prod_strength_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_prod_strength_history_log -> prescriptions_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_prod_strength_history_log_prescriptions_history_log_denseness_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_prod_strength_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_prod_strength_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
    anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_prod_strength_history_log and prescriptions_history_log are dense';
    return true;
  else
    raise warning 'prescriptions_prod_strength_history_log and prescriptions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : prescriptions_prod_strength_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_prod_strength_history_log_noredundancy_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255), prod_strength_ VARCHAR(255))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug", "prod_strength"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_prod_strength_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_ and "prod_strength" = prod_strength_
    ),
    anomalies as
      (
        select "pharmacy_id", "drug_type", "drug", "prod_strength"
             , point
             , count(*) as count
        from unpack
        group by "pharmacy_id", "drug_type", "drug", "prod_strength", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_prod_strength_history_log relation has no redundancies';
    return true;
  else
    raise warning 'prescriptions_prod_strength_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : prescriptions_form_rx_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_form_rx_history_log_nocontradiction_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
        , "form_rx"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_form_rx_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
  anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct "form_rx") as contradictions
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
      having count("form_rx") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_form_rx_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'prescriptions_form_rx_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_form_rx_history_log -> prescriptions_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_form_rx_history_log_prescriptions_history_log_denseness_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_form_rx_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_form_rx_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
    anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_form_rx_history_log and prescriptions_history_log are dense';
    return true;
  else
    raise warning 'prescriptions_form_rx_history_log and prescriptions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : prescriptions_form_rx_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_form_rx_history_log_noredundancy_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255), form_rx_ VARCHAR(25))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug", "form_rx"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_form_rx_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_ and "form_rx" = form_rx_
    ),
    anomalies as
      (
        select "pharmacy_id", "drug_type", "drug", "form_rx"
             , point
             , count(*) as count
        from unpack
        group by "pharmacy_id", "drug_type", "drug", "form_rx", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_form_rx_history_log relation has no redundancies';
    return true;
  else
    raise warning 'prescriptions_form_rx_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : prescriptions_dose_val_rx_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_dose_val_rx_history_log_nocontradiction_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
        , "dose_val_rx"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_dose_val_rx_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
  anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct "dose_val_rx") as contradictions
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
      having count("dose_val_rx") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_dose_val_rx_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'prescriptions_dose_val_rx_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_dose_val_rx_history_log -> prescriptions_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_dose_val_rx_history_log_prescriptions_history_log_denseness_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_dose_val_rx_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_dose_val_rx_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
    anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_dose_val_rx_history_log and prescriptions_history_log are dense';
    return true;
  else
    raise warning 'prescriptions_dose_val_rx_history_log and prescriptions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : prescriptions_dose_val_rx_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_dose_val_rx_history_log_noredundancy_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255), dose_val_rx_ VARCHAR(100))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug", "dose_val_rx"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_dose_val_rx_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_ and "dose_val_rx" = dose_val_rx_
    ),
    anomalies as
      (
        select "pharmacy_id", "drug_type", "drug", "dose_val_rx"
             , point
             , count(*) as count
        from unpack
        group by "pharmacy_id", "drug_type", "drug", "dose_val_rx", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_dose_val_rx_history_log relation has no redundancies';
    return true;
  else
    raise warning 'prescriptions_dose_val_rx_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : prescriptions_dose_unit_rx_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_dose_unit_rx_history_log_nocontradiction_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
        , "dose_unit_rx"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_dose_unit_rx_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
  anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct "dose_unit_rx") as contradictions
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
      having count("dose_unit_rx") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_dose_unit_rx_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'prescriptions_dose_unit_rx_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_dose_unit_rx_history_log -> prescriptions_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_dose_unit_rx_history_log_prescriptions_history_log_denseness_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_dose_unit_rx_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_dose_unit_rx_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
    anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_dose_unit_rx_history_log and prescriptions_history_log are dense';
    return true;
  else
    raise warning 'prescriptions_dose_unit_rx_history_log and prescriptions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : prescriptions_dose_unit_rx_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_dose_unit_rx_history_log_noredundancy_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255), dose_unit_rx_ VARCHAR(50))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug", "dose_unit_rx"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_dose_unit_rx_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_ and "dose_unit_rx" = dose_unit_rx_
    ),
    anomalies as
      (
        select "pharmacy_id", "drug_type", "drug", "dose_unit_rx"
             , point
             , count(*) as count
        from unpack
        group by "pharmacy_id", "drug_type", "drug", "dose_unit_rx", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_dose_unit_rx_history_log relation has no redundancies';
    return true;
  else
    raise warning 'prescriptions_dose_unit_rx_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : prescriptions_form_val_disp_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_form_val_disp_history_log_nocontradiction_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
        , "form_val_disp"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_form_val_disp_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
  anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct "form_val_disp") as contradictions
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
      having count("form_val_disp") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_form_val_disp_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'prescriptions_form_val_disp_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_form_val_disp_history_log -> prescriptions_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_form_val_disp_history_log_prescriptions_history_log_denseness_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_form_val_disp_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_form_val_disp_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
    anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_form_val_disp_history_log and prescriptions_history_log are dense';
    return true;
  else
    raise warning 'prescriptions_form_val_disp_history_log and prescriptions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : prescriptions_form_val_disp_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_form_val_disp_history_log_noredundancy_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255), form_val_disp_ VARCHAR(50))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug", "form_val_disp"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_form_val_disp_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_ and "form_val_disp" = form_val_disp_
    ),
    anomalies as
      (
        select "pharmacy_id", "drug_type", "drug", "form_val_disp"
             , point
             , count(*) as count
        from unpack
        group by "pharmacy_id", "drug_type", "drug", "form_val_disp", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_form_val_disp_history_log relation has no redundancies';
    return true;
  else
    raise warning 'prescriptions_form_val_disp_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : prescriptions_form_unit_disp_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_form_unit_disp_history_log_nocontradiction_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
        , "form_unit_disp"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_form_unit_disp_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
  anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct "form_unit_disp") as contradictions
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
      having count("form_unit_disp") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_form_unit_disp_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'prescriptions_form_unit_disp_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_form_unit_disp_history_log -> prescriptions_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_form_unit_disp_history_log_prescriptions_history_log_denseness_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_form_unit_disp_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_form_unit_disp_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
    anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_form_unit_disp_history_log and prescriptions_history_log are dense';
    return true;
  else
    raise warning 'prescriptions_form_unit_disp_history_log and prescriptions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : prescriptions_form_unit_disp_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_form_unit_disp_history_log_noredundancy_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255), form_unit_disp_ VARCHAR(50))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug", "form_unit_disp"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_form_unit_disp_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_ and "form_unit_disp" = form_unit_disp_
    ),
    anomalies as
      (
        select "pharmacy_id", "drug_type", "drug", "form_unit_disp"
             , point
             , count(*) as count
        from unpack
        group by "pharmacy_id", "drug_type", "drug", "form_unit_disp", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_form_unit_disp_history_log relation has no redundancies';
    return true;
  else
    raise warning 'prescriptions_form_unit_disp_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : prescriptions_doses_per_24_hrs_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_doses_per_24_hrs_history_log_nocontradiction_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
        , "doses_per_24_hrs"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_doses_per_24_hrs_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
  anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct "doses_per_24_hrs") as contradictions
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
      having count("doses_per_24_hrs") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_doses_per_24_hrs_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'prescriptions_doses_per_24_hrs_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_doses_per_24_hrs_history_log -> prescriptions_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_doses_per_24_hrs_history_log_prescriptions_history_log_denseness_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_doses_per_24_hrs_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_doses_per_24_hrs_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
    anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_doses_per_24_hrs_history_log and prescriptions_history_log are dense';
    return true;
  else
    raise warning 'prescriptions_doses_per_24_hrs_history_log and prescriptions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : prescriptions_doses_per_24_hrs_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_doses_per_24_hrs_history_log_noredundancy_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255), doses_per_24_hrs_ FLOAT4)
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug", "doses_per_24_hrs"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_doses_per_24_hrs_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_ and "doses_per_24_hrs" = doses_per_24_hrs_
    ),
    anomalies as
      (
        select "pharmacy_id", "drug_type", "drug", "doses_per_24_hrs"
             , point
             , count(*) as count
        from unpack
        group by "pharmacy_id", "drug_type", "drug", "doses_per_24_hrs", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_doses_per_24_hrs_history_log relation has no redundancies';
    return true;
  else
    raise warning 'prescriptions_doses_per_24_hrs_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : prescriptions_route_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_route_history_log_nocontradiction_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
        , "route"
        , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_route_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
  anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct "route") as contradictions
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
      having count("route") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_route_history_log relation has no contradiction';
    return true;
  ELSE
    raise warning 'prescriptions_route_history_log has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_route_history_log -> prescriptions_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_route_history_log_prescriptions_history_log_denseness_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_route_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_route_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("valid_time") as point
           , 'prescriptions_history_log' as source
      from "mimiciv_hosp@VT@UHF".prescriptions_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
    ),
    anomalies as
    (
      select "pharmacy_id", "drug_type", "drug"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "pharmacy_id", "drug_type", "drug", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_route_history_log and prescriptions_history_log are dense';
    return true;
  else
    raise warning 'prescriptions_route_history_log and prescriptions_history_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : prescriptions_route_history_log
create or replace function "mimiciv_hosp@VT@UHF".prescriptions_route_history_log_noredundancy_check
  (pharmacy_id_ INT4, drug_type_ VARCHAR(20), drug_ VARCHAR(255), route_ VARCHAR(50))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "pharmacy_id", "drug_type", "drug", "route"
           , "UHF".unfold("valid_time") as point
      from "mimiciv_hosp@VT@UHF".prescriptions_route_history_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_ and "route" = route_
    ),
    anomalies as
      (
        select "pharmacy_id", "drug_type", "drug", "route"
             , point
             , count(*) as count
        from unpack
        group by "pharmacy_id", "drug_type", "drug", "route", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'prescriptions_route_history_log relation has no redundancies';
    return true;
  else
    raise warning 'prescriptions_route_history_log relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

