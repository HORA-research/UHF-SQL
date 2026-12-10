/*
-- =========================================================================== A
Schema     : mimiciv_hosp@V@UHF
Creation   : 20261208-0049
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : PostgreSQL 18
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create history views
-- =========================================================================== A
*/

create or replace view "mimiciv_hosp@V@UHF".patients_gender_history AS
  with grouping as
    (
      select "subject_id" , 
             "gender" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."patients_gender_since"
      union
      select "subject_id" , 
             "gender" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."patients_gender_during"
      union
      select "subject_id" , 
             "gender" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."patients_gender_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".patients_anchor_age_history AS
  with grouping as
    (
      select "subject_id" , 
             "anchor_age" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."patients_anchor_age_since"
      union
      select "subject_id" , 
             "anchor_age" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."patients_anchor_age_during"
      union
      select "subject_id" , 
             "anchor_age" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."patients_anchor_age_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".patients_anchor_year_history AS
  with grouping as
    (
      select "subject_id" , 
             "anchor_year" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."patients_anchor_year_since"
      union
      select "subject_id" , 
             "anchor_year" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."patients_anchor_year_during"
      union
      select "subject_id" , 
             "anchor_year" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."patients_anchor_year_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".patients_anchor_year_group_history AS
  with grouping as
    (
      select "subject_id" , 
             "anchor_year_group" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."patients_anchor_year_group_since"
      union
      select "subject_id" , 
             "anchor_year_group" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."patients_anchor_year_group_during"
      union
      select "subject_id" , 
             "anchor_year_group" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."patients_anchor_year_group_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".patients_dod_history AS
  with grouping as
    (
      select "subject_id" , 
             "dod" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."patients_dod_since"
      union
      select "subject_id" , 
             "dod" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."patients_dod_during"
      union
      select "subject_id" , 
             "dod" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."patients_dod_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".admissions_subject_id_history AS
  with grouping as
    (
      select "hadm_id" , 
             "subject_id" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_subject_id_since"
      union
      select "hadm_id" , 
             "subject_id" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_subject_id_during"
      union
      select "hadm_id" , 
             "subject_id" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_subject_id_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".admissions_admittime_history AS
  with grouping as
    (
      select "hadm_id" , 
             "admittime" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_admittime_since"
      union
      select "hadm_id" , 
             "admittime" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_admittime_during"
      union
      select "hadm_id" , 
             "admittime" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_admittime_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".admissions_dischtime_history AS
  with grouping as
    (
      select "hadm_id" , 
             "dischtime" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_dischtime_since"
      union
      select "hadm_id" , 
             "dischtime" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_dischtime_during"
      union
      select "hadm_id" , 
             "dischtime" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_dischtime_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".admissions_deathtime_history AS
  with grouping as
    (
      select "hadm_id" , 
             "deathtime" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_deathtime_since"
      union
      select "hadm_id" , 
             "deathtime" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_deathtime_during"
      union
      select "hadm_id" , 
             "deathtime" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_deathtime_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".admissions_admission_type_history AS
  with grouping as
    (
      select "hadm_id" , 
             "admission_type" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_admission_type_since"
      union
      select "hadm_id" , 
             "admission_type" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_admission_type_during"
      union
      select "hadm_id" , 
             "admission_type" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_admission_type_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".admissions_admit_provider_id_history AS
  with grouping as
    (
      select "hadm_id" , 
             "admit_provider_id" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_admit_provider_id_since"
      union
      select "hadm_id" , 
             "admit_provider_id" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_admit_provider_id_during"
      union
      select "hadm_id" , 
             "admit_provider_id" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_admit_provider_id_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".admissions_admission_location_history AS
  with grouping as
    (
      select "hadm_id" , 
             "admission_location" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_admission_location_since"
      union
      select "hadm_id" , 
             "admission_location" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_admission_location_during"
      union
      select "hadm_id" , 
             "admission_location" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_admission_location_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".admissions_discharge_location_history AS
  with grouping as
    (
      select "hadm_id" , 
             "discharge_location" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_discharge_location_since"
      union
      select "hadm_id" , 
             "discharge_location" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_discharge_location_during"
      union
      select "hadm_id" , 
             "discharge_location" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_discharge_location_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".admissions_insurance_history AS
  with grouping as
    (
      select "hadm_id" , 
             "insurance" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_insurance_since"
      union
      select "hadm_id" , 
             "insurance" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_insurance_during"
      union
      select "hadm_id" , 
             "insurance" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_insurance_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".admissions_language_history AS
  with grouping as
    (
      select "hadm_id" , 
             "language" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_language_since"
      union
      select "hadm_id" , 
             "language" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_language_during"
      union
      select "hadm_id" , 
             "language" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_language_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".admissions_marital_status_history AS
  with grouping as
    (
      select "hadm_id" , 
             "marital_status" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_marital_status_since"
      union
      select "hadm_id" , 
             "marital_status" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_marital_status_during"
      union
      select "hadm_id" , 
             "marital_status" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_marital_status_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".admissions_race_history AS
  with grouping as
    (
      select "hadm_id" , 
             "race" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_race_since"
      union
      select "hadm_id" , 
             "race" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_race_during"
      union
      select "hadm_id" , 
             "race" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_race_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".admissions_edregtime_history AS
  with grouping as
    (
      select "hadm_id" , 
             "edregtime" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_edregtime_since"
      union
      select "hadm_id" , 
             "edregtime" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_edregtime_during"
      union
      select "hadm_id" , 
             "edregtime" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_edregtime_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".admissions_edouttime_history AS
  with grouping as
    (
      select "hadm_id" , 
             "edouttime" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_edouttime_since"
      union
      select "hadm_id" , 
             "edouttime" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_edouttime_during"
      union
      select "hadm_id" , 
             "edouttime" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_edouttime_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".admissions_hospital_expire_flag_history AS
  with grouping as
    (
      select "hadm_id" , 
             "hospital_expire_flag" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_hospital_expire_flag_since"
      union
      select "hadm_id" , 
             "hospital_expire_flag" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_hospital_expire_flag_during"
      union
      select "hadm_id" , 
             "hospital_expire_flag" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."admissions_hospital_expire_flag_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".transfers_subject_id_history AS
  with grouping as
    (
      select "transfer_id" , 
             "subject_id" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."transfers_subject_id_since"
      union
      select "transfer_id" , 
             "subject_id" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."transfers_subject_id_during"
      union
      select "transfer_id" , 
             "subject_id" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."transfers_subject_id_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".transfers_hadm_id_history AS
  with grouping as
    (
      select "transfer_id" , 
             "hadm_id" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."transfers_hadm_id_since"
      union
      select "transfer_id" , 
             "hadm_id" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."transfers_hadm_id_during"
      union
      select "transfer_id" , 
             "hadm_id" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."transfers_hadm_id_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".transfers_eventtype_history AS
  with grouping as
    (
      select "transfer_id" , 
             "eventtype" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."transfers_eventtype_since"
      union
      select "transfer_id" , 
             "eventtype" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."transfers_eventtype_during"
      union
      select "transfer_id" , 
             "eventtype" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."transfers_eventtype_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".transfers_careunit_history AS
  with grouping as
    (
      select "transfer_id" , 
             "careunit" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."transfers_careunit_since"
      union
      select "transfer_id" , 
             "careunit" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."transfers_careunit_during"
      union
      select "transfer_id" , 
             "careunit" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."transfers_careunit_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".transfers_intime_history AS
  with grouping as
    (
      select "transfer_id" , 
             "intime" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."transfers_intime_since"
      union
      select "transfer_id" , 
             "intime" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."transfers_intime_during"
      union
      select "transfer_id" , 
             "intime" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."transfers_intime_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".transfers_outtime_history AS
  with grouping as
    (
      select "transfer_id" , 
             "outtime" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."transfers_outtime_since"
      union
      select "transfer_id" , 
             "outtime" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."transfers_outtime_during"
      union
      select "transfer_id" , 
             "outtime" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."transfers_outtime_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".prescriptions_subject_id_history AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "subject_id" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_subject_id_since"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "subject_id" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_subject_id_during"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "subject_id" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_subject_id_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".prescriptions_hadm_id_history AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "hadm_id" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_hadm_id_since"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "hadm_id" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_hadm_id_during"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "hadm_id" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_hadm_id_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".prescriptions_poe_id_history AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "poe_id" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_poe_id_since"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "poe_id" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_poe_id_during"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "poe_id" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_poe_id_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".prescriptions_poe_seq_history AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "poe_seq" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_poe_seq_since"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "poe_seq" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_poe_seq_during"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "poe_seq" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_poe_seq_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".prescriptions_order_provider_id_history AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "order_provider_id" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_order_provider_id_since"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "order_provider_id" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_order_provider_id_during"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "order_provider_id" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_order_provider_id_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".prescriptions_starttime_history AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "starttime" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_starttime_since"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "starttime" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_starttime_during"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "starttime" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_starttime_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".prescriptions_stoptime_history AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "stoptime" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_stoptime_since"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "stoptime" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_stoptime_during"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "stoptime" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_stoptime_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".prescriptions_formulary_drug_cd_history AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "formulary_drug_cd" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_formulary_drug_cd_since"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "formulary_drug_cd" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_formulary_drug_cd_during"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "formulary_drug_cd" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_formulary_drug_cd_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".prescriptions_gsn_history AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "gsn" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_gsn_since"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "gsn" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_gsn_during"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "gsn" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_gsn_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".prescriptions_ndc_history AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "ndc" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_ndc_since"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "ndc" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_ndc_during"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "ndc" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_ndc_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".prescriptions_prod_strength_history AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "prod_strength" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_prod_strength_since"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "prod_strength" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_prod_strength_during"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "prod_strength" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_prod_strength_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".prescriptions_form_rx_history AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_rx" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_form_rx_since"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_rx" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_form_rx_during"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_rx" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_form_rx_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".prescriptions_dose_val_rx_history AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "dose_val_rx" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_dose_val_rx_since"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "dose_val_rx" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_dose_val_rx_during"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "dose_val_rx" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_dose_val_rx_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".prescriptions_dose_unit_rx_history AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "dose_unit_rx" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_dose_unit_rx_since"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "dose_unit_rx" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_dose_unit_rx_during"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "dose_unit_rx" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_dose_unit_rx_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".prescriptions_form_val_disp_history AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_val_disp" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_form_val_disp_since"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_val_disp" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_form_val_disp_during"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_val_disp" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_form_val_disp_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".prescriptions_form_unit_disp_history AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_unit_disp" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_form_unit_disp_since"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_unit_disp" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_form_unit_disp_during"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_unit_disp" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_form_unit_disp_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".prescriptions_doses_per_24_hrs_history AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "doses_per_24_hrs" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_doses_per_24_hrs_since"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "doses_per_24_hrs" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_doses_per_24_hrs_during"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "doses_per_24_hrs" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_doses_per_24_hrs_until"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@V@UHF".prescriptions_route_history AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "route" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_route_since"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "route" , 
             "during"  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_route_during"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "route" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "mimiciv_hosp@V@UHF"."prescriptions_route_until"
    )
  select *
  from grouping;

