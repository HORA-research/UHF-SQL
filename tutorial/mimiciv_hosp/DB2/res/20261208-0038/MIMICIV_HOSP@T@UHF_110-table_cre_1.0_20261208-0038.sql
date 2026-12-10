/*
-- =========================================================================== A
Schema      : MIMICIV_HOSP@T@UHF
Creation    : 20261208-0038
Encoding    : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme  : IBM DB2 11.5
Responsable : uhf
Version     : 1.0
Status      : dev
Objet       : Create tables
-- =========================================================================== A
*/

-- Table principale PATIENTS_created
create table "MIMICIV_HOSP@T@UHF"."PATIENTS_created"
(
  "SUBJECT_ID" INTEGER not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PATIENTS_created_cc00" primary key ("SUBJECT_ID")
);

-- Table historique PATIENTS_lifespan
create table "MIMICIV_HOSP@T@UHF"."PATIENTS_lifespan"
like "MIMICIV_HOSP@T@UHF"."PATIENTS_created";

alter table "MIMICIV_HOSP@T@UHF"."PATIENTS_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."PATIENTS_lifespan";

-- Table principale PATIENTS_GENDER_created
create table "MIMICIV_HOSP@T@UHF"."PATIENTS_GENDER_created"
(
  "SUBJECT_ID" INTEGER not null , 
  "GENDER" CHAR(1) not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PATIENTS_GENDER_created_cc00" primary key ("SUBJECT_ID")
);

-- Table historique PATIENTS_GENDER_lifespan
create table "MIMICIV_HOSP@T@UHF"."PATIENTS_GENDER_lifespan"
like "MIMICIV_HOSP@T@UHF"."PATIENTS_GENDER_created";

alter table "MIMICIV_HOSP@T@UHF"."PATIENTS_GENDER_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."PATIENTS_GENDER_lifespan";

-- Table principale PATIENTS_ANCHOR_AGE_created
create table "MIMICIV_HOSP@T@UHF"."PATIENTS_ANCHOR_AGE_created"
(
  "SUBJECT_ID" INTEGER not null , 
  "ANCHOR_AGE" SMALLINT not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PATIENTS_ANCHOR_AGE_created_cc00" primary key ("SUBJECT_ID")
);

-- Table historique PATIENTS_ANCHOR_AGE_lifespan
create table "MIMICIV_HOSP@T@UHF"."PATIENTS_ANCHOR_AGE_lifespan"
like "MIMICIV_HOSP@T@UHF"."PATIENTS_ANCHOR_AGE_created";

alter table "MIMICIV_HOSP@T@UHF"."PATIENTS_ANCHOR_AGE_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."PATIENTS_ANCHOR_AGE_lifespan";

-- Table principale PATIENTS_ANCHOR_YEAR_created
create table "MIMICIV_HOSP@T@UHF"."PATIENTS_ANCHOR_YEAR_created"
(
  "SUBJECT_ID" INTEGER not null , 
  "ANCHOR_YEAR" SMALLINT not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PATIENTS_ANCHOR_YEAR_created_cc00" primary key ("SUBJECT_ID")
);

-- Table historique PATIENTS_ANCHOR_YEAR_lifespan
create table "MIMICIV_HOSP@T@UHF"."PATIENTS_ANCHOR_YEAR_lifespan"
like "MIMICIV_HOSP@T@UHF"."PATIENTS_ANCHOR_YEAR_created";

alter table "MIMICIV_HOSP@T@UHF"."PATIENTS_ANCHOR_YEAR_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."PATIENTS_ANCHOR_YEAR_lifespan";

-- Table principale PATIENTS_ANCHOR_YEAR_GROUP_created
create table "MIMICIV_HOSP@T@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_created"
(
  "SUBJECT_ID" INTEGER not null , 
  "ANCHOR_YEAR_GROUP" VARCHAR(20) not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PATIENTS_ANCHOR_YEAR_GROUP_created_cc00" primary key ("SUBJECT_ID")
);

-- Table historique PATIENTS_ANCHOR_YEAR_GROUP_lifespan
create table "MIMICIV_HOSP@T@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_lifespan"
like "MIMICIV_HOSP@T@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_created";

alter table "MIMICIV_HOSP@T@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_lifespan";

-- Table principale PATIENTS_DOD_created
create table "MIMICIV_HOSP@T@UHF"."PATIENTS_DOD_created"
(
  "SUBJECT_ID" INTEGER not null , 
  "DOD" DATE not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PATIENTS_DOD_created_cc00" primary key ("SUBJECT_ID")
);

-- Table historique PATIENTS_DOD_lifespan
create table "MIMICIV_HOSP@T@UHF"."PATIENTS_DOD_lifespan"
like "MIMICIV_HOSP@T@UHF"."PATIENTS_DOD_created";

alter table "MIMICIV_HOSP@T@UHF"."PATIENTS_DOD_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."PATIENTS_DOD_lifespan";

-- Table principale ADMISSIONS_created
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_created"
(
  "HADM_ID" INTEGER not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_lifespan
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_lifespan"
like "MIMICIV_HOSP@T@UHF"."ADMISSIONS_created";

alter table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_lifespan";

-- Table principale ADMISSIONS_SUBJECT_ID_created
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_SUBJECT_ID_created"
(
  "HADM_ID" INTEGER not null , 
  "SUBJECT_ID" INTEGER not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_SUBJECT_ID_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_SUBJECT_ID_lifespan
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_SUBJECT_ID_lifespan"
like "MIMICIV_HOSP@T@UHF"."ADMISSIONS_SUBJECT_ID_created";

alter table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_SUBJECT_ID_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_SUBJECT_ID_lifespan";

-- Table principale ADMISSIONS_ADMITTIME_created
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMITTIME_created"
(
  "HADM_ID" INTEGER not null , 
  "ADMITTIME" TIMESTAMP not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_ADMITTIME_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_ADMITTIME_lifespan
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMITTIME_lifespan"
like "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMITTIME_created";

alter table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMITTIME_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMITTIME_lifespan";

-- Table principale ADMISSIONS_DISCHTIME_created
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_DISCHTIME_created"
(
  "HADM_ID" INTEGER not null , 
  "DISCHTIME" TIMESTAMP not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_DISCHTIME_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_DISCHTIME_lifespan
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_DISCHTIME_lifespan"
like "MIMICIV_HOSP@T@UHF"."ADMISSIONS_DISCHTIME_created";

alter table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_DISCHTIME_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_DISCHTIME_lifespan";

-- Table principale ADMISSIONS_DEATHTIME_created
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_DEATHTIME_created"
(
  "HADM_ID" INTEGER not null , 
  "DEATHTIME" TIMESTAMP not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_DEATHTIME_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_DEATHTIME_lifespan
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_DEATHTIME_lifespan"
like "MIMICIV_HOSP@T@UHF"."ADMISSIONS_DEATHTIME_created";

alter table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_DEATHTIME_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_DEATHTIME_lifespan";

-- Table principale ADMISSIONS_ADMISSION_TYPE_created
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMISSION_TYPE_created"
(
  "HADM_ID" INTEGER not null , 
  "ADMISSION_TYPE" VARCHAR(40) not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_ADMISSION_TYPE_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_ADMISSION_TYPE_lifespan
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMISSION_TYPE_lifespan"
like "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMISSION_TYPE_created";

alter table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMISSION_TYPE_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMISSION_TYPE_lifespan";

-- Table principale ADMISSIONS_ADMIT_PROVIDER_ID_created
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_created"
(
  "HADM_ID" INTEGER not null , 
  "ADMIT_PROVIDER_ID" VARCHAR(10) not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_ADMIT_PROVIDER_ID_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_ADMIT_PROVIDER_ID_lifespan
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_lifespan"
like "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_created";

alter table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_lifespan";

-- Table principale ADMISSIONS_ADMISSION_LOCATION_created
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMISSION_LOCATION_created"
(
  "HADM_ID" INTEGER not null , 
  "ADMISSION_LOCATION" VARCHAR(60) not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_ADMISSION_LOCATION_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_ADMISSION_LOCATION_lifespan
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMISSION_LOCATION_lifespan"
like "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMISSION_LOCATION_created";

alter table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMISSION_LOCATION_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_ADMISSION_LOCATION_lifespan";

-- Table principale ADMISSIONS_DISCHARGE_LOCATION_created
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_DISCHARGE_LOCATION_created"
(
  "HADM_ID" INTEGER not null , 
  "DISCHARGE_LOCATION" VARCHAR(60) not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_DISCHARGE_LOCATION_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_DISCHARGE_LOCATION_lifespan
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_DISCHARGE_LOCATION_lifespan"
like "MIMICIV_HOSP@T@UHF"."ADMISSIONS_DISCHARGE_LOCATION_created";

alter table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_DISCHARGE_LOCATION_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_DISCHARGE_LOCATION_lifespan";

-- Table principale ADMISSIONS_INSURANCE_created
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_INSURANCE_created"
(
  "HADM_ID" INTEGER not null , 
  "INSURANCE" VARCHAR(255) not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_INSURANCE_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_INSURANCE_lifespan
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_INSURANCE_lifespan"
like "MIMICIV_HOSP@T@UHF"."ADMISSIONS_INSURANCE_created";

alter table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_INSURANCE_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_INSURANCE_lifespan";

-- Table principale ADMISSIONS_LANGUAGE_created
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_LANGUAGE_created"
(
  "HADM_ID" INTEGER not null , 
  "LANGUAGE" VARCHAR(25) not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_LANGUAGE_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_LANGUAGE_lifespan
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_LANGUAGE_lifespan"
like "MIMICIV_HOSP@T@UHF"."ADMISSIONS_LANGUAGE_created";

alter table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_LANGUAGE_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_LANGUAGE_lifespan";

-- Table principale ADMISSIONS_MARITAL_STATUS_created
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_MARITAL_STATUS_created"
(
  "HADM_ID" INTEGER not null , 
  "MARITAL_STATUS" VARCHAR(30) not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_MARITAL_STATUS_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_MARITAL_STATUS_lifespan
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_MARITAL_STATUS_lifespan"
like "MIMICIV_HOSP@T@UHF"."ADMISSIONS_MARITAL_STATUS_created";

alter table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_MARITAL_STATUS_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_MARITAL_STATUS_lifespan";

-- Table principale ADMISSIONS_RACE_created
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_RACE_created"
(
  "HADM_ID" INTEGER not null , 
  "RACE" VARCHAR(80) not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_RACE_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_RACE_lifespan
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_RACE_lifespan"
like "MIMICIV_HOSP@T@UHF"."ADMISSIONS_RACE_created";

alter table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_RACE_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_RACE_lifespan";

-- Table principale ADMISSIONS_EDREGTIME_created
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_EDREGTIME_created"
(
  "HADM_ID" INTEGER not null , 
  "EDREGTIME" TIMESTAMP not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_EDREGTIME_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_EDREGTIME_lifespan
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_EDREGTIME_lifespan"
like "MIMICIV_HOSP@T@UHF"."ADMISSIONS_EDREGTIME_created";

alter table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_EDREGTIME_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_EDREGTIME_lifespan";

-- Table principale ADMISSIONS_EDOUTTIME_created
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_EDOUTTIME_created"
(
  "HADM_ID" INTEGER not null , 
  "EDOUTTIME" TIMESTAMP not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_EDOUTTIME_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_EDOUTTIME_lifespan
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_EDOUTTIME_lifespan"
like "MIMICIV_HOSP@T@UHF"."ADMISSIONS_EDOUTTIME_created";

alter table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_EDOUTTIME_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_EDOUTTIME_lifespan";

-- Table principale ADMISSIONS_HOSPITAL_EXPIRE_FLAG_created
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_created"
(
  "HADM_ID" INTEGER not null , 
  "HOSPITAL_EXPIRE_FLAG" SMALLINT not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_HOSPITAL_EXPIRE_FLAG_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_HOSPITAL_EXPIRE_FLAG_lifespan
create table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_lifespan"
like "MIMICIV_HOSP@T@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_created";

alter table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_lifespan";

-- Table principale TRANSFERS_created
create table "MIMICIV_HOSP@T@UHF"."TRANSFERS_created"
(
  "TRANSFER_ID" INTEGER not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "TRANSFERS_created_cc00" primary key ("TRANSFER_ID")
);

-- Table historique TRANSFERS_lifespan
create table "MIMICIV_HOSP@T@UHF"."TRANSFERS_lifespan"
like "MIMICIV_HOSP@T@UHF"."TRANSFERS_created";

alter table "MIMICIV_HOSP@T@UHF"."TRANSFERS_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."TRANSFERS_lifespan";

-- Table principale TRANSFERS_SUBJECT_ID_created
create table "MIMICIV_HOSP@T@UHF"."TRANSFERS_SUBJECT_ID_created"
(
  "TRANSFER_ID" INTEGER not null , 
  "SUBJECT_ID" INTEGER not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "TRANSFERS_SUBJECT_ID_created_cc00" primary key ("TRANSFER_ID")
);

-- Table historique TRANSFERS_SUBJECT_ID_lifespan
create table "MIMICIV_HOSP@T@UHF"."TRANSFERS_SUBJECT_ID_lifespan"
like "MIMICIV_HOSP@T@UHF"."TRANSFERS_SUBJECT_ID_created";

alter table "MIMICIV_HOSP@T@UHF"."TRANSFERS_SUBJECT_ID_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."TRANSFERS_SUBJECT_ID_lifespan";

-- Table principale TRANSFERS_HADM_ID_created
create table "MIMICIV_HOSP@T@UHF"."TRANSFERS_HADM_ID_created"
(
  "TRANSFER_ID" INTEGER not null , 
  "HADM_ID" INTEGER not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "TRANSFERS_HADM_ID_created_cc00" primary key ("TRANSFER_ID")
);

-- Table historique TRANSFERS_HADM_ID_lifespan
create table "MIMICIV_HOSP@T@UHF"."TRANSFERS_HADM_ID_lifespan"
like "MIMICIV_HOSP@T@UHF"."TRANSFERS_HADM_ID_created";

alter table "MIMICIV_HOSP@T@UHF"."TRANSFERS_HADM_ID_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."TRANSFERS_HADM_ID_lifespan";

-- Table principale TRANSFERS_EVENTTYPE_created
create table "MIMICIV_HOSP@T@UHF"."TRANSFERS_EVENTTYPE_created"
(
  "TRANSFER_ID" INTEGER not null , 
  "EVENTTYPE" VARCHAR(10) not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "TRANSFERS_EVENTTYPE_created_cc00" primary key ("TRANSFER_ID")
);

-- Table historique TRANSFERS_EVENTTYPE_lifespan
create table "MIMICIV_HOSP@T@UHF"."TRANSFERS_EVENTTYPE_lifespan"
like "MIMICIV_HOSP@T@UHF"."TRANSFERS_EVENTTYPE_created";

alter table "MIMICIV_HOSP@T@UHF"."TRANSFERS_EVENTTYPE_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."TRANSFERS_EVENTTYPE_lifespan";

-- Table principale TRANSFERS_CAREUNIT_created
create table "MIMICIV_HOSP@T@UHF"."TRANSFERS_CAREUNIT_created"
(
  "TRANSFER_ID" INTEGER not null , 
  "CAREUNIT" VARCHAR(255) not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "TRANSFERS_CAREUNIT_created_cc00" primary key ("TRANSFER_ID")
);

-- Table historique TRANSFERS_CAREUNIT_lifespan
create table "MIMICIV_HOSP@T@UHF"."TRANSFERS_CAREUNIT_lifespan"
like "MIMICIV_HOSP@T@UHF"."TRANSFERS_CAREUNIT_created";

alter table "MIMICIV_HOSP@T@UHF"."TRANSFERS_CAREUNIT_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."TRANSFERS_CAREUNIT_lifespan";

-- Table principale TRANSFERS_INTIME_created
create table "MIMICIV_HOSP@T@UHF"."TRANSFERS_INTIME_created"
(
  "TRANSFER_ID" INTEGER not null , 
  "INTIME" TIMESTAMP not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "TRANSFERS_INTIME_created_cc00" primary key ("TRANSFER_ID")
);

-- Table historique TRANSFERS_INTIME_lifespan
create table "MIMICIV_HOSP@T@UHF"."TRANSFERS_INTIME_lifespan"
like "MIMICIV_HOSP@T@UHF"."TRANSFERS_INTIME_created";

alter table "MIMICIV_HOSP@T@UHF"."TRANSFERS_INTIME_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."TRANSFERS_INTIME_lifespan";

-- Table principale TRANSFERS_OUTTIME_created
create table "MIMICIV_HOSP@T@UHF"."TRANSFERS_OUTTIME_created"
(
  "TRANSFER_ID" INTEGER not null , 
  "OUTTIME" TIMESTAMP not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "TRANSFERS_OUTTIME_created_cc00" primary key ("TRANSFER_ID")
);

-- Table historique TRANSFERS_OUTTIME_lifespan
create table "MIMICIV_HOSP@T@UHF"."TRANSFERS_OUTTIME_lifespan"
like "MIMICIV_HOSP@T@UHF"."TRANSFERS_OUTTIME_created";

alter table "MIMICIV_HOSP@T@UHF"."TRANSFERS_OUTTIME_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."TRANSFERS_OUTTIME_lifespan";

-- Table principale PRESCRIPTIONS_created
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_lifespan
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_lifespan"
like "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_created";

alter table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_lifespan";

-- Table principale PRESCRIPTIONS_SUBJECT_ID_created
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_SUBJECT_ID_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "SUBJECT_ID" INTEGER not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_SUBJECT_ID_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_SUBJECT_ID_lifespan
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_SUBJECT_ID_lifespan"
like "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_SUBJECT_ID_created";

alter table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_SUBJECT_ID_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_SUBJECT_ID_lifespan";

-- Table principale PRESCRIPTIONS_HADM_ID_created
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_HADM_ID_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "HADM_ID" INTEGER not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_HADM_ID_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_HADM_ID_lifespan
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_HADM_ID_lifespan"
like "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_HADM_ID_created";

alter table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_HADM_ID_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_HADM_ID_lifespan";

-- Table principale PRESCRIPTIONS_POE_ID_created
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_POE_ID_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "POE_ID" VARCHAR(25) not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_POE_ID_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_POE_ID_lifespan
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_POE_ID_lifespan"
like "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_POE_ID_created";

alter table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_POE_ID_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_POE_ID_lifespan";

-- Table principale PRESCRIPTIONS_POE_SEQ_created
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_POE_SEQ_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "POE_SEQ" INTEGER not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_POE_SEQ_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_POE_SEQ_lifespan
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_POE_SEQ_lifespan"
like "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_POE_SEQ_created";

alter table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_POE_SEQ_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_POE_SEQ_lifespan";

-- Table principale PRESCRIPTIONS_ORDER_PROVIDER_ID_created
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "ORDER_PROVIDER_ID" VARCHAR(10) not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_ORDER_PROVIDER_ID_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_ORDER_PROVIDER_ID_lifespan
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_lifespan"
like "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_created";

alter table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_lifespan";

-- Table principale PRESCRIPTIONS_STARTTIME_created
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_STARTTIME_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "STARTTIME" TIMESTAMP not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_STARTTIME_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_STARTTIME_lifespan
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_STARTTIME_lifespan"
like "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_STARTTIME_created";

alter table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_STARTTIME_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_STARTTIME_lifespan";

-- Table principale PRESCRIPTIONS_STOPTIME_created
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_STOPTIME_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "STOPTIME" TIMESTAMP not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_STOPTIME_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_STOPTIME_lifespan
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_STOPTIME_lifespan"
like "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_STOPTIME_created";

alter table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_STOPTIME_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_STOPTIME_lifespan";

-- Table principale PRESCRIPTIONS_FORMULARY_DRUG_CD_created
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORMULARY_DRUG_CD" VARCHAR(50) not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_FORMULARY_DRUG_CD_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_FORMULARY_DRUG_CD_lifespan
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_lifespan"
like "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_created";

alter table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_lifespan";

-- Table principale PRESCRIPTIONS_GSN_created
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_GSN_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "GSN" VARCHAR(255) not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_GSN_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_GSN_lifespan
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_GSN_lifespan"
like "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_GSN_created";

alter table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_GSN_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_GSN_lifespan";

-- Table principale PRESCRIPTIONS_NDC_created
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_NDC_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "NDC" VARCHAR(25) not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_NDC_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_NDC_lifespan
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_NDC_lifespan"
like "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_NDC_created";

alter table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_NDC_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_NDC_lifespan";

-- Table principale PRESCRIPTIONS_PROD_STRENGTH_created
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_PROD_STRENGTH_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "PROD_STRENGTH" VARCHAR(255) not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_PROD_STRENGTH_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_PROD_STRENGTH_lifespan
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_PROD_STRENGTH_lifespan"
like "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_PROD_STRENGTH_created";

alter table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_PROD_STRENGTH_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_PROD_STRENGTH_lifespan";

-- Table principale PRESCRIPTIONS_FORM_RX_created
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORM_RX_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORM_RX" VARCHAR(25) not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_FORM_RX_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_FORM_RX_lifespan
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORM_RX_lifespan"
like "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORM_RX_created";

alter table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORM_RX_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORM_RX_lifespan";

-- Table principale PRESCRIPTIONS_DOSE_VAL_RX_created
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "DOSE_VAL_RX" VARCHAR(100) not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_DOSE_VAL_RX_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_DOSE_VAL_RX_lifespan
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_lifespan"
like "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_created";

alter table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_lifespan";

-- Table principale PRESCRIPTIONS_DOSE_UNIT_RX_created
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "DOSE_UNIT_RX" VARCHAR(50) not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_DOSE_UNIT_RX_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_DOSE_UNIT_RX_lifespan
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_lifespan"
like "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_created";

alter table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_lifespan";

-- Table principale PRESCRIPTIONS_FORM_VAL_DISP_created
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORM_VAL_DISP" VARCHAR(50) not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_FORM_VAL_DISP_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_FORM_VAL_DISP_lifespan
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_lifespan"
like "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_created";

alter table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_lifespan";

-- Table principale PRESCRIPTIONS_FORM_UNIT_DISP_created
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORM_UNIT_DISP" VARCHAR(50) not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_FORM_UNIT_DISP_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_FORM_UNIT_DISP_lifespan
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_lifespan"
like "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_created";

alter table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_lifespan";

-- Table principale PRESCRIPTIONS_DOSES_PER_24_HRS_created
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "DOSES_PER_24_HRS" REAL not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_DOSES_PER_24_HRS_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_DOSES_PER_24_HRS_lifespan
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_lifespan"
like "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_created";

alter table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_lifespan";

-- Table principale PRESCRIPTIONS_ROUTE_created
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_ROUTE_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "ROUTE" VARCHAR(50) not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_ROUTE_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_ROUTE_lifespan
create table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_ROUTE_lifespan"
like "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_ROUTE_created";

alter table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_ROUTE_created"
add versioning use history table "MIMICIV_HOSP@T@UHF"."PRESCRIPTIONS_ROUTE_lifespan";

