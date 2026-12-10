/*
-- =========================================================================== A
Schema     : mimiciv_hosp@V@UHF
Creation   : 20261208-0049
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : PostgreSQL 18
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create tables
-- =========================================================================== A
*/

-- Table patients_history
create table "mimiciv_hosp@V@UHF"."patients_history"
(
  "subject_id" INT4 not null, 
  "valid_time" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint patients_during_cc00 primary key ("subject_id", "valid_time" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."patients_history" is '  RELPART patients_history@Vbe
    {subject_id@N INT4, valid_time@Vbe VBE_INTERVAL}
   KEY {subject_id, valid_time} 
';

-- Table patients_gender_since
create table "mimiciv_hosp@V@UHF"."patients_gender_since"
(
  "subject_id" INT4 not null, 
  "gender" BPCHAR(1) not null, 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint patients_gender_since_cc00 primary key ("subject_id"));

comment on table "mimiciv_hosp@V@UHF"."patients_gender_since" is '  RELPART patients_gender_since@Vbx
    {subject_id@N INT4, gender@N BPCHAR(1), since@Vbx VBX_POINT}
   KEY {subject_id} 
';

-- Table patients_gender_during
create table "mimiciv_hosp@V@UHF"."patients_gender_during"
(
  "subject_id" INT4 not null, 
  "gender" BPCHAR(1) not null, 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint patients_gender_during_cc00 primary key ("subject_id", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."patients_gender_during" is '  RELPART patients_gender_during@Vbe
    {subject_id@N INT4, gender@N BPCHAR(1), during@Vbe VBE_INTERVAL}
   KEY {subject_id, during} 
';

-- Table patients_gender_until
create table "mimiciv_hosp@V@UHF"."patients_gender_until"
(
  "subject_id" INT4 not null, 
  "gender" BPCHAR(1) not null, 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint patients_gender_until_cc00 primary key ("subject_id"));

comment on table "mimiciv_hosp@V@UHF"."patients_gender_until" is '  RELPART patients_gender_until@Vxe
    {subject_id@N INT4, gender@N BPCHAR(1), until@Vxe VXE_POINT}
   KEY {subject_id} 
';

-- Table patients_anchor_age_since
create table "mimiciv_hosp@V@UHF"."patients_anchor_age_since"
(
  "subject_id" INT4 not null, 
  "anchor_age" INT2, 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint patients_anchor_age_since_cc00 primary key ("subject_id"));

comment on table "mimiciv_hosp@V@UHF"."patients_anchor_age_since" is '  RELPART patients_anchor_age_since@Vbx
    {subject_id@N INT4, anchor_age@N INT2, since@Vbx VBX_POINT}
   KEY {subject_id} 
';

-- Table patients_anchor_age_during
create table "mimiciv_hosp@V@UHF"."patients_anchor_age_during"
(
  "subject_id" INT4 not null, 
  "anchor_age" INT2, 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint patients_anchor_age_during_cc00 primary key ("subject_id", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."patients_anchor_age_during" is '  RELPART patients_anchor_age_during@Vbe
    {subject_id@N INT4, anchor_age@N INT2, during@Vbe VBE_INTERVAL}
   KEY {subject_id, during} 
';

-- Table patients_anchor_age_until
create table "mimiciv_hosp@V@UHF"."patients_anchor_age_until"
(
  "subject_id" INT4 not null, 
  "anchor_age" INT2, 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint patients_anchor_age_until_cc00 primary key ("subject_id"));

comment on table "mimiciv_hosp@V@UHF"."patients_anchor_age_until" is '  RELPART patients_anchor_age_until@Vxe
    {subject_id@N INT4, anchor_age@N INT2, until@Vxe VXE_POINT}
   KEY {subject_id} 
';

-- Table patients_anchor_year_since
create table "mimiciv_hosp@V@UHF"."patients_anchor_year_since"
(
  "subject_id" INT4 not null, 
  "anchor_year" INT2 not null, 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint patients_anchor_year_since_cc00 primary key ("subject_id"));

comment on table "mimiciv_hosp@V@UHF"."patients_anchor_year_since" is '  RELPART patients_anchor_year_since@Vbx
    {subject_id@N INT4, anchor_year@N INT2, since@Vbx VBX_POINT}
   KEY {subject_id} 
';

-- Table patients_anchor_year_during
create table "mimiciv_hosp@V@UHF"."patients_anchor_year_during"
(
  "subject_id" INT4 not null, 
  "anchor_year" INT2 not null, 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint patients_anchor_year_during_cc00 primary key ("subject_id", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."patients_anchor_year_during" is '  RELPART patients_anchor_year_during@Vbe
    {subject_id@N INT4, anchor_year@N INT2, during@Vbe VBE_INTERVAL}
   KEY {subject_id, during} 
';

-- Table patients_anchor_year_until
create table "mimiciv_hosp@V@UHF"."patients_anchor_year_until"
(
  "subject_id" INT4 not null, 
  "anchor_year" INT2 not null, 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint patients_anchor_year_until_cc00 primary key ("subject_id"));

comment on table "mimiciv_hosp@V@UHF"."patients_anchor_year_until" is '  RELPART patients_anchor_year_until@Vxe
    {subject_id@N INT4, anchor_year@N INT2, until@Vxe VXE_POINT}
   KEY {subject_id} 
';

-- Table patients_anchor_year_group_since
create table "mimiciv_hosp@V@UHF"."patients_anchor_year_group_since"
(
  "subject_id" INT4 not null, 
  "anchor_year_group" VARCHAR(20) not null, 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint patients_anchor_year_group_since_cc00 primary key ("subject_id"));

comment on table "mimiciv_hosp@V@UHF"."patients_anchor_year_group_since" is '  RELPART patients_anchor_year_group_since@Vbx
    {subject_id@N INT4, anchor_year_group@N VARCHAR(20), since@Vbx VBX_POINT}
   KEY {subject_id} 
';

-- Table patients_anchor_year_group_during
create table "mimiciv_hosp@V@UHF"."patients_anchor_year_group_during"
(
  "subject_id" INT4 not null, 
  "anchor_year_group" VARCHAR(20) not null, 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint patients_anchor_year_group_during_cc00 primary key ("subject_id", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."patients_anchor_year_group_during" is '  RELPART patients_anchor_year_group_during@Vbe
    {subject_id@N INT4, anchor_year_group@N VARCHAR(20), during@Vbe VBE_INTERVAL}
   KEY {subject_id, during} 
';

-- Table patients_anchor_year_group_until
create table "mimiciv_hosp@V@UHF"."patients_anchor_year_group_until"
(
  "subject_id" INT4 not null, 
  "anchor_year_group" VARCHAR(20) not null, 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint patients_anchor_year_group_until_cc00 primary key ("subject_id"));

comment on table "mimiciv_hosp@V@UHF"."patients_anchor_year_group_until" is '  RELPART patients_anchor_year_group_until@Vxe
    {subject_id@N INT4, anchor_year_group@N VARCHAR(20), until@Vxe VXE_POINT}
   KEY {subject_id} 
';

-- Table patients_dod_since
create table "mimiciv_hosp@V@UHF"."patients_dod_since"
(
  "subject_id" INT4 not null, 
  "dod" DATE, 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint patients_dod_since_cc00 primary key ("subject_id"));

comment on table "mimiciv_hosp@V@UHF"."patients_dod_since" is '  RELPART patients_dod_since@Vbx
    {subject_id@N INT4, dod@N DATE, since@Vbx VBX_POINT}
   KEY {subject_id} 
';

-- Table patients_dod_during
create table "mimiciv_hosp@V@UHF"."patients_dod_during"
(
  "subject_id" INT4 not null, 
  "dod" DATE, 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint patients_dod_during_cc00 primary key ("subject_id", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."patients_dod_during" is '  RELPART patients_dod_during@Vbe
    {subject_id@N INT4, dod@N DATE, during@Vbe VBE_INTERVAL}
   KEY {subject_id, during} 
';

-- Table patients_dod_until
create table "mimiciv_hosp@V@UHF"."patients_dod_until"
(
  "subject_id" INT4 not null, 
  "dod" DATE, 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint patients_dod_until_cc00 primary key ("subject_id"));

comment on table "mimiciv_hosp@V@UHF"."patients_dod_until" is '  RELPART patients_dod_until@Vxe
    {subject_id@N INT4, dod@N DATE, until@Vxe VXE_POINT}
   KEY {subject_id} 
';

-- Table admissions_history
create table "mimiciv_hosp@V@UHF"."admissions_history"
(
  "hadm_id" INT4 not null, 
  "valid_time" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint admissions_during_cc00 primary key ("hadm_id", "valid_time" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."admissions_history" is '  RELPART admissions_history@Vbe
    {hadm_id@N INT4, valid_time@Vbe VBE_INTERVAL}
   KEY {hadm_id, valid_time} 
';

-- Table admissions_subject_id_since
create table "mimiciv_hosp@V@UHF"."admissions_subject_id_since"
(
  "hadm_id" INT4 not null, 
  "subject_id" INT4 not null, 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint admissions_subject_id_since_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_subject_id_since" is '  RELPART admissions_subject_id_since@Vbx
    {hadm_id@N INT4, subject_id@N INT4, since@Vbx VBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_subject_id_during
create table "mimiciv_hosp@V@UHF"."admissions_subject_id_during"
(
  "hadm_id" INT4 not null, 
  "subject_id" INT4 not null, 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint admissions_subject_id_during_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."admissions_subject_id_during" is '  RELPART admissions_subject_id_during@Vbe
    {hadm_id@N INT4, subject_id@N INT4, during@Vbe VBE_INTERVAL}
   KEY {hadm_id, during} 
';

-- Table admissions_subject_id_until
create table "mimiciv_hosp@V@UHF"."admissions_subject_id_until"
(
  "hadm_id" INT4 not null, 
  "subject_id" INT4 not null, 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint admissions_subject_id_until_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_subject_id_until" is '  RELPART admissions_subject_id_until@Vxe
    {hadm_id@N INT4, subject_id@N INT4, until@Vxe VXE_POINT}
   KEY {hadm_id} 
';

-- Table admissions_admittime_since
create table "mimiciv_hosp@V@UHF"."admissions_admittime_since"
(
  "hadm_id" INT4 not null, 
  "admittime" TIMESTAMP not null, 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint admissions_admittime_since_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_admittime_since" is '  RELPART admissions_admittime_since@Vbx
    {hadm_id@N INT4, admittime@N TIMESTAMP, since@Vbx VBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_admittime_during
create table "mimiciv_hosp@V@UHF"."admissions_admittime_during"
(
  "hadm_id" INT4 not null, 
  "admittime" TIMESTAMP not null, 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint admissions_admittime_during_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."admissions_admittime_during" is '  RELPART admissions_admittime_during@Vbe
    {hadm_id@N INT4, admittime@N TIMESTAMP, during@Vbe VBE_INTERVAL}
   KEY {hadm_id, during} 
';

-- Table admissions_admittime_until
create table "mimiciv_hosp@V@UHF"."admissions_admittime_until"
(
  "hadm_id" INT4 not null, 
  "admittime" TIMESTAMP not null, 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint admissions_admittime_until_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_admittime_until" is '  RELPART admissions_admittime_until@Vxe
    {hadm_id@N INT4, admittime@N TIMESTAMP, until@Vxe VXE_POINT}
   KEY {hadm_id} 
';

-- Table admissions_dischtime_since
create table "mimiciv_hosp@V@UHF"."admissions_dischtime_since"
(
  "hadm_id" INT4 not null, 
  "dischtime" TIMESTAMP, 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint admissions_dischtime_since_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_dischtime_since" is '  RELPART admissions_dischtime_since@Vbx
    {hadm_id@N INT4, dischtime@N TIMESTAMP, since@Vbx VBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_dischtime_during
create table "mimiciv_hosp@V@UHF"."admissions_dischtime_during"
(
  "hadm_id" INT4 not null, 
  "dischtime" TIMESTAMP, 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint admissions_dischtime_during_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."admissions_dischtime_during" is '  RELPART admissions_dischtime_during@Vbe
    {hadm_id@N INT4, dischtime@N TIMESTAMP, during@Vbe VBE_INTERVAL}
   KEY {hadm_id, during} 
';

-- Table admissions_dischtime_until
create table "mimiciv_hosp@V@UHF"."admissions_dischtime_until"
(
  "hadm_id" INT4 not null, 
  "dischtime" TIMESTAMP, 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint admissions_dischtime_until_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_dischtime_until" is '  RELPART admissions_dischtime_until@Vxe
    {hadm_id@N INT4, dischtime@N TIMESTAMP, until@Vxe VXE_POINT}
   KEY {hadm_id} 
';

-- Table admissions_deathtime_since
create table "mimiciv_hosp@V@UHF"."admissions_deathtime_since"
(
  "hadm_id" INT4 not null, 
  "deathtime" TIMESTAMP, 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint admissions_deathtime_since_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_deathtime_since" is '  RELPART admissions_deathtime_since@Vbx
    {hadm_id@N INT4, deathtime@N TIMESTAMP, since@Vbx VBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_deathtime_during
create table "mimiciv_hosp@V@UHF"."admissions_deathtime_during"
(
  "hadm_id" INT4 not null, 
  "deathtime" TIMESTAMP, 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint admissions_deathtime_during_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."admissions_deathtime_during" is '  RELPART admissions_deathtime_during@Vbe
    {hadm_id@N INT4, deathtime@N TIMESTAMP, during@Vbe VBE_INTERVAL}
   KEY {hadm_id, during} 
';

-- Table admissions_deathtime_until
create table "mimiciv_hosp@V@UHF"."admissions_deathtime_until"
(
  "hadm_id" INT4 not null, 
  "deathtime" TIMESTAMP, 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint admissions_deathtime_until_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_deathtime_until" is '  RELPART admissions_deathtime_until@Vxe
    {hadm_id@N INT4, deathtime@N TIMESTAMP, until@Vxe VXE_POINT}
   KEY {hadm_id} 
';

-- Table admissions_admission_type_since
create table "mimiciv_hosp@V@UHF"."admissions_admission_type_since"
(
  "hadm_id" INT4 not null, 
  "admission_type" VARCHAR(40) not null, 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint admissions_admission_type_since_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_admission_type_since" is '  RELPART admissions_admission_type_since@Vbx
    {hadm_id@N INT4, admission_type@N VARCHAR(40), since@Vbx VBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_admission_type_during
create table "mimiciv_hosp@V@UHF"."admissions_admission_type_during"
(
  "hadm_id" INT4 not null, 
  "admission_type" VARCHAR(40) not null, 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint admissions_admission_type_during_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."admissions_admission_type_during" is '  RELPART admissions_admission_type_during@Vbe
    {hadm_id@N INT4, admission_type@N VARCHAR(40), during@Vbe VBE_INTERVAL}
   KEY {hadm_id, during} 
';

-- Table admissions_admission_type_until
create table "mimiciv_hosp@V@UHF"."admissions_admission_type_until"
(
  "hadm_id" INT4 not null, 
  "admission_type" VARCHAR(40) not null, 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint admissions_admission_type_until_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_admission_type_until" is '  RELPART admissions_admission_type_until@Vxe
    {hadm_id@N INT4, admission_type@N VARCHAR(40), until@Vxe VXE_POINT}
   KEY {hadm_id} 
';

-- Table admissions_admit_provider_id_since
create table "mimiciv_hosp@V@UHF"."admissions_admit_provider_id_since"
(
  "hadm_id" INT4 not null, 
  "admit_provider_id" VARCHAR(10), 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint admissions_admit_provider_id_since_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_admit_provider_id_since" is '  RELPART admissions_admit_provider_id_since@Vbx
    {hadm_id@N INT4, admit_provider_id@N VARCHAR(10), since@Vbx VBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_admit_provider_id_during
create table "mimiciv_hosp@V@UHF"."admissions_admit_provider_id_during"
(
  "hadm_id" INT4 not null, 
  "admit_provider_id" VARCHAR(10), 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint admissions_admit_provider_id_during_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."admissions_admit_provider_id_during" is '  RELPART admissions_admit_provider_id_during@Vbe
    {hadm_id@N INT4, admit_provider_id@N VARCHAR(10), during@Vbe VBE_INTERVAL}
   KEY {hadm_id, during} 
';

-- Table admissions_admit_provider_id_until
create table "mimiciv_hosp@V@UHF"."admissions_admit_provider_id_until"
(
  "hadm_id" INT4 not null, 
  "admit_provider_id" VARCHAR(10), 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint admissions_admit_provider_id_until_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_admit_provider_id_until" is '  RELPART admissions_admit_provider_id_until@Vxe
    {hadm_id@N INT4, admit_provider_id@N VARCHAR(10), until@Vxe VXE_POINT}
   KEY {hadm_id} 
';

-- Table admissions_admission_location_since
create table "mimiciv_hosp@V@UHF"."admissions_admission_location_since"
(
  "hadm_id" INT4 not null, 
  "admission_location" VARCHAR(60), 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint admissions_admission_location_since_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_admission_location_since" is '  RELPART admissions_admission_location_since@Vbx
    {hadm_id@N INT4, admission_location@N VARCHAR(60), since@Vbx VBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_admission_location_during
create table "mimiciv_hosp@V@UHF"."admissions_admission_location_during"
(
  "hadm_id" INT4 not null, 
  "admission_location" VARCHAR(60), 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint admissions_admission_location_during_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."admissions_admission_location_during" is '  RELPART admissions_admission_location_during@Vbe
    {hadm_id@N INT4, admission_location@N VARCHAR(60), during@Vbe VBE_INTERVAL}
   KEY {hadm_id, during} 
';

-- Table admissions_admission_location_until
create table "mimiciv_hosp@V@UHF"."admissions_admission_location_until"
(
  "hadm_id" INT4 not null, 
  "admission_location" VARCHAR(60), 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint admissions_admission_location_until_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_admission_location_until" is '  RELPART admissions_admission_location_until@Vxe
    {hadm_id@N INT4, admission_location@N VARCHAR(60), until@Vxe VXE_POINT}
   KEY {hadm_id} 
';

-- Table admissions_discharge_location_since
create table "mimiciv_hosp@V@UHF"."admissions_discharge_location_since"
(
  "hadm_id" INT4 not null, 
  "discharge_location" VARCHAR(60), 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint admissions_discharge_location_since_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_discharge_location_since" is '  RELPART admissions_discharge_location_since@Vbx
    {hadm_id@N INT4, discharge_location@N VARCHAR(60), since@Vbx VBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_discharge_location_during
create table "mimiciv_hosp@V@UHF"."admissions_discharge_location_during"
(
  "hadm_id" INT4 not null, 
  "discharge_location" VARCHAR(60), 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint admissions_discharge_location_during_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."admissions_discharge_location_during" is '  RELPART admissions_discharge_location_during@Vbe
    {hadm_id@N INT4, discharge_location@N VARCHAR(60), during@Vbe VBE_INTERVAL}
   KEY {hadm_id, during} 
';

-- Table admissions_discharge_location_until
create table "mimiciv_hosp@V@UHF"."admissions_discharge_location_until"
(
  "hadm_id" INT4 not null, 
  "discharge_location" VARCHAR(60), 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint admissions_discharge_location_until_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_discharge_location_until" is '  RELPART admissions_discharge_location_until@Vxe
    {hadm_id@N INT4, discharge_location@N VARCHAR(60), until@Vxe VXE_POINT}
   KEY {hadm_id} 
';

-- Table admissions_insurance_since
create table "mimiciv_hosp@V@UHF"."admissions_insurance_since"
(
  "hadm_id" INT4 not null, 
  "insurance" VARCHAR(255), 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint admissions_insurance_since_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_insurance_since" is '  RELPART admissions_insurance_since@Vbx
    {hadm_id@N INT4, insurance@N VARCHAR(255), since@Vbx VBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_insurance_during
create table "mimiciv_hosp@V@UHF"."admissions_insurance_during"
(
  "hadm_id" INT4 not null, 
  "insurance" VARCHAR(255), 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint admissions_insurance_during_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."admissions_insurance_during" is '  RELPART admissions_insurance_during@Vbe
    {hadm_id@N INT4, insurance@N VARCHAR(255), during@Vbe VBE_INTERVAL}
   KEY {hadm_id, during} 
';

-- Table admissions_insurance_until
create table "mimiciv_hosp@V@UHF"."admissions_insurance_until"
(
  "hadm_id" INT4 not null, 
  "insurance" VARCHAR(255), 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint admissions_insurance_until_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_insurance_until" is '  RELPART admissions_insurance_until@Vxe
    {hadm_id@N INT4, insurance@N VARCHAR(255), until@Vxe VXE_POINT}
   KEY {hadm_id} 
';

-- Table admissions_language_since
create table "mimiciv_hosp@V@UHF"."admissions_language_since"
(
  "hadm_id" INT4 not null, 
  "language" VARCHAR(25), 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint admissions_language_since_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_language_since" is '  RELPART admissions_language_since@Vbx
    {hadm_id@N INT4, language@N VARCHAR(25), since@Vbx VBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_language_during
create table "mimiciv_hosp@V@UHF"."admissions_language_during"
(
  "hadm_id" INT4 not null, 
  "language" VARCHAR(25), 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint admissions_language_during_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."admissions_language_during" is '  RELPART admissions_language_during@Vbe
    {hadm_id@N INT4, language@N VARCHAR(25), during@Vbe VBE_INTERVAL}
   KEY {hadm_id, during} 
';

-- Table admissions_language_until
create table "mimiciv_hosp@V@UHF"."admissions_language_until"
(
  "hadm_id" INT4 not null, 
  "language" VARCHAR(25), 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint admissions_language_until_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_language_until" is '  RELPART admissions_language_until@Vxe
    {hadm_id@N INT4, language@N VARCHAR(25), until@Vxe VXE_POINT}
   KEY {hadm_id} 
';

-- Table admissions_marital_status_since
create table "mimiciv_hosp@V@UHF"."admissions_marital_status_since"
(
  "hadm_id" INT4 not null, 
  "marital_status" VARCHAR(30), 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint admissions_marital_status_since_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_marital_status_since" is '  RELPART admissions_marital_status_since@Vbx
    {hadm_id@N INT4, marital_status@N VARCHAR(30), since@Vbx VBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_marital_status_during
create table "mimiciv_hosp@V@UHF"."admissions_marital_status_during"
(
  "hadm_id" INT4 not null, 
  "marital_status" VARCHAR(30), 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint admissions_marital_status_during_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."admissions_marital_status_during" is '  RELPART admissions_marital_status_during@Vbe
    {hadm_id@N INT4, marital_status@N VARCHAR(30), during@Vbe VBE_INTERVAL}
   KEY {hadm_id, during} 
';

-- Table admissions_marital_status_until
create table "mimiciv_hosp@V@UHF"."admissions_marital_status_until"
(
  "hadm_id" INT4 not null, 
  "marital_status" VARCHAR(30), 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint admissions_marital_status_until_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_marital_status_until" is '  RELPART admissions_marital_status_until@Vxe
    {hadm_id@N INT4, marital_status@N VARCHAR(30), until@Vxe VXE_POINT}
   KEY {hadm_id} 
';

-- Table admissions_race_since
create table "mimiciv_hosp@V@UHF"."admissions_race_since"
(
  "hadm_id" INT4 not null, 
  "race" VARCHAR(80), 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint admissions_race_since_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_race_since" is '  RELPART admissions_race_since@Vbx
    {hadm_id@N INT4, race@N VARCHAR(80), since@Vbx VBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_race_during
create table "mimiciv_hosp@V@UHF"."admissions_race_during"
(
  "hadm_id" INT4 not null, 
  "race" VARCHAR(80), 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint admissions_race_during_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."admissions_race_during" is '  RELPART admissions_race_during@Vbe
    {hadm_id@N INT4, race@N VARCHAR(80), during@Vbe VBE_INTERVAL}
   KEY {hadm_id, during} 
';

-- Table admissions_race_until
create table "mimiciv_hosp@V@UHF"."admissions_race_until"
(
  "hadm_id" INT4 not null, 
  "race" VARCHAR(80), 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint admissions_race_until_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_race_until" is '  RELPART admissions_race_until@Vxe
    {hadm_id@N INT4, race@N VARCHAR(80), until@Vxe VXE_POINT}
   KEY {hadm_id} 
';

-- Table admissions_edregtime_since
create table "mimiciv_hosp@V@UHF"."admissions_edregtime_since"
(
  "hadm_id" INT4 not null, 
  "edregtime" TIMESTAMP, 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint admissions_edregtime_since_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_edregtime_since" is '  RELPART admissions_edregtime_since@Vbx
    {hadm_id@N INT4, edregtime@N TIMESTAMP, since@Vbx VBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_edregtime_during
create table "mimiciv_hosp@V@UHF"."admissions_edregtime_during"
(
  "hadm_id" INT4 not null, 
  "edregtime" TIMESTAMP, 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint admissions_edregtime_during_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."admissions_edregtime_during" is '  RELPART admissions_edregtime_during@Vbe
    {hadm_id@N INT4, edregtime@N TIMESTAMP, during@Vbe VBE_INTERVAL}
   KEY {hadm_id, during} 
';

-- Table admissions_edregtime_until
create table "mimiciv_hosp@V@UHF"."admissions_edregtime_until"
(
  "hadm_id" INT4 not null, 
  "edregtime" TIMESTAMP, 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint admissions_edregtime_until_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_edregtime_until" is '  RELPART admissions_edregtime_until@Vxe
    {hadm_id@N INT4, edregtime@N TIMESTAMP, until@Vxe VXE_POINT}
   KEY {hadm_id} 
';

-- Table admissions_edouttime_since
create table "mimiciv_hosp@V@UHF"."admissions_edouttime_since"
(
  "hadm_id" INT4 not null, 
  "edouttime" TIMESTAMP, 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint admissions_edouttime_since_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_edouttime_since" is '  RELPART admissions_edouttime_since@Vbx
    {hadm_id@N INT4, edouttime@N TIMESTAMP, since@Vbx VBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_edouttime_during
create table "mimiciv_hosp@V@UHF"."admissions_edouttime_during"
(
  "hadm_id" INT4 not null, 
  "edouttime" TIMESTAMP, 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint admissions_edouttime_during_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."admissions_edouttime_during" is '  RELPART admissions_edouttime_during@Vbe
    {hadm_id@N INT4, edouttime@N TIMESTAMP, during@Vbe VBE_INTERVAL}
   KEY {hadm_id, during} 
';

-- Table admissions_edouttime_until
create table "mimiciv_hosp@V@UHF"."admissions_edouttime_until"
(
  "hadm_id" INT4 not null, 
  "edouttime" TIMESTAMP, 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint admissions_edouttime_until_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_edouttime_until" is '  RELPART admissions_edouttime_until@Vxe
    {hadm_id@N INT4, edouttime@N TIMESTAMP, until@Vxe VXE_POINT}
   KEY {hadm_id} 
';

-- Table admissions_hospital_expire_flag_since
create table "mimiciv_hosp@V@UHF"."admissions_hospital_expire_flag_since"
(
  "hadm_id" INT4 not null, 
  "hospital_expire_flag" INT2, 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint admissions_hospital_expire_flag_since_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_hospital_expire_flag_since" is '  RELPART admissions_hospital_expire_flag_since@Vbx
    {hadm_id@N INT4, hospital_expire_flag@N INT2, since@Vbx VBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_hospital_expire_flag_during
create table "mimiciv_hosp@V@UHF"."admissions_hospital_expire_flag_during"
(
  "hadm_id" INT4 not null, 
  "hospital_expire_flag" INT2, 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint admissions_hospital_expire_flag_during_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."admissions_hospital_expire_flag_during" is '  RELPART admissions_hospital_expire_flag_during@Vbe
    {hadm_id@N INT4, hospital_expire_flag@N INT2, during@Vbe VBE_INTERVAL}
   KEY {hadm_id, during} 
';

-- Table admissions_hospital_expire_flag_until
create table "mimiciv_hosp@V@UHF"."admissions_hospital_expire_flag_until"
(
  "hadm_id" INT4 not null, 
  "hospital_expire_flag" INT2, 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint admissions_hospital_expire_flag_until_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@V@UHF"."admissions_hospital_expire_flag_until" is '  RELPART admissions_hospital_expire_flag_until@Vxe
    {hadm_id@N INT4, hospital_expire_flag@N INT2, until@Vxe VXE_POINT}
   KEY {hadm_id} 
';

-- Table transfers_history
create table "mimiciv_hosp@V@UHF"."transfers_history"
(
  "transfer_id" INT4 not null, 
  "valid_time" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint transfers_during_cc00 primary key ("transfer_id", "valid_time" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."transfers_history" is '  RELPART transfers_history@Vbe
    {transfer_id@N INT4, valid_time@Vbe VBE_INTERVAL}
   KEY {transfer_id, valid_time} 
';

-- Table transfers_subject_id_since
create table "mimiciv_hosp@V@UHF"."transfers_subject_id_since"
(
  "transfer_id" INT4 not null, 
  "subject_id" INT4 not null, 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint transfers_subject_id_since_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@V@UHF"."transfers_subject_id_since" is '  RELPART transfers_subject_id_since@Vbx
    {transfer_id@N INT4, subject_id@N INT4, since@Vbx VBX_POINT}
   KEY {transfer_id} 
';

-- Table transfers_subject_id_during
create table "mimiciv_hosp@V@UHF"."transfers_subject_id_during"
(
  "transfer_id" INT4 not null, 
  "subject_id" INT4 not null, 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint transfers_subject_id_during_cc00 primary key ("transfer_id", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."transfers_subject_id_during" is '  RELPART transfers_subject_id_during@Vbe
    {transfer_id@N INT4, subject_id@N INT4, during@Vbe VBE_INTERVAL}
   KEY {transfer_id, during} 
';

-- Table transfers_subject_id_until
create table "mimiciv_hosp@V@UHF"."transfers_subject_id_until"
(
  "transfer_id" INT4 not null, 
  "subject_id" INT4 not null, 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint transfers_subject_id_until_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@V@UHF"."transfers_subject_id_until" is '  RELPART transfers_subject_id_until@Vxe
    {transfer_id@N INT4, subject_id@N INT4, until@Vxe VXE_POINT}
   KEY {transfer_id} 
';

-- Table transfers_hadm_id_since
create table "mimiciv_hosp@V@UHF"."transfers_hadm_id_since"
(
  "transfer_id" INT4 not null, 
  "hadm_id" INT4, 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint transfers_hadm_id_since_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@V@UHF"."transfers_hadm_id_since" is '  RELPART transfers_hadm_id_since@Vbx
    {transfer_id@N INT4, hadm_id@N INT4, since@Vbx VBX_POINT}
   KEY {transfer_id} 
';

-- Table transfers_hadm_id_during
create table "mimiciv_hosp@V@UHF"."transfers_hadm_id_during"
(
  "transfer_id" INT4 not null, 
  "hadm_id" INT4, 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint transfers_hadm_id_during_cc00 primary key ("transfer_id", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."transfers_hadm_id_during" is '  RELPART transfers_hadm_id_during@Vbe
    {transfer_id@N INT4, hadm_id@N INT4, during@Vbe VBE_INTERVAL}
   KEY {transfer_id, during} 
';

-- Table transfers_hadm_id_until
create table "mimiciv_hosp@V@UHF"."transfers_hadm_id_until"
(
  "transfer_id" INT4 not null, 
  "hadm_id" INT4, 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint transfers_hadm_id_until_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@V@UHF"."transfers_hadm_id_until" is '  RELPART transfers_hadm_id_until@Vxe
    {transfer_id@N INT4, hadm_id@N INT4, until@Vxe VXE_POINT}
   KEY {transfer_id} 
';

-- Table transfers_eventtype_since
create table "mimiciv_hosp@V@UHF"."transfers_eventtype_since"
(
  "transfer_id" INT4 not null, 
  "eventtype" VARCHAR(10), 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint transfers_eventtype_since_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@V@UHF"."transfers_eventtype_since" is '  RELPART transfers_eventtype_since@Vbx
    {transfer_id@N INT4, eventtype@N VARCHAR(10), since@Vbx VBX_POINT}
   KEY {transfer_id} 
';

-- Table transfers_eventtype_during
create table "mimiciv_hosp@V@UHF"."transfers_eventtype_during"
(
  "transfer_id" INT4 not null, 
  "eventtype" VARCHAR(10), 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint transfers_eventtype_during_cc00 primary key ("transfer_id", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."transfers_eventtype_during" is '  RELPART transfers_eventtype_during@Vbe
    {transfer_id@N INT4, eventtype@N VARCHAR(10), during@Vbe VBE_INTERVAL}
   KEY {transfer_id, during} 
';

-- Table transfers_eventtype_until
create table "mimiciv_hosp@V@UHF"."transfers_eventtype_until"
(
  "transfer_id" INT4 not null, 
  "eventtype" VARCHAR(10), 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint transfers_eventtype_until_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@V@UHF"."transfers_eventtype_until" is '  RELPART transfers_eventtype_until@Vxe
    {transfer_id@N INT4, eventtype@N VARCHAR(10), until@Vxe VXE_POINT}
   KEY {transfer_id} 
';

-- Table transfers_careunit_since
create table "mimiciv_hosp@V@UHF"."transfers_careunit_since"
(
  "transfer_id" INT4 not null, 
  "careunit" VARCHAR(255), 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint transfers_careunit_since_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@V@UHF"."transfers_careunit_since" is '  RELPART transfers_careunit_since@Vbx
    {transfer_id@N INT4, careunit@N VARCHAR(255), since@Vbx VBX_POINT}
   KEY {transfer_id} 
';

-- Table transfers_careunit_during
create table "mimiciv_hosp@V@UHF"."transfers_careunit_during"
(
  "transfer_id" INT4 not null, 
  "careunit" VARCHAR(255), 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint transfers_careunit_during_cc00 primary key ("transfer_id", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."transfers_careunit_during" is '  RELPART transfers_careunit_during@Vbe
    {transfer_id@N INT4, careunit@N VARCHAR(255), during@Vbe VBE_INTERVAL}
   KEY {transfer_id, during} 
';

-- Table transfers_careunit_until
create table "mimiciv_hosp@V@UHF"."transfers_careunit_until"
(
  "transfer_id" INT4 not null, 
  "careunit" VARCHAR(255), 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint transfers_careunit_until_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@V@UHF"."transfers_careunit_until" is '  RELPART transfers_careunit_until@Vxe
    {transfer_id@N INT4, careunit@N VARCHAR(255), until@Vxe VXE_POINT}
   KEY {transfer_id} 
';

-- Table transfers_intime_since
create table "mimiciv_hosp@V@UHF"."transfers_intime_since"
(
  "transfer_id" INT4 not null, 
  "intime" TIMESTAMP, 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint transfers_intime_since_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@V@UHF"."transfers_intime_since" is '  RELPART transfers_intime_since@Vbx
    {transfer_id@N INT4, intime@N TIMESTAMP, since@Vbx VBX_POINT}
   KEY {transfer_id} 
';

-- Table transfers_intime_during
create table "mimiciv_hosp@V@UHF"."transfers_intime_during"
(
  "transfer_id" INT4 not null, 
  "intime" TIMESTAMP, 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint transfers_intime_during_cc00 primary key ("transfer_id", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."transfers_intime_during" is '  RELPART transfers_intime_during@Vbe
    {transfer_id@N INT4, intime@N TIMESTAMP, during@Vbe VBE_INTERVAL}
   KEY {transfer_id, during} 
';

-- Table transfers_intime_until
create table "mimiciv_hosp@V@UHF"."transfers_intime_until"
(
  "transfer_id" INT4 not null, 
  "intime" TIMESTAMP, 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint transfers_intime_until_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@V@UHF"."transfers_intime_until" is '  RELPART transfers_intime_until@Vxe
    {transfer_id@N INT4, intime@N TIMESTAMP, until@Vxe VXE_POINT}
   KEY {transfer_id} 
';

-- Table transfers_outtime_since
create table "mimiciv_hosp@V@UHF"."transfers_outtime_since"
(
  "transfer_id" INT4 not null, 
  "outtime" TIMESTAMP, 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint transfers_outtime_since_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@V@UHF"."transfers_outtime_since" is '  RELPART transfers_outtime_since@Vbx
    {transfer_id@N INT4, outtime@N TIMESTAMP, since@Vbx VBX_POINT}
   KEY {transfer_id} 
';

-- Table transfers_outtime_during
create table "mimiciv_hosp@V@UHF"."transfers_outtime_during"
(
  "transfer_id" INT4 not null, 
  "outtime" TIMESTAMP, 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint transfers_outtime_during_cc00 primary key ("transfer_id", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."transfers_outtime_during" is '  RELPART transfers_outtime_during@Vbe
    {transfer_id@N INT4, outtime@N TIMESTAMP, during@Vbe VBE_INTERVAL}
   KEY {transfer_id, during} 
';

-- Table transfers_outtime_until
create table "mimiciv_hosp@V@UHF"."transfers_outtime_until"
(
  "transfer_id" INT4 not null, 
  "outtime" TIMESTAMP, 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint transfers_outtime_until_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@V@UHF"."transfers_outtime_until" is '  RELPART transfers_outtime_until@Vxe
    {transfer_id@N INT4, outtime@N TIMESTAMP, until@Vxe VXE_POINT}
   KEY {transfer_id} 
';

-- Table prescriptions_history
create table "mimiciv_hosp@V@UHF"."prescriptions_history"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "valid_time" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint prescriptions_during_cc00 primary key ("pharmacy_id", "drug_type", "drug", "valid_time" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_history" is '  RELPART prescriptions_history@Vbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), valid_time@Vbe VBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, valid_time} 
';

-- Table prescriptions_subject_id_since
create table "mimiciv_hosp@V@UHF"."prescriptions_subject_id_since"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "subject_id" INT4 not null, 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint prescriptions_subject_id_since_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_subject_id_since" is '  RELPART prescriptions_subject_id_since@Vbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), subject_id@N INT4, since@Vbx VBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_subject_id_during
create table "mimiciv_hosp@V@UHF"."prescriptions_subject_id_during"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "subject_id" INT4 not null, 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint prescriptions_subject_id_during_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_subject_id_during" is '  RELPART prescriptions_subject_id_during@Vbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), subject_id@N INT4, during@Vbe VBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_subject_id_until
create table "mimiciv_hosp@V@UHF"."prescriptions_subject_id_until"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "subject_id" INT4 not null, 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint prescriptions_subject_id_until_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_subject_id_until" is '  RELPART prescriptions_subject_id_until@Vxe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), subject_id@N INT4, until@Vxe VXE_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_hadm_id_since
create table "mimiciv_hosp@V@UHF"."prescriptions_hadm_id_since"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "hadm_id" INT4 not null, 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint prescriptions_hadm_id_since_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_hadm_id_since" is '  RELPART prescriptions_hadm_id_since@Vbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), hadm_id@N INT4, since@Vbx VBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_hadm_id_during
create table "mimiciv_hosp@V@UHF"."prescriptions_hadm_id_during"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "hadm_id" INT4 not null, 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint prescriptions_hadm_id_during_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_hadm_id_during" is '  RELPART prescriptions_hadm_id_during@Vbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), hadm_id@N INT4, during@Vbe VBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_hadm_id_until
create table "mimiciv_hosp@V@UHF"."prescriptions_hadm_id_until"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "hadm_id" INT4 not null, 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint prescriptions_hadm_id_until_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_hadm_id_until" is '  RELPART prescriptions_hadm_id_until@Vxe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), hadm_id@N INT4, until@Vxe VXE_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_poe_id_since
create table "mimiciv_hosp@V@UHF"."prescriptions_poe_id_since"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "poe_id" VARCHAR(25), 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint prescriptions_poe_id_since_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_poe_id_since" is '  RELPART prescriptions_poe_id_since@Vbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), poe_id@N VARCHAR(25), since@Vbx VBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_poe_id_during
create table "mimiciv_hosp@V@UHF"."prescriptions_poe_id_during"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "poe_id" VARCHAR(25), 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint prescriptions_poe_id_during_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_poe_id_during" is '  RELPART prescriptions_poe_id_during@Vbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), poe_id@N VARCHAR(25), during@Vbe VBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_poe_id_until
create table "mimiciv_hosp@V@UHF"."prescriptions_poe_id_until"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "poe_id" VARCHAR(25), 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint prescriptions_poe_id_until_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_poe_id_until" is '  RELPART prescriptions_poe_id_until@Vxe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), poe_id@N VARCHAR(25), until@Vxe VXE_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_poe_seq_since
create table "mimiciv_hosp@V@UHF"."prescriptions_poe_seq_since"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "poe_seq" INT4, 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint prescriptions_poe_seq_since_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_poe_seq_since" is '  RELPART prescriptions_poe_seq_since@Vbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), poe_seq@N INT4, since@Vbx VBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_poe_seq_during
create table "mimiciv_hosp@V@UHF"."prescriptions_poe_seq_during"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "poe_seq" INT4, 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint prescriptions_poe_seq_during_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_poe_seq_during" is '  RELPART prescriptions_poe_seq_during@Vbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), poe_seq@N INT4, during@Vbe VBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_poe_seq_until
create table "mimiciv_hosp@V@UHF"."prescriptions_poe_seq_until"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "poe_seq" INT4, 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint prescriptions_poe_seq_until_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_poe_seq_until" is '  RELPART prescriptions_poe_seq_until@Vxe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), poe_seq@N INT4, until@Vxe VXE_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_order_provider_id_since
create table "mimiciv_hosp@V@UHF"."prescriptions_order_provider_id_since"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "order_provider_id" VARCHAR(10), 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint prescriptions_order_provider_id_since_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_order_provider_id_since" is '  RELPART prescriptions_order_provider_id_since@Vbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), order_provider_id@N VARCHAR(10), since@Vbx VBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_order_provider_id_during
create table "mimiciv_hosp@V@UHF"."prescriptions_order_provider_id_during"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "order_provider_id" VARCHAR(10), 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint prescriptions_order_provider_id_during_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_order_provider_id_during" is '  RELPART prescriptions_order_provider_id_during@Vbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), order_provider_id@N VARCHAR(10), during@Vbe VBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_order_provider_id_until
create table "mimiciv_hosp@V@UHF"."prescriptions_order_provider_id_until"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "order_provider_id" VARCHAR(10), 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint prescriptions_order_provider_id_until_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_order_provider_id_until" is '  RELPART prescriptions_order_provider_id_until@Vxe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), order_provider_id@N VARCHAR(10), until@Vxe VXE_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_starttime_since
create table "mimiciv_hosp@V@UHF"."prescriptions_starttime_since"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "starttime" TIMESTAMP, 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint prescriptions_starttime_since_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_starttime_since" is '  RELPART prescriptions_starttime_since@Vbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), starttime@N TIMESTAMP, since@Vbx VBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_starttime_during
create table "mimiciv_hosp@V@UHF"."prescriptions_starttime_during"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "starttime" TIMESTAMP, 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint prescriptions_starttime_during_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_starttime_during" is '  RELPART prescriptions_starttime_during@Vbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), starttime@N TIMESTAMP, during@Vbe VBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_starttime_until
create table "mimiciv_hosp@V@UHF"."prescriptions_starttime_until"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "starttime" TIMESTAMP, 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint prescriptions_starttime_until_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_starttime_until" is '  RELPART prescriptions_starttime_until@Vxe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), starttime@N TIMESTAMP, until@Vxe VXE_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_stoptime_since
create table "mimiciv_hosp@V@UHF"."prescriptions_stoptime_since"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "stoptime" TIMESTAMP, 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint prescriptions_stoptime_since_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_stoptime_since" is '  RELPART prescriptions_stoptime_since@Vbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), stoptime@N TIMESTAMP, since@Vbx VBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_stoptime_during
create table "mimiciv_hosp@V@UHF"."prescriptions_stoptime_during"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "stoptime" TIMESTAMP, 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint prescriptions_stoptime_during_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_stoptime_during" is '  RELPART prescriptions_stoptime_during@Vbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), stoptime@N TIMESTAMP, during@Vbe VBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_stoptime_until
create table "mimiciv_hosp@V@UHF"."prescriptions_stoptime_until"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "stoptime" TIMESTAMP, 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint prescriptions_stoptime_until_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_stoptime_until" is '  RELPART prescriptions_stoptime_until@Vxe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), stoptime@N TIMESTAMP, until@Vxe VXE_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_formulary_drug_cd_since
create table "mimiciv_hosp@V@UHF"."prescriptions_formulary_drug_cd_since"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "formulary_drug_cd" VARCHAR(50), 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint prescriptions_formulary_drug_cd_since_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_formulary_drug_cd_since" is '  RELPART prescriptions_formulary_drug_cd_since@Vbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), formulary_drug_cd@N VARCHAR(50), since@Vbx VBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_formulary_drug_cd_during
create table "mimiciv_hosp@V@UHF"."prescriptions_formulary_drug_cd_during"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "formulary_drug_cd" VARCHAR(50), 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint prescriptions_formulary_drug_cd_during_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_formulary_drug_cd_during" is '  RELPART prescriptions_formulary_drug_cd_during@Vbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), formulary_drug_cd@N VARCHAR(50), during@Vbe VBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_formulary_drug_cd_until
create table "mimiciv_hosp@V@UHF"."prescriptions_formulary_drug_cd_until"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "formulary_drug_cd" VARCHAR(50), 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint prescriptions_formulary_drug_cd_until_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_formulary_drug_cd_until" is '  RELPART prescriptions_formulary_drug_cd_until@Vxe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), formulary_drug_cd@N VARCHAR(50), until@Vxe VXE_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_gsn_since
create table "mimiciv_hosp@V@UHF"."prescriptions_gsn_since"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "gsn" VARCHAR(255), 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint prescriptions_gsn_since_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_gsn_since" is '  RELPART prescriptions_gsn_since@Vbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), gsn@N VARCHAR(255), since@Vbx VBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_gsn_during
create table "mimiciv_hosp@V@UHF"."prescriptions_gsn_during"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "gsn" VARCHAR(255), 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint prescriptions_gsn_during_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_gsn_during" is '  RELPART prescriptions_gsn_during@Vbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), gsn@N VARCHAR(255), during@Vbe VBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_gsn_until
create table "mimiciv_hosp@V@UHF"."prescriptions_gsn_until"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "gsn" VARCHAR(255), 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint prescriptions_gsn_until_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_gsn_until" is '  RELPART prescriptions_gsn_until@Vxe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), gsn@N VARCHAR(255), until@Vxe VXE_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_ndc_since
create table "mimiciv_hosp@V@UHF"."prescriptions_ndc_since"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "ndc" VARCHAR(25), 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint prescriptions_ndc_since_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_ndc_since" is '  RELPART prescriptions_ndc_since@Vbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), ndc@N VARCHAR(25), since@Vbx VBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_ndc_during
create table "mimiciv_hosp@V@UHF"."prescriptions_ndc_during"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "ndc" VARCHAR(25), 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint prescriptions_ndc_during_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_ndc_during" is '  RELPART prescriptions_ndc_during@Vbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), ndc@N VARCHAR(25), during@Vbe VBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_ndc_until
create table "mimiciv_hosp@V@UHF"."prescriptions_ndc_until"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "ndc" VARCHAR(25), 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint prescriptions_ndc_until_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_ndc_until" is '  RELPART prescriptions_ndc_until@Vxe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), ndc@N VARCHAR(25), until@Vxe VXE_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_prod_strength_since
create table "mimiciv_hosp@V@UHF"."prescriptions_prod_strength_since"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "prod_strength" VARCHAR(255), 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint prescriptions_prod_strength_since_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_prod_strength_since" is '  RELPART prescriptions_prod_strength_since@Vbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), prod_strength@N VARCHAR(255), since@Vbx VBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_prod_strength_during
create table "mimiciv_hosp@V@UHF"."prescriptions_prod_strength_during"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "prod_strength" VARCHAR(255), 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint prescriptions_prod_strength_during_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_prod_strength_during" is '  RELPART prescriptions_prod_strength_during@Vbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), prod_strength@N VARCHAR(255), during@Vbe VBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_prod_strength_until
create table "mimiciv_hosp@V@UHF"."prescriptions_prod_strength_until"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "prod_strength" VARCHAR(255), 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint prescriptions_prod_strength_until_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_prod_strength_until" is '  RELPART prescriptions_prod_strength_until@Vxe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), prod_strength@N VARCHAR(255), until@Vxe VXE_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_form_rx_since
create table "mimiciv_hosp@V@UHF"."prescriptions_form_rx_since"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_rx" VARCHAR(25), 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint prescriptions_form_rx_since_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_form_rx_since" is '  RELPART prescriptions_form_rx_since@Vbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_rx@N VARCHAR(25), since@Vbx VBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_form_rx_during
create table "mimiciv_hosp@V@UHF"."prescriptions_form_rx_during"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_rx" VARCHAR(25), 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint prescriptions_form_rx_during_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_form_rx_during" is '  RELPART prescriptions_form_rx_during@Vbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_rx@N VARCHAR(25), during@Vbe VBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_form_rx_until
create table "mimiciv_hosp@V@UHF"."prescriptions_form_rx_until"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_rx" VARCHAR(25), 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint prescriptions_form_rx_until_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_form_rx_until" is '  RELPART prescriptions_form_rx_until@Vxe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_rx@N VARCHAR(25), until@Vxe VXE_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_dose_val_rx_since
create table "mimiciv_hosp@V@UHF"."prescriptions_dose_val_rx_since"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "dose_val_rx" VARCHAR(100), 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint prescriptions_dose_val_rx_since_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_dose_val_rx_since" is '  RELPART prescriptions_dose_val_rx_since@Vbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), dose_val_rx@N VARCHAR(100), since@Vbx VBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_dose_val_rx_during
create table "mimiciv_hosp@V@UHF"."prescriptions_dose_val_rx_during"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "dose_val_rx" VARCHAR(100), 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint prescriptions_dose_val_rx_during_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_dose_val_rx_during" is '  RELPART prescriptions_dose_val_rx_during@Vbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), dose_val_rx@N VARCHAR(100), during@Vbe VBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_dose_val_rx_until
create table "mimiciv_hosp@V@UHF"."prescriptions_dose_val_rx_until"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "dose_val_rx" VARCHAR(100), 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint prescriptions_dose_val_rx_until_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_dose_val_rx_until" is '  RELPART prescriptions_dose_val_rx_until@Vxe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), dose_val_rx@N VARCHAR(100), until@Vxe VXE_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_dose_unit_rx_since
create table "mimiciv_hosp@V@UHF"."prescriptions_dose_unit_rx_since"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "dose_unit_rx" VARCHAR(50), 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint prescriptions_dose_unit_rx_since_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_dose_unit_rx_since" is '  RELPART prescriptions_dose_unit_rx_since@Vbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), dose_unit_rx@N VARCHAR(50), since@Vbx VBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_dose_unit_rx_during
create table "mimiciv_hosp@V@UHF"."prescriptions_dose_unit_rx_during"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "dose_unit_rx" VARCHAR(50), 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint prescriptions_dose_unit_rx_during_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_dose_unit_rx_during" is '  RELPART prescriptions_dose_unit_rx_during@Vbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), dose_unit_rx@N VARCHAR(50), during@Vbe VBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_dose_unit_rx_until
create table "mimiciv_hosp@V@UHF"."prescriptions_dose_unit_rx_until"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "dose_unit_rx" VARCHAR(50), 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint prescriptions_dose_unit_rx_until_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_dose_unit_rx_until" is '  RELPART prescriptions_dose_unit_rx_until@Vxe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), dose_unit_rx@N VARCHAR(50), until@Vxe VXE_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_form_val_disp_since
create table "mimiciv_hosp@V@UHF"."prescriptions_form_val_disp_since"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_val_disp" VARCHAR(50), 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint prescriptions_form_val_disp_since_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_form_val_disp_since" is '  RELPART prescriptions_form_val_disp_since@Vbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_val_disp@N VARCHAR(50), since@Vbx VBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_form_val_disp_during
create table "mimiciv_hosp@V@UHF"."prescriptions_form_val_disp_during"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_val_disp" VARCHAR(50), 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint prescriptions_form_val_disp_during_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_form_val_disp_during" is '  RELPART prescriptions_form_val_disp_during@Vbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_val_disp@N VARCHAR(50), during@Vbe VBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_form_val_disp_until
create table "mimiciv_hosp@V@UHF"."prescriptions_form_val_disp_until"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_val_disp" VARCHAR(50), 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint prescriptions_form_val_disp_until_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_form_val_disp_until" is '  RELPART prescriptions_form_val_disp_until@Vxe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_val_disp@N VARCHAR(50), until@Vxe VXE_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_form_unit_disp_since
create table "mimiciv_hosp@V@UHF"."prescriptions_form_unit_disp_since"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_unit_disp" VARCHAR(50), 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint prescriptions_form_unit_disp_since_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_form_unit_disp_since" is '  RELPART prescriptions_form_unit_disp_since@Vbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_unit_disp@N VARCHAR(50), since@Vbx VBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_form_unit_disp_during
create table "mimiciv_hosp@V@UHF"."prescriptions_form_unit_disp_during"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_unit_disp" VARCHAR(50), 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint prescriptions_form_unit_disp_during_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_form_unit_disp_during" is '  RELPART prescriptions_form_unit_disp_during@Vbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_unit_disp@N VARCHAR(50), during@Vbe VBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_form_unit_disp_until
create table "mimiciv_hosp@V@UHF"."prescriptions_form_unit_disp_until"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_unit_disp" VARCHAR(50), 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint prescriptions_form_unit_disp_until_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_form_unit_disp_until" is '  RELPART prescriptions_form_unit_disp_until@Vxe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_unit_disp@N VARCHAR(50), until@Vxe VXE_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_doses_per_24_hrs_since
create table "mimiciv_hosp@V@UHF"."prescriptions_doses_per_24_hrs_since"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "doses_per_24_hrs" FLOAT4, 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint prescriptions_doses_per_24_hrs_since_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_doses_per_24_hrs_since" is '  RELPART prescriptions_doses_per_24_hrs_since@Vbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), doses_per_24_hrs@N FLOAT4, since@Vbx VBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_doses_per_24_hrs_during
create table "mimiciv_hosp@V@UHF"."prescriptions_doses_per_24_hrs_during"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "doses_per_24_hrs" FLOAT4, 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint prescriptions_doses_per_24_hrs_during_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_doses_per_24_hrs_during" is '  RELPART prescriptions_doses_per_24_hrs_during@Vbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), doses_per_24_hrs@N FLOAT4, during@Vbe VBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_doses_per_24_hrs_until
create table "mimiciv_hosp@V@UHF"."prescriptions_doses_per_24_hrs_until"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "doses_per_24_hrs" FLOAT4, 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint prescriptions_doses_per_24_hrs_until_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_doses_per_24_hrs_until" is '  RELPART prescriptions_doses_per_24_hrs_until@Vxe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), doses_per_24_hrs@N FLOAT4, until@Vxe VXE_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_route_since
create table "mimiciv_hosp@V@UHF"."prescriptions_route_since"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "route" VARCHAR(50), 
  "since" "mimiciv_hosp@V@UHF"."VBX_POINT",
  constraint prescriptions_route_since_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_route_since" is '  RELPART prescriptions_route_since@Vbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), route@N VARCHAR(50), since@Vbx VBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_route_during
create table "mimiciv_hosp@V@UHF"."prescriptions_route_during"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "route" VARCHAR(50), 
  "during" "mimiciv_hosp@V@UHF"."VBE_INTERVAL",
  constraint prescriptions_route_during_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_route_during" is '  RELPART prescriptions_route_during@Vbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), route@N VARCHAR(50), during@Vbe VBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_route_until
create table "mimiciv_hosp@V@UHF"."prescriptions_route_until"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "route" VARCHAR(50), 
  "until" "mimiciv_hosp@V@UHF"."VXE_POINT",
  constraint prescriptions_route_until_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@V@UHF"."prescriptions_route_until" is '  RELPART prescriptions_route_until@Vxe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), route@N VARCHAR(50), until@Vxe VXE_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

