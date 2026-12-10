/*
-- =========================================================================== A
Schema      : MIMICIV_HOSP@VT@UHF
Creation    : 20261208-0035
Encoding    : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme  : IBM DB2 11.5
Responsable : uhf
Version     : 1.0
Status      : dev
Objet       : Create tables
-- =========================================================================== A
*/

-- Table principale PATIENTS_history_created
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_created"
(
  "SUBJECT_ID" INTEGER not null ,
  "valid_time_start" TIMESTAMP(12) not null,
  "valid_time_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("valid_time_start", "valid_time_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PATIENTS_history_created_cc00" primary key ( "SUBJECT_ID", business_time without overlaps)
);

-- Table historique PATIENTS_history_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_created";

alter table "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_lifespan";

-- Table principale PATIENTS_GENDER_since_created
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_since_created"
(
  "SUBJECT_ID" INTEGER not null , 
  "GENDER" CHAR(1) not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PATIENTS_GENDER_since_created_cc00" primary key ("SUBJECT_ID")
);

-- Table historique PATIENTS_GENDER_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_since_lifespan";

-- Table principale PATIENTS_GENDER_during_created
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_during_created"
(
  "SUBJECT_ID" INTEGER not null , 
  "GENDER" CHAR(1) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PATIENTS_GENDER_during_created_cc00" primary key ( "SUBJECT_ID", business_time without overlaps)
);

-- Table historique PATIENTS_GENDER_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_during_lifespan";

-- Table principale PATIENTS_GENDER_until_created
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_until_created"
(
  "SUBJECT_ID" INTEGER not null , 
  "GENDER" CHAR(1) not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PATIENTS_GENDER_until_created_cc00" primary key ("SUBJECT_ID")
);

-- Table historique PATIENTS_GENDER_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_until_lifespan";

-- Table principale PATIENTS_ANCHOR_AGE_since_created
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_since_created"
(
  "SUBJECT_ID" INTEGER not null , 
  "ANCHOR_AGE" SMALLINT not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PATIENTS_ANCHOR_AGE_since_created_cc00" primary key ("SUBJECT_ID")
);

-- Table historique PATIENTS_ANCHOR_AGE_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_since_lifespan";

-- Table principale PATIENTS_ANCHOR_AGE_during_created
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_during_created"
(
  "SUBJECT_ID" INTEGER not null , 
  "ANCHOR_AGE" SMALLINT not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PATIENTS_ANCHOR_AGE_during_created_cc00" primary key ( "SUBJECT_ID", business_time without overlaps)
);

-- Table historique PATIENTS_ANCHOR_AGE_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_during_lifespan";

-- Table principale PATIENTS_ANCHOR_AGE_until_created
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_until_created"
(
  "SUBJECT_ID" INTEGER not null , 
  "ANCHOR_AGE" SMALLINT not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PATIENTS_ANCHOR_AGE_until_created_cc00" primary key ("SUBJECT_ID")
);

-- Table historique PATIENTS_ANCHOR_AGE_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_until_lifespan";

-- Table principale PATIENTS_ANCHOR_YEAR_since_created
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_since_created"
(
  "SUBJECT_ID" INTEGER not null , 
  "ANCHOR_YEAR" SMALLINT not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PATIENTS_ANCHOR_YEAR_since_created_cc00" primary key ("SUBJECT_ID")
);

-- Table historique PATIENTS_ANCHOR_YEAR_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_since_lifespan";

-- Table principale PATIENTS_ANCHOR_YEAR_during_created
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_during_created"
(
  "SUBJECT_ID" INTEGER not null , 
  "ANCHOR_YEAR" SMALLINT not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PATIENTS_ANCHOR_YEAR_during_created_cc00" primary key ( "SUBJECT_ID", business_time without overlaps)
);

-- Table historique PATIENTS_ANCHOR_YEAR_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_during_lifespan";

-- Table principale PATIENTS_ANCHOR_YEAR_until_created
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_until_created"
(
  "SUBJECT_ID" INTEGER not null , 
  "ANCHOR_YEAR" SMALLINT not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PATIENTS_ANCHOR_YEAR_until_created_cc00" primary key ("SUBJECT_ID")
);

-- Table historique PATIENTS_ANCHOR_YEAR_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_until_lifespan";

-- Table principale PATIENTS_ANCHOR_YEAR_GROUP_since_created
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_since_created"
(
  "SUBJECT_ID" INTEGER not null , 
  "ANCHOR_YEAR_GROUP" VARCHAR(20) not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PATIENTS_ANCHOR_YEAR_GROUP_since_created_cc00" primary key ("SUBJECT_ID")
);

-- Table historique PATIENTS_ANCHOR_YEAR_GROUP_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_since_lifespan";

-- Table principale PATIENTS_ANCHOR_YEAR_GROUP_during_created
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_during_created"
(
  "SUBJECT_ID" INTEGER not null , 
  "ANCHOR_YEAR_GROUP" VARCHAR(20) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PATIENTS_ANCHOR_YEAR_GROUP_during_created_cc00" primary key ( "SUBJECT_ID", business_time without overlaps)
);

-- Table historique PATIENTS_ANCHOR_YEAR_GROUP_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_during_lifespan";

-- Table principale PATIENTS_ANCHOR_YEAR_GROUP_until_created
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_until_created"
(
  "SUBJECT_ID" INTEGER not null , 
  "ANCHOR_YEAR_GROUP" VARCHAR(20) not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PATIENTS_ANCHOR_YEAR_GROUP_until_created_cc00" primary key ("SUBJECT_ID")
);

-- Table historique PATIENTS_ANCHOR_YEAR_GROUP_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_until_lifespan";

-- Table principale PATIENTS_DOD_since_created
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_since_created"
(
  "SUBJECT_ID" INTEGER not null , 
  "DOD" DATE not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PATIENTS_DOD_since_created_cc00" primary key ("SUBJECT_ID")
);

-- Table historique PATIENTS_DOD_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_since_lifespan";

-- Table principale PATIENTS_DOD_during_created
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_during_created"
(
  "SUBJECT_ID" INTEGER not null , 
  "DOD" DATE not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PATIENTS_DOD_during_created_cc00" primary key ( "SUBJECT_ID", business_time without overlaps)
);

-- Table historique PATIENTS_DOD_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_during_lifespan";

-- Table principale PATIENTS_DOD_until_created
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_until_created"
(
  "SUBJECT_ID" INTEGER not null , 
  "DOD" DATE not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PATIENTS_DOD_until_created_cc00" primary key ("SUBJECT_ID")
);

-- Table historique PATIENTS_DOD_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_until_lifespan";

-- Table principale ADMISSIONS_history_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_created"
(
  "HADM_ID" INTEGER not null ,
  "valid_time_start" TIMESTAMP(12) not null,
  "valid_time_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("valid_time_start", "valid_time_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_history_created_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table historique ADMISSIONS_history_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_lifespan";

-- Table principale ADMISSIONS_SUBJECT_ID_since_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_since_created"
(
  "HADM_ID" INTEGER not null , 
  "SUBJECT_ID" INTEGER not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_SUBJECT_ID_since_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_SUBJECT_ID_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_since_lifespan";

-- Table principale ADMISSIONS_SUBJECT_ID_during_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_during_created"
(
  "HADM_ID" INTEGER not null , 
  "SUBJECT_ID" INTEGER not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_SUBJECT_ID_during_created_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table historique ADMISSIONS_SUBJECT_ID_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_during_lifespan";

-- Table principale ADMISSIONS_SUBJECT_ID_until_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_until_created"
(
  "HADM_ID" INTEGER not null , 
  "SUBJECT_ID" INTEGER not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_SUBJECT_ID_until_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_SUBJECT_ID_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_until_lifespan";

-- Table principale ADMISSIONS_ADMITTIME_since_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_since_created"
(
  "HADM_ID" INTEGER not null , 
  "ADMITTIME" TIMESTAMP not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_ADMITTIME_since_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_ADMITTIME_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_since_lifespan";

-- Table principale ADMISSIONS_ADMITTIME_during_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_during_created"
(
  "HADM_ID" INTEGER not null , 
  "ADMITTIME" TIMESTAMP not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_ADMITTIME_during_created_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table historique ADMISSIONS_ADMITTIME_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_during_lifespan";

-- Table principale ADMISSIONS_ADMITTIME_until_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_until_created"
(
  "HADM_ID" INTEGER not null , 
  "ADMITTIME" TIMESTAMP not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_ADMITTIME_until_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_ADMITTIME_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_until_lifespan";

-- Table principale ADMISSIONS_DISCHTIME_since_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_since_created"
(
  "HADM_ID" INTEGER not null , 
  "DISCHTIME" TIMESTAMP not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_DISCHTIME_since_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_DISCHTIME_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_since_lifespan";

-- Table principale ADMISSIONS_DISCHTIME_during_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_during_created"
(
  "HADM_ID" INTEGER not null , 
  "DISCHTIME" TIMESTAMP not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_DISCHTIME_during_created_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table historique ADMISSIONS_DISCHTIME_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_during_lifespan";

-- Table principale ADMISSIONS_DISCHTIME_until_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_until_created"
(
  "HADM_ID" INTEGER not null , 
  "DISCHTIME" TIMESTAMP not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_DISCHTIME_until_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_DISCHTIME_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_until_lifespan";

-- Table principale ADMISSIONS_DEATHTIME_since_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_since_created"
(
  "HADM_ID" INTEGER not null , 
  "DEATHTIME" TIMESTAMP not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_DEATHTIME_since_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_DEATHTIME_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_since_lifespan";

-- Table principale ADMISSIONS_DEATHTIME_during_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_during_created"
(
  "HADM_ID" INTEGER not null , 
  "DEATHTIME" TIMESTAMP not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_DEATHTIME_during_created_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table historique ADMISSIONS_DEATHTIME_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_during_lifespan";

-- Table principale ADMISSIONS_DEATHTIME_until_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_until_created"
(
  "HADM_ID" INTEGER not null , 
  "DEATHTIME" TIMESTAMP not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_DEATHTIME_until_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_DEATHTIME_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_until_lifespan";

-- Table principale ADMISSIONS_ADMISSION_TYPE_since_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_since_created"
(
  "HADM_ID" INTEGER not null , 
  "ADMISSION_TYPE" VARCHAR(40) not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_ADMISSION_TYPE_since_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_ADMISSION_TYPE_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_since_lifespan";

-- Table principale ADMISSIONS_ADMISSION_TYPE_during_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_during_created"
(
  "HADM_ID" INTEGER not null , 
  "ADMISSION_TYPE" VARCHAR(40) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_ADMISSION_TYPE_during_created_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table historique ADMISSIONS_ADMISSION_TYPE_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_during_lifespan";

-- Table principale ADMISSIONS_ADMISSION_TYPE_until_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_until_created"
(
  "HADM_ID" INTEGER not null , 
  "ADMISSION_TYPE" VARCHAR(40) not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_ADMISSION_TYPE_until_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_ADMISSION_TYPE_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_until_lifespan";

-- Table principale ADMISSIONS_ADMIT_PROVIDER_ID_since_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_since_created"
(
  "HADM_ID" INTEGER not null , 
  "ADMIT_PROVIDER_ID" VARCHAR(10) not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_ADMIT_PROVIDER_ID_since_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_ADMIT_PROVIDER_ID_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_since_lifespan";

-- Table principale ADMISSIONS_ADMIT_PROVIDER_ID_during_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_during_created"
(
  "HADM_ID" INTEGER not null , 
  "ADMIT_PROVIDER_ID" VARCHAR(10) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_ADMIT_PROVIDER_ID_during_created_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table historique ADMISSIONS_ADMIT_PROVIDER_ID_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_during_lifespan";

-- Table principale ADMISSIONS_ADMIT_PROVIDER_ID_until_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_until_created"
(
  "HADM_ID" INTEGER not null , 
  "ADMIT_PROVIDER_ID" VARCHAR(10) not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_ADMIT_PROVIDER_ID_until_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_ADMIT_PROVIDER_ID_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_until_lifespan";

-- Table principale ADMISSIONS_ADMISSION_LOCATION_since_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_since_created"
(
  "HADM_ID" INTEGER not null , 
  "ADMISSION_LOCATION" VARCHAR(60) not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_ADMISSION_LOCATION_since_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_ADMISSION_LOCATION_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_since_lifespan";

-- Table principale ADMISSIONS_ADMISSION_LOCATION_during_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_during_created"
(
  "HADM_ID" INTEGER not null , 
  "ADMISSION_LOCATION" VARCHAR(60) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_ADMISSION_LOCATION_during_created_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table historique ADMISSIONS_ADMISSION_LOCATION_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_during_lifespan";

-- Table principale ADMISSIONS_ADMISSION_LOCATION_until_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_until_created"
(
  "HADM_ID" INTEGER not null , 
  "ADMISSION_LOCATION" VARCHAR(60) not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_ADMISSION_LOCATION_until_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_ADMISSION_LOCATION_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_until_lifespan";

-- Table principale ADMISSIONS_DISCHARGE_LOCATION_since_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_since_created"
(
  "HADM_ID" INTEGER not null , 
  "DISCHARGE_LOCATION" VARCHAR(60) not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_DISCHARGE_LOCATION_since_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_DISCHARGE_LOCATION_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_since_lifespan";

-- Table principale ADMISSIONS_DISCHARGE_LOCATION_during_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_during_created"
(
  "HADM_ID" INTEGER not null , 
  "DISCHARGE_LOCATION" VARCHAR(60) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_DISCHARGE_LOCATION_during_created_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table historique ADMISSIONS_DISCHARGE_LOCATION_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_during_lifespan";

-- Table principale ADMISSIONS_DISCHARGE_LOCATION_until_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_until_created"
(
  "HADM_ID" INTEGER not null , 
  "DISCHARGE_LOCATION" VARCHAR(60) not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_DISCHARGE_LOCATION_until_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_DISCHARGE_LOCATION_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_until_lifespan";

-- Table principale ADMISSIONS_INSURANCE_since_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_since_created"
(
  "HADM_ID" INTEGER not null , 
  "INSURANCE" VARCHAR(255) not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_INSURANCE_since_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_INSURANCE_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_since_lifespan";

-- Table principale ADMISSIONS_INSURANCE_during_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_during_created"
(
  "HADM_ID" INTEGER not null , 
  "INSURANCE" VARCHAR(255) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_INSURANCE_during_created_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table historique ADMISSIONS_INSURANCE_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_during_lifespan";

-- Table principale ADMISSIONS_INSURANCE_until_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_until_created"
(
  "HADM_ID" INTEGER not null , 
  "INSURANCE" VARCHAR(255) not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_INSURANCE_until_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_INSURANCE_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_until_lifespan";

-- Table principale ADMISSIONS_LANGUAGE_since_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_since_created"
(
  "HADM_ID" INTEGER not null , 
  "LANGUAGE" VARCHAR(25) not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_LANGUAGE_since_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_LANGUAGE_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_since_lifespan";

-- Table principale ADMISSIONS_LANGUAGE_during_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_during_created"
(
  "HADM_ID" INTEGER not null , 
  "LANGUAGE" VARCHAR(25) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_LANGUAGE_during_created_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table historique ADMISSIONS_LANGUAGE_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_during_lifespan";

-- Table principale ADMISSIONS_LANGUAGE_until_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_until_created"
(
  "HADM_ID" INTEGER not null , 
  "LANGUAGE" VARCHAR(25) not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_LANGUAGE_until_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_LANGUAGE_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_until_lifespan";

-- Table principale ADMISSIONS_MARITAL_STATUS_since_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_since_created"
(
  "HADM_ID" INTEGER not null , 
  "MARITAL_STATUS" VARCHAR(30) not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_MARITAL_STATUS_since_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_MARITAL_STATUS_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_since_lifespan";

-- Table principale ADMISSIONS_MARITAL_STATUS_during_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_during_created"
(
  "HADM_ID" INTEGER not null , 
  "MARITAL_STATUS" VARCHAR(30) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_MARITAL_STATUS_during_created_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table historique ADMISSIONS_MARITAL_STATUS_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_during_lifespan";

-- Table principale ADMISSIONS_MARITAL_STATUS_until_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_until_created"
(
  "HADM_ID" INTEGER not null , 
  "MARITAL_STATUS" VARCHAR(30) not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_MARITAL_STATUS_until_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_MARITAL_STATUS_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_until_lifespan";

-- Table principale ADMISSIONS_RACE_since_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_since_created"
(
  "HADM_ID" INTEGER not null , 
  "RACE" VARCHAR(80) not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_RACE_since_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_RACE_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_since_lifespan";

-- Table principale ADMISSIONS_RACE_during_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_during_created"
(
  "HADM_ID" INTEGER not null , 
  "RACE" VARCHAR(80) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_RACE_during_created_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table historique ADMISSIONS_RACE_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_during_lifespan";

-- Table principale ADMISSIONS_RACE_until_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_until_created"
(
  "HADM_ID" INTEGER not null , 
  "RACE" VARCHAR(80) not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_RACE_until_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_RACE_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_until_lifespan";

-- Table principale ADMISSIONS_EDREGTIME_since_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_since_created"
(
  "HADM_ID" INTEGER not null , 
  "EDREGTIME" TIMESTAMP not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_EDREGTIME_since_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_EDREGTIME_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_since_lifespan";

-- Table principale ADMISSIONS_EDREGTIME_during_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_during_created"
(
  "HADM_ID" INTEGER not null , 
  "EDREGTIME" TIMESTAMP not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_EDREGTIME_during_created_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table historique ADMISSIONS_EDREGTIME_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_during_lifespan";

-- Table principale ADMISSIONS_EDREGTIME_until_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_until_created"
(
  "HADM_ID" INTEGER not null , 
  "EDREGTIME" TIMESTAMP not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_EDREGTIME_until_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_EDREGTIME_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_until_lifespan";

-- Table principale ADMISSIONS_EDOUTTIME_since_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_since_created"
(
  "HADM_ID" INTEGER not null , 
  "EDOUTTIME" TIMESTAMP not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_EDOUTTIME_since_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_EDOUTTIME_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_since_lifespan";

-- Table principale ADMISSIONS_EDOUTTIME_during_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_during_created"
(
  "HADM_ID" INTEGER not null , 
  "EDOUTTIME" TIMESTAMP not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_EDOUTTIME_during_created_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table historique ADMISSIONS_EDOUTTIME_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_during_lifespan";

-- Table principale ADMISSIONS_EDOUTTIME_until_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_until_created"
(
  "HADM_ID" INTEGER not null , 
  "EDOUTTIME" TIMESTAMP not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_EDOUTTIME_until_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_EDOUTTIME_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_until_lifespan";

-- Table principale ADMISSIONS_HOSPITAL_EXPIRE_FLAG_since_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_since_created"
(
  "HADM_ID" INTEGER not null , 
  "HOSPITAL_EXPIRE_FLAG" SMALLINT not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_HOSPITAL_EXPIRE_FLAG_since_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_HOSPITAL_EXPIRE_FLAG_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_since_lifespan";

-- Table principale ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created"
(
  "HADM_ID" INTEGER not null , 
  "HOSPITAL_EXPIRE_FLAG" SMALLINT not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created_cc00" primary key ( "HADM_ID", business_time without overlaps)
);

-- Table historique ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_lifespan";

-- Table principale ADMISSIONS_HOSPITAL_EXPIRE_FLAG_until_created
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_until_created"
(
  "HADM_ID" INTEGER not null , 
  "HOSPITAL_EXPIRE_FLAG" SMALLINT not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "ADMISSIONS_HOSPITAL_EXPIRE_FLAG_until_created_cc00" primary key ("HADM_ID")
);

-- Table historique ADMISSIONS_HOSPITAL_EXPIRE_FLAG_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_until_lifespan";

-- Table principale TRANSFERS_history_created
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_created"
(
  "TRANSFER_ID" INTEGER not null ,
  "valid_time_start" TIMESTAMP(12) not null,
  "valid_time_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("valid_time_start", "valid_time_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "TRANSFERS_history_created_cc00" primary key ( "TRANSFER_ID", business_time without overlaps)
);

-- Table historique TRANSFERS_history_lifespan
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_lifespan"
like "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_created";

alter table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_lifespan";

-- Table principale TRANSFERS_SUBJECT_ID_since_created
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_since_created"
(
  "TRANSFER_ID" INTEGER not null , 
  "SUBJECT_ID" INTEGER not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "TRANSFERS_SUBJECT_ID_since_created_cc00" primary key ("TRANSFER_ID")
);

-- Table historique TRANSFERS_SUBJECT_ID_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_since_lifespan";

-- Table principale TRANSFERS_SUBJECT_ID_during_created
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_during_created"
(
  "TRANSFER_ID" INTEGER not null , 
  "SUBJECT_ID" INTEGER not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "TRANSFERS_SUBJECT_ID_during_created_cc00" primary key ( "TRANSFER_ID", business_time without overlaps)
);

-- Table historique TRANSFERS_SUBJECT_ID_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_during_lifespan";

-- Table principale TRANSFERS_SUBJECT_ID_until_created
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_until_created"
(
  "TRANSFER_ID" INTEGER not null , 
  "SUBJECT_ID" INTEGER not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "TRANSFERS_SUBJECT_ID_until_created_cc00" primary key ("TRANSFER_ID")
);

-- Table historique TRANSFERS_SUBJECT_ID_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_until_lifespan";

-- Table principale TRANSFERS_HADM_ID_since_created
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_since_created"
(
  "TRANSFER_ID" INTEGER not null , 
  "HADM_ID" INTEGER not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "TRANSFERS_HADM_ID_since_created_cc00" primary key ("TRANSFER_ID")
);

-- Table historique TRANSFERS_HADM_ID_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_since_lifespan";

-- Table principale TRANSFERS_HADM_ID_during_created
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_during_created"
(
  "TRANSFER_ID" INTEGER not null , 
  "HADM_ID" INTEGER not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "TRANSFERS_HADM_ID_during_created_cc00" primary key ( "TRANSFER_ID", business_time without overlaps)
);

-- Table historique TRANSFERS_HADM_ID_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_during_lifespan";

-- Table principale TRANSFERS_HADM_ID_until_created
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_until_created"
(
  "TRANSFER_ID" INTEGER not null , 
  "HADM_ID" INTEGER not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "TRANSFERS_HADM_ID_until_created_cc00" primary key ("TRANSFER_ID")
);

-- Table historique TRANSFERS_HADM_ID_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_until_lifespan";

-- Table principale TRANSFERS_EVENTTYPE_since_created
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_since_created"
(
  "TRANSFER_ID" INTEGER not null , 
  "EVENTTYPE" VARCHAR(10) not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "TRANSFERS_EVENTTYPE_since_created_cc00" primary key ("TRANSFER_ID")
);

-- Table historique TRANSFERS_EVENTTYPE_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_since_lifespan";

-- Table principale TRANSFERS_EVENTTYPE_during_created
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_during_created"
(
  "TRANSFER_ID" INTEGER not null , 
  "EVENTTYPE" VARCHAR(10) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "TRANSFERS_EVENTTYPE_during_created_cc00" primary key ( "TRANSFER_ID", business_time without overlaps)
);

-- Table historique TRANSFERS_EVENTTYPE_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_during_lifespan";

-- Table principale TRANSFERS_EVENTTYPE_until_created
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_until_created"
(
  "TRANSFER_ID" INTEGER not null , 
  "EVENTTYPE" VARCHAR(10) not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "TRANSFERS_EVENTTYPE_until_created_cc00" primary key ("TRANSFER_ID")
);

-- Table historique TRANSFERS_EVENTTYPE_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_until_lifespan";

-- Table principale TRANSFERS_CAREUNIT_since_created
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_since_created"
(
  "TRANSFER_ID" INTEGER not null , 
  "CAREUNIT" VARCHAR(255) not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "TRANSFERS_CAREUNIT_since_created_cc00" primary key ("TRANSFER_ID")
);

-- Table historique TRANSFERS_CAREUNIT_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_since_lifespan";

-- Table principale TRANSFERS_CAREUNIT_during_created
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_during_created"
(
  "TRANSFER_ID" INTEGER not null , 
  "CAREUNIT" VARCHAR(255) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "TRANSFERS_CAREUNIT_during_created_cc00" primary key ( "TRANSFER_ID", business_time without overlaps)
);

-- Table historique TRANSFERS_CAREUNIT_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_during_lifespan";

-- Table principale TRANSFERS_CAREUNIT_until_created
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_until_created"
(
  "TRANSFER_ID" INTEGER not null , 
  "CAREUNIT" VARCHAR(255) not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "TRANSFERS_CAREUNIT_until_created_cc00" primary key ("TRANSFER_ID")
);

-- Table historique TRANSFERS_CAREUNIT_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_until_lifespan";

-- Table principale TRANSFERS_INTIME_since_created
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_since_created"
(
  "TRANSFER_ID" INTEGER not null , 
  "INTIME" TIMESTAMP not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "TRANSFERS_INTIME_since_created_cc00" primary key ("TRANSFER_ID")
);

-- Table historique TRANSFERS_INTIME_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_since_lifespan";

-- Table principale TRANSFERS_INTIME_during_created
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_during_created"
(
  "TRANSFER_ID" INTEGER not null , 
  "INTIME" TIMESTAMP not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "TRANSFERS_INTIME_during_created_cc00" primary key ( "TRANSFER_ID", business_time without overlaps)
);

-- Table historique TRANSFERS_INTIME_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_during_lifespan";

-- Table principale TRANSFERS_INTIME_until_created
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_until_created"
(
  "TRANSFER_ID" INTEGER not null , 
  "INTIME" TIMESTAMP not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "TRANSFERS_INTIME_until_created_cc00" primary key ("TRANSFER_ID")
);

-- Table historique TRANSFERS_INTIME_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_until_lifespan";

-- Table principale TRANSFERS_OUTTIME_since_created
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_since_created"
(
  "TRANSFER_ID" INTEGER not null , 
  "OUTTIME" TIMESTAMP not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "TRANSFERS_OUTTIME_since_created_cc00" primary key ("TRANSFER_ID")
);

-- Table historique TRANSFERS_OUTTIME_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_since_lifespan";

-- Table principale TRANSFERS_OUTTIME_during_created
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_during_created"
(
  "TRANSFER_ID" INTEGER not null , 
  "OUTTIME" TIMESTAMP not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "TRANSFERS_OUTTIME_during_created_cc00" primary key ( "TRANSFER_ID", business_time without overlaps)
);

-- Table historique TRANSFERS_OUTTIME_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_during_lifespan";

-- Table principale TRANSFERS_OUTTIME_until_created
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_until_created"
(
  "TRANSFER_ID" INTEGER not null , 
  "OUTTIME" TIMESTAMP not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "TRANSFERS_OUTTIME_until_created_cc00" primary key ("TRANSFER_ID")
);

-- Table historique TRANSFERS_OUTTIME_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_until_lifespan";

-- Table principale PRESCRIPTIONS_history_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null ,
  "valid_time_start" TIMESTAMP(12) not null,
  "valid_time_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("valid_time_start", "valid_time_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_history_created_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table historique PRESCRIPTIONS_history_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_lifespan";

-- Table principale PRESCRIPTIONS_SUBJECT_ID_since_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_since_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "SUBJECT_ID" INTEGER not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_SUBJECT_ID_since_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_SUBJECT_ID_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_since_lifespan";

-- Table principale PRESCRIPTIONS_SUBJECT_ID_during_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_during_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "SUBJECT_ID" INTEGER not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_SUBJECT_ID_during_created_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table historique PRESCRIPTIONS_SUBJECT_ID_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_during_lifespan";

-- Table principale PRESCRIPTIONS_SUBJECT_ID_until_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_until_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "SUBJECT_ID" INTEGER not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_SUBJECT_ID_until_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_SUBJECT_ID_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_until_lifespan";

-- Table principale PRESCRIPTIONS_HADM_ID_since_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_since_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "HADM_ID" INTEGER not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_HADM_ID_since_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_HADM_ID_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_since_lifespan";

-- Table principale PRESCRIPTIONS_HADM_ID_during_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_during_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "HADM_ID" INTEGER not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_HADM_ID_during_created_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table historique PRESCRIPTIONS_HADM_ID_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_during_lifespan";

-- Table principale PRESCRIPTIONS_HADM_ID_until_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_until_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "HADM_ID" INTEGER not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_HADM_ID_until_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_HADM_ID_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_until_lifespan";

-- Table principale PRESCRIPTIONS_POE_ID_since_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_since_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "POE_ID" VARCHAR(25) not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_POE_ID_since_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_POE_ID_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_since_lifespan";

-- Table principale PRESCRIPTIONS_POE_ID_during_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_during_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "POE_ID" VARCHAR(25) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_POE_ID_during_created_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table historique PRESCRIPTIONS_POE_ID_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_during_lifespan";

-- Table principale PRESCRIPTIONS_POE_ID_until_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_until_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "POE_ID" VARCHAR(25) not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_POE_ID_until_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_POE_ID_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_until_lifespan";

-- Table principale PRESCRIPTIONS_POE_SEQ_since_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_since_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "POE_SEQ" INTEGER not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_POE_SEQ_since_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_POE_SEQ_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_since_lifespan";

-- Table principale PRESCRIPTIONS_POE_SEQ_during_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_during_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "POE_SEQ" INTEGER not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_POE_SEQ_during_created_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table historique PRESCRIPTIONS_POE_SEQ_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_during_lifespan";

-- Table principale PRESCRIPTIONS_POE_SEQ_until_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_until_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "POE_SEQ" INTEGER not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_POE_SEQ_until_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_POE_SEQ_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_until_lifespan";

-- Table principale PRESCRIPTIONS_ORDER_PROVIDER_ID_since_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_since_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "ORDER_PROVIDER_ID" VARCHAR(10) not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_ORDER_PROVIDER_ID_since_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_ORDER_PROVIDER_ID_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_since_lifespan";

-- Table principale PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "ORDER_PROVIDER_ID" VARCHAR(10) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table historique PRESCRIPTIONS_ORDER_PROVIDER_ID_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_during_lifespan";

-- Table principale PRESCRIPTIONS_ORDER_PROVIDER_ID_until_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_until_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "ORDER_PROVIDER_ID" VARCHAR(10) not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_ORDER_PROVIDER_ID_until_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_ORDER_PROVIDER_ID_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_until_lifespan";

-- Table principale PRESCRIPTIONS_STARTTIME_since_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_since_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "STARTTIME" TIMESTAMP not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_STARTTIME_since_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_STARTTIME_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_since_lifespan";

-- Table principale PRESCRIPTIONS_STARTTIME_during_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_during_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "STARTTIME" TIMESTAMP not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_STARTTIME_during_created_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table historique PRESCRIPTIONS_STARTTIME_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_during_lifespan";

-- Table principale PRESCRIPTIONS_STARTTIME_until_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_until_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "STARTTIME" TIMESTAMP not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_STARTTIME_until_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_STARTTIME_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_until_lifespan";

-- Table principale PRESCRIPTIONS_STOPTIME_since_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_since_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "STOPTIME" TIMESTAMP not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_STOPTIME_since_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_STOPTIME_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_since_lifespan";

-- Table principale PRESCRIPTIONS_STOPTIME_during_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_during_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "STOPTIME" TIMESTAMP not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_STOPTIME_during_created_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table historique PRESCRIPTIONS_STOPTIME_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_during_lifespan";

-- Table principale PRESCRIPTIONS_STOPTIME_until_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_until_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "STOPTIME" TIMESTAMP not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_STOPTIME_until_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_STOPTIME_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_until_lifespan";

-- Table principale PRESCRIPTIONS_FORMULARY_DRUG_CD_since_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_since_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORMULARY_DRUG_CD" VARCHAR(50) not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_FORMULARY_DRUG_CD_since_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_FORMULARY_DRUG_CD_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_since_lifespan";

-- Table principale PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORMULARY_DRUG_CD" VARCHAR(50) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table historique PRESCRIPTIONS_FORMULARY_DRUG_CD_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_during_lifespan";

-- Table principale PRESCRIPTIONS_FORMULARY_DRUG_CD_until_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_until_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORMULARY_DRUG_CD" VARCHAR(50) not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_FORMULARY_DRUG_CD_until_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_FORMULARY_DRUG_CD_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_until_lifespan";

-- Table principale PRESCRIPTIONS_GSN_since_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_since_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "GSN" VARCHAR(255) not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_GSN_since_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_GSN_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_since_lifespan";

-- Table principale PRESCRIPTIONS_GSN_during_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_during_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "GSN" VARCHAR(255) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_GSN_during_created_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table historique PRESCRIPTIONS_GSN_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_during_lifespan";

-- Table principale PRESCRIPTIONS_GSN_until_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_until_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "GSN" VARCHAR(255) not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_GSN_until_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_GSN_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_until_lifespan";

-- Table principale PRESCRIPTIONS_NDC_since_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_since_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "NDC" VARCHAR(25) not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_NDC_since_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_NDC_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_since_lifespan";

-- Table principale PRESCRIPTIONS_NDC_during_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_during_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "NDC" VARCHAR(25) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_NDC_during_created_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table historique PRESCRIPTIONS_NDC_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_during_lifespan";

-- Table principale PRESCRIPTIONS_NDC_until_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_until_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "NDC" VARCHAR(25) not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_NDC_until_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_NDC_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_until_lifespan";

-- Table principale PRESCRIPTIONS_PROD_STRENGTH_since_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_since_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "PROD_STRENGTH" VARCHAR(255) not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_PROD_STRENGTH_since_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_PROD_STRENGTH_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_since_lifespan";

-- Table principale PRESCRIPTIONS_PROD_STRENGTH_during_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_during_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "PROD_STRENGTH" VARCHAR(255) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_PROD_STRENGTH_during_created_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table historique PRESCRIPTIONS_PROD_STRENGTH_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_during_lifespan";

-- Table principale PRESCRIPTIONS_PROD_STRENGTH_until_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_until_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "PROD_STRENGTH" VARCHAR(255) not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_PROD_STRENGTH_until_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_PROD_STRENGTH_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_until_lifespan";

-- Table principale PRESCRIPTIONS_FORM_RX_since_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_since_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORM_RX" VARCHAR(25) not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_FORM_RX_since_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_FORM_RX_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_since_lifespan";

-- Table principale PRESCRIPTIONS_FORM_RX_during_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_during_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORM_RX" VARCHAR(25) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_FORM_RX_during_created_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table historique PRESCRIPTIONS_FORM_RX_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_during_lifespan";

-- Table principale PRESCRIPTIONS_FORM_RX_until_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_until_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORM_RX" VARCHAR(25) not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_FORM_RX_until_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_FORM_RX_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_until_lifespan";

-- Table principale PRESCRIPTIONS_DOSE_VAL_RX_since_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_since_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "DOSE_VAL_RX" VARCHAR(100) not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_DOSE_VAL_RX_since_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_DOSE_VAL_RX_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_since_lifespan";

-- Table principale PRESCRIPTIONS_DOSE_VAL_RX_during_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_during_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "DOSE_VAL_RX" VARCHAR(100) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_DOSE_VAL_RX_during_created_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table historique PRESCRIPTIONS_DOSE_VAL_RX_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_during_lifespan";

-- Table principale PRESCRIPTIONS_DOSE_VAL_RX_until_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_until_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "DOSE_VAL_RX" VARCHAR(100) not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_DOSE_VAL_RX_until_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_DOSE_VAL_RX_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_until_lifespan";

-- Table principale PRESCRIPTIONS_DOSE_UNIT_RX_since_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_since_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "DOSE_UNIT_RX" VARCHAR(50) not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_DOSE_UNIT_RX_since_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_DOSE_UNIT_RX_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_since_lifespan";

-- Table principale PRESCRIPTIONS_DOSE_UNIT_RX_during_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_during_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "DOSE_UNIT_RX" VARCHAR(50) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_DOSE_UNIT_RX_during_created_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table historique PRESCRIPTIONS_DOSE_UNIT_RX_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_during_lifespan";

-- Table principale PRESCRIPTIONS_DOSE_UNIT_RX_until_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_until_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "DOSE_UNIT_RX" VARCHAR(50) not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_DOSE_UNIT_RX_until_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_DOSE_UNIT_RX_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_until_lifespan";

-- Table principale PRESCRIPTIONS_FORM_VAL_DISP_since_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_since_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORM_VAL_DISP" VARCHAR(50) not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_FORM_VAL_DISP_since_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_FORM_VAL_DISP_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_since_lifespan";

-- Table principale PRESCRIPTIONS_FORM_VAL_DISP_during_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_during_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORM_VAL_DISP" VARCHAR(50) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_FORM_VAL_DISP_during_created_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table historique PRESCRIPTIONS_FORM_VAL_DISP_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_during_lifespan";

-- Table principale PRESCRIPTIONS_FORM_VAL_DISP_until_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_until_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORM_VAL_DISP" VARCHAR(50) not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_FORM_VAL_DISP_until_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_FORM_VAL_DISP_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_until_lifespan";

-- Table principale PRESCRIPTIONS_FORM_UNIT_DISP_since_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_since_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORM_UNIT_DISP" VARCHAR(50) not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_FORM_UNIT_DISP_since_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_FORM_UNIT_DISP_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_since_lifespan";

-- Table principale PRESCRIPTIONS_FORM_UNIT_DISP_during_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_during_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORM_UNIT_DISP" VARCHAR(50) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_FORM_UNIT_DISP_during_created_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table historique PRESCRIPTIONS_FORM_UNIT_DISP_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_during_lifespan";

-- Table principale PRESCRIPTIONS_FORM_UNIT_DISP_until_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_until_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "FORM_UNIT_DISP" VARCHAR(50) not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_FORM_UNIT_DISP_until_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_FORM_UNIT_DISP_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_until_lifespan";

-- Table principale PRESCRIPTIONS_DOSES_PER_24_HRS_since_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_since_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "DOSES_PER_24_HRS" REAL not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_DOSES_PER_24_HRS_since_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_DOSES_PER_24_HRS_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_since_lifespan";

-- Table principale PRESCRIPTIONS_DOSES_PER_24_HRS_during_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_during_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "DOSES_PER_24_HRS" REAL not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_DOSES_PER_24_HRS_during_created_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table historique PRESCRIPTIONS_DOSES_PER_24_HRS_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_during_lifespan";

-- Table principale PRESCRIPTIONS_DOSES_PER_24_HRS_until_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_until_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "DOSES_PER_24_HRS" REAL not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_DOSES_PER_24_HRS_until_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_DOSES_PER_24_HRS_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_until_lifespan";

-- Table principale PRESCRIPTIONS_ROUTE_since_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_since_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "ROUTE" VARCHAR(50) not null , 
  "since" "MIMICIV_HOSP@VT@UHF"."VBX_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_ROUTE_since_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_ROUTE_since_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_since_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_since_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_since_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_since_lifespan";

-- Table principale PRESCRIPTIONS_ROUTE_during_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_during_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "ROUTE" VARCHAR(50) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end" TIMESTAMP(12) not null,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end" TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period business_time ("during_start", "during_end"),
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_ROUTE_during_created_cc00" primary key ( "PHARMACY_ID", "DRUG_TYPE", "DRUG", business_time without overlaps)
);

-- Table historique PRESCRIPTIONS_ROUTE_during_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_during_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_during_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_during_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_during_lifespan";

-- Table principale PRESCRIPTIONS_ROUTE_until_created
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_until_created"
(
  "PHARMACY_ID" INTEGER not null , 
  "DRUG_TYPE" VARCHAR(20) not null , 
  "DRUG" VARCHAR(255) not null , 
  "ROUTE" VARCHAR(50) not null , 
  "until" "MIMICIV_HOSP@VT@UHF"."VXE_POINT" not null ,
  "lifespan_start" TIMESTAMP(12) not null generated always as row begin,
  "lifespan_end"   TIMESTAMP(12) not null generated always as row end,
  "ts_id"   TIMESTAMP(12) generated always as transaction start id implicitly hidden,
  period system_time ("lifespan_start", "lifespan_end"),
  constraint "PRESCRIPTIONS_ROUTE_until_created_cc00" primary key ("PHARMACY_ID", "DRUG_TYPE", "DRUG")
);

-- Table historique PRESCRIPTIONS_ROUTE_until_lifespan
create table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_until_lifespan"
like "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_until_created";

alter table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_until_created"
add versioning use history table "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_until_lifespan";

