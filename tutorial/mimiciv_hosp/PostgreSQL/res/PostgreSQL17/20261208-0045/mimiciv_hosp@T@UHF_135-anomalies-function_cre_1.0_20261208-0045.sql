/*
-- =========================================================================== A
Schema     : mimiciv_hosp@T@UHF
Creation   : 20261208-0045
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : PostgreSQL 17
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create the constraint functions.
  Assertion that cannot be defined directly using constraints
-- =========================================================================== A
*/

-- Temporal denseness check for : patients_gender_log -> patients_log
create or replace function "mimiciv_hosp@T@UHF".patients_gender_log_patients_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'patients_gender_log' as source
      from "mimiciv_hosp@T@UHF".patients_gender_log
      where "subject_id" = subject_id_
      union
      select "subject_id"
           , "UHF".unfold("transaction_time") as point
           , 'patients_log' as source
      from "mimiciv_hosp@T@UHF".patients_log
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
    raise notice 'patients_gender_log and patients_log are dense';
    return true;
  else
    raise warning 'patients_gender_log and patients_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : patients_anchor_age_log -> patients_log
create or replace function "mimiciv_hosp@T@UHF".patients_anchor_age_log_patients_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'patients_anchor_age_log' as source
      from "mimiciv_hosp@T@UHF".patients_anchor_age_log
      where "subject_id" = subject_id_
      union
      select "subject_id"
           , "UHF".unfold("transaction_time") as point
           , 'patients_log' as source
      from "mimiciv_hosp@T@UHF".patients_log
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
    raise notice 'patients_anchor_age_log and patients_log are dense';
    return true;
  else
    raise warning 'patients_anchor_age_log and patients_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : patients_anchor_year_log -> patients_log
create or replace function "mimiciv_hosp@T@UHF".patients_anchor_year_log_patients_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'patients_anchor_year_log' as source
      from "mimiciv_hosp@T@UHF".patients_anchor_year_log
      where "subject_id" = subject_id_
      union
      select "subject_id"
           , "UHF".unfold("transaction_time") as point
           , 'patients_log' as source
      from "mimiciv_hosp@T@UHF".patients_log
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
    raise notice 'patients_anchor_year_log and patients_log are dense';
    return true;
  else
    raise warning 'patients_anchor_year_log and patients_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : patients_anchor_year_group_log -> patients_log
create or replace function "mimiciv_hosp@T@UHF".patients_anchor_year_group_log_patients_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'patients_anchor_year_group_log' as source
      from "mimiciv_hosp@T@UHF".patients_anchor_year_group_log
      where "subject_id" = subject_id_
      union
      select "subject_id"
           , "UHF".unfold("transaction_time") as point
           , 'patients_log' as source
      from "mimiciv_hosp@T@UHF".patients_log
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
    raise notice 'patients_anchor_year_group_log and patients_log are dense';
    return true;
  else
    raise warning 'patients_anchor_year_group_log and patients_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : patients_dod_log -> patients_log
create or replace function "mimiciv_hosp@T@UHF".patients_dod_log_patients_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'patients_dod_log' as source
      from "mimiciv_hosp@T@UHF".patients_dod_log
      where "subject_id" = subject_id_
      union
      select "subject_id"
           , "UHF".unfold("transaction_time") as point
           , 'patients_log' as source
      from "mimiciv_hosp@T@UHF".patients_log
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
    raise notice 'patients_dod_log and patients_log are dense';
    return true;
  else
    raise warning 'patients_dod_log and patients_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_subject_id_log -> admissions_log
create or replace function "mimiciv_hosp@T@UHF".admissions_subject_id_log_admissions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'admissions_subject_id_log' as source
      from "mimiciv_hosp@T@UHF".admissions_subject_id_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("transaction_time") as point
           , 'admissions_log' as source
      from "mimiciv_hosp@T@UHF".admissions_log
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
    raise notice 'admissions_subject_id_log and admissions_log are dense';
    return true;
  else
    raise warning 'admissions_subject_id_log and admissions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_admittime_log -> admissions_log
create or replace function "mimiciv_hosp@T@UHF".admissions_admittime_log_admissions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'admissions_admittime_log' as source
      from "mimiciv_hosp@T@UHF".admissions_admittime_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("transaction_time") as point
           , 'admissions_log' as source
      from "mimiciv_hosp@T@UHF".admissions_log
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
    raise notice 'admissions_admittime_log and admissions_log are dense';
    return true;
  else
    raise warning 'admissions_admittime_log and admissions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_dischtime_log -> admissions_log
create or replace function "mimiciv_hosp@T@UHF".admissions_dischtime_log_admissions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'admissions_dischtime_log' as source
      from "mimiciv_hosp@T@UHF".admissions_dischtime_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("transaction_time") as point
           , 'admissions_log' as source
      from "mimiciv_hosp@T@UHF".admissions_log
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
    raise notice 'admissions_dischtime_log and admissions_log are dense';
    return true;
  else
    raise warning 'admissions_dischtime_log and admissions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_deathtime_log -> admissions_log
create or replace function "mimiciv_hosp@T@UHF".admissions_deathtime_log_admissions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'admissions_deathtime_log' as source
      from "mimiciv_hosp@T@UHF".admissions_deathtime_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("transaction_time") as point
           , 'admissions_log' as source
      from "mimiciv_hosp@T@UHF".admissions_log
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
    raise notice 'admissions_deathtime_log and admissions_log are dense';
    return true;
  else
    raise warning 'admissions_deathtime_log and admissions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_admission_type_log -> admissions_log
create or replace function "mimiciv_hosp@T@UHF".admissions_admission_type_log_admissions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'admissions_admission_type_log' as source
      from "mimiciv_hosp@T@UHF".admissions_admission_type_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("transaction_time") as point
           , 'admissions_log' as source
      from "mimiciv_hosp@T@UHF".admissions_log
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
    raise notice 'admissions_admission_type_log and admissions_log are dense';
    return true;
  else
    raise warning 'admissions_admission_type_log and admissions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_admit_provider_id_log -> admissions_log
create or replace function "mimiciv_hosp@T@UHF".admissions_admit_provider_id_log_admissions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'admissions_admit_provider_id_log' as source
      from "mimiciv_hosp@T@UHF".admissions_admit_provider_id_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("transaction_time") as point
           , 'admissions_log' as source
      from "mimiciv_hosp@T@UHF".admissions_log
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
    raise notice 'admissions_admit_provider_id_log and admissions_log are dense';
    return true;
  else
    raise warning 'admissions_admit_provider_id_log and admissions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_admission_location_log -> admissions_log
create or replace function "mimiciv_hosp@T@UHF".admissions_admission_location_log_admissions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'admissions_admission_location_log' as source
      from "mimiciv_hosp@T@UHF".admissions_admission_location_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("transaction_time") as point
           , 'admissions_log' as source
      from "mimiciv_hosp@T@UHF".admissions_log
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
    raise notice 'admissions_admission_location_log and admissions_log are dense';
    return true;
  else
    raise warning 'admissions_admission_location_log and admissions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_discharge_location_log -> admissions_log
create or replace function "mimiciv_hosp@T@UHF".admissions_discharge_location_log_admissions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'admissions_discharge_location_log' as source
      from "mimiciv_hosp@T@UHF".admissions_discharge_location_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("transaction_time") as point
           , 'admissions_log' as source
      from "mimiciv_hosp@T@UHF".admissions_log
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
    raise notice 'admissions_discharge_location_log and admissions_log are dense';
    return true;
  else
    raise warning 'admissions_discharge_location_log and admissions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_insurance_log -> admissions_log
create or replace function "mimiciv_hosp@T@UHF".admissions_insurance_log_admissions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'admissions_insurance_log' as source
      from "mimiciv_hosp@T@UHF".admissions_insurance_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("transaction_time") as point
           , 'admissions_log' as source
      from "mimiciv_hosp@T@UHF".admissions_log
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
    raise notice 'admissions_insurance_log and admissions_log are dense';
    return true;
  else
    raise warning 'admissions_insurance_log and admissions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_language_log -> admissions_log
create or replace function "mimiciv_hosp@T@UHF".admissions_language_log_admissions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'admissions_language_log' as source
      from "mimiciv_hosp@T@UHF".admissions_language_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("transaction_time") as point
           , 'admissions_log' as source
      from "mimiciv_hosp@T@UHF".admissions_log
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
    raise notice 'admissions_language_log and admissions_log are dense';
    return true;
  else
    raise warning 'admissions_language_log and admissions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_marital_status_log -> admissions_log
create or replace function "mimiciv_hosp@T@UHF".admissions_marital_status_log_admissions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'admissions_marital_status_log' as source
      from "mimiciv_hosp@T@UHF".admissions_marital_status_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("transaction_time") as point
           , 'admissions_log' as source
      from "mimiciv_hosp@T@UHF".admissions_log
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
    raise notice 'admissions_marital_status_log and admissions_log are dense';
    return true;
  else
    raise warning 'admissions_marital_status_log and admissions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_race_log -> admissions_log
create or replace function "mimiciv_hosp@T@UHF".admissions_race_log_admissions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'admissions_race_log' as source
      from "mimiciv_hosp@T@UHF".admissions_race_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("transaction_time") as point
           , 'admissions_log' as source
      from "mimiciv_hosp@T@UHF".admissions_log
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
    raise notice 'admissions_race_log and admissions_log are dense';
    return true;
  else
    raise warning 'admissions_race_log and admissions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_edregtime_log -> admissions_log
create or replace function "mimiciv_hosp@T@UHF".admissions_edregtime_log_admissions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'admissions_edregtime_log' as source
      from "mimiciv_hosp@T@UHF".admissions_edregtime_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("transaction_time") as point
           , 'admissions_log' as source
      from "mimiciv_hosp@T@UHF".admissions_log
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
    raise notice 'admissions_edregtime_log and admissions_log are dense';
    return true;
  else
    raise warning 'admissions_edregtime_log and admissions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_edouttime_log -> admissions_log
create or replace function "mimiciv_hosp@T@UHF".admissions_edouttime_log_admissions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'admissions_edouttime_log' as source
      from "mimiciv_hosp@T@UHF".admissions_edouttime_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("transaction_time") as point
           , 'admissions_log' as source
      from "mimiciv_hosp@T@UHF".admissions_log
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
    raise notice 'admissions_edouttime_log and admissions_log are dense';
    return true;
  else
    raise warning 'admissions_edouttime_log and admissions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : admissions_hospital_expire_flag_log -> admissions_log
create or replace function "mimiciv_hosp@T@UHF".admissions_hospital_expire_flag_log_admissions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'admissions_hospital_expire_flag_log' as source
      from "mimiciv_hosp@T@UHF".admissions_hospital_expire_flag_log
      where "hadm_id" = hadm_id_
      union
      select "hadm_id"
           , "UHF".unfold("transaction_time") as point
           , 'admissions_log' as source
      from "mimiciv_hosp@T@UHF".admissions_log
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
    raise notice 'admissions_hospital_expire_flag_log and admissions_log are dense';
    return true;
  else
    raise warning 'admissions_hospital_expire_flag_log and admissions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : transfers_subject_id_log -> transfers_log
create or replace function "mimiciv_hosp@T@UHF".transfers_subject_id_log_transfers_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'transfers_subject_id_log' as source
      from "mimiciv_hosp@T@UHF".transfers_subject_id_log
      where "transfer_id" = transfer_id_
      union
      select "transfer_id"
           , "UHF".unfold("transaction_time") as point
           , 'transfers_log' as source
      from "mimiciv_hosp@T@UHF".transfers_log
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
    raise notice 'transfers_subject_id_log and transfers_log are dense';
    return true;
  else
    raise warning 'transfers_subject_id_log and transfers_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : transfers_hadm_id_log -> transfers_log
create or replace function "mimiciv_hosp@T@UHF".transfers_hadm_id_log_transfers_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'transfers_hadm_id_log' as source
      from "mimiciv_hosp@T@UHF".transfers_hadm_id_log
      where "transfer_id" = transfer_id_
      union
      select "transfer_id"
           , "UHF".unfold("transaction_time") as point
           , 'transfers_log' as source
      from "mimiciv_hosp@T@UHF".transfers_log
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
    raise notice 'transfers_hadm_id_log and transfers_log are dense';
    return true;
  else
    raise warning 'transfers_hadm_id_log and transfers_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : transfers_eventtype_log -> transfers_log
create or replace function "mimiciv_hosp@T@UHF".transfers_eventtype_log_transfers_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'transfers_eventtype_log' as source
      from "mimiciv_hosp@T@UHF".transfers_eventtype_log
      where "transfer_id" = transfer_id_
      union
      select "transfer_id"
           , "UHF".unfold("transaction_time") as point
           , 'transfers_log' as source
      from "mimiciv_hosp@T@UHF".transfers_log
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
    raise notice 'transfers_eventtype_log and transfers_log are dense';
    return true;
  else
    raise warning 'transfers_eventtype_log and transfers_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : transfers_careunit_log -> transfers_log
create or replace function "mimiciv_hosp@T@UHF".transfers_careunit_log_transfers_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'transfers_careunit_log' as source
      from "mimiciv_hosp@T@UHF".transfers_careunit_log
      where "transfer_id" = transfer_id_
      union
      select "transfer_id"
           , "UHF".unfold("transaction_time") as point
           , 'transfers_log' as source
      from "mimiciv_hosp@T@UHF".transfers_log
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
    raise notice 'transfers_careunit_log and transfers_log are dense';
    return true;
  else
    raise warning 'transfers_careunit_log and transfers_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : transfers_intime_log -> transfers_log
create or replace function "mimiciv_hosp@T@UHF".transfers_intime_log_transfers_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'transfers_intime_log' as source
      from "mimiciv_hosp@T@UHF".transfers_intime_log
      where "transfer_id" = transfer_id_
      union
      select "transfer_id"
           , "UHF".unfold("transaction_time") as point
           , 'transfers_log' as source
      from "mimiciv_hosp@T@UHF".transfers_log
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
    raise notice 'transfers_intime_log and transfers_log are dense';
    return true;
  else
    raise warning 'transfers_intime_log and transfers_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : transfers_outtime_log -> transfers_log
create or replace function "mimiciv_hosp@T@UHF".transfers_outtime_log_transfers_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'transfers_outtime_log' as source
      from "mimiciv_hosp@T@UHF".transfers_outtime_log
      where "transfer_id" = transfer_id_
      union
      select "transfer_id"
           , "UHF".unfold("transaction_time") as point
           , 'transfers_log' as source
      from "mimiciv_hosp@T@UHF".transfers_log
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
    raise notice 'transfers_outtime_log and transfers_log are dense';
    return true;
  else
    raise warning 'transfers_outtime_log and transfers_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_subject_id_log -> prescriptions_log
create or replace function "mimiciv_hosp@T@UHF".prescriptions_subject_id_log_prescriptions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_subject_id_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_subject_id_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_log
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
    raise notice 'prescriptions_subject_id_log and prescriptions_log are dense';
    return true;
  else
    raise warning 'prescriptions_subject_id_log and prescriptions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_hadm_id_log -> prescriptions_log
create or replace function "mimiciv_hosp@T@UHF".prescriptions_hadm_id_log_prescriptions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_hadm_id_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_hadm_id_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_log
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
    raise notice 'prescriptions_hadm_id_log and prescriptions_log are dense';
    return true;
  else
    raise warning 'prescriptions_hadm_id_log and prescriptions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_poe_id_log -> prescriptions_log
create or replace function "mimiciv_hosp@T@UHF".prescriptions_poe_id_log_prescriptions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_poe_id_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_poe_id_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_log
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
    raise notice 'prescriptions_poe_id_log and prescriptions_log are dense';
    return true;
  else
    raise warning 'prescriptions_poe_id_log and prescriptions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_poe_seq_log -> prescriptions_log
create or replace function "mimiciv_hosp@T@UHF".prescriptions_poe_seq_log_prescriptions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_poe_seq_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_poe_seq_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_log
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
    raise notice 'prescriptions_poe_seq_log and prescriptions_log are dense';
    return true;
  else
    raise warning 'prescriptions_poe_seq_log and prescriptions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_order_provider_id_log -> prescriptions_log
create or replace function "mimiciv_hosp@T@UHF".prescriptions_order_provider_id_log_prescriptions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_order_provider_id_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_order_provider_id_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_log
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
    raise notice 'prescriptions_order_provider_id_log and prescriptions_log are dense';
    return true;
  else
    raise warning 'prescriptions_order_provider_id_log and prescriptions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_starttime_log -> prescriptions_log
create or replace function "mimiciv_hosp@T@UHF".prescriptions_starttime_log_prescriptions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_starttime_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_starttime_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_log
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
    raise notice 'prescriptions_starttime_log and prescriptions_log are dense';
    return true;
  else
    raise warning 'prescriptions_starttime_log and prescriptions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_stoptime_log -> prescriptions_log
create or replace function "mimiciv_hosp@T@UHF".prescriptions_stoptime_log_prescriptions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_stoptime_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_stoptime_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_log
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
    raise notice 'prescriptions_stoptime_log and prescriptions_log are dense';
    return true;
  else
    raise warning 'prescriptions_stoptime_log and prescriptions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_formulary_drug_cd_log -> prescriptions_log
create or replace function "mimiciv_hosp@T@UHF".prescriptions_formulary_drug_cd_log_prescriptions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_formulary_drug_cd_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_formulary_drug_cd_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_log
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
    raise notice 'prescriptions_formulary_drug_cd_log and prescriptions_log are dense';
    return true;
  else
    raise warning 'prescriptions_formulary_drug_cd_log and prescriptions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_gsn_log -> prescriptions_log
create or replace function "mimiciv_hosp@T@UHF".prescriptions_gsn_log_prescriptions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_gsn_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_gsn_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_log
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
    raise notice 'prescriptions_gsn_log and prescriptions_log are dense';
    return true;
  else
    raise warning 'prescriptions_gsn_log and prescriptions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_ndc_log -> prescriptions_log
create or replace function "mimiciv_hosp@T@UHF".prescriptions_ndc_log_prescriptions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_ndc_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_ndc_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_log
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
    raise notice 'prescriptions_ndc_log and prescriptions_log are dense';
    return true;
  else
    raise warning 'prescriptions_ndc_log and prescriptions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_prod_strength_log -> prescriptions_log
create or replace function "mimiciv_hosp@T@UHF".prescriptions_prod_strength_log_prescriptions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_prod_strength_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_prod_strength_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_log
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
    raise notice 'prescriptions_prod_strength_log and prescriptions_log are dense';
    return true;
  else
    raise warning 'prescriptions_prod_strength_log and prescriptions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_form_rx_log -> prescriptions_log
create or replace function "mimiciv_hosp@T@UHF".prescriptions_form_rx_log_prescriptions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_form_rx_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_form_rx_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_log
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
    raise notice 'prescriptions_form_rx_log and prescriptions_log are dense';
    return true;
  else
    raise warning 'prescriptions_form_rx_log and prescriptions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_dose_val_rx_log -> prescriptions_log
create or replace function "mimiciv_hosp@T@UHF".prescriptions_dose_val_rx_log_prescriptions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_dose_val_rx_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_dose_val_rx_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_log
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
    raise notice 'prescriptions_dose_val_rx_log and prescriptions_log are dense';
    return true;
  else
    raise warning 'prescriptions_dose_val_rx_log and prescriptions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_dose_unit_rx_log -> prescriptions_log
create or replace function "mimiciv_hosp@T@UHF".prescriptions_dose_unit_rx_log_prescriptions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_dose_unit_rx_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_dose_unit_rx_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_log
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
    raise notice 'prescriptions_dose_unit_rx_log and prescriptions_log are dense';
    return true;
  else
    raise warning 'prescriptions_dose_unit_rx_log and prescriptions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_form_val_disp_log -> prescriptions_log
create or replace function "mimiciv_hosp@T@UHF".prescriptions_form_val_disp_log_prescriptions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_form_val_disp_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_form_val_disp_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_log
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
    raise notice 'prescriptions_form_val_disp_log and prescriptions_log are dense';
    return true;
  else
    raise warning 'prescriptions_form_val_disp_log and prescriptions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_form_unit_disp_log -> prescriptions_log
create or replace function "mimiciv_hosp@T@UHF".prescriptions_form_unit_disp_log_prescriptions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_form_unit_disp_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_form_unit_disp_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_log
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
    raise notice 'prescriptions_form_unit_disp_log and prescriptions_log are dense';
    return true;
  else
    raise warning 'prescriptions_form_unit_disp_log and prescriptions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_doses_per_24_hrs_log -> prescriptions_log
create or replace function "mimiciv_hosp@T@UHF".prescriptions_doses_per_24_hrs_log_prescriptions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_doses_per_24_hrs_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_doses_per_24_hrs_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_log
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
    raise notice 'prescriptions_doses_per_24_hrs_log and prescriptions_log are dense';
    return true;
  else
    raise warning 'prescriptions_doses_per_24_hrs_log and prescriptions_log are not dense';
    return false;
  end if;
end
$$;

-- Temporal denseness check for : prescriptions_route_log -> prescriptions_log
create or replace function "mimiciv_hosp@T@UHF".prescriptions_route_log_prescriptions_log_denseness_check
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
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_route_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_route_log
      where "pharmacy_id" = pharmacy_id_ and "drug_type" = drug_type_ and "drug" = drug_
      union
      select "pharmacy_id", "drug_type", "drug"
           , "UHF".unfold("transaction_time") as point
           , 'prescriptions_log' as source
      from "mimiciv_hosp@T@UHF".prescriptions_log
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
    raise notice 'prescriptions_route_log and prescriptions_log are dense';
    return true;
  else
    raise warning 'prescriptions_route_log and prescriptions_log are not dense';
    return false;
  end if;
end
$$;

