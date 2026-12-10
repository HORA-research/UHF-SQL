/*
-- =========================================================================== A
Schema     : mimiciv_hosp@T@UHF
Creation   : 20261208-0045
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : PostgreSQL 17
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create history views
-- =========================================================================== A
*/

create or replace view "mimiciv_hosp@T@UHF".patients_log AS
  with grouping as
    (
      select "subject_id" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."patients_lifespan"
      union
      select "subject_id" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."patients_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".patients_gender_log AS
  with grouping as
    (
      select "subject_id" , 
             "gender" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."patients_gender_lifespan"
      union
      select "subject_id" , 
             "gender" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."patients_gender_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".patients_anchor_age_log AS
  with grouping as
    (
      select "subject_id" , 
             "anchor_age" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."patients_anchor_age_lifespan"
      union
      select "subject_id" , 
             "anchor_age" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."patients_anchor_age_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".patients_anchor_year_log AS
  with grouping as
    (
      select "subject_id" , 
             "anchor_year" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."patients_anchor_year_lifespan"
      union
      select "subject_id" , 
             "anchor_year" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."patients_anchor_year_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".patients_anchor_year_group_log AS
  with grouping as
    (
      select "subject_id" , 
             "anchor_year_group" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."patients_anchor_year_group_lifespan"
      union
      select "subject_id" , 
             "anchor_year_group" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."patients_anchor_year_group_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".patients_dod_log AS
  with grouping as
    (
      select "subject_id" , 
             "dod" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."patients_dod_lifespan"
      union
      select "subject_id" , 
             "dod" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."patients_dod_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".admissions_log AS
  with grouping as
    (
      select "hadm_id" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_lifespan"
      union
      select "hadm_id" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".admissions_subject_id_log AS
  with grouping as
    (
      select "hadm_id" , 
             "subject_id" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_subject_id_lifespan"
      union
      select "hadm_id" , 
             "subject_id" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_subject_id_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".admissions_admittime_log AS
  with grouping as
    (
      select "hadm_id" , 
             "admittime" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_admittime_lifespan"
      union
      select "hadm_id" , 
             "admittime" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_admittime_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".admissions_dischtime_log AS
  with grouping as
    (
      select "hadm_id" , 
             "dischtime" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_dischtime_lifespan"
      union
      select "hadm_id" , 
             "dischtime" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_dischtime_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".admissions_deathtime_log AS
  with grouping as
    (
      select "hadm_id" , 
             "deathtime" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_deathtime_lifespan"
      union
      select "hadm_id" , 
             "deathtime" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_deathtime_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".admissions_admission_type_log AS
  with grouping as
    (
      select "hadm_id" , 
             "admission_type" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_admission_type_lifespan"
      union
      select "hadm_id" , 
             "admission_type" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_admission_type_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".admissions_admit_provider_id_log AS
  with grouping as
    (
      select "hadm_id" , 
             "admit_provider_id" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_admit_provider_id_lifespan"
      union
      select "hadm_id" , 
             "admit_provider_id" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_admit_provider_id_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".admissions_admission_location_log AS
  with grouping as
    (
      select "hadm_id" , 
             "admission_location" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_admission_location_lifespan"
      union
      select "hadm_id" , 
             "admission_location" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_admission_location_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".admissions_discharge_location_log AS
  with grouping as
    (
      select "hadm_id" , 
             "discharge_location" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_discharge_location_lifespan"
      union
      select "hadm_id" , 
             "discharge_location" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_discharge_location_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".admissions_insurance_log AS
  with grouping as
    (
      select "hadm_id" , 
             "insurance" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_insurance_lifespan"
      union
      select "hadm_id" , 
             "insurance" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_insurance_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".admissions_language_log AS
  with grouping as
    (
      select "hadm_id" , 
             "language" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_language_lifespan"
      union
      select "hadm_id" , 
             "language" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_language_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".admissions_marital_status_log AS
  with grouping as
    (
      select "hadm_id" , 
             "marital_status" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_marital_status_lifespan"
      union
      select "hadm_id" , 
             "marital_status" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_marital_status_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".admissions_race_log AS
  with grouping as
    (
      select "hadm_id" , 
             "race" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_race_lifespan"
      union
      select "hadm_id" , 
             "race" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_race_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".admissions_edregtime_log AS
  with grouping as
    (
      select "hadm_id" , 
             "edregtime" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_edregtime_lifespan"
      union
      select "hadm_id" , 
             "edregtime" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_edregtime_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".admissions_edouttime_log AS
  with grouping as
    (
      select "hadm_id" , 
             "edouttime" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_edouttime_lifespan"
      union
      select "hadm_id" , 
             "edouttime" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_edouttime_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".admissions_hospital_expire_flag_log AS
  with grouping as
    (
      select "hadm_id" , 
             "hospital_expire_flag" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_hospital_expire_flag_lifespan"
      union
      select "hadm_id" , 
             "hospital_expire_flag" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."admissions_hospital_expire_flag_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".transfers_log AS
  with grouping as
    (
      select "transfer_id" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."transfers_lifespan"
      union
      select "transfer_id" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."transfers_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".transfers_subject_id_log AS
  with grouping as
    (
      select "transfer_id" , 
             "subject_id" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."transfers_subject_id_lifespan"
      union
      select "transfer_id" , 
             "subject_id" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."transfers_subject_id_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".transfers_hadm_id_log AS
  with grouping as
    (
      select "transfer_id" , 
             "hadm_id" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."transfers_hadm_id_lifespan"
      union
      select "transfer_id" , 
             "hadm_id" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."transfers_hadm_id_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".transfers_eventtype_log AS
  with grouping as
    (
      select "transfer_id" , 
             "eventtype" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."transfers_eventtype_lifespan"
      union
      select "transfer_id" , 
             "eventtype" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."transfers_eventtype_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".transfers_careunit_log AS
  with grouping as
    (
      select "transfer_id" , 
             "careunit" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."transfers_careunit_lifespan"
      union
      select "transfer_id" , 
             "careunit" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."transfers_careunit_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".transfers_intime_log AS
  with grouping as
    (
      select "transfer_id" , 
             "intime" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."transfers_intime_lifespan"
      union
      select "transfer_id" , 
             "intime" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."transfers_intime_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".transfers_outtime_log AS
  with grouping as
    (
      select "transfer_id" , 
             "outtime" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."transfers_outtime_lifespan"
      union
      select "transfer_id" , 
             "outtime" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."transfers_outtime_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".prescriptions_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".prescriptions_subject_id_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "subject_id" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_subject_id_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "subject_id" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_subject_id_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".prescriptions_hadm_id_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "hadm_id" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_hadm_id_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "hadm_id" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_hadm_id_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".prescriptions_poe_id_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "poe_id" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_poe_id_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "poe_id" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_poe_id_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".prescriptions_poe_seq_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "poe_seq" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_poe_seq_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "poe_seq" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_poe_seq_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".prescriptions_order_provider_id_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "order_provider_id" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_order_provider_id_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "order_provider_id" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_order_provider_id_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".prescriptions_starttime_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "starttime" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_starttime_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "starttime" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_starttime_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".prescriptions_stoptime_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "stoptime" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_stoptime_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "stoptime" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_stoptime_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".prescriptions_formulary_drug_cd_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "formulary_drug_cd" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_formulary_drug_cd_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "formulary_drug_cd" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_formulary_drug_cd_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".prescriptions_gsn_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "gsn" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_gsn_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "gsn" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_gsn_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".prescriptions_ndc_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "ndc" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_ndc_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "ndc" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_ndc_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".prescriptions_prod_strength_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "prod_strength" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_prod_strength_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "prod_strength" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_prod_strength_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".prescriptions_form_rx_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_rx" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_form_rx_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_rx" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_form_rx_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".prescriptions_dose_val_rx_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "dose_val_rx" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_dose_val_rx_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "dose_val_rx" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_dose_val_rx_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".prescriptions_dose_unit_rx_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "dose_unit_rx" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_dose_unit_rx_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "dose_unit_rx" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_dose_unit_rx_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".prescriptions_form_val_disp_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_val_disp" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_form_val_disp_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_val_disp" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_form_val_disp_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".prescriptions_form_unit_disp_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_unit_disp" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_form_unit_disp_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "form_unit_disp" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_form_unit_disp_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".prescriptions_doses_per_24_hrs_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "doses_per_24_hrs" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_doses_per_24_hrs_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "doses_per_24_hrs" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_doses_per_24_hrs_created"
    )
  select *
  from grouping;

create or replace view "mimiciv_hosp@T@UHF".prescriptions_route_log AS
  with grouping as
    (
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "route" , 
             "lifespan"  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_route_lifespan"
      union
      select "pharmacy_id" , 
             "drug_type" , 
             "drug" , 
             "route" , 
             "UHF".uhf_interval_bx("created")  as "transaction_time"
      from "mimiciv_hosp@T@UHF"."prescriptions_route_created"
    )
  select *
  from grouping;

