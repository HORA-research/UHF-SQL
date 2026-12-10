/*
-- =========================================================================== A
Schema      : MIMICIV_HOSP@T@UHF
Creation    : 20261208-0038
Encoding    : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme  : IBM DB2 11.5
Responsable : uhf
Version     : 1.0
Status      : dev
Objet       : Create history views
-- =========================================================================== A
*/

create or replace view "MIMICIV_HOSP@T@UHF"."PATIENTS_log" as
  with grouping as
    (
      select "SUBJECT_ID",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PATIENTS_created"
      union
      select "SUBJECT_ID",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PATIENTS_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."PATIENTS_GENDER_log" as
  with grouping as
    (
      select "SUBJECT_ID", "GENDER",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PATIENTS_GENDER_created"
      union
      select "SUBJECT_ID", "GENDER",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PATIENTS_GENDER_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."PATIENTS_ANCHOR_AGE_log" as
  with grouping as
    (
      select "SUBJECT_ID", "ANCHOR_AGE",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PATIENTS_ANCHOR_AGE_created"
      union
      select "SUBJECT_ID", "ANCHOR_AGE",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PATIENTS_ANCHOR_AGE_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."PATIENTS_ANCHOR_YEAR_log" as
  with grouping as
    (
      select "SUBJECT_ID", "ANCHOR_YEAR",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PATIENTS_ANCHOR_YEAR_created"
      union
      select "SUBJECT_ID", "ANCHOR_YEAR",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PATIENTS_ANCHOR_YEAR_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_log" as
  with grouping as
    (
      select "SUBJECT_ID", "ANCHOR_YEAR_GROUP",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_created"
      union
      select "SUBJECT_ID", "ANCHOR_YEAR_GROUP",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."PATIENTS_DOD_log" as
  with grouping as
    (
      select "SUBJECT_ID", "DOD",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PATIENTS_DOD_created"
      union
      select "SUBJECT_ID", "DOD",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PATIENTS_DOD_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."ADMISSIONS_log" as
  with grouping as
    (
      select "HADM_ID",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_created"
      union
      select "HADM_ID",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."ADMISSIONS_SUBJECT_ID_log" as
  with grouping as
    (
      select "HADM_ID", "SUBJECT_ID",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_SUBJECT_ID_created"
      union
      select "HADM_ID", "SUBJECT_ID",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_SUBJECT_ID_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMITTIME_log" as
  with grouping as
    (
      select "HADM_ID", "ADMITTIME",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMITTIME_created"
      union
      select "HADM_ID", "ADMITTIME",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMITTIME_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."ADMISSIONS_DISCHTIME_log" as
  with grouping as
    (
      select "HADM_ID", "DISCHTIME",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_DISCHTIME_created"
      union
      select "HADM_ID", "DISCHTIME",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_DISCHTIME_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."ADMISSIONS_DEATHTIME_log" as
  with grouping as
    (
      select "HADM_ID", "DEATHTIME",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_DEATHTIME_created"
      union
      select "HADM_ID", "DEATHTIME",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_DEATHTIME_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMISSION_TYPE_log" as
  with grouping as
    (
      select "HADM_ID", "ADMISSION_TYPE",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMISSION_TYPE_created"
      union
      select "HADM_ID", "ADMISSION_TYPE",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMISSION_TYPE_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_log" as
  with grouping as
    (
      select "HADM_ID", "ADMIT_PROVIDER_ID",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_created"
      union
      select "HADM_ID", "ADMIT_PROVIDER_ID",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMISSION_LOCATION_log" as
  with grouping as
    (
      select "HADM_ID", "ADMISSION_LOCATION",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMISSION_LOCATION_created"
      union
      select "HADM_ID", "ADMISSION_LOCATION",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMISSION_LOCATION_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."ADMISSIONS_DISCHARGE_LOCATION_log" as
  with grouping as
    (
      select "HADM_ID", "DISCHARGE_LOCATION",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_DISCHARGE_LOCATION_created"
      union
      select "HADM_ID", "DISCHARGE_LOCATION",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_DISCHARGE_LOCATION_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."ADMISSIONS_INSURANCE_log" as
  with grouping as
    (
      select "HADM_ID", "INSURANCE",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_INSURANCE_created"
      union
      select "HADM_ID", "INSURANCE",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_INSURANCE_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."ADMISSIONS_LANGUAGE_log" as
  with grouping as
    (
      select "HADM_ID", "LANGUAGE",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_LANGUAGE_created"
      union
      select "HADM_ID", "LANGUAGE",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_LANGUAGE_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."ADMISSIONS_MARITAL_STATUS_log" as
  with grouping as
    (
      select "HADM_ID", "MARITAL_STATUS",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_MARITAL_STATUS_created"
      union
      select "HADM_ID", "MARITAL_STATUS",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_MARITAL_STATUS_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."ADMISSIONS_RACE_log" as
  with grouping as
    (
      select "HADM_ID", "RACE",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_RACE_created"
      union
      select "HADM_ID", "RACE",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_RACE_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."ADMISSIONS_EDREGTIME_log" as
  with grouping as
    (
      select "HADM_ID", "EDREGTIME",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_EDREGTIME_created"
      union
      select "HADM_ID", "EDREGTIME",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_EDREGTIME_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."ADMISSIONS_EDOUTTIME_log" as
  with grouping as
    (
      select "HADM_ID", "EDOUTTIME",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_EDOUTTIME_created"
      union
      select "HADM_ID", "EDOUTTIME",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_EDOUTTIME_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_log" as
  with grouping as
    (
      select "HADM_ID", "HOSPITAL_EXPIRE_FLAG",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_created"
      union
      select "HADM_ID", "HOSPITAL_EXPIRE_FLAG",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."TRANSFERS_log" as
  with grouping as
    (
      select "TRANSFER_ID",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."TRANSFERS_created"
      union
      select "TRANSFER_ID",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."TRANSFERS_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."TRANSFERS_SUBJECT_ID_log" as
  with grouping as
    (
      select "TRANSFER_ID", "SUBJECT_ID",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."TRANSFERS_SUBJECT_ID_created"
      union
      select "TRANSFER_ID", "SUBJECT_ID",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."TRANSFERS_SUBJECT_ID_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."TRANSFERS_HADM_ID_log" as
  with grouping as
    (
      select "TRANSFER_ID", "HADM_ID",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."TRANSFERS_HADM_ID_created"
      union
      select "TRANSFER_ID", "HADM_ID",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."TRANSFERS_HADM_ID_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."TRANSFERS_EVENTTYPE_log" as
  with grouping as
    (
      select "TRANSFER_ID", "EVENTTYPE",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."TRANSFERS_EVENTTYPE_created"
      union
      select "TRANSFER_ID", "EVENTTYPE",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."TRANSFERS_EVENTTYPE_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."TRANSFERS_CAREUNIT_log" as
  with grouping as
    (
      select "TRANSFER_ID", "CAREUNIT",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."TRANSFERS_CAREUNIT_created"
      union
      select "TRANSFER_ID", "CAREUNIT",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."TRANSFERS_CAREUNIT_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."TRANSFERS_INTIME_log" as
  with grouping as
    (
      select "TRANSFER_ID", "INTIME",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."TRANSFERS_INTIME_created"
      union
      select "TRANSFER_ID", "INTIME",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."TRANSFERS_INTIME_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."TRANSFERS_OUTTIME_log" as
  with grouping as
    (
      select "TRANSFER_ID", "OUTTIME",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."TRANSFERS_OUTTIME_created"
      union
      select "TRANSFER_ID", "OUTTIME",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."TRANSFERS_OUTTIME_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_SUBJECT_ID_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "SUBJECT_ID",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_SUBJECT_ID_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "SUBJECT_ID",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_SUBJECT_ID_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_HADM_ID_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "HADM_ID",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_HADM_ID_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "HADM_ID",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_HADM_ID_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_POE_ID_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_ID",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_POE_ID_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_ID",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_POE_ID_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_POE_SEQ_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_SEQ",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_POE_SEQ_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_SEQ",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_POE_SEQ_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ORDER_PROVIDER_ID",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ORDER_PROVIDER_ID",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_STARTTIME_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STARTTIME",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_STARTTIME_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STARTTIME",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_STARTTIME_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_STOPTIME_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STOPTIME",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_STOPTIME_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STOPTIME",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_STOPTIME_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORMULARY_DRUG_CD",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORMULARY_DRUG_CD",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_GSN_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "GSN",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_GSN_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "GSN",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_GSN_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_NDC_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "NDC",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_NDC_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "NDC",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_NDC_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_PROD_STRENGTH_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "PROD_STRENGTH",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_PROD_STRENGTH_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "PROD_STRENGTH",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_PROD_STRENGTH_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORM_RX_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_RX",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORM_RX_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_RX",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORM_RX_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_VAL_RX",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_VAL_RX",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_UNIT_RX",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_UNIT_RX",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_VAL_DISP",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_VAL_DISP",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_UNIT_DISP",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_UNIT_DISP",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSES_PER_24_HRS",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSES_PER_24_HRS",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_ROUTE_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ROUTE",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_ROUTE_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ROUTE",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_ROUTE_lifespan"
    )
  select *
  from grouping;

