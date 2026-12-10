/*
-- =========================================================================== A
Schema      : MIMICIV_HOSP@V@UHF
Creation    : 20261208-0033
Encoding    : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme  : IBM DB2 11.5
Responsable : uhf
Version     : 1.0
Status      : dev
Objet       : Create history views
-- =========================================================================== A
*/

create or replace view "MIMICIV_HOSP@V@UHF"."PATIENTS_GENDER_history" as
  with grouping as
    (
      select "SUBJECT_ID", "GENDER",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PATIENTS_GENDER_since"
      union
      select "SUBJECT_ID", "GENDER",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PATIENTS_GENDER_during"
      union
      select "SUBJECT_ID", "GENDER",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PATIENTS_GENDER_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."PATIENTS_ANCHOR_AGE_history" as
  with grouping as
    (
      select "SUBJECT_ID", "ANCHOR_AGE",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PATIENTS_ANCHOR_AGE_since"
      union
      select "SUBJECT_ID", "ANCHOR_AGE",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PATIENTS_ANCHOR_AGE_during"
      union
      select "SUBJECT_ID", "ANCHOR_AGE",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PATIENTS_ANCHOR_AGE_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."PATIENTS_ANCHOR_YEAR_history" as
  with grouping as
    (
      select "SUBJECT_ID", "ANCHOR_YEAR",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PATIENTS_ANCHOR_YEAR_since"
      union
      select "SUBJECT_ID", "ANCHOR_YEAR",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PATIENTS_ANCHOR_YEAR_during"
      union
      select "SUBJECT_ID", "ANCHOR_YEAR",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PATIENTS_ANCHOR_YEAR_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_history" as
  with grouping as
    (
      select "SUBJECT_ID", "ANCHOR_YEAR_GROUP",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_since"
      union
      select "SUBJECT_ID", "ANCHOR_YEAR_GROUP",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_during"
      union
      select "SUBJECT_ID", "ANCHOR_YEAR_GROUP",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."PATIENTS_DOD_history" as
  with grouping as
    (
      select "SUBJECT_ID", "DOD",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PATIENTS_DOD_since"
      union
      select "SUBJECT_ID", "DOD",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PATIENTS_DOD_during"
      union
      select "SUBJECT_ID", "DOD",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PATIENTS_DOD_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."ADMISSIONS_SUBJECT_ID_history" as
  with grouping as
    (
      select "HADM_ID", "SUBJECT_ID",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_SUBJECT_ID_since"
      union
      select "HADM_ID", "SUBJECT_ID",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_SUBJECT_ID_during"
      union
      select "HADM_ID", "SUBJECT_ID",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_SUBJECT_ID_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMITTIME_history" as
  with grouping as
    (
      select "HADM_ID", "ADMITTIME",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMITTIME_since"
      union
      select "HADM_ID", "ADMITTIME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMITTIME_during"
      union
      select "HADM_ID", "ADMITTIME",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMITTIME_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."ADMISSIONS_DISCHTIME_history" as
  with grouping as
    (
      select "HADM_ID", "DISCHTIME",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_DISCHTIME_since"
      union
      select "HADM_ID", "DISCHTIME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_DISCHTIME_during"
      union
      select "HADM_ID", "DISCHTIME",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_DISCHTIME_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."ADMISSIONS_DEATHTIME_history" as
  with grouping as
    (
      select "HADM_ID", "DEATHTIME",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_DEATHTIME_since"
      union
      select "HADM_ID", "DEATHTIME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_DEATHTIME_during"
      union
      select "HADM_ID", "DEATHTIME",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_DEATHTIME_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMISSION_TYPE_history" as
  with grouping as
    (
      select "HADM_ID", "ADMISSION_TYPE",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMISSION_TYPE_since"
      union
      select "HADM_ID", "ADMISSION_TYPE",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMISSION_TYPE_during"
      union
      select "HADM_ID", "ADMISSION_TYPE",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMISSION_TYPE_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_history" as
  with grouping as
    (
      select "HADM_ID", "ADMIT_PROVIDER_ID",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_since"
      union
      select "HADM_ID", "ADMIT_PROVIDER_ID",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_during"
      union
      select "HADM_ID", "ADMIT_PROVIDER_ID",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMISSION_LOCATION_history" as
  with grouping as
    (
      select "HADM_ID", "ADMISSION_LOCATION",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMISSION_LOCATION_since"
      union
      select "HADM_ID", "ADMISSION_LOCATION",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMISSION_LOCATION_during"
      union
      select "HADM_ID", "ADMISSION_LOCATION",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMISSION_LOCATION_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."ADMISSIONS_DISCHARGE_LOCATION_history" as
  with grouping as
    (
      select "HADM_ID", "DISCHARGE_LOCATION",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_DISCHARGE_LOCATION_since"
      union
      select "HADM_ID", "DISCHARGE_LOCATION",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_DISCHARGE_LOCATION_during"
      union
      select "HADM_ID", "DISCHARGE_LOCATION",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_DISCHARGE_LOCATION_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."ADMISSIONS_INSURANCE_history" as
  with grouping as
    (
      select "HADM_ID", "INSURANCE",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_INSURANCE_since"
      union
      select "HADM_ID", "INSURANCE",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_INSURANCE_during"
      union
      select "HADM_ID", "INSURANCE",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_INSURANCE_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."ADMISSIONS_LANGUAGE_history" as
  with grouping as
    (
      select "HADM_ID", "LANGUAGE",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_LANGUAGE_since"
      union
      select "HADM_ID", "LANGUAGE",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_LANGUAGE_during"
      union
      select "HADM_ID", "LANGUAGE",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_LANGUAGE_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."ADMISSIONS_MARITAL_STATUS_history" as
  with grouping as
    (
      select "HADM_ID", "MARITAL_STATUS",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_MARITAL_STATUS_since"
      union
      select "HADM_ID", "MARITAL_STATUS",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_MARITAL_STATUS_during"
      union
      select "HADM_ID", "MARITAL_STATUS",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_MARITAL_STATUS_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."ADMISSIONS_RACE_history" as
  with grouping as
    (
      select "HADM_ID", "RACE",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_RACE_since"
      union
      select "HADM_ID", "RACE",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_RACE_during"
      union
      select "HADM_ID", "RACE",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_RACE_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."ADMISSIONS_EDREGTIME_history" as
  with grouping as
    (
      select "HADM_ID", "EDREGTIME",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_EDREGTIME_since"
      union
      select "HADM_ID", "EDREGTIME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_EDREGTIME_during"
      union
      select "HADM_ID", "EDREGTIME",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_EDREGTIME_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."ADMISSIONS_EDOUTTIME_history" as
  with grouping as
    (
      select "HADM_ID", "EDOUTTIME",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_EDOUTTIME_since"
      union
      select "HADM_ID", "EDOUTTIME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_EDOUTTIME_during"
      union
      select "HADM_ID", "EDOUTTIME",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_EDOUTTIME_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history" as
  with grouping as
    (
      select "HADM_ID", "HOSPITAL_EXPIRE_FLAG",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_since"
      union
      select "HADM_ID", "HOSPITAL_EXPIRE_FLAG",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during"
      union
      select "HADM_ID", "HOSPITAL_EXPIRE_FLAG",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."TRANSFERS_SUBJECT_ID_history" as
  with grouping as
    (
      select "TRANSFER_ID", "SUBJECT_ID",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."TRANSFERS_SUBJECT_ID_since"
      union
      select "TRANSFER_ID", "SUBJECT_ID",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."TRANSFERS_SUBJECT_ID_during"
      union
      select "TRANSFER_ID", "SUBJECT_ID",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."TRANSFERS_SUBJECT_ID_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."TRANSFERS_HADM_ID_history" as
  with grouping as
    (
      select "TRANSFER_ID", "HADM_ID",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."TRANSFERS_HADM_ID_since"
      union
      select "TRANSFER_ID", "HADM_ID",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."TRANSFERS_HADM_ID_during"
      union
      select "TRANSFER_ID", "HADM_ID",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."TRANSFERS_HADM_ID_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."TRANSFERS_EVENTTYPE_history" as
  with grouping as
    (
      select "TRANSFER_ID", "EVENTTYPE",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."TRANSFERS_EVENTTYPE_since"
      union
      select "TRANSFER_ID", "EVENTTYPE",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."TRANSFERS_EVENTTYPE_during"
      union
      select "TRANSFER_ID", "EVENTTYPE",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."TRANSFERS_EVENTTYPE_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."TRANSFERS_CAREUNIT_history" as
  with grouping as
    (
      select "TRANSFER_ID", "CAREUNIT",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."TRANSFERS_CAREUNIT_since"
      union
      select "TRANSFER_ID", "CAREUNIT",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."TRANSFERS_CAREUNIT_during"
      union
      select "TRANSFER_ID", "CAREUNIT",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."TRANSFERS_CAREUNIT_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."TRANSFERS_INTIME_history" as
  with grouping as
    (
      select "TRANSFER_ID", "INTIME",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."TRANSFERS_INTIME_since"
      union
      select "TRANSFER_ID", "INTIME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."TRANSFERS_INTIME_during"
      union
      select "TRANSFER_ID", "INTIME",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."TRANSFERS_INTIME_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."TRANSFERS_OUTTIME_history" as
  with grouping as
    (
      select "TRANSFER_ID", "OUTTIME",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."TRANSFERS_OUTTIME_since"
      union
      select "TRANSFER_ID", "OUTTIME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."TRANSFERS_OUTTIME_during"
      union
      select "TRANSFER_ID", "OUTTIME",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."TRANSFERS_OUTTIME_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_SUBJECT_ID_history" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "SUBJECT_ID",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_SUBJECT_ID_since"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "SUBJECT_ID",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_SUBJECT_ID_during"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "SUBJECT_ID",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_SUBJECT_ID_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_HADM_ID_history" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "HADM_ID",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_HADM_ID_since"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "HADM_ID",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_HADM_ID_during"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "HADM_ID",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_HADM_ID_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_POE_ID_history" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_ID",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_POE_ID_since"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_ID",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_POE_ID_during"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_ID",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_POE_ID_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_POE_SEQ_history" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_SEQ",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_POE_SEQ_since"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_SEQ",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_POE_SEQ_during"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_SEQ",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_POE_SEQ_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_history" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ORDER_PROVIDER_ID",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_since"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ORDER_PROVIDER_ID",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_during"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ORDER_PROVIDER_ID",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_STARTTIME_history" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STARTTIME",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_STARTTIME_since"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STARTTIME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_STARTTIME_during"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STARTTIME",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_STARTTIME_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_STOPTIME_history" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STOPTIME",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_STOPTIME_since"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STOPTIME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_STOPTIME_during"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STOPTIME",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_STOPTIME_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_history" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORMULARY_DRUG_CD",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_since"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORMULARY_DRUG_CD",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_during"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORMULARY_DRUG_CD",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_GSN_history" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "GSN",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_GSN_since"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "GSN",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_GSN_during"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "GSN",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_GSN_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_NDC_history" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "NDC",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_NDC_since"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "NDC",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_NDC_during"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "NDC",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_NDC_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_PROD_STRENGTH_history" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "PROD_STRENGTH",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_PROD_STRENGTH_since"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "PROD_STRENGTH",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_PROD_STRENGTH_during"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "PROD_STRENGTH",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_PROD_STRENGTH_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORM_RX_history" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_RX",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORM_RX_since"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_RX",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORM_RX_during"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_RX",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORM_RX_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_history" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_VAL_RX",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_since"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_VAL_RX",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_during"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_VAL_RX",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_history" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_UNIT_RX",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_since"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_UNIT_RX",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_during"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_UNIT_RX",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_history" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_VAL_DISP",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_since"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_VAL_DISP",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_during"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_VAL_DISP",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_history" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_UNIT_DISP",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_since"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_UNIT_DISP",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_during"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_UNIT_DISP",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_history" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSES_PER_24_HRS",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_since"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSES_PER_24_HRS",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_during"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSES_PER_24_HRS",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_until"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_ROUTE_history" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ROUTE",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_ROUTE_since"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ROUTE",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_ROUTE_during"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ROUTE",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_ROUTE_until"
    )
  select *
  from grouping;

