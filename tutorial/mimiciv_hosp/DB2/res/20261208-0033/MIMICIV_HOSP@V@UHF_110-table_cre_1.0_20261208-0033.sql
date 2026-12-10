/*
-- =========================================================================== A
Schema      : MIMICIV_HOSP@V@UHF
Creation    : 20261208-0033
Encoding    : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme  : IBM DB2 11.5
Responsable : uhf
Version     : 1.0
Status      : dev
Objet       : Create tables
-- =========================================================================== A
*/

-- Table PATIENTS_history
create table "MIMICIV_HOSP@V@UHF"."PATIENTS_history"
(
  "SUBJECT_ID" INTEGER not null ,
  "valid_time_start" TIMESTAMP(12) not null,
  "valid_time_end"   TIMESTAMP(12) not null,
  period business_time ("valid_time_start", "valid_time_end"),
  constraint "PATIENTS_history_cc00" primary key ( "SUBJECT_ID", business_time without overlaps)
);

-- Table PATIENTS_GENDER_since
create table "MIMICIV_HOSP@V@UHF"."PATIENTS_GENDER_since"
(
  "SUBJECT_ID" INTEGER not null , 
  "GENDER" CHAR(1) not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "PATIENTS_GENDER_since_cc00" primary key ("SUBJECT_ID")
);

-- Table PATIENTS_GENDER_during
create table "MIMICIV_HOSP@V@UHF"."PATIENTS_GENDER_during"
(
  "SUBJECT_ID" INTEGER not null , 
  "GENDER" CHAR(1) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "PATIENTS_GENDER_during_cc00" primary key ( "SUBJECT_ID", business_time without overlaps)
);

-- Table PATIENTS_GENDER_until
create table "MIMICIV_HOSP@V@UHF"."PATIENTS_GENDER_until"
(
  "SUBJECT_ID" INTEGER not null , 
  "GENDER" CHAR(1) not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "PATIENTS_GENDER_until_cc00" primary key ("SUBJECT_ID")
);

-- Table PATIENTS_ANCHOR_AGE_since
create table "MIMICIV_HOSP@V@UHF"."PATIENTS_ANCHOR_AGE_since"
(
  "SUBJECT_ID" INTEGER not null , 
  "ANCHOR_AGE" SMALLINT not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "PATIENTS_ANCHOR_AGE_since_cc00" primary key ("SUBJECT_ID")
);

-- Table PATIENTS_ANCHOR_AGE_during
create table "MIMICIV_HOSP@V@UHF"."PATIENTS_ANCHOR_AGE_during"
(
  "SUBJECT_ID" INTEGER not null , 
  "ANCHOR_AGE" SMALLINT not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "PATIENTS_ANCHOR_AGE_during_cc00" primary key ( "SUBJECT_ID", business_time without overlaps)
);

-- Table PATIENTS_ANCHOR_AGE_until
create table "MIMICIV_HOSP@V@UHF"."PATIENTS_ANCHOR_AGE_until"
(
  "SUBJECT_ID" INTEGER not null , 
  "ANCHOR_AGE" SMALLINT not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "PATIENTS_ANCHOR_AGE_until_cc00" primary key ("SUBJECT_ID")
);

-- Table PATIENTS_ANCHOR_YEAR_since
create table "MIMICIV_HOSP@V@UHF"."PATIENTS_ANCHOR_YEAR_since"
(
  "SUBJECT_ID" INTEGER not null , 
  "ANCHOR_YEAR" SMALLINT not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "PATIENTS_ANCHOR_YEAR_since_cc00" primary key ("SUBJECT_ID")
);

-- Table PATIENTS_ANCHOR_YEAR_during
create table "MIMICIV_HOSP@V@UHF"."PATIENTS_ANCHOR_YEAR_during"
(
  "SUBJECT_ID" INTEGER not null , 
  "ANCHOR_YEAR" SMALLINT not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "PATIENTS_ANCHOR_YEAR_during_cc00" primary key ( "SUBJECT_ID", business_time without overlaps)
);

-- Table PATIENTS_ANCHOR_YEAR_until
create table "MIMICIV_HOSP@V@UHF"."PATIENTS_ANCHOR_YEAR_until"
(
  "SUBJECT_ID" INTEGER not null , 
  "ANCHOR_YEAR" SMALLINT not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "PATIENTS_ANCHOR_YEAR_until_cc00" primary key ("SUBJECT_ID")
);

-- Table PATIENTS_ANCHOR_YEAR_GROUP_since
create table "MIMICIV_HOSP@V@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_since"
(
  "SUBJECT_ID" INTEGER not null , 
  "ANCHOR_YEAR_GROUP" VARCHAR(20) not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "PATIENTS_ANCHOR_YEAR_GROUP_since_cc00" primary key ("SUBJECT_ID")
);

-- Table PATIENTS_ANCHOR_YEAR_GROUP_during
create table "MIMICIV_HOSP@V@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_during"
(
  "SUBJECT_ID" INTEGER not null , 
  "ANCHOR_YEAR_GROUP" VARCHAR(20) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "PATIENTS_ANCHOR_YEAR_GROUP_during_cc00" primary key ( "SUBJECT_ID", business_time without overlaps)
);

-- Table PATIENTS_ANCHOR_YEAR_GROUP_until
create table "MIMICIV_HOSP@V@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_until"
(
  "SUBJECT_ID" INTEGER not null , 
  "ANCHOR_YEAR_GROUP" VARCHAR(20) not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "PATIENTS_ANCHOR_YEAR_GROUP_until_cc00" primary key ("SUBJECT_ID")
);

-- Table PATIENTS_DOD_since
create table "MIMICIV_HOSP@V@UHF"."PATIENTS_DOD_since"
(
  "SUBJECT_ID" INTEGER not null , 
  "DOD" DATE not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "PATIENTS_DOD_since_cc00" primary key ("SUBJECT_ID")
);

-- Table PATIENTS_DOD_during
create table "MIMICIV_HOSP@V@UHF"."PATIENTS_DOD_during"
(
  "SUBJECT_ID" INTEGER not null , 
  "DOD" DATE not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "PATIENTS_DOD_during_cc00" primary key ( "SUBJECT_ID", business_time without overlaps)
);

-- Table PATIENTS_DOD_until
create table "MIMICIV_HOSP@V@UHF"."PATIENTS_DOD_until"
(
  "SUBJECT_ID" INTEGER not null , 
  "DOD" DATE not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "PATIENTS_DOD_until_cc00" primary key ("SUBJECT_ID")
);

-- Table ADMISSIONS_history
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_history"
(
  "HADM_ID" INTEGER not null ,
  "valid_time_start" TIMESTAMP(12) not null,
  "valid_time_end"   TIMESTAMP(12) not null,
  period business_time ("valid_time_start", "valid_time_end"),
  constraint "ADMISSIONS_history_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table ADMISSIONS_SUBJECT_ID_since
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_SUBJECT_ID_since"
(
  "HADM_ID" INTEGER not null , 
  "SUBJECT_ID" INTEGER not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "ADMISSIONS_SUBJECT_ID_since_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_SUBJECT_ID_during
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_SUBJECT_ID_during"
(
  "HADM_ID" INTEGER not null , 
  "SUBJECT_ID" INTEGER not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "ADMISSIONS_SUBJECT_ID_during_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table ADMISSIONS_SUBJECT_ID_until
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_SUBJECT_ID_until"
(
  "HADM_ID" INTEGER not null , 
  "SUBJECT_ID" INTEGER not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "ADMISSIONS_SUBJECT_ID_until_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_ADMITTIME_since
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMITTIME_since"
(
  "HADM_ID" INTEGER not null , 
  "ADMITTIME" TIMESTAMP not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "ADMISSIONS_ADMITTIME_since_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_ADMITTIME_during
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMITTIME_during"
(
  "HADM_ID" INTEGER not null , 
  "ADMITTIME" TIMESTAMP not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "ADMISSIONS_ADMITTIME_during_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table ADMISSIONS_ADMITTIME_until
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMITTIME_until"
(
  "HADM_ID" INTEGER not null , 
  "ADMITTIME" TIMESTAMP not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "ADMISSIONS_ADMITTIME_until_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_DISCHTIME_since
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_DISCHTIME_since"
(
  "HADM_ID" INTEGER not null , 
  "DISCHTIME" TIMESTAMP not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "ADMISSIONS_DISCHTIME_since_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_DISCHTIME_during
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_DISCHTIME_during"
(
  "HADM_ID" INTEGER not null , 
  "DISCHTIME" TIMESTAMP not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "ADMISSIONS_DISCHTIME_during_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table ADMISSIONS_DISCHTIME_until
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_DISCHTIME_until"
(
  "HADM_ID" INTEGER not null , 
  "DISCHTIME" TIMESTAMP not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "ADMISSIONS_DISCHTIME_until_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_DEATHTIME_since
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_DEATHTIME_since"
(
  "HADM_ID" INTEGER not null , 
  "DEATHTIME" TIMESTAMP not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "ADMISSIONS_DEATHTIME_since_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_DEATHTIME_during
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_DEATHTIME_during"
(
  "HADM_ID" INTEGER not null , 
  "DEATHTIME" TIMESTAMP not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "ADMISSIONS_DEATHTIME_during_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table ADMISSIONS_DEATHTIME_until
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_DEATHTIME_until"
(
  "HADM_ID" INTEGER not null , 
  "DEATHTIME" TIMESTAMP not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "ADMISSIONS_DEATHTIME_until_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_ADMISSION_TYPE_since
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMISSION_TYPE_since"
(
  "HADM_ID" INTEGER not null , 
  "ADMISSION_TYPE" VARCHAR(40) not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "ADMISSIONS_ADMISSION_TYPE_since_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_ADMISSION_TYPE_during
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMISSION_TYPE_during"
(
  "HADM_ID" INTEGER not null , 
  "ADMISSION_TYPE" VARCHAR(40) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "ADMISSIONS_ADMISSION_TYPE_during_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table ADMISSIONS_ADMISSION_TYPE_until
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMISSION_TYPE_until"
(
  "HADM_ID" INTEGER not null , 
  "ADMISSION_TYPE" VARCHAR(40) not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "ADMISSIONS_ADMISSION_TYPE_until_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_ADMIT_PROVIDER_ID_since
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_since"
(
  "HADM_ID" INTEGER not null , 
  "ADMIT_PROVIDER_ID" VARCHAR(10) not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "ADMISSIONS_ADMIT_PROVIDER_ID_since_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_ADMIT_PROVIDER_ID_during
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_during"
(
  "HADM_ID" INTEGER not null , 
  "ADMIT_PROVIDER_ID" VARCHAR(10) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "ADMISSIONS_ADMIT_PROVIDER_ID_during_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table ADMISSIONS_ADMIT_PROVIDER_ID_until
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_until"
(
  "HADM_ID" INTEGER not null , 
  "ADMIT_PROVIDER_ID" VARCHAR(10) not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "ADMISSIONS_ADMIT_PROVIDER_ID_until_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_ADMISSION_LOCATION_since
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMISSION_LOCATION_since"
(
  "HADM_ID" INTEGER not null , 
  "ADMISSION_LOCATION" VARCHAR(60) not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "ADMISSIONS_ADMISSION_LOCATION_since_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_ADMISSION_LOCATION_during
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMISSION_LOCATION_during"
(
  "HADM_ID" INTEGER not null , 
  "ADMISSION_LOCATION" VARCHAR(60) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "ADMISSIONS_ADMISSION_LOCATION_during_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table ADMISSIONS_ADMISSION_LOCATION_until
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_ADMISSION_LOCATION_until"
(
  "HADM_ID" INTEGER not null , 
  "ADMISSION_LOCATION" VARCHAR(60) not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "ADMISSIONS_ADMISSION_LOCATION_until_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_DISCHARGE_LOCATION_since
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_DISCHARGE_LOCATION_since"
(
  "HADM_ID" INTEGER not null , 
  "DISCHARGE_LOCATION" VARCHAR(60) not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "ADMISSIONS_DISCHARGE_LOCATION_since_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_DISCHARGE_LOCATION_during
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_DISCHARGE_LOCATION_during"
(
  "HADM_ID" INTEGER not null , 
  "DISCHARGE_LOCATION" VARCHAR(60) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "ADMISSIONS_DISCHARGE_LOCATION_during_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table ADMISSIONS_DISCHARGE_LOCATION_until
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_DISCHARGE_LOCATION_until"
(
  "HADM_ID" INTEGER not null , 
  "DISCHARGE_LOCATION" VARCHAR(60) not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "ADMISSIONS_DISCHARGE_LOCATION_until_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_INSURANCE_since
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_INSURANCE_since"
(
  "HADM_ID" INTEGER not null , 
  "INSURANCE" VARCHAR(255) not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "ADMISSIONS_INSURANCE_since_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_INSURANCE_during
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_INSURANCE_during"
(
  "HADM_ID" INTEGER not null , 
  "INSURANCE" VARCHAR(255) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "ADMISSIONS_INSURANCE_during_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table ADMISSIONS_INSURANCE_until
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_INSURANCE_until"
(
  "HADM_ID" INTEGER not null , 
  "INSURANCE" VARCHAR(255) not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "ADMISSIONS_INSURANCE_until_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_LANGUAGE_since
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_LANGUAGE_since"
(
  "HADM_ID" INTEGER not null , 
  "LANGUAGE" VARCHAR(25) not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "ADMISSIONS_LANGUAGE_since_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_LANGUAGE_during
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_LANGUAGE_during"
(
  "HADM_ID" INTEGER not null , 
  "LANGUAGE" VARCHAR(25) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "ADMISSIONS_LANGUAGE_during_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table ADMISSIONS_LANGUAGE_until
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_LANGUAGE_until"
(
  "HADM_ID" INTEGER not null , 
  "LANGUAGE" VARCHAR(25) not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "ADMISSIONS_LANGUAGE_until_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_MARITAL_STATUS_since
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_MARITAL_STATUS_since"
(
  "HADM_ID" INTEGER not null , 
  "MARITAL_STATUS" VARCHAR(30) not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "ADMISSIONS_MARITAL_STATUS_since_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_MARITAL_STATUS_during
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_MARITAL_STATUS_during"
(
  "HADM_ID" INTEGER not null , 
  "MARITAL_STATUS" VARCHAR(30) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "ADMISSIONS_MARITAL_STATUS_during_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table ADMISSIONS_MARITAL_STATUS_until
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_MARITAL_STATUS_until"
(
  "HADM_ID" INTEGER not null , 
  "MARITAL_STATUS" VARCHAR(30) not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "ADMISSIONS_MARITAL_STATUS_until_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_RACE_since
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_RACE_since"
(
  "HADM_ID" INTEGER not null , 
  "RACE" VARCHAR(80) not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "ADMISSIONS_RACE_since_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_RACE_during
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_RACE_during"
(
  "HADM_ID" INTEGER not null , 
  "RACE" VARCHAR(80) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "ADMISSIONS_RACE_during_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table ADMISSIONS_RACE_until
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_RACE_until"
(
  "HADM_ID" INTEGER not null , 
  "RACE" VARCHAR(80) not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "ADMISSIONS_RACE_until_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_EDREGTIME_since
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_EDREGTIME_since"
(
  "HADM_ID" INTEGER not null , 
  "EDREGTIME" TIMESTAMP not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "ADMISSIONS_EDREGTIME_since_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_EDREGTIME_during
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_EDREGTIME_during"
(
  "HADM_ID" INTEGER not null , 
  "EDREGTIME" TIMESTAMP not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "ADMISSIONS_EDREGTIME_during_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table ADMISSIONS_EDREGTIME_until
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_EDREGTIME_until"
(
  "HADM_ID" INTEGER not null , 
  "EDREGTIME" TIMESTAMP not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "ADMISSIONS_EDREGTIME_until_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_EDOUTTIME_since
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_EDOUTTIME_since"
(
  "HADM_ID" INTEGER not null , 
  "EDOUTTIME" TIMESTAMP not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "ADMISSIONS_EDOUTTIME_since_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_EDOUTTIME_during
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_EDOUTTIME_during"
(
  "HADM_ID" INTEGER not null , 
  "EDOUTTIME" TIMESTAMP not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "ADMISSIONS_EDOUTTIME_during_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table ADMISSIONS_EDOUTTIME_until
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_EDOUTTIME_until"
(
  "HADM_ID" INTEGER not null , 
  "EDOUTTIME" TIMESTAMP not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "ADMISSIONS_EDOUTTIME_until_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_HOSPITAL_EXPIRE_FLAG_since
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_since"
(
  "HADM_ID" INTEGER not null , 
  "HOSPITAL_EXPIRE_FLAG" SMALLINT not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "ADMISSIONS_HOSPITAL_EXPIRE_FLAG_since_cc00" primary key ("HADM_ID")
);

-- Table ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during"
(
  "HADM_ID" INTEGER not null , 
  "HOSPITAL_EXPIRE_FLAG" SMALLINT not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table ADMISSIONS_HOSPITAL_EXPIRE_FLAG_until
create table "MIMICIV_HOSP@V@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_until"
(
  "HADM_ID" INTEGER not null , 
  "HOSPITAL_EXPIRE_FLAG" SMALLINT not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "ADMISSIONS_HOSPITAL_EXPIRE_FLAG_until_cc00" primary key ("HADM_ID")
);

-- Table TRANSFERS_history
create table "MIMICIV_HOSP@V@UHF"."TRANSFERS_history"
(
  "TRANSFER_ID" INTEGER not null ,
  "valid_time_start" TIMESTAMP(12) not null,
  "valid_time_end"   TIMESTAMP(12) not null,
  period business_time ("valid_time_start", "valid_time_end"),
  constraint "TRANSFERS_history_cc00" primary key ( "TRANSFER_ID", business_time without overlaps)
);

-- Table TRANSFERS_SUBJECT_ID_since
create table "MIMICIV_HOSP@V@UHF"."TRANSFERS_SUBJECT_ID_since"
(
  "TRANSFER_ID" INTEGER not null , 
  "SUBJECT_ID" INTEGER not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "TRANSFERS_SUBJECT_ID_since_cc00" primary key ("TRANSFER_ID")
);

-- Table TRANSFERS_SUBJECT_ID_during
create table "MIMICIV_HOSP@V@UHF"."TRANSFERS_SUBJECT_ID_during"
(
  "TRANSFER_ID" INTEGER not null , 
  "SUBJECT_ID" INTEGER not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "TRANSFERS_SUBJECT_ID_during_cc00" primary key ( "TRANSFER_ID", business_time without overlaps)
);

-- Table TRANSFERS_SUBJECT_ID_until
create table "MIMICIV_HOSP@V@UHF"."TRANSFERS_SUBJECT_ID_until"
(
  "TRANSFER_ID" INTEGER not null , 
  "SUBJECT_ID" INTEGER not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "TRANSFERS_SUBJECT_ID_until_cc00" primary key ("TRANSFER_ID")
);

-- Table TRANSFERS_HADM_ID_since
create table "MIMICIV_HOSP@V@UHF"."TRANSFERS_HADM_ID_since"
(
  "TRANSFER_ID" INTEGER not null , 
  "HADM_ID" INTEGER not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "TRANSFERS_HADM_ID_since_cc00" primary key ("TRANSFER_ID")
);

-- Table TRANSFERS_HADM_ID_during
create table "MIMICIV_HOSP@V@UHF"."TRANSFERS_HADM_ID_during"
(
  "TRANSFER_ID" INTEGER not null , 
  "HADM_ID" INTEGER not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "TRANSFERS_HADM_ID_during_cc00" primary key ( "TRANSFER_ID", business_time without overlaps)
);

-- Table TRANSFERS_HADM_ID_until
create table "MIMICIV_HOSP@V@UHF"."TRANSFERS_HADM_ID_until"
(
  "TRANSFER_ID" INTEGER not null , 
  "HADM_ID" INTEGER not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "TRANSFERS_HADM_ID_until_cc00" primary key ("TRANSFER_ID")
);

-- Table TRANSFERS_EVENTTYPE_since
create table "MIMICIV_HOSP@V@UHF"."TRANSFERS_EVENTTYPE_since"
(
  "TRANSFER_ID" INTEGER not null , 
  "EVENTTYPE" VARCHAR(10) not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "TRANSFERS_EVENTTYPE_since_cc00" primary key ("TRANSFER_ID")
);

-- Table TRANSFERS_EVENTTYPE_during
create table "MIMICIV_HOSP@V@UHF"."TRANSFERS_EVENTTYPE_during"
(
  "TRANSFER_ID" INTEGER not null , 
  "EVENTTYPE" VARCHAR(10) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "TRANSFERS_EVENTTYPE_during_cc00" primary key ( "TRANSFER_ID", business_time without overlaps)
);

-- Table TRANSFERS_EVENTTYPE_until
create table "MIMICIV_HOSP@V@UHF"."TRANSFERS_EVENTTYPE_until"
(
  "TRANSFER_ID" INTEGER not null , 
  "EVENTTYPE" VARCHAR(10) not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "TRANSFERS_EVENTTYPE_until_cc00" primary key ("TRANSFER_ID")
);

-- Table TRANSFERS_CAREUNIT_since
create table "MIMICIV_HOSP@V@UHF"."TRANSFERS_CAREUNIT_since"
(
  "TRANSFER_ID" INTEGER not null , 
  "CAREUNIT" VARCHAR(255) not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "TRANSFERS_CAREUNIT_since_cc00" primary key ("TRANSFER_ID")
);

-- Table TRANSFERS_CAREUNIT_during
create table "MIMICIV_HOSP@V@UHF"."TRANSFERS_CAREUNIT_during"
(
  "TRANSFER_ID" INTEGER not null , 
  "CAREUNIT" VARCHAR(255) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "TRANSFERS_CAREUNIT_during_cc00" primary key ( "TRANSFER_ID", business_time without overlaps)
);

-- Table TRANSFERS_CAREUNIT_until
create table "MIMICIV_HOSP@V@UHF"."TRANSFERS_CAREUNIT_until"
(
  "TRANSFER_ID" INTEGER not null , 
  "CAREUNIT" VARCHAR(255) not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "TRANSFERS_CAREUNIT_until_cc00" primary key ("TRANSFER_ID")
);

-- Table TRANSFERS_INTIME_since
create table "MIMICIV_HOSP@V@UHF"."TRANSFERS_INTIME_since"
(
  "TRANSFER_ID" INTEGER not null , 
  "INTIME" TIMESTAMP not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "TRANSFERS_INTIME_since_cc00" primary key ("TRANSFER_ID")
);

-- Table TRANSFERS_INTIME_during
create table "MIMICIV_HOSP@V@UHF"."TRANSFERS_INTIME_during"
(
  "TRANSFER_ID" INTEGER not null , 
  "INTIME" TIMESTAMP not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "TRANSFERS_INTIME_during_cc00" primary key ( "TRANSFER_ID", business_time without overlaps)
);

-- Table TRANSFERS_INTIME_until
create table "MIMICIV_HOSP@V@UHF"."TRANSFERS_INTIME_until"
(
  "TRANSFER_ID" INTEGER not null , 
  "INTIME" TIMESTAMP not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "TRANSFERS_INTIME_until_cc00" primary key ("TRANSFER_ID")
);

-- Table TRANSFERS_OUTTIME_since
create table "MIMICIV_HOSP@V@UHF"."TRANSFERS_OUTTIME_since"
(
  "TRANSFER_ID" INTEGER not null , 
  "OUTTIME" TIMESTAMP not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "TRANSFERS_OUTTIME_since_cc00" primary key ("TRANSFER_ID")
);

-- Table TRANSFERS_OUTTIME_during
create table "MIMICIV_HOSP@V@UHF"."TRANSFERS_OUTTIME_during"
(
  "TRANSFER_ID" INTEGER not null , 
  "OUTTIME" TIMESTAMP not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "TRANSFERS_OUTTIME_during_cc00" primary key ( "TRANSFER_ID", business_time without overlaps)
);

-- Table TRANSFERS_OUTTIME_until
create table "MIMICIV_HOSP@V@UHF"."TRANSFERS_OUTTIME_until"
(
  "TRANSFER_ID" INTEGER not null , 
  "OUTTIME" TIMESTAMP not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "TRANSFERS_OUTTIME_until_cc00" primary key ("TRANSFER_ID")
);

-- Table PRESCRIPTIONS_history
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_history"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null ,
  "valid_time_start" TIMESTAMP(12) not null,
  "valid_time_end"   TIMESTAMP(12) not null,
  period business_time ("valid_time_start", "valid_time_end"),
  constraint "PRESCRIPTIONS_history_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table PRESCRIPTIONS_SUBJECT_ID_since
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_SUBJECT_ID_since"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "SUBJECT_ID" INTEGER not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "PRESCRIPTIONS_SUBJECT_ID_since_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_SUBJECT_ID_during
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_SUBJECT_ID_during"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "SUBJECT_ID" INTEGER not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "PRESCRIPTIONS_SUBJECT_ID_during_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table PRESCRIPTIONS_SUBJECT_ID_until
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_SUBJECT_ID_until"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "SUBJECT_ID" INTEGER not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "PRESCRIPTIONS_SUBJECT_ID_until_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_HADM_ID_since
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_HADM_ID_since"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "HADM_ID" INTEGER not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "PRESCRIPTIONS_HADM_ID_since_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_HADM_ID_during
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_HADM_ID_during"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "HADM_ID" INTEGER not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "PRESCRIPTIONS_HADM_ID_during_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table PRESCRIPTIONS_HADM_ID_until
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_HADM_ID_until"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "HADM_ID" INTEGER not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "PRESCRIPTIONS_HADM_ID_until_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_POE_ID_since
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_POE_ID_since"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "POE_ID" VARCHAR(25) not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "PRESCRIPTIONS_POE_ID_since_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_POE_ID_during
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_POE_ID_during"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "POE_ID" VARCHAR(25) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "PRESCRIPTIONS_POE_ID_during_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table PRESCRIPTIONS_POE_ID_until
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_POE_ID_until"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "POE_ID" VARCHAR(25) not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "PRESCRIPTIONS_POE_ID_until_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_POE_SEQ_since
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_POE_SEQ_since"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "POE_SEQ" INTEGER not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "PRESCRIPTIONS_POE_SEQ_since_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_POE_SEQ_during
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_POE_SEQ_during"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "POE_SEQ" INTEGER not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "PRESCRIPTIONS_POE_SEQ_during_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table PRESCRIPTIONS_POE_SEQ_until
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_POE_SEQ_until"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "POE_SEQ" INTEGER not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "PRESCRIPTIONS_POE_SEQ_until_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_ORDER_PROVIDER_ID_since
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_since"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "ORDER_PROVIDER_ID" VARCHAR(10) not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "PRESCRIPTIONS_ORDER_PROVIDER_ID_since_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_ORDER_PROVIDER_ID_during
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_during"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "ORDER_PROVIDER_ID" VARCHAR(10) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "PRESCRIPTIONS_ORDER_PROVIDER_ID_during_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table PRESCRIPTIONS_ORDER_PROVIDER_ID_until
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_until"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "ORDER_PROVIDER_ID" VARCHAR(10) not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "PRESCRIPTIONS_ORDER_PROVIDER_ID_until_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_STARTTIME_since
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_STARTTIME_since"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "STARTTIME" TIMESTAMP not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "PRESCRIPTIONS_STARTTIME_since_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_STARTTIME_during
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_STARTTIME_during"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "STARTTIME" TIMESTAMP not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "PRESCRIPTIONS_STARTTIME_during_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table PRESCRIPTIONS_STARTTIME_until
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_STARTTIME_until"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "STARTTIME" TIMESTAMP not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "PRESCRIPTIONS_STARTTIME_until_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_STOPTIME_since
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_STOPTIME_since"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "STOPTIME" TIMESTAMP not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "PRESCRIPTIONS_STOPTIME_since_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_STOPTIME_during
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_STOPTIME_during"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "STOPTIME" TIMESTAMP not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "PRESCRIPTIONS_STOPTIME_during_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table PRESCRIPTIONS_STOPTIME_until
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_STOPTIME_until"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "STOPTIME" TIMESTAMP not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "PRESCRIPTIONS_STOPTIME_until_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_FORMULARY_DRUG_CD_since
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_since"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORMULARY_DRUG_CD" VARCHAR(50) not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "PRESCRIPTIONS_FORMULARY_DRUG_CD_since_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_FORMULARY_DRUG_CD_during
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_during"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORMULARY_DRUG_CD" VARCHAR(50) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "PRESCRIPTIONS_FORMULARY_DRUG_CD_during_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table PRESCRIPTIONS_FORMULARY_DRUG_CD_until
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_until"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORMULARY_DRUG_CD" VARCHAR(50) not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "PRESCRIPTIONS_FORMULARY_DRUG_CD_until_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_GSN_since
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_GSN_since"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "GSN" VARCHAR(255) not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "PRESCRIPTIONS_GSN_since_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_GSN_during
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_GSN_during"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "GSN" VARCHAR(255) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "PRESCRIPTIONS_GSN_during_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table PRESCRIPTIONS_GSN_until
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_GSN_until"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "GSN" VARCHAR(255) not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "PRESCRIPTIONS_GSN_until_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_NDC_since
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_NDC_since"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "NDC" VARCHAR(25) not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "PRESCRIPTIONS_NDC_since_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_NDC_during
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_NDC_during"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "NDC" VARCHAR(25) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "PRESCRIPTIONS_NDC_during_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table PRESCRIPTIONS_NDC_until
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_NDC_until"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "NDC" VARCHAR(25) not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "PRESCRIPTIONS_NDC_until_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_PROD_STRENGTH_since
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_PROD_STRENGTH_since"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "PROD_STRENGTH" VARCHAR(255) not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "PRESCRIPTIONS_PROD_STRENGTH_since_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_PROD_STRENGTH_during
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_PROD_STRENGTH_during"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "PROD_STRENGTH" VARCHAR(255) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "PRESCRIPTIONS_PROD_STRENGTH_during_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table PRESCRIPTIONS_PROD_STRENGTH_until
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_PROD_STRENGTH_until"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "PROD_STRENGTH" VARCHAR(255) not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "PRESCRIPTIONS_PROD_STRENGTH_until_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_FORM_RX_since
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORM_RX_since"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORM_RX" VARCHAR(25) not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "PRESCRIPTIONS_FORM_RX_since_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_FORM_RX_during
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORM_RX_during"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORM_RX" VARCHAR(25) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "PRESCRIPTIONS_FORM_RX_during_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table PRESCRIPTIONS_FORM_RX_until
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORM_RX_until"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORM_RX" VARCHAR(25) not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "PRESCRIPTIONS_FORM_RX_until_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_DOSE_VAL_RX_since
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_since"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "DOSE_VAL_RX" VARCHAR(100) not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "PRESCRIPTIONS_DOSE_VAL_RX_since_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_DOSE_VAL_RX_during
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_during"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "DOSE_VAL_RX" VARCHAR(100) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "PRESCRIPTIONS_DOSE_VAL_RX_during_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table PRESCRIPTIONS_DOSE_VAL_RX_until
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_until"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "DOSE_VAL_RX" VARCHAR(100) not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "PRESCRIPTIONS_DOSE_VAL_RX_until_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_DOSE_UNIT_RX_since
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_since"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "DOSE_UNIT_RX" VARCHAR(50) not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "PRESCRIPTIONS_DOSE_UNIT_RX_since_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_DOSE_UNIT_RX_during
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_during"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "DOSE_UNIT_RX" VARCHAR(50) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "PRESCRIPTIONS_DOSE_UNIT_RX_during_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table PRESCRIPTIONS_DOSE_UNIT_RX_until
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_until"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "DOSE_UNIT_RX" VARCHAR(50) not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "PRESCRIPTIONS_DOSE_UNIT_RX_until_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_FORM_VAL_DISP_since
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_since"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORM_VAL_DISP" VARCHAR(50) not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "PRESCRIPTIONS_FORM_VAL_DISP_since_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_FORM_VAL_DISP_during
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_during"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORM_VAL_DISP" VARCHAR(50) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "PRESCRIPTIONS_FORM_VAL_DISP_during_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table PRESCRIPTIONS_FORM_VAL_DISP_until
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_until"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORM_VAL_DISP" VARCHAR(50) not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "PRESCRIPTIONS_FORM_VAL_DISP_until_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_FORM_UNIT_DISP_since
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_since"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORM_UNIT_DISP" VARCHAR(50) not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "PRESCRIPTIONS_FORM_UNIT_DISP_since_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_FORM_UNIT_DISP_during
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_during"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORM_UNIT_DISP" VARCHAR(50) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "PRESCRIPTIONS_FORM_UNIT_DISP_during_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table PRESCRIPTIONS_FORM_UNIT_DISP_until
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_until"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORM_UNIT_DISP" VARCHAR(50) not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "PRESCRIPTIONS_FORM_UNIT_DISP_until_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_DOSES_PER_24_HRS_since
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_since"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "DOSES_PER_24_HRS" REAL not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "PRESCRIPTIONS_DOSES_PER_24_HRS_since_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_DOSES_PER_24_HRS_during
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_during"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "DOSES_PER_24_HRS" REAL not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "PRESCRIPTIONS_DOSES_PER_24_HRS_during_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table PRESCRIPTIONS_DOSES_PER_24_HRS_until
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_until"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "DOSES_PER_24_HRS" REAL not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "PRESCRIPTIONS_DOSES_PER_24_HRS_until_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_ROUTE_since
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_ROUTE_since"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "ROUTE" VARCHAR(50) not null , 
  "since" "MIMICIV_HOSP@V@UHF"."VBX_POINT" not null ,
  constraint "PRESCRIPTIONS_ROUTE_since_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table PRESCRIPTIONS_ROUTE_during
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_ROUTE_during"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "ROUTE" VARCHAR(50) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "PRESCRIPTIONS_ROUTE_during_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table PRESCRIPTIONS_ROUTE_until
create table "MIMICIV_HOSP@V@UHF"."PRESCRIPTIONS_ROUTE_until"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "ROUTE" VARCHAR(50) not null , 
  "until" "MIMICIV_HOSP@V@UHF"."VXE_POINT" not null ,
  constraint "PRESCRIPTIONS_ROUTE_until_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

