/*
-- =========================================================================== A
Schema     : mimiciv_hosp@VT@UHF
Creation   : 20261208-0053
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : PostgreSQL 18
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create history views
-- =========================================================================== A
*/

create or replace view "mimiciv_hosp@VT@UHF".patients_history_log AS
  with grouping as
    (
      select "subject_id" , 
             "valid_time" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_history_lifespan"
      union
      select "subject_id" , 
             "valid_time" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_history_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".patients_gender_history_log AS
  with grouping as
    (
      select "subject_id" , 
             "gender" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_gender_during_lifespan"
      union
      select "subject_id" , 
             "gender" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_gender_during_created"
      union
      select "subject_id" , 
             "gender" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_gender_since_created"
      union
      select "subject_id" , 
             "gender" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_gender_since_lifespan"
      union
      select "subject_id" , 
             "gender" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_gender_until_created"
      union
      select "subject_id" , 
             "gender" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_gender_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".patients_anchor_age_history_log AS
  with grouping as
    (
      select "subject_id" , 
             "anchor_age" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_anchor_age_during_lifespan"
      union
      select "subject_id" , 
             "anchor_age" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_anchor_age_during_created"
      union
      select "subject_id" , 
             "anchor_age" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_anchor_age_since_created"
      union
      select "subject_id" , 
             "anchor_age" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_anchor_age_since_lifespan"
      union
      select "subject_id" , 
             "anchor_age" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_anchor_age_until_created"
      union
      select "subject_id" , 
             "anchor_age" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_anchor_age_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".patients_anchor_year_history_log AS
  with grouping as
    (
      select "subject_id" , 
             "anchor_year" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_anchor_year_during_lifespan"
      union
      select "subject_id" , 
             "anchor_year" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_anchor_year_during_created"
      union
      select "subject_id" , 
             "anchor_year" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_anchor_year_since_created"
      union
      select "subject_id" , 
             "anchor_year" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_anchor_year_since_lifespan"
      union
      select "subject_id" , 
             "anchor_year" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_anchor_year_until_created"
      union
      select "subject_id" , 
             "anchor_year" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_anchor_year_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".patients_anchor_year_group_history_log AS
  with grouping as
    (
      select "subject_id" , 
             "anchor_year_group" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_during_lifespan"
      union
      select "subject_id" , 
             "anchor_year_group" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_during_created"
      union
      select "subject_id" , 
             "anchor_year_group" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_since_created"
      union
      select "subject_id" , 
             "anchor_year_group" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_since_lifespan"
      union
      select "subject_id" , 
             "anchor_year_group" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_until_created"
      union
      select "subject_id" , 
             "anchor_year_group" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".patients_dod_history_log AS
  with grouping as
    (
      select "subject_id" , 
             "dod" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_dod_during_lifespan"
      union
      select "subject_id" , 
             "dod" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_dod_during_created"
      union
      select "subject_id" , 
             "dod" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_dod_since_created"
      union
      select "subject_id" , 
             "dod" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_dod_since_lifespan"
      union
      select "subject_id" , 
             "dod" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_dod_until_created"
      union
      select "subject_id" , 
             "dod" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."patients_dod_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".admissions_history_log AS
  with grouping as
    (
      select "hadm_id" , 
             "valid_time" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_history_lifespan"
      union
      select "hadm_id" , 
             "valid_time" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_history_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".admissions_subject_id_history_log AS
  with grouping as
    (
      select "hadm_id" , 
             "subject_id" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_subject_id_during_lifespan"
      union
      select "hadm_id" , 
             "subject_id" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_subject_id_during_created"
      union
      select "hadm_id" , 
             "subject_id" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_subject_id_since_created"
      union
      select "hadm_id" , 
             "subject_id" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_subject_id_since_lifespan"
      union
      select "hadm_id" , 
             "subject_id" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_subject_id_until_created"
      union
      select "hadm_id" , 
             "subject_id" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_subject_id_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".admissions_admittime_history_log AS
  with grouping as
    (
      select "hadm_id" , 
             "admittime" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_admittime_during_lifespan"
      union
      select "hadm_id" , 
             "admittime" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_admittime_during_created"
      union
      select "hadm_id" , 
             "admittime" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_admittime_since_created"
      union
      select "hadm_id" , 
             "admittime" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_admittime_since_lifespan"
      union
      select "hadm_id" , 
             "admittime" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_admittime_until_created"
      union
      select "hadm_id" , 
             "admittime" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_admittime_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".admissions_dischtime_history_log AS
  with grouping as
    (
      select "hadm_id" , 
             "dischtime" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_dischtime_during_lifespan"
      union
      select "hadm_id" , 
             "dischtime" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_dischtime_during_created"
      union
      select "hadm_id" , 
             "dischtime" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_dischtime_since_created"
      union
      select "hadm_id" , 
             "dischtime" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_dischtime_since_lifespan"
      union
      select "hadm_id" , 
             "dischtime" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_dischtime_until_created"
      union
      select "hadm_id" , 
             "dischtime" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_dischtime_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".admissions_deathtime_history_log AS
  with grouping as
    (
      select "hadm_id" , 
             "deathtime" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_deathtime_during_lifespan"
      union
      select "hadm_id" , 
             "deathtime" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_deathtime_during_created"
      union
      select "hadm_id" , 
             "deathtime" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_deathtime_since_created"
      union
      select "hadm_id" , 
             "deathtime" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_deathtime_since_lifespan"
      union
      select "hadm_id" , 
             "deathtime" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_deathtime_until_created"
      union
      select "hadm_id" , 
             "deathtime" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_deathtime_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".admissions_admission_type_history_log AS
  with grouping as
    (
      select "hadm_id" , 
             "admission_type" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_admission_type_during_lifespan"
      union
      select "hadm_id" , 
             "admission_type" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_admission_type_during_created"
      union
      select "hadm_id" , 
             "admission_type" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_admission_type_since_created"
      union
      select "hadm_id" , 
             "admission_type" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_admission_type_since_lifespan"
      union
      select "hadm_id" , 
             "admission_type" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_admission_type_until_created"
      union
      select "hadm_id" , 
             "admission_type" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_admission_type_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".admissions_admit_provider_id_history_log AS
  with grouping as
    (
      select "hadm_id" , 
             "admit_provider_id" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_during_lifespan"
      union
      select "hadm_id" , 
             "admit_provider_id" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_during_created"
      union
      select "hadm_id" , 
             "admit_provider_id" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_since_created"
      union
      select "hadm_id" , 
             "admit_provider_id" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_since_lifespan"
      union
      select "hadm_id" , 
             "admit_provider_id" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_until_created"
      union
      select "hadm_id" , 
             "admit_provider_id" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".admissions_admission_location_history_log AS
  with grouping as
    (
      select "hadm_id" , 
             "admission_location" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_admission_location_during_lifespan"
      union
      select "hadm_id" , 
             "admission_location" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_admission_location_during_created"
      union
      select "hadm_id" , 
             "admission_location" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_admission_location_since_created"
      union
      select "hadm_id" , 
             "admission_location" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_admission_location_since_lifespan"
      union
      select "hadm_id" , 
             "admission_location" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_admission_location_until_created"
      union
      select "hadm_id" , 
             "admission_location" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_admission_location_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".admissions_discharge_location_history_log AS
  with grouping as
    (
      select "hadm_id" , 
             "discharge_location" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_discharge_location_during_lifespan"
      union
      select "hadm_id" , 
             "discharge_location" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_discharge_location_during_created"
      union
      select "hadm_id" , 
             "discharge_location" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_discharge_location_since_created"
      union
      select "hadm_id" , 
             "discharge_location" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_discharge_location_since_lifespan"
      union
      select "hadm_id" , 
             "discharge_location" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_discharge_location_until_created"
      union
      select "hadm_id" , 
             "discharge_location" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_discharge_location_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".admissions_insurance_history_log AS
  with grouping as
    (
      select "hadm_id" , 
             "insurance" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_insurance_during_lifespan"
      union
      select "hadm_id" , 
             "insurance" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_insurance_during_created"
      union
      select "hadm_id" , 
             "insurance" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_insurance_since_created"
      union
      select "hadm_id" , 
             "insurance" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_insurance_since_lifespan"
      union
      select "hadm_id" , 
             "insurance" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_insurance_until_created"
      union
      select "hadm_id" , 
             "insurance" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_insurance_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".admissions_language_history_log AS
  with grouping as
    (
      select "hadm_id" , 
             "language" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_language_during_lifespan"
      union
      select "hadm_id" , 
             "language" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_language_during_created"
      union
      select "hadm_id" , 
             "language" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_language_since_created"
      union
      select "hadm_id" , 
             "language" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_language_since_lifespan"
      union
      select "hadm_id" , 
             "language" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_language_until_created"
      union
      select "hadm_id" , 
             "language" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_language_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".admissions_marital_status_history_log AS
  with grouping as
    (
      select "hadm_id" , 
             "marital_status" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_marital_status_during_lifespan"
      union
      select "hadm_id" , 
             "marital_status" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_marital_status_during_created"
      union
      select "hadm_id" , 
             "marital_status" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_marital_status_since_created"
      union
      select "hadm_id" , 
             "marital_status" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_marital_status_since_lifespan"
      union
      select "hadm_id" , 
             "marital_status" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_marital_status_until_created"
      union
      select "hadm_id" , 
             "marital_status" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_marital_status_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".admissions_race_history_log AS
  with grouping as
    (
      select "hadm_id" , 
             "race" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_race_during_lifespan"
      union
      select "hadm_id" , 
             "race" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_race_during_created"
      union
      select "hadm_id" , 
             "race" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_race_since_created"
      union
      select "hadm_id" , 
             "race" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_race_since_lifespan"
      union
      select "hadm_id" , 
             "race" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_race_until_created"
      union
      select "hadm_id" , 
             "race" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_race_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".admissions_edregtime_history_log AS
  with grouping as
    (
      select "hadm_id" , 
             "edregtime" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_edregtime_during_lifespan"
      union
      select "hadm_id" , 
             "edregtime" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_edregtime_during_created"
      union
      select "hadm_id" , 
             "edregtime" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_edregtime_since_created"
      union
      select "hadm_id" , 
             "edregtime" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_edregtime_since_lifespan"
      union
      select "hadm_id" , 
             "edregtime" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_edregtime_until_created"
      union
      select "hadm_id" , 
             "edregtime" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_edregtime_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".admissions_edouttime_history_log AS
  with grouping as
    (
      select "hadm_id" , 
             "edouttime" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_edouttime_during_lifespan"
      union
      select "hadm_id" , 
             "edouttime" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_edouttime_during_created"
      union
      select "hadm_id" , 
             "edouttime" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_edouttime_since_created"
      union
      select "hadm_id" , 
             "edouttime" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_edouttime_since_lifespan"
      union
      select "hadm_id" , 
             "edouttime" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_edouttime_until_created"
      union
      select "hadm_id" , 
             "edouttime" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_edouttime_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".admissions_hospital_expire_flag_history_log AS
  with grouping as
    (
      select "hadm_id" , 
             "hospital_expire_flag" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_during_lifespan"
      union
      select "hadm_id" , 
             "hospital_expire_flag" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_during_created"
      union
      select "hadm_id" , 
             "hospital_expire_flag" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_since_created"
      union
      select "hadm_id" , 
             "hospital_expire_flag" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_since_lifespan"
      union
      select "hadm_id" , 
             "hospital_expire_flag" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_until_created"
      union
      select "hadm_id" , 
             "hospital_expire_flag" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".transfers_history_log AS
  with grouping as
    (
      select "transfer_id" , 
             "valid_time" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_history_lifespan"
      union
      select "transfer_id" , 
             "valid_time" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_history_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".transfers_subject_id_history_log AS
  with grouping as
    (
      select "transfer_id" , 
             "subject_id" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_subject_id_during_lifespan"
      union
      select "transfer_id" , 
             "subject_id" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_subject_id_during_created"
      union
      select "transfer_id" , 
             "subject_id" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_subject_id_since_created"
      union
      select "transfer_id" , 
             "subject_id" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_subject_id_since_lifespan"
      union
      select "transfer_id" , 
             "subject_id" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_subject_id_until_created"
      union
      select "transfer_id" , 
             "subject_id" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_subject_id_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".transfers_hadm_id_history_log AS
  with grouping as
    (
      select "transfer_id" , 
             "hadm_id" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_hadm_id_during_lifespan"
      union
      select "transfer_id" , 
             "hadm_id" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_hadm_id_during_created"
      union
      select "transfer_id" , 
             "hadm_id" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_hadm_id_since_created"
      union
      select "transfer_id" , 
             "hadm_id" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_hadm_id_since_lifespan"
      union
      select "transfer_id" , 
             "hadm_id" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_hadm_id_until_created"
      union
      select "transfer_id" , 
             "hadm_id" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_hadm_id_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".transfers_eventtype_history_log AS
  with grouping as
    (
      select "transfer_id" , 
             "eventtype" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_eventtype_during_lifespan"
      union
      select "transfer_id" , 
             "eventtype" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_eventtype_during_created"
      union
      select "transfer_id" , 
             "eventtype" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_eventtype_since_created"
      union
      select "transfer_id" , 
             "eventtype" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_eventtype_since_lifespan"
      union
      select "transfer_id" , 
             "eventtype" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_eventtype_until_created"
      union
      select "transfer_id" , 
             "eventtype" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_eventtype_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".transfers_careunit_history_log AS
  with grouping as
    (
      select "transfer_id" , 
             "careunit" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_careunit_during_lifespan"
      union
      select "transfer_id" , 
             "careunit" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_careunit_during_created"
      union
      select "transfer_id" , 
             "careunit" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_careunit_since_created"
      union
      select "transfer_id" , 
             "careunit" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_careunit_since_lifespan"
      union
      select "transfer_id" , 
             "careunit" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_careunit_until_created"
      union
      select "transfer_id" , 
             "careunit" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_careunit_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".transfers_intime_history_log AS
  with grouping as
    (
      select "transfer_id" , 
             "intime" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_intime_during_lifespan"
      union
      select "transfer_id" , 
             "intime" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_intime_during_created"
      union
      select "transfer_id" , 
             "intime" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_intime_since_created"
      union
      select "transfer_id" , 
             "intime" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_intime_since_lifespan"
      union
      select "transfer_id" , 
             "intime" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_intime_until_created"
      union
      select "transfer_id" , 
             "intime" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_intime_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".transfers_outtime_history_log AS
  with grouping as
    (
      select "transfer_id" , 
             "outtime" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_outtime_during_lifespan"
      union
      select "transfer_id" , 
             "outtime" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_outtime_during_created"
      union
      select "transfer_id" , 
             "outtime" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_outtime_since_created"
      union
      select "transfer_id" , 
             "outtime" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_outtime_since_lifespan"
      union
      select "transfer_id" , 
             "outtime" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_outtime_until_created"
      union
      select "transfer_id" , 
             "outtime" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."transfers_outtime_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".prescriptions_history_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "valid_time" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_history_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "valid_time" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_history_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".prescriptions_subject_id_history_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "subject_id" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_during_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "subject_id" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_during_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "subject_id" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_since_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "subject_id" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_since_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "subject_id" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_until_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "subject_id" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".prescriptions_hadm_id_history_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "hadm_id" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_during_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "hadm_id" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_during_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "hadm_id" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_since_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "hadm_id" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_since_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "hadm_id" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_until_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "hadm_id" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".prescriptions_poe_id_history_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "poe_id" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_during_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "poe_id" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_during_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "poe_id" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_since_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "poe_id" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_since_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "poe_id" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_until_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "poe_id" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".prescriptions_poe_seq_history_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "poe_seq" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_during_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "poe_seq" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_during_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "poe_seq" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_since_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "poe_seq" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_since_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "poe_seq" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_until_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "poe_seq" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".prescriptions_order_provider_id_history_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "order_provider_id" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_during_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "order_provider_id" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_during_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "order_provider_id" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_since_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "order_provider_id" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_since_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "order_provider_id" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_until_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "order_provider_id" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".prescriptions_starttime_history_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "starttime" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_starttime_during_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "starttime" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_starttime_during_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "starttime" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_starttime_since_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "starttime" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_starttime_since_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "starttime" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_starttime_until_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "starttime" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_starttime_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".prescriptions_stoptime_history_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "stoptime" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_during_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "stoptime" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_during_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "stoptime" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_since_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "stoptime" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_since_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "stoptime" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_until_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "stoptime" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".prescriptions_formulary_drug_cd_history_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "formulary_drug_cd" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_during_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "formulary_drug_cd" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_during_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "formulary_drug_cd" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_since_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "formulary_drug_cd" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_since_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "formulary_drug_cd" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_until_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "formulary_drug_cd" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".prescriptions_gsn_history_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "gsn" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_gsn_during_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "gsn" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_gsn_during_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "gsn" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_gsn_since_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "gsn" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_gsn_since_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "gsn" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_gsn_until_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "gsn" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_gsn_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".prescriptions_ndc_history_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "ndc" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_ndc_during_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "ndc" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_ndc_during_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "ndc" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_ndc_since_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "ndc" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_ndc_since_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "ndc" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_ndc_until_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "ndc" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_ndc_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".prescriptions_prod_strength_history_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "prod_strength" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_during_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "prod_strength" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_during_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "prod_strength" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_since_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "prod_strength" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_since_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "prod_strength" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_until_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "prod_strength" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".prescriptions_form_rx_history_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_rx" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_during_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_rx" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_during_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_rx" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_since_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_rx" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_since_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_rx" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_until_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_rx" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".prescriptions_dose_val_rx_history_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "dose_val_rx" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_during_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "dose_val_rx" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_during_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "dose_val_rx" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_since_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "dose_val_rx" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_since_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "dose_val_rx" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_until_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "dose_val_rx" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".prescriptions_dose_unit_rx_history_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "dose_unit_rx" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_during_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "dose_unit_rx" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_during_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "dose_unit_rx" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_since_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "dose_unit_rx" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_since_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "dose_unit_rx" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_until_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "dose_unit_rx" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".prescriptions_form_val_disp_history_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_val_disp" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_during_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_val_disp" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_during_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_val_disp" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_since_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_val_disp" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_since_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_val_disp" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_until_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_val_disp" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".prescriptions_form_unit_disp_history_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_unit_disp" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_during_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_unit_disp" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_during_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_unit_disp" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_since_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_unit_disp" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_since_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_unit_disp" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_until_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_unit_disp" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".prescriptions_doses_per_24_hrs_history_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "doses_per_24_hrs" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_during_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "doses_per_24_hrs" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_during_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "doses_per_24_hrs" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_since_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "doses_per_24_hrs" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_since_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "doses_per_24_hrs" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_until_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "doses_per_24_hrs" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_until_lifespan"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@VT@UHF".prescriptions_route_history_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "route" , 
             "during"  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_route_during_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "route" , 
             "during"  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_route_during_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "route" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_route_since_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "route" , 
             "UHF".uhf_interval_bx("since")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_route_since_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "route" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_route_until_created"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "route" , 
             "UHF".uhf_interval_xe("until")  as "valid_time", 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@VT@UHF"."prescriptions_route_until_lifespan"
    )
  select *
  from grouping;

