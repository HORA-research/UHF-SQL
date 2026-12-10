/*
-- =========================================================================== A
Schema     : mimiciv_hosp@T@UHF
Creation   : 20261208-0051
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : PostgreSQL 18
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create tables
-- =========================================================================== A
*/

-- Table patients_created
create table "mimiciv_hosp@T@UHF"."patients_created"
(
  "subject_id" INT4 not null, 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint patients_created_cc00 primary key ("subject_id"));

comment on table "mimiciv_hosp@T@UHF"."patients_created" is '  RELPART patients_created@Tbx
    {subject_id@N INT4, created@Tbx TBX_POINT}
   KEY {subject_id} 
';

-- Table patients_lifespan
create table "mimiciv_hosp@T@UHF"."patients_lifespan"
(
  "subject_id" INT4 not null, 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint patients_lifespan_cc00 primary key ("subject_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."patients_lifespan" is '  RELPART patients_lifespan@Tbe
    {subject_id@N INT4, lifespan@Tbe TBE_INTERVAL}
   KEY {subject_id, lifespan} 
';

-- Table patients_gender_created
create table "mimiciv_hosp@T@UHF"."patients_gender_created"
(
  "subject_id" INT4 not null, 
  "gender" BPCHAR(1) not null, 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint patients_gender_created_cc00 primary key ("subject_id"));

comment on table "mimiciv_hosp@T@UHF"."patients_gender_created" is '  RELPART patients_gender_created@Tbx
    {subject_id@N INT4, gender@N BPCHAR(1), created@Tbx TBX_POINT}
   KEY {subject_id} 
';

-- Table patients_gender_lifespan
create table "mimiciv_hosp@T@UHF"."patients_gender_lifespan"
(
  "subject_id" INT4 not null, 
  "gender" BPCHAR(1) not null, 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint patients_gender_lifespan_cc00 primary key ("subject_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."patients_gender_lifespan" is '  RELPART patients_gender_lifespan@Tbe
    {subject_id@N INT4, gender@N BPCHAR(1), lifespan@Tbe TBE_INTERVAL}
   KEY {subject_id, lifespan} 
';

-- Table patients_anchor_age_created
create table "mimiciv_hosp@T@UHF"."patients_anchor_age_created"
(
  "subject_id" INT4 not null, 
  "anchor_age" INT2, 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint patients_anchor_age_created_cc00 primary key ("subject_id"));

comment on table "mimiciv_hosp@T@UHF"."patients_anchor_age_created" is '  RELPART patients_anchor_age_created@Tbx
    {subject_id@N INT4, anchor_age@N INT2, created@Tbx TBX_POINT}
   KEY {subject_id} 
';

-- Table patients_anchor_age_lifespan
create table "mimiciv_hosp@T@UHF"."patients_anchor_age_lifespan"
(
  "subject_id" INT4 not null, 
  "anchor_age" INT2, 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint patients_anchor_age_lifespan_cc00 primary key ("subject_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."patients_anchor_age_lifespan" is '  RELPART patients_anchor_age_lifespan@Tbe
    {subject_id@N INT4, anchor_age@N INT2, lifespan@Tbe TBE_INTERVAL}
   KEY {subject_id, lifespan} 
';

-- Table patients_anchor_year_created
create table "mimiciv_hosp@T@UHF"."patients_anchor_year_created"
(
  "subject_id" INT4 not null, 
  "anchor_year" INT2 not null, 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint patients_anchor_year_created_cc00 primary key ("subject_id"));

comment on table "mimiciv_hosp@T@UHF"."patients_anchor_year_created" is '  RELPART patients_anchor_year_created@Tbx
    {subject_id@N INT4, anchor_year@N INT2, created@Tbx TBX_POINT}
   KEY {subject_id} 
';

-- Table patients_anchor_year_lifespan
create table "mimiciv_hosp@T@UHF"."patients_anchor_year_lifespan"
(
  "subject_id" INT4 not null, 
  "anchor_year" INT2 not null, 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint patients_anchor_year_lifespan_cc00 primary key ("subject_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."patients_anchor_year_lifespan" is '  RELPART patients_anchor_year_lifespan@Tbe
    {subject_id@N INT4, anchor_year@N INT2, lifespan@Tbe TBE_INTERVAL}
   KEY {subject_id, lifespan} 
';

-- Table patients_anchor_year_group_created
create table "mimiciv_hosp@T@UHF"."patients_anchor_year_group_created"
(
  "subject_id" INT4 not null, 
  "anchor_year_group" VARCHAR(20) not null, 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint patients_anchor_year_group_created_cc00 primary key ("subject_id"));

comment on table "mimiciv_hosp@T@UHF"."patients_anchor_year_group_created" is '  RELPART patients_anchor_year_group_created@Tbx
    {subject_id@N INT4, anchor_year_group@N VARCHAR(20), created@Tbx TBX_POINT}
   KEY {subject_id} 
';

-- Table patients_anchor_year_group_lifespan
create table "mimiciv_hosp@T@UHF"."patients_anchor_year_group_lifespan"
(
  "subject_id" INT4 not null, 
  "anchor_year_group" VARCHAR(20) not null, 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint patients_anchor_year_group_lifespan_cc00 primary key ("subject_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."patients_anchor_year_group_lifespan" is '  RELPART patients_anchor_year_group_lifespan@Tbe
    {subject_id@N INT4, anchor_year_group@N VARCHAR(20), lifespan@Tbe TBE_INTERVAL}
   KEY {subject_id, lifespan} 
';

-- Table patients_dod_created
create table "mimiciv_hosp@T@UHF"."patients_dod_created"
(
  "subject_id" INT4 not null, 
  "dod" DATE, 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint patients_dod_created_cc00 primary key ("subject_id"));

comment on table "mimiciv_hosp@T@UHF"."patients_dod_created" is '  RELPART patients_dod_created@Tbx
    {subject_id@N INT4, dod@N DATE, created@Tbx TBX_POINT}
   KEY {subject_id} 
';

-- Table patients_dod_lifespan
create table "mimiciv_hosp@T@UHF"."patients_dod_lifespan"
(
  "subject_id" INT4 not null, 
  "dod" DATE, 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint patients_dod_lifespan_cc00 primary key ("subject_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."patients_dod_lifespan" is '  RELPART patients_dod_lifespan@Tbe
    {subject_id@N INT4, dod@N DATE, lifespan@Tbe TBE_INTERVAL}
   KEY {subject_id, lifespan} 
';

-- Table admissions_created
create table "mimiciv_hosp@T@UHF"."admissions_created"
(
  "hadm_id" INT4 not null, 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint admissions_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@T@UHF"."admissions_created" is '  RELPART admissions_created@Tbx
    {hadm_id@N INT4, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_lifespan
create table "mimiciv_hosp@T@UHF"."admissions_lifespan"
(
  "hadm_id" INT4 not null, 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint admissions_lifespan_cc00 primary key ("hadm_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."admissions_lifespan" is '  RELPART admissions_lifespan@Tbe
    {hadm_id@N INT4, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_subject_id_created
create table "mimiciv_hosp@T@UHF"."admissions_subject_id_created"
(
  "hadm_id" INT4 not null, 
  "subject_id" INT4 not null, 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint admissions_subject_id_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@T@UHF"."admissions_subject_id_created" is '  RELPART admissions_subject_id_created@Tbx
    {hadm_id@N INT4, subject_id@N INT4, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_subject_id_lifespan
create table "mimiciv_hosp@T@UHF"."admissions_subject_id_lifespan"
(
  "hadm_id" INT4 not null, 
  "subject_id" INT4 not null, 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint admissions_subject_id_lifespan_cc00 primary key ("hadm_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."admissions_subject_id_lifespan" is '  RELPART admissions_subject_id_lifespan@Tbe
    {hadm_id@N INT4, subject_id@N INT4, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_admittime_created
create table "mimiciv_hosp@T@UHF"."admissions_admittime_created"
(
  "hadm_id" INT4 not null, 
  "admittime" TIMESTAMP not null, 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint admissions_admittime_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@T@UHF"."admissions_admittime_created" is '  RELPART admissions_admittime_created@Tbx
    {hadm_id@N INT4, admittime@N TIMESTAMP, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_admittime_lifespan
create table "mimiciv_hosp@T@UHF"."admissions_admittime_lifespan"
(
  "hadm_id" INT4 not null, 
  "admittime" TIMESTAMP not null, 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint admissions_admittime_lifespan_cc00 primary key ("hadm_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."admissions_admittime_lifespan" is '  RELPART admissions_admittime_lifespan@Tbe
    {hadm_id@N INT4, admittime@N TIMESTAMP, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_dischtime_created
create table "mimiciv_hosp@T@UHF"."admissions_dischtime_created"
(
  "hadm_id" INT4 not null, 
  "dischtime" TIMESTAMP, 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint admissions_dischtime_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@T@UHF"."admissions_dischtime_created" is '  RELPART admissions_dischtime_created@Tbx
    {hadm_id@N INT4, dischtime@N TIMESTAMP, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_dischtime_lifespan
create table "mimiciv_hosp@T@UHF"."admissions_dischtime_lifespan"
(
  "hadm_id" INT4 not null, 
  "dischtime" TIMESTAMP, 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint admissions_dischtime_lifespan_cc00 primary key ("hadm_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."admissions_dischtime_lifespan" is '  RELPART admissions_dischtime_lifespan@Tbe
    {hadm_id@N INT4, dischtime@N TIMESTAMP, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_deathtime_created
create table "mimiciv_hosp@T@UHF"."admissions_deathtime_created"
(
  "hadm_id" INT4 not null, 
  "deathtime" TIMESTAMP, 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint admissions_deathtime_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@T@UHF"."admissions_deathtime_created" is '  RELPART admissions_deathtime_created@Tbx
    {hadm_id@N INT4, deathtime@N TIMESTAMP, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_deathtime_lifespan
create table "mimiciv_hosp@T@UHF"."admissions_deathtime_lifespan"
(
  "hadm_id" INT4 not null, 
  "deathtime" TIMESTAMP, 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint admissions_deathtime_lifespan_cc00 primary key ("hadm_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."admissions_deathtime_lifespan" is '  RELPART admissions_deathtime_lifespan@Tbe
    {hadm_id@N INT4, deathtime@N TIMESTAMP, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_admission_type_created
create table "mimiciv_hosp@T@UHF"."admissions_admission_type_created"
(
  "hadm_id" INT4 not null, 
  "admission_type" VARCHAR(40) not null, 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint admissions_admission_type_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@T@UHF"."admissions_admission_type_created" is '  RELPART admissions_admission_type_created@Tbx
    {hadm_id@N INT4, admission_type@N VARCHAR(40), created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_admission_type_lifespan
create table "mimiciv_hosp@T@UHF"."admissions_admission_type_lifespan"
(
  "hadm_id" INT4 not null, 
  "admission_type" VARCHAR(40) not null, 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint admissions_admission_type_lifespan_cc00 primary key ("hadm_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."admissions_admission_type_lifespan" is '  RELPART admissions_admission_type_lifespan@Tbe
    {hadm_id@N INT4, admission_type@N VARCHAR(40), lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_admit_provider_id_created
create table "mimiciv_hosp@T@UHF"."admissions_admit_provider_id_created"
(
  "hadm_id" INT4 not null, 
  "admit_provider_id" VARCHAR(10), 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint admissions_admit_provider_id_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@T@UHF"."admissions_admit_provider_id_created" is '  RELPART admissions_admit_provider_id_created@Tbx
    {hadm_id@N INT4, admit_provider_id@N VARCHAR(10), created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_admit_provider_id_lifespan
create table "mimiciv_hosp@T@UHF"."admissions_admit_provider_id_lifespan"
(
  "hadm_id" INT4 not null, 
  "admit_provider_id" VARCHAR(10), 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint admissions_admit_provider_id_lifespan_cc00 primary key ("hadm_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."admissions_admit_provider_id_lifespan" is '  RELPART admissions_admit_provider_id_lifespan@Tbe
    {hadm_id@N INT4, admit_provider_id@N VARCHAR(10), lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_admission_location_created
create table "mimiciv_hosp@T@UHF"."admissions_admission_location_created"
(
  "hadm_id" INT4 not null, 
  "admission_location" VARCHAR(60), 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint admissions_admission_location_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@T@UHF"."admissions_admission_location_created" is '  RELPART admissions_admission_location_created@Tbx
    {hadm_id@N INT4, admission_location@N VARCHAR(60), created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_admission_location_lifespan
create table "mimiciv_hosp@T@UHF"."admissions_admission_location_lifespan"
(
  "hadm_id" INT4 not null, 
  "admission_location" VARCHAR(60), 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint admissions_admission_location_lifespan_cc00 primary key ("hadm_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."admissions_admission_location_lifespan" is '  RELPART admissions_admission_location_lifespan@Tbe
    {hadm_id@N INT4, admission_location@N VARCHAR(60), lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_discharge_location_created
create table "mimiciv_hosp@T@UHF"."admissions_discharge_location_created"
(
  "hadm_id" INT4 not null, 
  "discharge_location" VARCHAR(60), 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint admissions_discharge_location_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@T@UHF"."admissions_discharge_location_created" is '  RELPART admissions_discharge_location_created@Tbx
    {hadm_id@N INT4, discharge_location@N VARCHAR(60), created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_discharge_location_lifespan
create table "mimiciv_hosp@T@UHF"."admissions_discharge_location_lifespan"
(
  "hadm_id" INT4 not null, 
  "discharge_location" VARCHAR(60), 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint admissions_discharge_location_lifespan_cc00 primary key ("hadm_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."admissions_discharge_location_lifespan" is '  RELPART admissions_discharge_location_lifespan@Tbe
    {hadm_id@N INT4, discharge_location@N VARCHAR(60), lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_insurance_created
create table "mimiciv_hosp@T@UHF"."admissions_insurance_created"
(
  "hadm_id" INT4 not null, 
  "insurance" VARCHAR(255), 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint admissions_insurance_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@T@UHF"."admissions_insurance_created" is '  RELPART admissions_insurance_created@Tbx
    {hadm_id@N INT4, insurance@N VARCHAR(255), created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_insurance_lifespan
create table "mimiciv_hosp@T@UHF"."admissions_insurance_lifespan"
(
  "hadm_id" INT4 not null, 
  "insurance" VARCHAR(255), 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint admissions_insurance_lifespan_cc00 primary key ("hadm_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."admissions_insurance_lifespan" is '  RELPART admissions_insurance_lifespan@Tbe
    {hadm_id@N INT4, insurance@N VARCHAR(255), lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_language_created
create table "mimiciv_hosp@T@UHF"."admissions_language_created"
(
  "hadm_id" INT4 not null, 
  "language" VARCHAR(25), 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint admissions_language_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@T@UHF"."admissions_language_created" is '  RELPART admissions_language_created@Tbx
    {hadm_id@N INT4, language@N VARCHAR(25), created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_language_lifespan
create table "mimiciv_hosp@T@UHF"."admissions_language_lifespan"
(
  "hadm_id" INT4 not null, 
  "language" VARCHAR(25), 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint admissions_language_lifespan_cc00 primary key ("hadm_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."admissions_language_lifespan" is '  RELPART admissions_language_lifespan@Tbe
    {hadm_id@N INT4, language@N VARCHAR(25), lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_marital_status_created
create table "mimiciv_hosp@T@UHF"."admissions_marital_status_created"
(
  "hadm_id" INT4 not null, 
  "marital_status" VARCHAR(30), 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint admissions_marital_status_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@T@UHF"."admissions_marital_status_created" is '  RELPART admissions_marital_status_created@Tbx
    {hadm_id@N INT4, marital_status@N VARCHAR(30), created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_marital_status_lifespan
create table "mimiciv_hosp@T@UHF"."admissions_marital_status_lifespan"
(
  "hadm_id" INT4 not null, 
  "marital_status" VARCHAR(30), 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint admissions_marital_status_lifespan_cc00 primary key ("hadm_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."admissions_marital_status_lifespan" is '  RELPART admissions_marital_status_lifespan@Tbe
    {hadm_id@N INT4, marital_status@N VARCHAR(30), lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_race_created
create table "mimiciv_hosp@T@UHF"."admissions_race_created"
(
  "hadm_id" INT4 not null, 
  "race" VARCHAR(80), 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint admissions_race_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@T@UHF"."admissions_race_created" is '  RELPART admissions_race_created@Tbx
    {hadm_id@N INT4, race@N VARCHAR(80), created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_race_lifespan
create table "mimiciv_hosp@T@UHF"."admissions_race_lifespan"
(
  "hadm_id" INT4 not null, 
  "race" VARCHAR(80), 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint admissions_race_lifespan_cc00 primary key ("hadm_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."admissions_race_lifespan" is '  RELPART admissions_race_lifespan@Tbe
    {hadm_id@N INT4, race@N VARCHAR(80), lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_edregtime_created
create table "mimiciv_hosp@T@UHF"."admissions_edregtime_created"
(
  "hadm_id" INT4 not null, 
  "edregtime" TIMESTAMP, 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint admissions_edregtime_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@T@UHF"."admissions_edregtime_created" is '  RELPART admissions_edregtime_created@Tbx
    {hadm_id@N INT4, edregtime@N TIMESTAMP, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_edregtime_lifespan
create table "mimiciv_hosp@T@UHF"."admissions_edregtime_lifespan"
(
  "hadm_id" INT4 not null, 
  "edregtime" TIMESTAMP, 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint admissions_edregtime_lifespan_cc00 primary key ("hadm_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."admissions_edregtime_lifespan" is '  RELPART admissions_edregtime_lifespan@Tbe
    {hadm_id@N INT4, edregtime@N TIMESTAMP, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_edouttime_created
create table "mimiciv_hosp@T@UHF"."admissions_edouttime_created"
(
  "hadm_id" INT4 not null, 
  "edouttime" TIMESTAMP, 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint admissions_edouttime_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@T@UHF"."admissions_edouttime_created" is '  RELPART admissions_edouttime_created@Tbx
    {hadm_id@N INT4, edouttime@N TIMESTAMP, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_edouttime_lifespan
create table "mimiciv_hosp@T@UHF"."admissions_edouttime_lifespan"
(
  "hadm_id" INT4 not null, 
  "edouttime" TIMESTAMP, 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint admissions_edouttime_lifespan_cc00 primary key ("hadm_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."admissions_edouttime_lifespan" is '  RELPART admissions_edouttime_lifespan@Tbe
    {hadm_id@N INT4, edouttime@N TIMESTAMP, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_hospital_expire_flag_created
create table "mimiciv_hosp@T@UHF"."admissions_hospital_expire_flag_created"
(
  "hadm_id" INT4 not null, 
  "hospital_expire_flag" INT2, 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint admissions_hospital_expire_flag_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@T@UHF"."admissions_hospital_expire_flag_created" is '  RELPART admissions_hospital_expire_flag_created@Tbx
    {hadm_id@N INT4, hospital_expire_flag@N INT2, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_hospital_expire_flag_lifespan
create table "mimiciv_hosp@T@UHF"."admissions_hospital_expire_flag_lifespan"
(
  "hadm_id" INT4 not null, 
  "hospital_expire_flag" INT2, 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint admissions_hospital_expire_flag_lifespan_cc00 primary key ("hadm_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."admissions_hospital_expire_flag_lifespan" is '  RELPART admissions_hospital_expire_flag_lifespan@Tbe
    {hadm_id@N INT4, hospital_expire_flag@N INT2, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table transfers_created
create table "mimiciv_hosp@T@UHF"."transfers_created"
(
  "transfer_id" INT4 not null, 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint transfers_created_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@T@UHF"."transfers_created" is '  RELPART transfers_created@Tbx
    {transfer_id@N INT4, created@Tbx TBX_POINT}
   KEY {transfer_id} 
';

-- Table transfers_lifespan
create table "mimiciv_hosp@T@UHF"."transfers_lifespan"
(
  "transfer_id" INT4 not null, 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint transfers_lifespan_cc00 primary key ("transfer_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."transfers_lifespan" is '  RELPART transfers_lifespan@Tbe
    {transfer_id@N INT4, lifespan@Tbe TBE_INTERVAL}
   KEY {transfer_id, lifespan} 
';

-- Table transfers_subject_id_created
create table "mimiciv_hosp@T@UHF"."transfers_subject_id_created"
(
  "transfer_id" INT4 not null, 
  "subject_id" INT4 not null, 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint transfers_subject_id_created_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@T@UHF"."transfers_subject_id_created" is '  RELPART transfers_subject_id_created@Tbx
    {transfer_id@N INT4, subject_id@N INT4, created@Tbx TBX_POINT}
   KEY {transfer_id} 
';

-- Table transfers_subject_id_lifespan
create table "mimiciv_hosp@T@UHF"."transfers_subject_id_lifespan"
(
  "transfer_id" INT4 not null, 
  "subject_id" INT4 not null, 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint transfers_subject_id_lifespan_cc00 primary key ("transfer_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."transfers_subject_id_lifespan" is '  RELPART transfers_subject_id_lifespan@Tbe
    {transfer_id@N INT4, subject_id@N INT4, lifespan@Tbe TBE_INTERVAL}
   KEY {transfer_id, lifespan} 
';

-- Table transfers_hadm_id_created
create table "mimiciv_hosp@T@UHF"."transfers_hadm_id_created"
(
  "transfer_id" INT4 not null, 
  "hadm_id" INT4, 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint transfers_hadm_id_created_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@T@UHF"."transfers_hadm_id_created" is '  RELPART transfers_hadm_id_created@Tbx
    {transfer_id@N INT4, hadm_id@N INT4, created@Tbx TBX_POINT}
   KEY {transfer_id} 
';

-- Table transfers_hadm_id_lifespan
create table "mimiciv_hosp@T@UHF"."transfers_hadm_id_lifespan"
(
  "transfer_id" INT4 not null, 
  "hadm_id" INT4, 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint transfers_hadm_id_lifespan_cc00 primary key ("transfer_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."transfers_hadm_id_lifespan" is '  RELPART transfers_hadm_id_lifespan@Tbe
    {transfer_id@N INT4, hadm_id@N INT4, lifespan@Tbe TBE_INTERVAL}
   KEY {transfer_id, lifespan} 
';

-- Table transfers_eventtype_created
create table "mimiciv_hosp@T@UHF"."transfers_eventtype_created"
(
  "transfer_id" INT4 not null, 
  "eventtype" VARCHAR(10), 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint transfers_eventtype_created_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@T@UHF"."transfers_eventtype_created" is '  RELPART transfers_eventtype_created@Tbx
    {transfer_id@N INT4, eventtype@N VARCHAR(10), created@Tbx TBX_POINT}
   KEY {transfer_id} 
';

-- Table transfers_eventtype_lifespan
create table "mimiciv_hosp@T@UHF"."transfers_eventtype_lifespan"
(
  "transfer_id" INT4 not null, 
  "eventtype" VARCHAR(10), 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint transfers_eventtype_lifespan_cc00 primary key ("transfer_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."transfers_eventtype_lifespan" is '  RELPART transfers_eventtype_lifespan@Tbe
    {transfer_id@N INT4, eventtype@N VARCHAR(10), lifespan@Tbe TBE_INTERVAL}
   KEY {transfer_id, lifespan} 
';

-- Table transfers_careunit_created
create table "mimiciv_hosp@T@UHF"."transfers_careunit_created"
(
  "transfer_id" INT4 not null, 
  "careunit" VARCHAR(255), 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint transfers_careunit_created_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@T@UHF"."transfers_careunit_created" is '  RELPART transfers_careunit_created@Tbx
    {transfer_id@N INT4, careunit@N VARCHAR(255), created@Tbx TBX_POINT}
   KEY {transfer_id} 
';

-- Table transfers_careunit_lifespan
create table "mimiciv_hosp@T@UHF"."transfers_careunit_lifespan"
(
  "transfer_id" INT4 not null, 
  "careunit" VARCHAR(255), 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint transfers_careunit_lifespan_cc00 primary key ("transfer_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."transfers_careunit_lifespan" is '  RELPART transfers_careunit_lifespan@Tbe
    {transfer_id@N INT4, careunit@N VARCHAR(255), lifespan@Tbe TBE_INTERVAL}
   KEY {transfer_id, lifespan} 
';

-- Table transfers_intime_created
create table "mimiciv_hosp@T@UHF"."transfers_intime_created"
(
  "transfer_id" INT4 not null, 
  "intime" TIMESTAMP, 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint transfers_intime_created_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@T@UHF"."transfers_intime_created" is '  RELPART transfers_intime_created@Tbx
    {transfer_id@N INT4, intime@N TIMESTAMP, created@Tbx TBX_POINT}
   KEY {transfer_id} 
';

-- Table transfers_intime_lifespan
create table "mimiciv_hosp@T@UHF"."transfers_intime_lifespan"
(
  "transfer_id" INT4 not null, 
  "intime" TIMESTAMP, 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint transfers_intime_lifespan_cc00 primary key ("transfer_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."transfers_intime_lifespan" is '  RELPART transfers_intime_lifespan@Tbe
    {transfer_id@N INT4, intime@N TIMESTAMP, lifespan@Tbe TBE_INTERVAL}
   KEY {transfer_id, lifespan} 
';

-- Table transfers_outtime_created
create table "mimiciv_hosp@T@UHF"."transfers_outtime_created"
(
  "transfer_id" INT4 not null, 
  "outtime" TIMESTAMP, 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint transfers_outtime_created_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@T@UHF"."transfers_outtime_created" is '  RELPART transfers_outtime_created@Tbx
    {transfer_id@N INT4, outtime@N TIMESTAMP, created@Tbx TBX_POINT}
   KEY {transfer_id} 
';

-- Table transfers_outtime_lifespan
create table "mimiciv_hosp@T@UHF"."transfers_outtime_lifespan"
(
  "transfer_id" INT4 not null, 
  "outtime" TIMESTAMP, 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint transfers_outtime_lifespan_cc00 primary key ("transfer_id", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."transfers_outtime_lifespan" is '  RELPART transfers_outtime_lifespan@Tbe
    {transfer_id@N INT4, outtime@N TIMESTAMP, lifespan@Tbe TBE_INTERVAL}
   KEY {transfer_id, lifespan} 
';

-- Table prescriptions_created
create table "mimiciv_hosp@T@UHF"."prescriptions_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint prescriptions_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_created" is '  RELPART prescriptions_created@Tbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_lifespan
create table "mimiciv_hosp@T@UHF"."prescriptions_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint prescriptions_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_lifespan" is '  RELPART prescriptions_lifespan@Tbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_subject_id_created
create table "mimiciv_hosp@T@UHF"."prescriptions_subject_id_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "subject_id" INT4 not null, 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint prescriptions_subject_id_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_subject_id_created" is '  RELPART prescriptions_subject_id_created@Tbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), subject_id@N INT4, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_subject_id_lifespan
create table "mimiciv_hosp@T@UHF"."prescriptions_subject_id_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "subject_id" INT4 not null, 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint prescriptions_subject_id_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_subject_id_lifespan" is '  RELPART prescriptions_subject_id_lifespan@Tbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), subject_id@N INT4, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_hadm_id_created
create table "mimiciv_hosp@T@UHF"."prescriptions_hadm_id_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "hadm_id" INT4 not null, 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint prescriptions_hadm_id_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_hadm_id_created" is '  RELPART prescriptions_hadm_id_created@Tbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), hadm_id@N INT4, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_hadm_id_lifespan
create table "mimiciv_hosp@T@UHF"."prescriptions_hadm_id_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "hadm_id" INT4 not null, 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint prescriptions_hadm_id_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_hadm_id_lifespan" is '  RELPART prescriptions_hadm_id_lifespan@Tbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), hadm_id@N INT4, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_poe_id_created
create table "mimiciv_hosp@T@UHF"."prescriptions_poe_id_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "poe_id" VARCHAR(25), 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint prescriptions_poe_id_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_poe_id_created" is '  RELPART prescriptions_poe_id_created@Tbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), poe_id@N VARCHAR(25), created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_poe_id_lifespan
create table "mimiciv_hosp@T@UHF"."prescriptions_poe_id_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "poe_id" VARCHAR(25), 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint prescriptions_poe_id_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_poe_id_lifespan" is '  RELPART prescriptions_poe_id_lifespan@Tbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), poe_id@N VARCHAR(25), lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_poe_seq_created
create table "mimiciv_hosp@T@UHF"."prescriptions_poe_seq_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "poe_seq" INT4, 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint prescriptions_poe_seq_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_poe_seq_created" is '  RELPART prescriptions_poe_seq_created@Tbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), poe_seq@N INT4, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_poe_seq_lifespan
create table "mimiciv_hosp@T@UHF"."prescriptions_poe_seq_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "poe_seq" INT4, 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint prescriptions_poe_seq_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_poe_seq_lifespan" is '  RELPART prescriptions_poe_seq_lifespan@Tbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), poe_seq@N INT4, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_order_provider_id_created
create table "mimiciv_hosp@T@UHF"."prescriptions_order_provider_id_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "order_provider_id" VARCHAR(10), 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint prescriptions_order_provider_id_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_order_provider_id_created" is '  RELPART prescriptions_order_provider_id_created@Tbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), order_provider_id@N VARCHAR(10), created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_order_provider_id_lifespan
create table "mimiciv_hosp@T@UHF"."prescriptions_order_provider_id_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "order_provider_id" VARCHAR(10), 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint prescriptions_order_provider_id_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_order_provider_id_lifespan" is '  RELPART prescriptions_order_provider_id_lifespan@Tbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), order_provider_id@N VARCHAR(10), lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_starttime_created
create table "mimiciv_hosp@T@UHF"."prescriptions_starttime_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "starttime" TIMESTAMP, 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint prescriptions_starttime_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_starttime_created" is '  RELPART prescriptions_starttime_created@Tbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), starttime@N TIMESTAMP, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_starttime_lifespan
create table "mimiciv_hosp@T@UHF"."prescriptions_starttime_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "starttime" TIMESTAMP, 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint prescriptions_starttime_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_starttime_lifespan" is '  RELPART prescriptions_starttime_lifespan@Tbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), starttime@N TIMESTAMP, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_stoptime_created
create table "mimiciv_hosp@T@UHF"."prescriptions_stoptime_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "stoptime" TIMESTAMP, 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint prescriptions_stoptime_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_stoptime_created" is '  RELPART prescriptions_stoptime_created@Tbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), stoptime@N TIMESTAMP, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_stoptime_lifespan
create table "mimiciv_hosp@T@UHF"."prescriptions_stoptime_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "stoptime" TIMESTAMP, 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint prescriptions_stoptime_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_stoptime_lifespan" is '  RELPART prescriptions_stoptime_lifespan@Tbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), stoptime@N TIMESTAMP, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_formulary_drug_cd_created
create table "mimiciv_hosp@T@UHF"."prescriptions_formulary_drug_cd_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "formulary_drug_cd" VARCHAR(50), 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint prescriptions_formulary_drug_cd_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_formulary_drug_cd_created" is '  RELPART prescriptions_formulary_drug_cd_created@Tbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), formulary_drug_cd@N VARCHAR(50), created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_formulary_drug_cd_lifespan
create table "mimiciv_hosp@T@UHF"."prescriptions_formulary_drug_cd_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "formulary_drug_cd" VARCHAR(50), 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint prescriptions_formulary_drug_cd_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_formulary_drug_cd_lifespan" is '  RELPART prescriptions_formulary_drug_cd_lifespan@Tbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), formulary_drug_cd@N VARCHAR(50), lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_gsn_created
create table "mimiciv_hosp@T@UHF"."prescriptions_gsn_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "gsn" VARCHAR(255), 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint prescriptions_gsn_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_gsn_created" is '  RELPART prescriptions_gsn_created@Tbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), gsn@N VARCHAR(255), created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_gsn_lifespan
create table "mimiciv_hosp@T@UHF"."prescriptions_gsn_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "gsn" VARCHAR(255), 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint prescriptions_gsn_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_gsn_lifespan" is '  RELPART prescriptions_gsn_lifespan@Tbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), gsn@N VARCHAR(255), lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_ndc_created
create table "mimiciv_hosp@T@UHF"."prescriptions_ndc_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "ndc" VARCHAR(25), 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint prescriptions_ndc_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_ndc_created" is '  RELPART prescriptions_ndc_created@Tbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), ndc@N VARCHAR(25), created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_ndc_lifespan
create table "mimiciv_hosp@T@UHF"."prescriptions_ndc_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "ndc" VARCHAR(25), 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint prescriptions_ndc_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_ndc_lifespan" is '  RELPART prescriptions_ndc_lifespan@Tbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), ndc@N VARCHAR(25), lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_prod_strength_created
create table "mimiciv_hosp@T@UHF"."prescriptions_prod_strength_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "prod_strength" VARCHAR(255), 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint prescriptions_prod_strength_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_prod_strength_created" is '  RELPART prescriptions_prod_strength_created@Tbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), prod_strength@N VARCHAR(255), created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_prod_strength_lifespan
create table "mimiciv_hosp@T@UHF"."prescriptions_prod_strength_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "prod_strength" VARCHAR(255), 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint prescriptions_prod_strength_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_prod_strength_lifespan" is '  RELPART prescriptions_prod_strength_lifespan@Tbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), prod_strength@N VARCHAR(255), lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_form_rx_created
create table "mimiciv_hosp@T@UHF"."prescriptions_form_rx_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_rx" VARCHAR(25), 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint prescriptions_form_rx_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_form_rx_created" is '  RELPART prescriptions_form_rx_created@Tbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_rx@N VARCHAR(25), created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_form_rx_lifespan
create table "mimiciv_hosp@T@UHF"."prescriptions_form_rx_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_rx" VARCHAR(25), 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint prescriptions_form_rx_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_form_rx_lifespan" is '  RELPART prescriptions_form_rx_lifespan@Tbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_rx@N VARCHAR(25), lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_dose_val_rx_created
create table "mimiciv_hosp@T@UHF"."prescriptions_dose_val_rx_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "dose_val_rx" VARCHAR(100), 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint prescriptions_dose_val_rx_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_dose_val_rx_created" is '  RELPART prescriptions_dose_val_rx_created@Tbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), dose_val_rx@N VARCHAR(100), created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_dose_val_rx_lifespan
create table "mimiciv_hosp@T@UHF"."prescriptions_dose_val_rx_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "dose_val_rx" VARCHAR(100), 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint prescriptions_dose_val_rx_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_dose_val_rx_lifespan" is '  RELPART prescriptions_dose_val_rx_lifespan@Tbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), dose_val_rx@N VARCHAR(100), lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_dose_unit_rx_created
create table "mimiciv_hosp@T@UHF"."prescriptions_dose_unit_rx_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "dose_unit_rx" VARCHAR(50), 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint prescriptions_dose_unit_rx_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_dose_unit_rx_created" is '  RELPART prescriptions_dose_unit_rx_created@Tbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), dose_unit_rx@N VARCHAR(50), created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_dose_unit_rx_lifespan
create table "mimiciv_hosp@T@UHF"."prescriptions_dose_unit_rx_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "dose_unit_rx" VARCHAR(50), 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint prescriptions_dose_unit_rx_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_dose_unit_rx_lifespan" is '  RELPART prescriptions_dose_unit_rx_lifespan@Tbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), dose_unit_rx@N VARCHAR(50), lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_form_val_disp_created
create table "mimiciv_hosp@T@UHF"."prescriptions_form_val_disp_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_val_disp" VARCHAR(50), 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint prescriptions_form_val_disp_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_form_val_disp_created" is '  RELPART prescriptions_form_val_disp_created@Tbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_val_disp@N VARCHAR(50), created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_form_val_disp_lifespan
create table "mimiciv_hosp@T@UHF"."prescriptions_form_val_disp_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_val_disp" VARCHAR(50), 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint prescriptions_form_val_disp_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_form_val_disp_lifespan" is '  RELPART prescriptions_form_val_disp_lifespan@Tbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_val_disp@N VARCHAR(50), lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_form_unit_disp_created
create table "mimiciv_hosp@T@UHF"."prescriptions_form_unit_disp_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_unit_disp" VARCHAR(50), 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint prescriptions_form_unit_disp_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_form_unit_disp_created" is '  RELPART prescriptions_form_unit_disp_created@Tbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_unit_disp@N VARCHAR(50), created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_form_unit_disp_lifespan
create table "mimiciv_hosp@T@UHF"."prescriptions_form_unit_disp_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_unit_disp" VARCHAR(50), 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint prescriptions_form_unit_disp_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_form_unit_disp_lifespan" is '  RELPART prescriptions_form_unit_disp_lifespan@Tbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_unit_disp@N VARCHAR(50), lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_doses_per_24_hrs_created
create table "mimiciv_hosp@T@UHF"."prescriptions_doses_per_24_hrs_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "doses_per_24_hrs" FLOAT4, 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint prescriptions_doses_per_24_hrs_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_doses_per_24_hrs_created" is '  RELPART prescriptions_doses_per_24_hrs_created@Tbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), doses_per_24_hrs@N FLOAT4, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_doses_per_24_hrs_lifespan
create table "mimiciv_hosp@T@UHF"."prescriptions_doses_per_24_hrs_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "doses_per_24_hrs" FLOAT4, 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint prescriptions_doses_per_24_hrs_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_doses_per_24_hrs_lifespan" is '  RELPART prescriptions_doses_per_24_hrs_lifespan@Tbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), doses_per_24_hrs@N FLOAT4, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_route_created
create table "mimiciv_hosp@T@UHF"."prescriptions_route_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "route" VARCHAR(50), 
  "created" "mimiciv_hosp@T@UHF"."TBX_POINT",
  constraint prescriptions_route_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_route_created" is '  RELPART prescriptions_route_created@Tbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), route@N VARCHAR(50), created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_route_lifespan
create table "mimiciv_hosp@T@UHF"."prescriptions_route_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "route" VARCHAR(50), 
  "lifespan" "mimiciv_hosp@T@UHF"."TBE_INTERVAL",
  constraint prescriptions_route_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan" without overlaps));

comment on table "mimiciv_hosp@T@UHF"."prescriptions_route_lifespan" is '  RELPART prescriptions_route_lifespan@Tbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), route@N VARCHAR(50), lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

