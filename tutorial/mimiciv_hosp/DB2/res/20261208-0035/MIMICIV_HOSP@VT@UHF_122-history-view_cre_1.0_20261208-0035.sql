/*
-- =========================================================================== A
Schema      : MIMICIV_HOSP@VT@UHF
Creation    : 20261208-0035
Encoding    : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme  : IBM DB2 11.5
Responsable : uhf
Version     : 1.0
Status      : dev
Objet       : Create history views
-- =========================================================================== A
*/

create or replace view "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_log" as
  with grouping as
    (
      select "SUBJECT_ID",
             "valid_time_start",
             "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_created"
      union
      select "SUBJECT_ID",
             "valid_time_start",
             "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_history_log" as
  with grouping as
    (
      select "SUBJECT_ID", "GENDER",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_since_created"
      union
      select "SUBJECT_ID", "GENDER",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_during_created"
      union
      select "SUBJECT_ID", "GENDER",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_until_created"
      union
      select "SUBJECT_ID", "GENDER",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_since_lifespan"
      union
      select "SUBJECT_ID", "GENDER",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_during_lifespan"
      union
      select "SUBJECT_ID", "GENDER",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_history_log" as
  with grouping as
    (
      select "SUBJECT_ID", "ANCHOR_AGE",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_since_created"
      union
      select "SUBJECT_ID", "ANCHOR_AGE",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_during_created"
      union
      select "SUBJECT_ID", "ANCHOR_AGE",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_until_created"
      union
      select "SUBJECT_ID", "ANCHOR_AGE",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_since_lifespan"
      union
      select "SUBJECT_ID", "ANCHOR_AGE",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_during_lifespan"
      union
      select "SUBJECT_ID", "ANCHOR_AGE",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_history_log" as
  with grouping as
    (
      select "SUBJECT_ID", "ANCHOR_YEAR",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_since_created"
      union
      select "SUBJECT_ID", "ANCHOR_YEAR",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_during_created"
      union
      select "SUBJECT_ID", "ANCHOR_YEAR",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_until_created"
      union
      select "SUBJECT_ID", "ANCHOR_YEAR",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_since_lifespan"
      union
      select "SUBJECT_ID", "ANCHOR_YEAR",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_during_lifespan"
      union
      select "SUBJECT_ID", "ANCHOR_YEAR",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_history_log" as
  with grouping as
    (
      select "SUBJECT_ID", "ANCHOR_YEAR_GROUP",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_since_created"
      union
      select "SUBJECT_ID", "ANCHOR_YEAR_GROUP",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_during_created"
      union
      select "SUBJECT_ID", "ANCHOR_YEAR_GROUP",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_until_created"
      union
      select "SUBJECT_ID", "ANCHOR_YEAR_GROUP",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_since_lifespan"
      union
      select "SUBJECT_ID", "ANCHOR_YEAR_GROUP",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_during_lifespan"
      union
      select "SUBJECT_ID", "ANCHOR_YEAR_GROUP",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_history_log" as
  with grouping as
    (
      select "SUBJECT_ID", "DOD",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_since_created"
      union
      select "SUBJECT_ID", "DOD",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_during_created"
      union
      select "SUBJECT_ID", "DOD",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_until_created"
      union
      select "SUBJECT_ID", "DOD",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_since_lifespan"
      union
      select "SUBJECT_ID", "DOD",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_during_lifespan"
      union
      select "SUBJECT_ID", "DOD",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_log" as
  with grouping as
    (
      select "HADM_ID",
             "valid_time_start",
             "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_created"
      union
      select "HADM_ID",
             "valid_time_start",
             "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_history_log" as
  with grouping as
    (
      select "HADM_ID", "SUBJECT_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_since_created"
      union
      select "HADM_ID", "SUBJECT_ID",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_during_created"
      union
      select "HADM_ID", "SUBJECT_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_until_created"
      union
      select "HADM_ID", "SUBJECT_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_since_lifespan"
      union
      select "HADM_ID", "SUBJECT_ID",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_during_lifespan"
      union
      select "HADM_ID", "SUBJECT_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_history_log" as
  with grouping as
    (
      select "HADM_ID", "ADMITTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_since_created"
      union
      select "HADM_ID", "ADMITTIME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_during_created"
      union
      select "HADM_ID", "ADMITTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_until_created"
      union
      select "HADM_ID", "ADMITTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_since_lifespan"
      union
      select "HADM_ID", "ADMITTIME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_during_lifespan"
      union
      select "HADM_ID", "ADMITTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_history_log" as
  with grouping as
    (
      select "HADM_ID", "DISCHTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_since_created"
      union
      select "HADM_ID", "DISCHTIME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_during_created"
      union
      select "HADM_ID", "DISCHTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_until_created"
      union
      select "HADM_ID", "DISCHTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_since_lifespan"
      union
      select "HADM_ID", "DISCHTIME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_during_lifespan"
      union
      select "HADM_ID", "DISCHTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_history_log" as
  with grouping as
    (
      select "HADM_ID", "DEATHTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_since_created"
      union
      select "HADM_ID", "DEATHTIME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_during_created"
      union
      select "HADM_ID", "DEATHTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_until_created"
      union
      select "HADM_ID", "DEATHTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_since_lifespan"
      union
      select "HADM_ID", "DEATHTIME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_during_lifespan"
      union
      select "HADM_ID", "DEATHTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_history_log" as
  with grouping as
    (
      select "HADM_ID", "ADMISSION_TYPE",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_since_created"
      union
      select "HADM_ID", "ADMISSION_TYPE",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_during_created"
      union
      select "HADM_ID", "ADMISSION_TYPE",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_until_created"
      union
      select "HADM_ID", "ADMISSION_TYPE",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_since_lifespan"
      union
      select "HADM_ID", "ADMISSION_TYPE",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_during_lifespan"
      union
      select "HADM_ID", "ADMISSION_TYPE",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_history_log" as
  with grouping as
    (
      select "HADM_ID", "ADMIT_PROVIDER_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_since_created"
      union
      select "HADM_ID", "ADMIT_PROVIDER_ID",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_during_created"
      union
      select "HADM_ID", "ADMIT_PROVIDER_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_until_created"
      union
      select "HADM_ID", "ADMIT_PROVIDER_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_since_lifespan"
      union
      select "HADM_ID", "ADMIT_PROVIDER_ID",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_during_lifespan"
      union
      select "HADM_ID", "ADMIT_PROVIDER_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_history_log" as
  with grouping as
    (
      select "HADM_ID", "ADMISSION_LOCATION",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_since_created"
      union
      select "HADM_ID", "ADMISSION_LOCATION",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_during_created"
      union
      select "HADM_ID", "ADMISSION_LOCATION",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_until_created"
      union
      select "HADM_ID", "ADMISSION_LOCATION",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_since_lifespan"
      union
      select "HADM_ID", "ADMISSION_LOCATION",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_during_lifespan"
      union
      select "HADM_ID", "ADMISSION_LOCATION",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_history_log" as
  with grouping as
    (
      select "HADM_ID", "DISCHARGE_LOCATION",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_since_created"
      union
      select "HADM_ID", "DISCHARGE_LOCATION",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_during_created"
      union
      select "HADM_ID", "DISCHARGE_LOCATION",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_until_created"
      union
      select "HADM_ID", "DISCHARGE_LOCATION",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_since_lifespan"
      union
      select "HADM_ID", "DISCHARGE_LOCATION",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_during_lifespan"
      union
      select "HADM_ID", "DISCHARGE_LOCATION",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_history_log" as
  with grouping as
    (
      select "HADM_ID", "INSURANCE",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_since_created"
      union
      select "HADM_ID", "INSURANCE",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_during_created"
      union
      select "HADM_ID", "INSURANCE",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_until_created"
      union
      select "HADM_ID", "INSURANCE",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_since_lifespan"
      union
      select "HADM_ID", "INSURANCE",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_during_lifespan"
      union
      select "HADM_ID", "INSURANCE",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_history_log" as
  with grouping as
    (
      select "HADM_ID", "LANGUAGE",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_since_created"
      union
      select "HADM_ID", "LANGUAGE",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_during_created"
      union
      select "HADM_ID", "LANGUAGE",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_until_created"
      union
      select "HADM_ID", "LANGUAGE",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_since_lifespan"
      union
      select "HADM_ID", "LANGUAGE",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_during_lifespan"
      union
      select "HADM_ID", "LANGUAGE",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_history_log" as
  with grouping as
    (
      select "HADM_ID", "MARITAL_STATUS",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_since_created"
      union
      select "HADM_ID", "MARITAL_STATUS",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_during_created"
      union
      select "HADM_ID", "MARITAL_STATUS",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_until_created"
      union
      select "HADM_ID", "MARITAL_STATUS",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_since_lifespan"
      union
      select "HADM_ID", "MARITAL_STATUS",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_during_lifespan"
      union
      select "HADM_ID", "MARITAL_STATUS",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_history_log" as
  with grouping as
    (
      select "HADM_ID", "RACE",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_since_created"
      union
      select "HADM_ID", "RACE",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_during_created"
      union
      select "HADM_ID", "RACE",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_until_created"
      union
      select "HADM_ID", "RACE",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_since_lifespan"
      union
      select "HADM_ID", "RACE",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_during_lifespan"
      union
      select "HADM_ID", "RACE",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_history_log" as
  with grouping as
    (
      select "HADM_ID", "EDREGTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_since_created"
      union
      select "HADM_ID", "EDREGTIME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_during_created"
      union
      select "HADM_ID", "EDREGTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_until_created"
      union
      select "HADM_ID", "EDREGTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_since_lifespan"
      union
      select "HADM_ID", "EDREGTIME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_during_lifespan"
      union
      select "HADM_ID", "EDREGTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_history_log" as
  with grouping as
    (
      select "HADM_ID", "EDOUTTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_since_created"
      union
      select "HADM_ID", "EDOUTTIME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_during_created"
      union
      select "HADM_ID", "EDOUTTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_until_created"
      union
      select "HADM_ID", "EDOUTTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_since_lifespan"
      union
      select "HADM_ID", "EDOUTTIME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_during_lifespan"
      union
      select "HADM_ID", "EDOUTTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_history_log" as
  with grouping as
    (
      select "HADM_ID", "HOSPITAL_EXPIRE_FLAG",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_since_created"
      union
      select "HADM_ID", "HOSPITAL_EXPIRE_FLAG",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created"
      union
      select "HADM_ID", "HOSPITAL_EXPIRE_FLAG",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_until_created"
      union
      select "HADM_ID", "HOSPITAL_EXPIRE_FLAG",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_since_lifespan"
      union
      select "HADM_ID", "HOSPITAL_EXPIRE_FLAG",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_lifespan"
      union
      select "HADM_ID", "HOSPITAL_EXPIRE_FLAG",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_log" as
  with grouping as
    (
      select "TRANSFER_ID",
             "valid_time_start",
             "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_created"
      union
      select "TRANSFER_ID",
             "valid_time_start",
             "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_history_log" as
  with grouping as
    (
      select "TRANSFER_ID", "SUBJECT_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_since_created"
      union
      select "TRANSFER_ID", "SUBJECT_ID",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_during_created"
      union
      select "TRANSFER_ID", "SUBJECT_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_until_created"
      union
      select "TRANSFER_ID", "SUBJECT_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_since_lifespan"
      union
      select "TRANSFER_ID", "SUBJECT_ID",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_during_lifespan"
      union
      select "TRANSFER_ID", "SUBJECT_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_history_log" as
  with grouping as
    (
      select "TRANSFER_ID", "HADM_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_since_created"
      union
      select "TRANSFER_ID", "HADM_ID",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_during_created"
      union
      select "TRANSFER_ID", "HADM_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_until_created"
      union
      select "TRANSFER_ID", "HADM_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_since_lifespan"
      union
      select "TRANSFER_ID", "HADM_ID",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_during_lifespan"
      union
      select "TRANSFER_ID", "HADM_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_history_log" as
  with grouping as
    (
      select "TRANSFER_ID", "EVENTTYPE",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_since_created"
      union
      select "TRANSFER_ID", "EVENTTYPE",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_during_created"
      union
      select "TRANSFER_ID", "EVENTTYPE",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_until_created"
      union
      select "TRANSFER_ID", "EVENTTYPE",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_since_lifespan"
      union
      select "TRANSFER_ID", "EVENTTYPE",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_during_lifespan"
      union
      select "TRANSFER_ID", "EVENTTYPE",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_history_log" as
  with grouping as
    (
      select "TRANSFER_ID", "CAREUNIT",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_since_created"
      union
      select "TRANSFER_ID", "CAREUNIT",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_during_created"
      union
      select "TRANSFER_ID", "CAREUNIT",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_until_created"
      union
      select "TRANSFER_ID", "CAREUNIT",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_since_lifespan"
      union
      select "TRANSFER_ID", "CAREUNIT",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_during_lifespan"
      union
      select "TRANSFER_ID", "CAREUNIT",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_history_log" as
  with grouping as
    (
      select "TRANSFER_ID", "INTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_since_created"
      union
      select "TRANSFER_ID", "INTIME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_during_created"
      union
      select "TRANSFER_ID", "INTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_until_created"
      union
      select "TRANSFER_ID", "INTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_since_lifespan"
      union
      select "TRANSFER_ID", "INTIME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_during_lifespan"
      union
      select "TRANSFER_ID", "INTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_history_log" as
  with grouping as
    (
      select "TRANSFER_ID", "OUTTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_since_created"
      union
      select "TRANSFER_ID", "OUTTIME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_during_created"
      union
      select "TRANSFER_ID", "OUTTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_until_created"
      union
      select "TRANSFER_ID", "OUTTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_since_lifespan"
      union
      select "TRANSFER_ID", "OUTTIME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_during_lifespan"
      union
      select "TRANSFER_ID", "OUTTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start",
             "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG",
             "valid_time_start",
             "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_history_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "SUBJECT_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_since_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "SUBJECT_ID",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_during_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "SUBJECT_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_until_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "SUBJECT_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_since_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "SUBJECT_ID",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_during_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "SUBJECT_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_history_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "HADM_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_since_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "HADM_ID",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_during_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "HADM_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_until_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "HADM_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_since_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "HADM_ID",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_during_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "HADM_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_history_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_since_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_ID",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_during_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_until_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_since_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_ID",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_during_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_history_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_SEQ",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_since_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_SEQ",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_during_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_SEQ",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_until_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_SEQ",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_since_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_SEQ",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_during_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "POE_SEQ",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_history_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ORDER_PROVIDER_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_since_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ORDER_PROVIDER_ID",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ORDER_PROVIDER_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_until_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ORDER_PROVIDER_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_since_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ORDER_PROVIDER_ID",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_during_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ORDER_PROVIDER_ID",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_history_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STARTTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_since_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STARTTIME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_during_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STARTTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_until_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STARTTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_since_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STARTTIME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_during_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STARTTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_history_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STOPTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_since_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STOPTIME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_during_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STOPTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_until_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STOPTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_since_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STOPTIME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_during_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "STOPTIME",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_history_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORMULARY_DRUG_CD",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_since_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORMULARY_DRUG_CD",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORMULARY_DRUG_CD",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_until_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORMULARY_DRUG_CD",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_since_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORMULARY_DRUG_CD",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_during_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORMULARY_DRUG_CD",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_history_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "GSN",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_since_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "GSN",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_during_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "GSN",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_until_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "GSN",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_since_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "GSN",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_during_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "GSN",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_history_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "NDC",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_since_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "NDC",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_during_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "NDC",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_until_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "NDC",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_since_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "NDC",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_during_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "NDC",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_history_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "PROD_STRENGTH",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_since_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "PROD_STRENGTH",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_during_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "PROD_STRENGTH",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_until_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "PROD_STRENGTH",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_since_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "PROD_STRENGTH",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_during_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "PROD_STRENGTH",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_history_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_RX",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_since_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_RX",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_during_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_RX",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_until_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_RX",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_since_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_RX",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_during_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_RX",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_history_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_VAL_RX",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_since_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_VAL_RX",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_during_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_VAL_RX",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_until_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_VAL_RX",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_since_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_VAL_RX",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_during_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_VAL_RX",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_history_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_UNIT_RX",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_since_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_UNIT_RX",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_during_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_UNIT_RX",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_until_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_UNIT_RX",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_since_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_UNIT_RX",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_during_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSE_UNIT_RX",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_history_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_VAL_DISP",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_since_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_VAL_DISP",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_during_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_VAL_DISP",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_until_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_VAL_DISP",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_since_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_VAL_DISP",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_during_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_VAL_DISP",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_history_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_UNIT_DISP",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_since_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_UNIT_DISP",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_during_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_UNIT_DISP",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_until_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_UNIT_DISP",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_since_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_UNIT_DISP",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_during_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "FORM_UNIT_DISP",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_history_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSES_PER_24_HRS",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_since_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSES_PER_24_HRS",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_during_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSES_PER_24_HRS",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_until_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSES_PER_24_HRS",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_since_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSES_PER_24_HRS",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_during_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "DOSES_PER_24_HRS",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_until_lifespan"
    )
  select *
  from grouping;

create or replace view "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_history_log" as
  with grouping as
    (
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ROUTE",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_since_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ROUTE",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_during_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ROUTE",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_until_created"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ROUTE",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_bx_end"() as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_since_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ROUTE",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_during_lifespan"
      union
      select "PHARMACY_ID", "DRUG_TYPE", "DRUG", "ROUTE",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_start"() as "valid_time_start",
             "MIMICIV_HOSP@VT@UHF"."uhf_xe_end"("until") as "valid_time_end",
             "lifespan_start" as "transaction_time_start",
             "lifespan_end" as "transaction_time_end"
      from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_until_lifespan"
    )
  select *
  from grouping;

