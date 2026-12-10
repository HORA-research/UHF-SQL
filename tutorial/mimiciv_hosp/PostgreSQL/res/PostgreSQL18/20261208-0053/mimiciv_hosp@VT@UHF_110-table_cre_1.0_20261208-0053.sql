/*
-- =========================================================================== A
Schema     : mimiciv_hosp@VT@UHF
Creation   : 20261208-0053
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : PostgreSQL 18
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create tables
-- =========================================================================== A
*/

-- Table patients_history_created
create table "mimiciv_hosp@VT@UHF"."patients_history_created"
(
  "subject_id" INT4 not null, 
  "valid_time" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint patients_during_created_cc00 primary key ("subject_id", "valid_time" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."patients_history_created" is '  RELPART patients_history_created@VbeTbx
    {subject_id@N INT4, valid_time@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {subject_id, valid_time} 
';

-- Table patients_history_lifespan
create table "mimiciv_hosp@VT@UHF"."patients_history_lifespan"
(
  "subject_id" INT4 not null, 
  "valid_time" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint patients_during_lifespan_cc00 primary key ("subject_id", "lifespan", "valid_time" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."patients_history_lifespan" is '  RELPART patients_history_lifespan@VbeTbe
    {subject_id@N INT4, valid_time@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {subject_id, lifespan, valid_time} 
';

-- Table patients_gender_since_created
create table "mimiciv_hosp@VT@UHF"."patients_gender_since_created"
(
  "subject_id" INT4 not null, 
  "gender" BPCHAR(1) not null, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint patients_gender_since_created_cc00 primary key ("subject_id"));

comment on table "mimiciv_hosp@VT@UHF"."patients_gender_since_created" is '  RELPART patients_gender_since_created@VbxTbx
    {subject_id@N INT4, gender@N BPCHAR(1), since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {subject_id} 
';

-- Table patients_gender_during_created
create table "mimiciv_hosp@VT@UHF"."patients_gender_during_created"
(
  "subject_id" INT4 not null, 
  "gender" BPCHAR(1) not null, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint patients_gender_during_created_cc00 primary key ("subject_id", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."patients_gender_during_created" is '  RELPART patients_gender_during_created@VbeTbx
    {subject_id@N INT4, gender@N BPCHAR(1), during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {subject_id, during} 
';

-- Table patients_gender_until_created
create table "mimiciv_hosp@VT@UHF"."patients_gender_until_created"
(
  "subject_id" INT4 not null, 
  "gender" BPCHAR(1) not null, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint patients_gender_until_created_cc00 primary key ("subject_id"));

comment on table "mimiciv_hosp@VT@UHF"."patients_gender_until_created" is '  RELPART patients_gender_until_created@VxeTbx
    {subject_id@N INT4, gender@N BPCHAR(1), until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {subject_id} 
';

-- Table patients_gender_since_lifespan
create table "mimiciv_hosp@VT@UHF"."patients_gender_since_lifespan"
(
  "subject_id" INT4 not null, 
  "gender" BPCHAR(1) not null, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint patients_gender_since_lifespan_cc00 primary key ("subject_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."patients_gender_since_lifespan" is '  RELPART patients_gender_since_lifespan@VbxTbe
    {subject_id@N INT4, gender@N BPCHAR(1), since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {subject_id, lifespan} 
';

-- Table patients_gender_during_lifespan
create table "mimiciv_hosp@VT@UHF"."patients_gender_during_lifespan"
(
  "subject_id" INT4 not null, 
  "gender" BPCHAR(1) not null, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint patients_gender_during_lifespan_cc00 primary key ("subject_id", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."patients_gender_during_lifespan" is '  RELPART patients_gender_during_lifespan@VbeTbe
    {subject_id@N INT4, gender@N BPCHAR(1), during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {subject_id, lifespan, during} 
';

-- Table patients_gender_until_lifespan
create table "mimiciv_hosp@VT@UHF"."patients_gender_until_lifespan"
(
  "subject_id" INT4 not null, 
  "gender" BPCHAR(1) not null, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint patients_gender_until_lifespan_cc00 primary key ("subject_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."patients_gender_until_lifespan" is '  RELPART patients_gender_until_lifespan@VxeTbe
    {subject_id@N INT4, gender@N BPCHAR(1), until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {subject_id, lifespan} 
';

-- Table patients_anchor_age_since_created
create table "mimiciv_hosp@VT@UHF"."patients_anchor_age_since_created"
(
  "subject_id" INT4 not null, 
  "anchor_age" INT2, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint patients_anchor_age_since_created_cc00 primary key ("subject_id"));

comment on table "mimiciv_hosp@VT@UHF"."patients_anchor_age_since_created" is '  RELPART patients_anchor_age_since_created@VbxTbx
    {subject_id@N INT4, anchor_age@N INT2, since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {subject_id} 
';

-- Table patients_anchor_age_during_created
create table "mimiciv_hosp@VT@UHF"."patients_anchor_age_during_created"
(
  "subject_id" INT4 not null, 
  "anchor_age" INT2, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint patients_anchor_age_during_created_cc00 primary key ("subject_id", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."patients_anchor_age_during_created" is '  RELPART patients_anchor_age_during_created@VbeTbx
    {subject_id@N INT4, anchor_age@N INT2, during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {subject_id, during} 
';

-- Table patients_anchor_age_until_created
create table "mimiciv_hosp@VT@UHF"."patients_anchor_age_until_created"
(
  "subject_id" INT4 not null, 
  "anchor_age" INT2, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint patients_anchor_age_until_created_cc00 primary key ("subject_id"));

comment on table "mimiciv_hosp@VT@UHF"."patients_anchor_age_until_created" is '  RELPART patients_anchor_age_until_created@VxeTbx
    {subject_id@N INT4, anchor_age@N INT2, until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {subject_id} 
';

-- Table patients_anchor_age_since_lifespan
create table "mimiciv_hosp@VT@UHF"."patients_anchor_age_since_lifespan"
(
  "subject_id" INT4 not null, 
  "anchor_age" INT2, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint patients_anchor_age_since_lifespan_cc00 primary key ("subject_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."patients_anchor_age_since_lifespan" is '  RELPART patients_anchor_age_since_lifespan@VbxTbe
    {subject_id@N INT4, anchor_age@N INT2, since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {subject_id, lifespan} 
';

-- Table patients_anchor_age_during_lifespan
create table "mimiciv_hosp@VT@UHF"."patients_anchor_age_during_lifespan"
(
  "subject_id" INT4 not null, 
  "anchor_age" INT2, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint patients_anchor_age_during_lifespan_cc00 primary key ("subject_id", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."patients_anchor_age_during_lifespan" is '  RELPART patients_anchor_age_during_lifespan@VbeTbe
    {subject_id@N INT4, anchor_age@N INT2, during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {subject_id, lifespan, during} 
';

-- Table patients_anchor_age_until_lifespan
create table "mimiciv_hosp@VT@UHF"."patients_anchor_age_until_lifespan"
(
  "subject_id" INT4 not null, 
  "anchor_age" INT2, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint patients_anchor_age_until_lifespan_cc00 primary key ("subject_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."patients_anchor_age_until_lifespan" is '  RELPART patients_anchor_age_until_lifespan@VxeTbe
    {subject_id@N INT4, anchor_age@N INT2, until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {subject_id, lifespan} 
';

-- Table patients_anchor_year_since_created
create table "mimiciv_hosp@VT@UHF"."patients_anchor_year_since_created"
(
  "subject_id" INT4 not null, 
  "anchor_year" INT2 not null, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint patients_anchor_year_since_created_cc00 primary key ("subject_id"));

comment on table "mimiciv_hosp@VT@UHF"."patients_anchor_year_since_created" is '  RELPART patients_anchor_year_since_created@VbxTbx
    {subject_id@N INT4, anchor_year@N INT2, since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {subject_id} 
';

-- Table patients_anchor_year_during_created
create table "mimiciv_hosp@VT@UHF"."patients_anchor_year_during_created"
(
  "subject_id" INT4 not null, 
  "anchor_year" INT2 not null, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint patients_anchor_year_during_created_cc00 primary key ("subject_id", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."patients_anchor_year_during_created" is '  RELPART patients_anchor_year_during_created@VbeTbx
    {subject_id@N INT4, anchor_year@N INT2, during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {subject_id, during} 
';

-- Table patients_anchor_year_until_created
create table "mimiciv_hosp@VT@UHF"."patients_anchor_year_until_created"
(
  "subject_id" INT4 not null, 
  "anchor_year" INT2 not null, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint patients_anchor_year_until_created_cc00 primary key ("subject_id"));

comment on table "mimiciv_hosp@VT@UHF"."patients_anchor_year_until_created" is '  RELPART patients_anchor_year_until_created@VxeTbx
    {subject_id@N INT4, anchor_year@N INT2, until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {subject_id} 
';

-- Table patients_anchor_year_since_lifespan
create table "mimiciv_hosp@VT@UHF"."patients_anchor_year_since_lifespan"
(
  "subject_id" INT4 not null, 
  "anchor_year" INT2 not null, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint patients_anchor_year_since_lifespan_cc00 primary key ("subject_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."patients_anchor_year_since_lifespan" is '  RELPART patients_anchor_year_since_lifespan@VbxTbe
    {subject_id@N INT4, anchor_year@N INT2, since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {subject_id, lifespan} 
';

-- Table patients_anchor_year_during_lifespan
create table "mimiciv_hosp@VT@UHF"."patients_anchor_year_during_lifespan"
(
  "subject_id" INT4 not null, 
  "anchor_year" INT2 not null, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint patients_anchor_year_during_lifespan_cc00 primary key ("subject_id", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."patients_anchor_year_during_lifespan" is '  RELPART patients_anchor_year_during_lifespan@VbeTbe
    {subject_id@N INT4, anchor_year@N INT2, during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {subject_id, lifespan, during} 
';

-- Table patients_anchor_year_until_lifespan
create table "mimiciv_hosp@VT@UHF"."patients_anchor_year_until_lifespan"
(
  "subject_id" INT4 not null, 
  "anchor_year" INT2 not null, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint patients_anchor_year_until_lifespan_cc00 primary key ("subject_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."patients_anchor_year_until_lifespan" is '  RELPART patients_anchor_year_until_lifespan@VxeTbe
    {subject_id@N INT4, anchor_year@N INT2, until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {subject_id, lifespan} 
';

-- Table patients_anchor_year_group_since_created
create table "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_since_created"
(
  "subject_id" INT4 not null, 
  "anchor_year_group" VARCHAR(20) not null, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint patients_anchor_year_group_since_created_cc00 primary key ("subject_id"));

comment on table "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_since_created" is '  RELPART patients_anchor_year_group_since_created@VbxTbx
    {subject_id@N INT4, anchor_year_group@N VARCHAR(20), since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {subject_id} 
';

-- Table patients_anchor_year_group_during_created
create table "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_during_created"
(
  "subject_id" INT4 not null, 
  "anchor_year_group" VARCHAR(20) not null, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint patients_anchor_year_group_during_created_cc00 primary key ("subject_id", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_during_created" is '  RELPART patients_anchor_year_group_during_created@VbeTbx
    {subject_id@N INT4, anchor_year_group@N VARCHAR(20), during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {subject_id, during} 
';

-- Table patients_anchor_year_group_until_created
create table "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_until_created"
(
  "subject_id" INT4 not null, 
  "anchor_year_group" VARCHAR(20) not null, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint patients_anchor_year_group_until_created_cc00 primary key ("subject_id"));

comment on table "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_until_created" is '  RELPART patients_anchor_year_group_until_created@VxeTbx
    {subject_id@N INT4, anchor_year_group@N VARCHAR(20), until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {subject_id} 
';

-- Table patients_anchor_year_group_since_lifespan
create table "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_since_lifespan"
(
  "subject_id" INT4 not null, 
  "anchor_year_group" VARCHAR(20) not null, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint patients_anchor_year_group_since_lifespan_cc00 primary key ("subject_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_since_lifespan" is '  RELPART patients_anchor_year_group_since_lifespan@VbxTbe
    {subject_id@N INT4, anchor_year_group@N VARCHAR(20), since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {subject_id, lifespan} 
';

-- Table patients_anchor_year_group_during_lifespan
create table "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_during_lifespan"
(
  "subject_id" INT4 not null, 
  "anchor_year_group" VARCHAR(20) not null, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint patients_anchor_year_group_during_lifespan_cc00 primary key ("subject_id", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_during_lifespan" is '  RELPART patients_anchor_year_group_during_lifespan@VbeTbe
    {subject_id@N INT4, anchor_year_group@N VARCHAR(20), during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {subject_id, lifespan, during} 
';

-- Table patients_anchor_year_group_until_lifespan
create table "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_until_lifespan"
(
  "subject_id" INT4 not null, 
  "anchor_year_group" VARCHAR(20) not null, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint patients_anchor_year_group_until_lifespan_cc00 primary key ("subject_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_until_lifespan" is '  RELPART patients_anchor_year_group_until_lifespan@VxeTbe
    {subject_id@N INT4, anchor_year_group@N VARCHAR(20), until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {subject_id, lifespan} 
';

-- Table patients_dod_since_created
create table "mimiciv_hosp@VT@UHF"."patients_dod_since_created"
(
  "subject_id" INT4 not null, 
  "dod" DATE, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint patients_dod_since_created_cc00 primary key ("subject_id"));

comment on table "mimiciv_hosp@VT@UHF"."patients_dod_since_created" is '  RELPART patients_dod_since_created@VbxTbx
    {subject_id@N INT4, dod@N DATE, since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {subject_id} 
';

-- Table patients_dod_during_created
create table "mimiciv_hosp@VT@UHF"."patients_dod_during_created"
(
  "subject_id" INT4 not null, 
  "dod" DATE, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint patients_dod_during_created_cc00 primary key ("subject_id", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."patients_dod_during_created" is '  RELPART patients_dod_during_created@VbeTbx
    {subject_id@N INT4, dod@N DATE, during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {subject_id, during} 
';

-- Table patients_dod_until_created
create table "mimiciv_hosp@VT@UHF"."patients_dod_until_created"
(
  "subject_id" INT4 not null, 
  "dod" DATE, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint patients_dod_until_created_cc00 primary key ("subject_id"));

comment on table "mimiciv_hosp@VT@UHF"."patients_dod_until_created" is '  RELPART patients_dod_until_created@VxeTbx
    {subject_id@N INT4, dod@N DATE, until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {subject_id} 
';

-- Table patients_dod_since_lifespan
create table "mimiciv_hosp@VT@UHF"."patients_dod_since_lifespan"
(
  "subject_id" INT4 not null, 
  "dod" DATE, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint patients_dod_since_lifespan_cc00 primary key ("subject_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."patients_dod_since_lifespan" is '  RELPART patients_dod_since_lifespan@VbxTbe
    {subject_id@N INT4, dod@N DATE, since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {subject_id, lifespan} 
';

-- Table patients_dod_during_lifespan
create table "mimiciv_hosp@VT@UHF"."patients_dod_during_lifespan"
(
  "subject_id" INT4 not null, 
  "dod" DATE, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint patients_dod_during_lifespan_cc00 primary key ("subject_id", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."patients_dod_during_lifespan" is '  RELPART patients_dod_during_lifespan@VbeTbe
    {subject_id@N INT4, dod@N DATE, during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {subject_id, lifespan, during} 
';

-- Table patients_dod_until_lifespan
create table "mimiciv_hosp@VT@UHF"."patients_dod_until_lifespan"
(
  "subject_id" INT4 not null, 
  "dod" DATE, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint patients_dod_until_lifespan_cc00 primary key ("subject_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."patients_dod_until_lifespan" is '  RELPART patients_dod_until_lifespan@VxeTbe
    {subject_id@N INT4, dod@N DATE, until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {subject_id, lifespan} 
';

-- Table admissions_history_created
create table "mimiciv_hosp@VT@UHF"."admissions_history_created"
(
  "hadm_id" INT4 not null, 
  "valid_time" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_during_created_cc00 primary key ("hadm_id", "valid_time" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_history_created" is '  RELPART admissions_history_created@VbeTbx
    {hadm_id@N INT4, valid_time@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {hadm_id, valid_time} 
';

-- Table admissions_history_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_history_lifespan"
(
  "hadm_id" INT4 not null, 
  "valid_time" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_during_lifespan_cc00 primary key ("hadm_id", "lifespan", "valid_time" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_history_lifespan" is '  RELPART admissions_history_lifespan@VbeTbe
    {hadm_id@N INT4, valid_time@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan, valid_time} 
';

-- Table admissions_subject_id_since_created
create table "mimiciv_hosp@VT@UHF"."admissions_subject_id_since_created"
(
  "hadm_id" INT4 not null, 
  "subject_id" INT4 not null, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_subject_id_since_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_subject_id_since_created" is '  RELPART admissions_subject_id_since_created@VbxTbx
    {hadm_id@N INT4, subject_id@N INT4, since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_subject_id_during_created
create table "mimiciv_hosp@VT@UHF"."admissions_subject_id_during_created"
(
  "hadm_id" INT4 not null, 
  "subject_id" INT4 not null, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_subject_id_during_created_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_subject_id_during_created" is '  RELPART admissions_subject_id_during_created@VbeTbx
    {hadm_id@N INT4, subject_id@N INT4, during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {hadm_id, during} 
';

-- Table admissions_subject_id_until_created
create table "mimiciv_hosp@VT@UHF"."admissions_subject_id_until_created"
(
  "hadm_id" INT4 not null, 
  "subject_id" INT4 not null, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_subject_id_until_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_subject_id_until_created" is '  RELPART admissions_subject_id_until_created@VxeTbx
    {hadm_id@N INT4, subject_id@N INT4, until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_subject_id_since_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_subject_id_since_lifespan"
(
  "hadm_id" INT4 not null, 
  "subject_id" INT4 not null, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_subject_id_since_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_subject_id_since_lifespan" is '  RELPART admissions_subject_id_since_lifespan@VbxTbe
    {hadm_id@N INT4, subject_id@N INT4, since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_subject_id_during_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_subject_id_during_lifespan"
(
  "hadm_id" INT4 not null, 
  "subject_id" INT4 not null, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_subject_id_during_lifespan_cc00 primary key ("hadm_id", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_subject_id_during_lifespan" is '  RELPART admissions_subject_id_during_lifespan@VbeTbe
    {hadm_id@N INT4, subject_id@N INT4, during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan, during} 
';

-- Table admissions_subject_id_until_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_subject_id_until_lifespan"
(
  "hadm_id" INT4 not null, 
  "subject_id" INT4 not null, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_subject_id_until_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_subject_id_until_lifespan" is '  RELPART admissions_subject_id_until_lifespan@VxeTbe
    {hadm_id@N INT4, subject_id@N INT4, until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_admittime_since_created
create table "mimiciv_hosp@VT@UHF"."admissions_admittime_since_created"
(
  "hadm_id" INT4 not null, 
  "admittime" TIMESTAMP not null, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_admittime_since_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_admittime_since_created" is '  RELPART admissions_admittime_since_created@VbxTbx
    {hadm_id@N INT4, admittime@N TIMESTAMP, since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_admittime_during_created
create table "mimiciv_hosp@VT@UHF"."admissions_admittime_during_created"
(
  "hadm_id" INT4 not null, 
  "admittime" TIMESTAMP not null, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_admittime_during_created_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_admittime_during_created" is '  RELPART admissions_admittime_during_created@VbeTbx
    {hadm_id@N INT4, admittime@N TIMESTAMP, during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {hadm_id, during} 
';

-- Table admissions_admittime_until_created
create table "mimiciv_hosp@VT@UHF"."admissions_admittime_until_created"
(
  "hadm_id" INT4 not null, 
  "admittime" TIMESTAMP not null, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_admittime_until_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_admittime_until_created" is '  RELPART admissions_admittime_until_created@VxeTbx
    {hadm_id@N INT4, admittime@N TIMESTAMP, until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_admittime_since_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_admittime_since_lifespan"
(
  "hadm_id" INT4 not null, 
  "admittime" TIMESTAMP not null, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_admittime_since_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_admittime_since_lifespan" is '  RELPART admissions_admittime_since_lifespan@VbxTbe
    {hadm_id@N INT4, admittime@N TIMESTAMP, since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_admittime_during_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_admittime_during_lifespan"
(
  "hadm_id" INT4 not null, 
  "admittime" TIMESTAMP not null, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_admittime_during_lifespan_cc00 primary key ("hadm_id", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_admittime_during_lifespan" is '  RELPART admissions_admittime_during_lifespan@VbeTbe
    {hadm_id@N INT4, admittime@N TIMESTAMP, during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan, during} 
';

-- Table admissions_admittime_until_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_admittime_until_lifespan"
(
  "hadm_id" INT4 not null, 
  "admittime" TIMESTAMP not null, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_admittime_until_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_admittime_until_lifespan" is '  RELPART admissions_admittime_until_lifespan@VxeTbe
    {hadm_id@N INT4, admittime@N TIMESTAMP, until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_dischtime_since_created
create table "mimiciv_hosp@VT@UHF"."admissions_dischtime_since_created"
(
  "hadm_id" INT4 not null, 
  "dischtime" TIMESTAMP, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_dischtime_since_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_dischtime_since_created" is '  RELPART admissions_dischtime_since_created@VbxTbx
    {hadm_id@N INT4, dischtime@N TIMESTAMP, since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_dischtime_during_created
create table "mimiciv_hosp@VT@UHF"."admissions_dischtime_during_created"
(
  "hadm_id" INT4 not null, 
  "dischtime" TIMESTAMP, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_dischtime_during_created_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_dischtime_during_created" is '  RELPART admissions_dischtime_during_created@VbeTbx
    {hadm_id@N INT4, dischtime@N TIMESTAMP, during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {hadm_id, during} 
';

-- Table admissions_dischtime_until_created
create table "mimiciv_hosp@VT@UHF"."admissions_dischtime_until_created"
(
  "hadm_id" INT4 not null, 
  "dischtime" TIMESTAMP, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_dischtime_until_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_dischtime_until_created" is '  RELPART admissions_dischtime_until_created@VxeTbx
    {hadm_id@N INT4, dischtime@N TIMESTAMP, until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_dischtime_since_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_dischtime_since_lifespan"
(
  "hadm_id" INT4 not null, 
  "dischtime" TIMESTAMP, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_dischtime_since_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_dischtime_since_lifespan" is '  RELPART admissions_dischtime_since_lifespan@VbxTbe
    {hadm_id@N INT4, dischtime@N TIMESTAMP, since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_dischtime_during_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_dischtime_during_lifespan"
(
  "hadm_id" INT4 not null, 
  "dischtime" TIMESTAMP, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_dischtime_during_lifespan_cc00 primary key ("hadm_id", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_dischtime_during_lifespan" is '  RELPART admissions_dischtime_during_lifespan@VbeTbe
    {hadm_id@N INT4, dischtime@N TIMESTAMP, during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan, during} 
';

-- Table admissions_dischtime_until_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_dischtime_until_lifespan"
(
  "hadm_id" INT4 not null, 
  "dischtime" TIMESTAMP, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_dischtime_until_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_dischtime_until_lifespan" is '  RELPART admissions_dischtime_until_lifespan@VxeTbe
    {hadm_id@N INT4, dischtime@N TIMESTAMP, until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_deathtime_since_created
create table "mimiciv_hosp@VT@UHF"."admissions_deathtime_since_created"
(
  "hadm_id" INT4 not null, 
  "deathtime" TIMESTAMP, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_deathtime_since_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_deathtime_since_created" is '  RELPART admissions_deathtime_since_created@VbxTbx
    {hadm_id@N INT4, deathtime@N TIMESTAMP, since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_deathtime_during_created
create table "mimiciv_hosp@VT@UHF"."admissions_deathtime_during_created"
(
  "hadm_id" INT4 not null, 
  "deathtime" TIMESTAMP, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_deathtime_during_created_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_deathtime_during_created" is '  RELPART admissions_deathtime_during_created@VbeTbx
    {hadm_id@N INT4, deathtime@N TIMESTAMP, during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {hadm_id, during} 
';

-- Table admissions_deathtime_until_created
create table "mimiciv_hosp@VT@UHF"."admissions_deathtime_until_created"
(
  "hadm_id" INT4 not null, 
  "deathtime" TIMESTAMP, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_deathtime_until_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_deathtime_until_created" is '  RELPART admissions_deathtime_until_created@VxeTbx
    {hadm_id@N INT4, deathtime@N TIMESTAMP, until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_deathtime_since_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_deathtime_since_lifespan"
(
  "hadm_id" INT4 not null, 
  "deathtime" TIMESTAMP, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_deathtime_since_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_deathtime_since_lifespan" is '  RELPART admissions_deathtime_since_lifespan@VbxTbe
    {hadm_id@N INT4, deathtime@N TIMESTAMP, since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_deathtime_during_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_deathtime_during_lifespan"
(
  "hadm_id" INT4 not null, 
  "deathtime" TIMESTAMP, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_deathtime_during_lifespan_cc00 primary key ("hadm_id", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_deathtime_during_lifespan" is '  RELPART admissions_deathtime_during_lifespan@VbeTbe
    {hadm_id@N INT4, deathtime@N TIMESTAMP, during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan, during} 
';

-- Table admissions_deathtime_until_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_deathtime_until_lifespan"
(
  "hadm_id" INT4 not null, 
  "deathtime" TIMESTAMP, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_deathtime_until_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_deathtime_until_lifespan" is '  RELPART admissions_deathtime_until_lifespan@VxeTbe
    {hadm_id@N INT4, deathtime@N TIMESTAMP, until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_admission_type_since_created
create table "mimiciv_hosp@VT@UHF"."admissions_admission_type_since_created"
(
  "hadm_id" INT4 not null, 
  "admission_type" VARCHAR(40) not null, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_admission_type_since_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_admission_type_since_created" is '  RELPART admissions_admission_type_since_created@VbxTbx
    {hadm_id@N INT4, admission_type@N VARCHAR(40), since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_admission_type_during_created
create table "mimiciv_hosp@VT@UHF"."admissions_admission_type_during_created"
(
  "hadm_id" INT4 not null, 
  "admission_type" VARCHAR(40) not null, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_admission_type_during_created_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_admission_type_during_created" is '  RELPART admissions_admission_type_during_created@VbeTbx
    {hadm_id@N INT4, admission_type@N VARCHAR(40), during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {hadm_id, during} 
';

-- Table admissions_admission_type_until_created
create table "mimiciv_hosp@VT@UHF"."admissions_admission_type_until_created"
(
  "hadm_id" INT4 not null, 
  "admission_type" VARCHAR(40) not null, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_admission_type_until_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_admission_type_until_created" is '  RELPART admissions_admission_type_until_created@VxeTbx
    {hadm_id@N INT4, admission_type@N VARCHAR(40), until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_admission_type_since_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_admission_type_since_lifespan"
(
  "hadm_id" INT4 not null, 
  "admission_type" VARCHAR(40) not null, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_admission_type_since_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_admission_type_since_lifespan" is '  RELPART admissions_admission_type_since_lifespan@VbxTbe
    {hadm_id@N INT4, admission_type@N VARCHAR(40), since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_admission_type_during_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_admission_type_during_lifespan"
(
  "hadm_id" INT4 not null, 
  "admission_type" VARCHAR(40) not null, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_admission_type_during_lifespan_cc00 primary key ("hadm_id", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_admission_type_during_lifespan" is '  RELPART admissions_admission_type_during_lifespan@VbeTbe
    {hadm_id@N INT4, admission_type@N VARCHAR(40), during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan, during} 
';

-- Table admissions_admission_type_until_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_admission_type_until_lifespan"
(
  "hadm_id" INT4 not null, 
  "admission_type" VARCHAR(40) not null, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_admission_type_until_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_admission_type_until_lifespan" is '  RELPART admissions_admission_type_until_lifespan@VxeTbe
    {hadm_id@N INT4, admission_type@N VARCHAR(40), until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_admit_provider_id_since_created
create table "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_since_created"
(
  "hadm_id" INT4 not null, 
  "admit_provider_id" VARCHAR(10), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_admit_provider_id_since_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_since_created" is '  RELPART admissions_admit_provider_id_since_created@VbxTbx
    {hadm_id@N INT4, admit_provider_id@N VARCHAR(10), since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_admit_provider_id_during_created
create table "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_during_created"
(
  "hadm_id" INT4 not null, 
  "admit_provider_id" VARCHAR(10), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_admit_provider_id_during_created_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_during_created" is '  RELPART admissions_admit_provider_id_during_created@VbeTbx
    {hadm_id@N INT4, admit_provider_id@N VARCHAR(10), during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {hadm_id, during} 
';

-- Table admissions_admit_provider_id_until_created
create table "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_until_created"
(
  "hadm_id" INT4 not null, 
  "admit_provider_id" VARCHAR(10), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_admit_provider_id_until_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_until_created" is '  RELPART admissions_admit_provider_id_until_created@VxeTbx
    {hadm_id@N INT4, admit_provider_id@N VARCHAR(10), until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_admit_provider_id_since_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_since_lifespan"
(
  "hadm_id" INT4 not null, 
  "admit_provider_id" VARCHAR(10), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_admit_provider_id_since_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_since_lifespan" is '  RELPART admissions_admit_provider_id_since_lifespan@VbxTbe
    {hadm_id@N INT4, admit_provider_id@N VARCHAR(10), since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_admit_provider_id_during_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_during_lifespan"
(
  "hadm_id" INT4 not null, 
  "admit_provider_id" VARCHAR(10), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_admit_provider_id_during_lifespan_cc00 primary key ("hadm_id", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_during_lifespan" is '  RELPART admissions_admit_provider_id_during_lifespan@VbeTbe
    {hadm_id@N INT4, admit_provider_id@N VARCHAR(10), during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan, during} 
';

-- Table admissions_admit_provider_id_until_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_until_lifespan"
(
  "hadm_id" INT4 not null, 
  "admit_provider_id" VARCHAR(10), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_admit_provider_id_until_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_until_lifespan" is '  RELPART admissions_admit_provider_id_until_lifespan@VxeTbe
    {hadm_id@N INT4, admit_provider_id@N VARCHAR(10), until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_admission_location_since_created
create table "mimiciv_hosp@VT@UHF"."admissions_admission_location_since_created"
(
  "hadm_id" INT4 not null, 
  "admission_location" VARCHAR(60), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_admission_location_since_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_admission_location_since_created" is '  RELPART admissions_admission_location_since_created@VbxTbx
    {hadm_id@N INT4, admission_location@N VARCHAR(60), since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_admission_location_during_created
create table "mimiciv_hosp@VT@UHF"."admissions_admission_location_during_created"
(
  "hadm_id" INT4 not null, 
  "admission_location" VARCHAR(60), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_admission_location_during_created_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_admission_location_during_created" is '  RELPART admissions_admission_location_during_created@VbeTbx
    {hadm_id@N INT4, admission_location@N VARCHAR(60), during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {hadm_id, during} 
';

-- Table admissions_admission_location_until_created
create table "mimiciv_hosp@VT@UHF"."admissions_admission_location_until_created"
(
  "hadm_id" INT4 not null, 
  "admission_location" VARCHAR(60), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_admission_location_until_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_admission_location_until_created" is '  RELPART admissions_admission_location_until_created@VxeTbx
    {hadm_id@N INT4, admission_location@N VARCHAR(60), until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_admission_location_since_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_admission_location_since_lifespan"
(
  "hadm_id" INT4 not null, 
  "admission_location" VARCHAR(60), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_admission_location_since_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_admission_location_since_lifespan" is '  RELPART admissions_admission_location_since_lifespan@VbxTbe
    {hadm_id@N INT4, admission_location@N VARCHAR(60), since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_admission_location_during_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_admission_location_during_lifespan"
(
  "hadm_id" INT4 not null, 
  "admission_location" VARCHAR(60), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_admission_location_during_lifespan_cc00 primary key ("hadm_id", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_admission_location_during_lifespan" is '  RELPART admissions_admission_location_during_lifespan@VbeTbe
    {hadm_id@N INT4, admission_location@N VARCHAR(60), during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan, during} 
';

-- Table admissions_admission_location_until_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_admission_location_until_lifespan"
(
  "hadm_id" INT4 not null, 
  "admission_location" VARCHAR(60), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_admission_location_until_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_admission_location_until_lifespan" is '  RELPART admissions_admission_location_until_lifespan@VxeTbe
    {hadm_id@N INT4, admission_location@N VARCHAR(60), until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_discharge_location_since_created
create table "mimiciv_hosp@VT@UHF"."admissions_discharge_location_since_created"
(
  "hadm_id" INT4 not null, 
  "discharge_location" VARCHAR(60), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_discharge_location_since_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_discharge_location_since_created" is '  RELPART admissions_discharge_location_since_created@VbxTbx
    {hadm_id@N INT4, discharge_location@N VARCHAR(60), since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_discharge_location_during_created
create table "mimiciv_hosp@VT@UHF"."admissions_discharge_location_during_created"
(
  "hadm_id" INT4 not null, 
  "discharge_location" VARCHAR(60), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_discharge_location_during_created_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_discharge_location_during_created" is '  RELPART admissions_discharge_location_during_created@VbeTbx
    {hadm_id@N INT4, discharge_location@N VARCHAR(60), during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {hadm_id, during} 
';

-- Table admissions_discharge_location_until_created
create table "mimiciv_hosp@VT@UHF"."admissions_discharge_location_until_created"
(
  "hadm_id" INT4 not null, 
  "discharge_location" VARCHAR(60), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_discharge_location_until_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_discharge_location_until_created" is '  RELPART admissions_discharge_location_until_created@VxeTbx
    {hadm_id@N INT4, discharge_location@N VARCHAR(60), until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_discharge_location_since_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_discharge_location_since_lifespan"
(
  "hadm_id" INT4 not null, 
  "discharge_location" VARCHAR(60), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_discharge_location_since_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_discharge_location_since_lifespan" is '  RELPART admissions_discharge_location_since_lifespan@VbxTbe
    {hadm_id@N INT4, discharge_location@N VARCHAR(60), since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_discharge_location_during_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_discharge_location_during_lifespan"
(
  "hadm_id" INT4 not null, 
  "discharge_location" VARCHAR(60), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_discharge_location_during_lifespan_cc00 primary key ("hadm_id", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_discharge_location_during_lifespan" is '  RELPART admissions_discharge_location_during_lifespan@VbeTbe
    {hadm_id@N INT4, discharge_location@N VARCHAR(60), during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan, during} 
';

-- Table admissions_discharge_location_until_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_discharge_location_until_lifespan"
(
  "hadm_id" INT4 not null, 
  "discharge_location" VARCHAR(60), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_discharge_location_until_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_discharge_location_until_lifespan" is '  RELPART admissions_discharge_location_until_lifespan@VxeTbe
    {hadm_id@N INT4, discharge_location@N VARCHAR(60), until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_insurance_since_created
create table "mimiciv_hosp@VT@UHF"."admissions_insurance_since_created"
(
  "hadm_id" INT4 not null, 
  "insurance" VARCHAR(255), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_insurance_since_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_insurance_since_created" is '  RELPART admissions_insurance_since_created@VbxTbx
    {hadm_id@N INT4, insurance@N VARCHAR(255), since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_insurance_during_created
create table "mimiciv_hosp@VT@UHF"."admissions_insurance_during_created"
(
  "hadm_id" INT4 not null, 
  "insurance" VARCHAR(255), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_insurance_during_created_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_insurance_during_created" is '  RELPART admissions_insurance_during_created@VbeTbx
    {hadm_id@N INT4, insurance@N VARCHAR(255), during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {hadm_id, during} 
';

-- Table admissions_insurance_until_created
create table "mimiciv_hosp@VT@UHF"."admissions_insurance_until_created"
(
  "hadm_id" INT4 not null, 
  "insurance" VARCHAR(255), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_insurance_until_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_insurance_until_created" is '  RELPART admissions_insurance_until_created@VxeTbx
    {hadm_id@N INT4, insurance@N VARCHAR(255), until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_insurance_since_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_insurance_since_lifespan"
(
  "hadm_id" INT4 not null, 
  "insurance" VARCHAR(255), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_insurance_since_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_insurance_since_lifespan" is '  RELPART admissions_insurance_since_lifespan@VbxTbe
    {hadm_id@N INT4, insurance@N VARCHAR(255), since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_insurance_during_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_insurance_during_lifespan"
(
  "hadm_id" INT4 not null, 
  "insurance" VARCHAR(255), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_insurance_during_lifespan_cc00 primary key ("hadm_id", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_insurance_during_lifespan" is '  RELPART admissions_insurance_during_lifespan@VbeTbe
    {hadm_id@N INT4, insurance@N VARCHAR(255), during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan, during} 
';

-- Table admissions_insurance_until_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_insurance_until_lifespan"
(
  "hadm_id" INT4 not null, 
  "insurance" VARCHAR(255), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_insurance_until_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_insurance_until_lifespan" is '  RELPART admissions_insurance_until_lifespan@VxeTbe
    {hadm_id@N INT4, insurance@N VARCHAR(255), until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_language_since_created
create table "mimiciv_hosp@VT@UHF"."admissions_language_since_created"
(
  "hadm_id" INT4 not null, 
  "language" VARCHAR(25), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_language_since_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_language_since_created" is '  RELPART admissions_language_since_created@VbxTbx
    {hadm_id@N INT4, language@N VARCHAR(25), since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_language_during_created
create table "mimiciv_hosp@VT@UHF"."admissions_language_during_created"
(
  "hadm_id" INT4 not null, 
  "language" VARCHAR(25), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_language_during_created_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_language_during_created" is '  RELPART admissions_language_during_created@VbeTbx
    {hadm_id@N INT4, language@N VARCHAR(25), during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {hadm_id, during} 
';

-- Table admissions_language_until_created
create table "mimiciv_hosp@VT@UHF"."admissions_language_until_created"
(
  "hadm_id" INT4 not null, 
  "language" VARCHAR(25), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_language_until_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_language_until_created" is '  RELPART admissions_language_until_created@VxeTbx
    {hadm_id@N INT4, language@N VARCHAR(25), until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_language_since_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_language_since_lifespan"
(
  "hadm_id" INT4 not null, 
  "language" VARCHAR(25), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_language_since_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_language_since_lifespan" is '  RELPART admissions_language_since_lifespan@VbxTbe
    {hadm_id@N INT4, language@N VARCHAR(25), since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_language_during_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_language_during_lifespan"
(
  "hadm_id" INT4 not null, 
  "language" VARCHAR(25), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_language_during_lifespan_cc00 primary key ("hadm_id", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_language_during_lifespan" is '  RELPART admissions_language_during_lifespan@VbeTbe
    {hadm_id@N INT4, language@N VARCHAR(25), during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan, during} 
';

-- Table admissions_language_until_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_language_until_lifespan"
(
  "hadm_id" INT4 not null, 
  "language" VARCHAR(25), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_language_until_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_language_until_lifespan" is '  RELPART admissions_language_until_lifespan@VxeTbe
    {hadm_id@N INT4, language@N VARCHAR(25), until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_marital_status_since_created
create table "mimiciv_hosp@VT@UHF"."admissions_marital_status_since_created"
(
  "hadm_id" INT4 not null, 
  "marital_status" VARCHAR(30), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_marital_status_since_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_marital_status_since_created" is '  RELPART admissions_marital_status_since_created@VbxTbx
    {hadm_id@N INT4, marital_status@N VARCHAR(30), since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_marital_status_during_created
create table "mimiciv_hosp@VT@UHF"."admissions_marital_status_during_created"
(
  "hadm_id" INT4 not null, 
  "marital_status" VARCHAR(30), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_marital_status_during_created_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_marital_status_during_created" is '  RELPART admissions_marital_status_during_created@VbeTbx
    {hadm_id@N INT4, marital_status@N VARCHAR(30), during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {hadm_id, during} 
';

-- Table admissions_marital_status_until_created
create table "mimiciv_hosp@VT@UHF"."admissions_marital_status_until_created"
(
  "hadm_id" INT4 not null, 
  "marital_status" VARCHAR(30), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_marital_status_until_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_marital_status_until_created" is '  RELPART admissions_marital_status_until_created@VxeTbx
    {hadm_id@N INT4, marital_status@N VARCHAR(30), until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_marital_status_since_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_marital_status_since_lifespan"
(
  "hadm_id" INT4 not null, 
  "marital_status" VARCHAR(30), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_marital_status_since_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_marital_status_since_lifespan" is '  RELPART admissions_marital_status_since_lifespan@VbxTbe
    {hadm_id@N INT4, marital_status@N VARCHAR(30), since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_marital_status_during_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_marital_status_during_lifespan"
(
  "hadm_id" INT4 not null, 
  "marital_status" VARCHAR(30), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_marital_status_during_lifespan_cc00 primary key ("hadm_id", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_marital_status_during_lifespan" is '  RELPART admissions_marital_status_during_lifespan@VbeTbe
    {hadm_id@N INT4, marital_status@N VARCHAR(30), during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan, during} 
';

-- Table admissions_marital_status_until_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_marital_status_until_lifespan"
(
  "hadm_id" INT4 not null, 
  "marital_status" VARCHAR(30), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_marital_status_until_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_marital_status_until_lifespan" is '  RELPART admissions_marital_status_until_lifespan@VxeTbe
    {hadm_id@N INT4, marital_status@N VARCHAR(30), until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_race_since_created
create table "mimiciv_hosp@VT@UHF"."admissions_race_since_created"
(
  "hadm_id" INT4 not null, 
  "race" VARCHAR(80), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_race_since_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_race_since_created" is '  RELPART admissions_race_since_created@VbxTbx
    {hadm_id@N INT4, race@N VARCHAR(80), since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_race_during_created
create table "mimiciv_hosp@VT@UHF"."admissions_race_during_created"
(
  "hadm_id" INT4 not null, 
  "race" VARCHAR(80), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_race_during_created_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_race_during_created" is '  RELPART admissions_race_during_created@VbeTbx
    {hadm_id@N INT4, race@N VARCHAR(80), during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {hadm_id, during} 
';

-- Table admissions_race_until_created
create table "mimiciv_hosp@VT@UHF"."admissions_race_until_created"
(
  "hadm_id" INT4 not null, 
  "race" VARCHAR(80), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_race_until_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_race_until_created" is '  RELPART admissions_race_until_created@VxeTbx
    {hadm_id@N INT4, race@N VARCHAR(80), until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_race_since_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_race_since_lifespan"
(
  "hadm_id" INT4 not null, 
  "race" VARCHAR(80), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_race_since_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_race_since_lifespan" is '  RELPART admissions_race_since_lifespan@VbxTbe
    {hadm_id@N INT4, race@N VARCHAR(80), since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_race_during_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_race_during_lifespan"
(
  "hadm_id" INT4 not null, 
  "race" VARCHAR(80), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_race_during_lifespan_cc00 primary key ("hadm_id", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_race_during_lifespan" is '  RELPART admissions_race_during_lifespan@VbeTbe
    {hadm_id@N INT4, race@N VARCHAR(80), during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan, during} 
';

-- Table admissions_race_until_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_race_until_lifespan"
(
  "hadm_id" INT4 not null, 
  "race" VARCHAR(80), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_race_until_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_race_until_lifespan" is '  RELPART admissions_race_until_lifespan@VxeTbe
    {hadm_id@N INT4, race@N VARCHAR(80), until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_edregtime_since_created
create table "mimiciv_hosp@VT@UHF"."admissions_edregtime_since_created"
(
  "hadm_id" INT4 not null, 
  "edregtime" TIMESTAMP, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_edregtime_since_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_edregtime_since_created" is '  RELPART admissions_edregtime_since_created@VbxTbx
    {hadm_id@N INT4, edregtime@N TIMESTAMP, since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_edregtime_during_created
create table "mimiciv_hosp@VT@UHF"."admissions_edregtime_during_created"
(
  "hadm_id" INT4 not null, 
  "edregtime" TIMESTAMP, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_edregtime_during_created_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_edregtime_during_created" is '  RELPART admissions_edregtime_during_created@VbeTbx
    {hadm_id@N INT4, edregtime@N TIMESTAMP, during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {hadm_id, during} 
';

-- Table admissions_edregtime_until_created
create table "mimiciv_hosp@VT@UHF"."admissions_edregtime_until_created"
(
  "hadm_id" INT4 not null, 
  "edregtime" TIMESTAMP, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_edregtime_until_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_edregtime_until_created" is '  RELPART admissions_edregtime_until_created@VxeTbx
    {hadm_id@N INT4, edregtime@N TIMESTAMP, until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_edregtime_since_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_edregtime_since_lifespan"
(
  "hadm_id" INT4 not null, 
  "edregtime" TIMESTAMP, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_edregtime_since_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_edregtime_since_lifespan" is '  RELPART admissions_edregtime_since_lifespan@VbxTbe
    {hadm_id@N INT4, edregtime@N TIMESTAMP, since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_edregtime_during_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_edregtime_during_lifespan"
(
  "hadm_id" INT4 not null, 
  "edregtime" TIMESTAMP, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_edregtime_during_lifespan_cc00 primary key ("hadm_id", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_edregtime_during_lifespan" is '  RELPART admissions_edregtime_during_lifespan@VbeTbe
    {hadm_id@N INT4, edregtime@N TIMESTAMP, during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan, during} 
';

-- Table admissions_edregtime_until_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_edregtime_until_lifespan"
(
  "hadm_id" INT4 not null, 
  "edregtime" TIMESTAMP, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_edregtime_until_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_edregtime_until_lifespan" is '  RELPART admissions_edregtime_until_lifespan@VxeTbe
    {hadm_id@N INT4, edregtime@N TIMESTAMP, until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_edouttime_since_created
create table "mimiciv_hosp@VT@UHF"."admissions_edouttime_since_created"
(
  "hadm_id" INT4 not null, 
  "edouttime" TIMESTAMP, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_edouttime_since_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_edouttime_since_created" is '  RELPART admissions_edouttime_since_created@VbxTbx
    {hadm_id@N INT4, edouttime@N TIMESTAMP, since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_edouttime_during_created
create table "mimiciv_hosp@VT@UHF"."admissions_edouttime_during_created"
(
  "hadm_id" INT4 not null, 
  "edouttime" TIMESTAMP, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_edouttime_during_created_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_edouttime_during_created" is '  RELPART admissions_edouttime_during_created@VbeTbx
    {hadm_id@N INT4, edouttime@N TIMESTAMP, during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {hadm_id, during} 
';

-- Table admissions_edouttime_until_created
create table "mimiciv_hosp@VT@UHF"."admissions_edouttime_until_created"
(
  "hadm_id" INT4 not null, 
  "edouttime" TIMESTAMP, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_edouttime_until_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_edouttime_until_created" is '  RELPART admissions_edouttime_until_created@VxeTbx
    {hadm_id@N INT4, edouttime@N TIMESTAMP, until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_edouttime_since_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_edouttime_since_lifespan"
(
  "hadm_id" INT4 not null, 
  "edouttime" TIMESTAMP, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_edouttime_since_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_edouttime_since_lifespan" is '  RELPART admissions_edouttime_since_lifespan@VbxTbe
    {hadm_id@N INT4, edouttime@N TIMESTAMP, since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_edouttime_during_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_edouttime_during_lifespan"
(
  "hadm_id" INT4 not null, 
  "edouttime" TIMESTAMP, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_edouttime_during_lifespan_cc00 primary key ("hadm_id", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_edouttime_during_lifespan" is '  RELPART admissions_edouttime_during_lifespan@VbeTbe
    {hadm_id@N INT4, edouttime@N TIMESTAMP, during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan, during} 
';

-- Table admissions_edouttime_until_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_edouttime_until_lifespan"
(
  "hadm_id" INT4 not null, 
  "edouttime" TIMESTAMP, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_edouttime_until_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_edouttime_until_lifespan" is '  RELPART admissions_edouttime_until_lifespan@VxeTbe
    {hadm_id@N INT4, edouttime@N TIMESTAMP, until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_hospital_expire_flag_since_created
create table "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_since_created"
(
  "hadm_id" INT4 not null, 
  "hospital_expire_flag" INT2, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_hospital_expire_flag_since_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_since_created" is '  RELPART admissions_hospital_expire_flag_since_created@VbxTbx
    {hadm_id@N INT4, hospital_expire_flag@N INT2, since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_hospital_expire_flag_during_created
create table "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_during_created"
(
  "hadm_id" INT4 not null, 
  "hospital_expire_flag" INT2, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_hospital_expire_flag_during_created_cc00 primary key ("hadm_id", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_during_created" is '  RELPART admissions_hospital_expire_flag_during_created@VbeTbx
    {hadm_id@N INT4, hospital_expire_flag@N INT2, during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {hadm_id, during} 
';

-- Table admissions_hospital_expire_flag_until_created
create table "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_until_created"
(
  "hadm_id" INT4 not null, 
  "hospital_expire_flag" INT2, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint admissions_hospital_expire_flag_until_created_cc00 primary key ("hadm_id"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_until_created" is '  RELPART admissions_hospital_expire_flag_until_created@VxeTbx
    {hadm_id@N INT4, hospital_expire_flag@N INT2, until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {hadm_id} 
';

-- Table admissions_hospital_expire_flag_since_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_since_lifespan"
(
  "hadm_id" INT4 not null, 
  "hospital_expire_flag" INT2, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_hospital_expire_flag_since_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_since_lifespan" is '  RELPART admissions_hospital_expire_flag_since_lifespan@VbxTbe
    {hadm_id@N INT4, hospital_expire_flag@N INT2, since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table admissions_hospital_expire_flag_during_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_during_lifespan"
(
  "hadm_id" INT4 not null, 
  "hospital_expire_flag" INT2, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_hospital_expire_flag_during_lifespan_cc00 primary key ("hadm_id", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_during_lifespan" is '  RELPART admissions_hospital_expire_flag_during_lifespan@VbeTbe
    {hadm_id@N INT4, hospital_expire_flag@N INT2, during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan, during} 
';

-- Table admissions_hospital_expire_flag_until_lifespan
create table "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_until_lifespan"
(
  "hadm_id" INT4 not null, 
  "hospital_expire_flag" INT2, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint admissions_hospital_expire_flag_until_lifespan_cc00 primary key ("hadm_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_until_lifespan" is '  RELPART admissions_hospital_expire_flag_until_lifespan@VxeTbe
    {hadm_id@N INT4, hospital_expire_flag@N INT2, until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {hadm_id, lifespan} 
';

-- Table transfers_history_created
create table "mimiciv_hosp@VT@UHF"."transfers_history_created"
(
  "transfer_id" INT4 not null, 
  "valid_time" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint transfers_during_created_cc00 primary key ("transfer_id", "valid_time" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."transfers_history_created" is '  RELPART transfers_history_created@VbeTbx
    {transfer_id@N INT4, valid_time@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {transfer_id, valid_time} 
';

-- Table transfers_history_lifespan
create table "mimiciv_hosp@VT@UHF"."transfers_history_lifespan"
(
  "transfer_id" INT4 not null, 
  "valid_time" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint transfers_during_lifespan_cc00 primary key ("transfer_id", "lifespan", "valid_time" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."transfers_history_lifespan" is '  RELPART transfers_history_lifespan@VbeTbe
    {transfer_id@N INT4, valid_time@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {transfer_id, lifespan, valid_time} 
';

-- Table transfers_subject_id_since_created
create table "mimiciv_hosp@VT@UHF"."transfers_subject_id_since_created"
(
  "transfer_id" INT4 not null, 
  "subject_id" INT4 not null, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint transfers_subject_id_since_created_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@VT@UHF"."transfers_subject_id_since_created" is '  RELPART transfers_subject_id_since_created@VbxTbx
    {transfer_id@N INT4, subject_id@N INT4, since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {transfer_id} 
';

-- Table transfers_subject_id_during_created
create table "mimiciv_hosp@VT@UHF"."transfers_subject_id_during_created"
(
  "transfer_id" INT4 not null, 
  "subject_id" INT4 not null, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint transfers_subject_id_during_created_cc00 primary key ("transfer_id", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."transfers_subject_id_during_created" is '  RELPART transfers_subject_id_during_created@VbeTbx
    {transfer_id@N INT4, subject_id@N INT4, during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {transfer_id, during} 
';

-- Table transfers_subject_id_until_created
create table "mimiciv_hosp@VT@UHF"."transfers_subject_id_until_created"
(
  "transfer_id" INT4 not null, 
  "subject_id" INT4 not null, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint transfers_subject_id_until_created_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@VT@UHF"."transfers_subject_id_until_created" is '  RELPART transfers_subject_id_until_created@VxeTbx
    {transfer_id@N INT4, subject_id@N INT4, until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {transfer_id} 
';

-- Table transfers_subject_id_since_lifespan
create table "mimiciv_hosp@VT@UHF"."transfers_subject_id_since_lifespan"
(
  "transfer_id" INT4 not null, 
  "subject_id" INT4 not null, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint transfers_subject_id_since_lifespan_cc00 primary key ("transfer_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."transfers_subject_id_since_lifespan" is '  RELPART transfers_subject_id_since_lifespan@VbxTbe
    {transfer_id@N INT4, subject_id@N INT4, since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {transfer_id, lifespan} 
';

-- Table transfers_subject_id_during_lifespan
create table "mimiciv_hosp@VT@UHF"."transfers_subject_id_during_lifespan"
(
  "transfer_id" INT4 not null, 
  "subject_id" INT4 not null, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint transfers_subject_id_during_lifespan_cc00 primary key ("transfer_id", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."transfers_subject_id_during_lifespan" is '  RELPART transfers_subject_id_during_lifespan@VbeTbe
    {transfer_id@N INT4, subject_id@N INT4, during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {transfer_id, lifespan, during} 
';

-- Table transfers_subject_id_until_lifespan
create table "mimiciv_hosp@VT@UHF"."transfers_subject_id_until_lifespan"
(
  "transfer_id" INT4 not null, 
  "subject_id" INT4 not null, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint transfers_subject_id_until_lifespan_cc00 primary key ("transfer_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."transfers_subject_id_until_lifespan" is '  RELPART transfers_subject_id_until_lifespan@VxeTbe
    {transfer_id@N INT4, subject_id@N INT4, until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {transfer_id, lifespan} 
';

-- Table transfers_hadm_id_since_created
create table "mimiciv_hosp@VT@UHF"."transfers_hadm_id_since_created"
(
  "transfer_id" INT4 not null, 
  "hadm_id" INT4, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint transfers_hadm_id_since_created_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@VT@UHF"."transfers_hadm_id_since_created" is '  RELPART transfers_hadm_id_since_created@VbxTbx
    {transfer_id@N INT4, hadm_id@N INT4, since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {transfer_id} 
';

-- Table transfers_hadm_id_during_created
create table "mimiciv_hosp@VT@UHF"."transfers_hadm_id_during_created"
(
  "transfer_id" INT4 not null, 
  "hadm_id" INT4, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint transfers_hadm_id_during_created_cc00 primary key ("transfer_id", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."transfers_hadm_id_during_created" is '  RELPART transfers_hadm_id_during_created@VbeTbx
    {transfer_id@N INT4, hadm_id@N INT4, during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {transfer_id, during} 
';

-- Table transfers_hadm_id_until_created
create table "mimiciv_hosp@VT@UHF"."transfers_hadm_id_until_created"
(
  "transfer_id" INT4 not null, 
  "hadm_id" INT4, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint transfers_hadm_id_until_created_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@VT@UHF"."transfers_hadm_id_until_created" is '  RELPART transfers_hadm_id_until_created@VxeTbx
    {transfer_id@N INT4, hadm_id@N INT4, until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {transfer_id} 
';

-- Table transfers_hadm_id_since_lifespan
create table "mimiciv_hosp@VT@UHF"."transfers_hadm_id_since_lifespan"
(
  "transfer_id" INT4 not null, 
  "hadm_id" INT4, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint transfers_hadm_id_since_lifespan_cc00 primary key ("transfer_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."transfers_hadm_id_since_lifespan" is '  RELPART transfers_hadm_id_since_lifespan@VbxTbe
    {transfer_id@N INT4, hadm_id@N INT4, since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {transfer_id, lifespan} 
';

-- Table transfers_hadm_id_during_lifespan
create table "mimiciv_hosp@VT@UHF"."transfers_hadm_id_during_lifespan"
(
  "transfer_id" INT4 not null, 
  "hadm_id" INT4, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint transfers_hadm_id_during_lifespan_cc00 primary key ("transfer_id", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."transfers_hadm_id_during_lifespan" is '  RELPART transfers_hadm_id_during_lifespan@VbeTbe
    {transfer_id@N INT4, hadm_id@N INT4, during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {transfer_id, lifespan, during} 
';

-- Table transfers_hadm_id_until_lifespan
create table "mimiciv_hosp@VT@UHF"."transfers_hadm_id_until_lifespan"
(
  "transfer_id" INT4 not null, 
  "hadm_id" INT4, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint transfers_hadm_id_until_lifespan_cc00 primary key ("transfer_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."transfers_hadm_id_until_lifespan" is '  RELPART transfers_hadm_id_until_lifespan@VxeTbe
    {transfer_id@N INT4, hadm_id@N INT4, until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {transfer_id, lifespan} 
';

-- Table transfers_eventtype_since_created
create table "mimiciv_hosp@VT@UHF"."transfers_eventtype_since_created"
(
  "transfer_id" INT4 not null, 
  "eventtype" VARCHAR(10), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint transfers_eventtype_since_created_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@VT@UHF"."transfers_eventtype_since_created" is '  RELPART transfers_eventtype_since_created@VbxTbx
    {transfer_id@N INT4, eventtype@N VARCHAR(10), since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {transfer_id} 
';

-- Table transfers_eventtype_during_created
create table "mimiciv_hosp@VT@UHF"."transfers_eventtype_during_created"
(
  "transfer_id" INT4 not null, 
  "eventtype" VARCHAR(10), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint transfers_eventtype_during_created_cc00 primary key ("transfer_id", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."transfers_eventtype_during_created" is '  RELPART transfers_eventtype_during_created@VbeTbx
    {transfer_id@N INT4, eventtype@N VARCHAR(10), during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {transfer_id, during} 
';

-- Table transfers_eventtype_until_created
create table "mimiciv_hosp@VT@UHF"."transfers_eventtype_until_created"
(
  "transfer_id" INT4 not null, 
  "eventtype" VARCHAR(10), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint transfers_eventtype_until_created_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@VT@UHF"."transfers_eventtype_until_created" is '  RELPART transfers_eventtype_until_created@VxeTbx
    {transfer_id@N INT4, eventtype@N VARCHAR(10), until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {transfer_id} 
';

-- Table transfers_eventtype_since_lifespan
create table "mimiciv_hosp@VT@UHF"."transfers_eventtype_since_lifespan"
(
  "transfer_id" INT4 not null, 
  "eventtype" VARCHAR(10), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint transfers_eventtype_since_lifespan_cc00 primary key ("transfer_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."transfers_eventtype_since_lifespan" is '  RELPART transfers_eventtype_since_lifespan@VbxTbe
    {transfer_id@N INT4, eventtype@N VARCHAR(10), since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {transfer_id, lifespan} 
';

-- Table transfers_eventtype_during_lifespan
create table "mimiciv_hosp@VT@UHF"."transfers_eventtype_during_lifespan"
(
  "transfer_id" INT4 not null, 
  "eventtype" VARCHAR(10), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint transfers_eventtype_during_lifespan_cc00 primary key ("transfer_id", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."transfers_eventtype_during_lifespan" is '  RELPART transfers_eventtype_during_lifespan@VbeTbe
    {transfer_id@N INT4, eventtype@N VARCHAR(10), during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {transfer_id, lifespan, during} 
';

-- Table transfers_eventtype_until_lifespan
create table "mimiciv_hosp@VT@UHF"."transfers_eventtype_until_lifespan"
(
  "transfer_id" INT4 not null, 
  "eventtype" VARCHAR(10), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint transfers_eventtype_until_lifespan_cc00 primary key ("transfer_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."transfers_eventtype_until_lifespan" is '  RELPART transfers_eventtype_until_lifespan@VxeTbe
    {transfer_id@N INT4, eventtype@N VARCHAR(10), until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {transfer_id, lifespan} 
';

-- Table transfers_careunit_since_created
create table "mimiciv_hosp@VT@UHF"."transfers_careunit_since_created"
(
  "transfer_id" INT4 not null, 
  "careunit" VARCHAR(255), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint transfers_careunit_since_created_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@VT@UHF"."transfers_careunit_since_created" is '  RELPART transfers_careunit_since_created@VbxTbx
    {transfer_id@N INT4, careunit@N VARCHAR(255), since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {transfer_id} 
';

-- Table transfers_careunit_during_created
create table "mimiciv_hosp@VT@UHF"."transfers_careunit_during_created"
(
  "transfer_id" INT4 not null, 
  "careunit" VARCHAR(255), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint transfers_careunit_during_created_cc00 primary key ("transfer_id", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."transfers_careunit_during_created" is '  RELPART transfers_careunit_during_created@VbeTbx
    {transfer_id@N INT4, careunit@N VARCHAR(255), during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {transfer_id, during} 
';

-- Table transfers_careunit_until_created
create table "mimiciv_hosp@VT@UHF"."transfers_careunit_until_created"
(
  "transfer_id" INT4 not null, 
  "careunit" VARCHAR(255), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint transfers_careunit_until_created_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@VT@UHF"."transfers_careunit_until_created" is '  RELPART transfers_careunit_until_created@VxeTbx
    {transfer_id@N INT4, careunit@N VARCHAR(255), until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {transfer_id} 
';

-- Table transfers_careunit_since_lifespan
create table "mimiciv_hosp@VT@UHF"."transfers_careunit_since_lifespan"
(
  "transfer_id" INT4 not null, 
  "careunit" VARCHAR(255), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint transfers_careunit_since_lifespan_cc00 primary key ("transfer_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."transfers_careunit_since_lifespan" is '  RELPART transfers_careunit_since_lifespan@VbxTbe
    {transfer_id@N INT4, careunit@N VARCHAR(255), since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {transfer_id, lifespan} 
';

-- Table transfers_careunit_during_lifespan
create table "mimiciv_hosp@VT@UHF"."transfers_careunit_during_lifespan"
(
  "transfer_id" INT4 not null, 
  "careunit" VARCHAR(255), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint transfers_careunit_during_lifespan_cc00 primary key ("transfer_id", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."transfers_careunit_during_lifespan" is '  RELPART transfers_careunit_during_lifespan@VbeTbe
    {transfer_id@N INT4, careunit@N VARCHAR(255), during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {transfer_id, lifespan, during} 
';

-- Table transfers_careunit_until_lifespan
create table "mimiciv_hosp@VT@UHF"."transfers_careunit_until_lifespan"
(
  "transfer_id" INT4 not null, 
  "careunit" VARCHAR(255), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint transfers_careunit_until_lifespan_cc00 primary key ("transfer_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."transfers_careunit_until_lifespan" is '  RELPART transfers_careunit_until_lifespan@VxeTbe
    {transfer_id@N INT4, careunit@N VARCHAR(255), until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {transfer_id, lifespan} 
';

-- Table transfers_intime_since_created
create table "mimiciv_hosp@VT@UHF"."transfers_intime_since_created"
(
  "transfer_id" INT4 not null, 
  "intime" TIMESTAMP, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint transfers_intime_since_created_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@VT@UHF"."transfers_intime_since_created" is '  RELPART transfers_intime_since_created@VbxTbx
    {transfer_id@N INT4, intime@N TIMESTAMP, since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {transfer_id} 
';

-- Table transfers_intime_during_created
create table "mimiciv_hosp@VT@UHF"."transfers_intime_during_created"
(
  "transfer_id" INT4 not null, 
  "intime" TIMESTAMP, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint transfers_intime_during_created_cc00 primary key ("transfer_id", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."transfers_intime_during_created" is '  RELPART transfers_intime_during_created@VbeTbx
    {transfer_id@N INT4, intime@N TIMESTAMP, during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {transfer_id, during} 
';

-- Table transfers_intime_until_created
create table "mimiciv_hosp@VT@UHF"."transfers_intime_until_created"
(
  "transfer_id" INT4 not null, 
  "intime" TIMESTAMP, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint transfers_intime_until_created_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@VT@UHF"."transfers_intime_until_created" is '  RELPART transfers_intime_until_created@VxeTbx
    {transfer_id@N INT4, intime@N TIMESTAMP, until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {transfer_id} 
';

-- Table transfers_intime_since_lifespan
create table "mimiciv_hosp@VT@UHF"."transfers_intime_since_lifespan"
(
  "transfer_id" INT4 not null, 
  "intime" TIMESTAMP, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint transfers_intime_since_lifespan_cc00 primary key ("transfer_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."transfers_intime_since_lifespan" is '  RELPART transfers_intime_since_lifespan@VbxTbe
    {transfer_id@N INT4, intime@N TIMESTAMP, since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {transfer_id, lifespan} 
';

-- Table transfers_intime_during_lifespan
create table "mimiciv_hosp@VT@UHF"."transfers_intime_during_lifespan"
(
  "transfer_id" INT4 not null, 
  "intime" TIMESTAMP, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint transfers_intime_during_lifespan_cc00 primary key ("transfer_id", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."transfers_intime_during_lifespan" is '  RELPART transfers_intime_during_lifespan@VbeTbe
    {transfer_id@N INT4, intime@N TIMESTAMP, during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {transfer_id, lifespan, during} 
';

-- Table transfers_intime_until_lifespan
create table "mimiciv_hosp@VT@UHF"."transfers_intime_until_lifespan"
(
  "transfer_id" INT4 not null, 
  "intime" TIMESTAMP, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint transfers_intime_until_lifespan_cc00 primary key ("transfer_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."transfers_intime_until_lifespan" is '  RELPART transfers_intime_until_lifespan@VxeTbe
    {transfer_id@N INT4, intime@N TIMESTAMP, until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {transfer_id, lifespan} 
';

-- Table transfers_outtime_since_created
create table "mimiciv_hosp@VT@UHF"."transfers_outtime_since_created"
(
  "transfer_id" INT4 not null, 
  "outtime" TIMESTAMP, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint transfers_outtime_since_created_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@VT@UHF"."transfers_outtime_since_created" is '  RELPART transfers_outtime_since_created@VbxTbx
    {transfer_id@N INT4, outtime@N TIMESTAMP, since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {transfer_id} 
';

-- Table transfers_outtime_during_created
create table "mimiciv_hosp@VT@UHF"."transfers_outtime_during_created"
(
  "transfer_id" INT4 not null, 
  "outtime" TIMESTAMP, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint transfers_outtime_during_created_cc00 primary key ("transfer_id", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."transfers_outtime_during_created" is '  RELPART transfers_outtime_during_created@VbeTbx
    {transfer_id@N INT4, outtime@N TIMESTAMP, during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {transfer_id, during} 
';

-- Table transfers_outtime_until_created
create table "mimiciv_hosp@VT@UHF"."transfers_outtime_until_created"
(
  "transfer_id" INT4 not null, 
  "outtime" TIMESTAMP, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint transfers_outtime_until_created_cc00 primary key ("transfer_id"));

comment on table "mimiciv_hosp@VT@UHF"."transfers_outtime_until_created" is '  RELPART transfers_outtime_until_created@VxeTbx
    {transfer_id@N INT4, outtime@N TIMESTAMP, until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {transfer_id} 
';

-- Table transfers_outtime_since_lifespan
create table "mimiciv_hosp@VT@UHF"."transfers_outtime_since_lifespan"
(
  "transfer_id" INT4 not null, 
  "outtime" TIMESTAMP, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint transfers_outtime_since_lifespan_cc00 primary key ("transfer_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."transfers_outtime_since_lifespan" is '  RELPART transfers_outtime_since_lifespan@VbxTbe
    {transfer_id@N INT4, outtime@N TIMESTAMP, since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {transfer_id, lifespan} 
';

-- Table transfers_outtime_during_lifespan
create table "mimiciv_hosp@VT@UHF"."transfers_outtime_during_lifespan"
(
  "transfer_id" INT4 not null, 
  "outtime" TIMESTAMP, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint transfers_outtime_during_lifespan_cc00 primary key ("transfer_id", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."transfers_outtime_during_lifespan" is '  RELPART transfers_outtime_during_lifespan@VbeTbe
    {transfer_id@N INT4, outtime@N TIMESTAMP, during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {transfer_id, lifespan, during} 
';

-- Table transfers_outtime_until_lifespan
create table "mimiciv_hosp@VT@UHF"."transfers_outtime_until_lifespan"
(
  "transfer_id" INT4 not null, 
  "outtime" TIMESTAMP, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint transfers_outtime_until_lifespan_cc00 primary key ("transfer_id", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."transfers_outtime_until_lifespan" is '  RELPART transfers_outtime_until_lifespan@VxeTbe
    {transfer_id@N INT4, outtime@N TIMESTAMP, until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {transfer_id, lifespan} 
';

-- Table prescriptions_history_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_history_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "valid_time" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_during_created_cc00 primary key ("pharmacy_id", "drug_type", "drug", "valid_time" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_history_created" is '  RELPART prescriptions_history_created@VbeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), valid_time@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug, valid_time} 
';

-- Table prescriptions_history_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_history_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "valid_time" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_during_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan", "valid_time" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_history_lifespan" is '  RELPART prescriptions_history_lifespan@VbeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), valid_time@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan, valid_time} 
';

-- Table prescriptions_subject_id_since_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_since_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "subject_id" INT4 not null, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_subject_id_since_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_since_created" is '  RELPART prescriptions_subject_id_since_created@VbxTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), subject_id@N INT4, since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_subject_id_during_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_during_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "subject_id" INT4 not null, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_subject_id_during_created_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_during_created" is '  RELPART prescriptions_subject_id_during_created@VbeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), subject_id@N INT4, during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_subject_id_until_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_until_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "subject_id" INT4 not null, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_subject_id_until_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_until_created" is '  RELPART prescriptions_subject_id_until_created@VxeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), subject_id@N INT4, until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_subject_id_since_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_since_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "subject_id" INT4 not null, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_subject_id_since_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_since_lifespan" is '  RELPART prescriptions_subject_id_since_lifespan@VbxTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), subject_id@N INT4, since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_subject_id_during_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_during_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "subject_id" INT4 not null, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_subject_id_during_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_during_lifespan" is '  RELPART prescriptions_subject_id_during_lifespan@VbeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), subject_id@N INT4, during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan, during} 
';

-- Table prescriptions_subject_id_until_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_until_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "subject_id" INT4 not null, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_subject_id_until_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_until_lifespan" is '  RELPART prescriptions_subject_id_until_lifespan@VxeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), subject_id@N INT4, until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_hadm_id_since_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_since_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "hadm_id" INT4 not null, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_hadm_id_since_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_since_created" is '  RELPART prescriptions_hadm_id_since_created@VbxTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), hadm_id@N INT4, since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_hadm_id_during_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_during_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "hadm_id" INT4 not null, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_hadm_id_during_created_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_during_created" is '  RELPART prescriptions_hadm_id_during_created@VbeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), hadm_id@N INT4, during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_hadm_id_until_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_until_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "hadm_id" INT4 not null, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_hadm_id_until_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_until_created" is '  RELPART prescriptions_hadm_id_until_created@VxeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), hadm_id@N INT4, until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_hadm_id_since_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_since_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "hadm_id" INT4 not null, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_hadm_id_since_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_since_lifespan" is '  RELPART prescriptions_hadm_id_since_lifespan@VbxTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), hadm_id@N INT4, since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_hadm_id_during_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_during_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "hadm_id" INT4 not null, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_hadm_id_during_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_during_lifespan" is '  RELPART prescriptions_hadm_id_during_lifespan@VbeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), hadm_id@N INT4, during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan, during} 
';

-- Table prescriptions_hadm_id_until_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_until_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "hadm_id" INT4 not null, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_hadm_id_until_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_until_lifespan" is '  RELPART prescriptions_hadm_id_until_lifespan@VxeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), hadm_id@N INT4, until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_poe_id_since_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_since_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "poe_id" VARCHAR(25), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_poe_id_since_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_since_created" is '  RELPART prescriptions_poe_id_since_created@VbxTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), poe_id@N VARCHAR(25), since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_poe_id_during_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_during_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "poe_id" VARCHAR(25), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_poe_id_during_created_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_during_created" is '  RELPART prescriptions_poe_id_during_created@VbeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), poe_id@N VARCHAR(25), during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_poe_id_until_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_until_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "poe_id" VARCHAR(25), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_poe_id_until_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_until_created" is '  RELPART prescriptions_poe_id_until_created@VxeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), poe_id@N VARCHAR(25), until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_poe_id_since_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_since_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "poe_id" VARCHAR(25), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_poe_id_since_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_since_lifespan" is '  RELPART prescriptions_poe_id_since_lifespan@VbxTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), poe_id@N VARCHAR(25), since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_poe_id_during_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_during_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "poe_id" VARCHAR(25), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_poe_id_during_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_during_lifespan" is '  RELPART prescriptions_poe_id_during_lifespan@VbeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), poe_id@N VARCHAR(25), during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan, during} 
';

-- Table prescriptions_poe_id_until_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_until_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "poe_id" VARCHAR(25), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_poe_id_until_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_until_lifespan" is '  RELPART prescriptions_poe_id_until_lifespan@VxeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), poe_id@N VARCHAR(25), until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_poe_seq_since_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_since_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "poe_seq" INT4, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_poe_seq_since_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_since_created" is '  RELPART prescriptions_poe_seq_since_created@VbxTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), poe_seq@N INT4, since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_poe_seq_during_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_during_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "poe_seq" INT4, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_poe_seq_during_created_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_during_created" is '  RELPART prescriptions_poe_seq_during_created@VbeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), poe_seq@N INT4, during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_poe_seq_until_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_until_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "poe_seq" INT4, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_poe_seq_until_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_until_created" is '  RELPART prescriptions_poe_seq_until_created@VxeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), poe_seq@N INT4, until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_poe_seq_since_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_since_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "poe_seq" INT4, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_poe_seq_since_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_since_lifespan" is '  RELPART prescriptions_poe_seq_since_lifespan@VbxTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), poe_seq@N INT4, since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_poe_seq_during_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_during_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "poe_seq" INT4, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_poe_seq_during_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_during_lifespan" is '  RELPART prescriptions_poe_seq_during_lifespan@VbeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), poe_seq@N INT4, during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan, during} 
';

-- Table prescriptions_poe_seq_until_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_until_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "poe_seq" INT4, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_poe_seq_until_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_until_lifespan" is '  RELPART prescriptions_poe_seq_until_lifespan@VxeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), poe_seq@N INT4, until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_order_provider_id_since_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_since_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "order_provider_id" VARCHAR(10), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_order_provider_id_since_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_since_created" is '  RELPART prescriptions_order_provider_id_since_created@VbxTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), order_provider_id@N VARCHAR(10), since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_order_provider_id_during_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_during_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "order_provider_id" VARCHAR(10), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_order_provider_id_during_created_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_during_created" is '  RELPART prescriptions_order_provider_id_during_created@VbeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), order_provider_id@N VARCHAR(10), during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_order_provider_id_until_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_until_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "order_provider_id" VARCHAR(10), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_order_provider_id_until_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_until_created" is '  RELPART prescriptions_order_provider_id_until_created@VxeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), order_provider_id@N VARCHAR(10), until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_order_provider_id_since_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_since_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "order_provider_id" VARCHAR(10), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_order_provider_id_since_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_since_lifespan" is '  RELPART prescriptions_order_provider_id_since_lifespan@VbxTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), order_provider_id@N VARCHAR(10), since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_order_provider_id_during_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_during_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "order_provider_id" VARCHAR(10), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_order_provider_id_during_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_during_lifespan" is '  RELPART prescriptions_order_provider_id_during_lifespan@VbeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), order_provider_id@N VARCHAR(10), during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan, during} 
';

-- Table prescriptions_order_provider_id_until_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_until_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "order_provider_id" VARCHAR(10), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_order_provider_id_until_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_until_lifespan" is '  RELPART prescriptions_order_provider_id_until_lifespan@VxeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), order_provider_id@N VARCHAR(10), until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_starttime_since_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_starttime_since_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "starttime" TIMESTAMP, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_starttime_since_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_starttime_since_created" is '  RELPART prescriptions_starttime_since_created@VbxTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), starttime@N TIMESTAMP, since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_starttime_during_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_starttime_during_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "starttime" TIMESTAMP, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_starttime_during_created_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_starttime_during_created" is '  RELPART prescriptions_starttime_during_created@VbeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), starttime@N TIMESTAMP, during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_starttime_until_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_starttime_until_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "starttime" TIMESTAMP, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_starttime_until_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_starttime_until_created" is '  RELPART prescriptions_starttime_until_created@VxeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), starttime@N TIMESTAMP, until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_starttime_since_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_starttime_since_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "starttime" TIMESTAMP, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_starttime_since_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_starttime_since_lifespan" is '  RELPART prescriptions_starttime_since_lifespan@VbxTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), starttime@N TIMESTAMP, since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_starttime_during_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_starttime_during_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "starttime" TIMESTAMP, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_starttime_during_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_starttime_during_lifespan" is '  RELPART prescriptions_starttime_during_lifespan@VbeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), starttime@N TIMESTAMP, during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan, during} 
';

-- Table prescriptions_starttime_until_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_starttime_until_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "starttime" TIMESTAMP, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_starttime_until_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_starttime_until_lifespan" is '  RELPART prescriptions_starttime_until_lifespan@VxeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), starttime@N TIMESTAMP, until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_stoptime_since_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_since_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "stoptime" TIMESTAMP, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_stoptime_since_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_since_created" is '  RELPART prescriptions_stoptime_since_created@VbxTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), stoptime@N TIMESTAMP, since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_stoptime_during_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_during_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "stoptime" TIMESTAMP, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_stoptime_during_created_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_during_created" is '  RELPART prescriptions_stoptime_during_created@VbeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), stoptime@N TIMESTAMP, during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_stoptime_until_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_until_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "stoptime" TIMESTAMP, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_stoptime_until_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_until_created" is '  RELPART prescriptions_stoptime_until_created@VxeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), stoptime@N TIMESTAMP, until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_stoptime_since_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_since_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "stoptime" TIMESTAMP, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_stoptime_since_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_since_lifespan" is '  RELPART prescriptions_stoptime_since_lifespan@VbxTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), stoptime@N TIMESTAMP, since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_stoptime_during_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_during_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "stoptime" TIMESTAMP, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_stoptime_during_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_during_lifespan" is '  RELPART prescriptions_stoptime_during_lifespan@VbeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), stoptime@N TIMESTAMP, during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan, during} 
';

-- Table prescriptions_stoptime_until_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_until_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "stoptime" TIMESTAMP, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_stoptime_until_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_until_lifespan" is '  RELPART prescriptions_stoptime_until_lifespan@VxeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), stoptime@N TIMESTAMP, until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_formulary_drug_cd_since_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_since_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "formulary_drug_cd" VARCHAR(50), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_formulary_drug_cd_since_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_since_created" is '  RELPART prescriptions_formulary_drug_cd_since_created@VbxTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), formulary_drug_cd@N VARCHAR(50), since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_formulary_drug_cd_during_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_during_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "formulary_drug_cd" VARCHAR(50), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_formulary_drug_cd_during_created_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_during_created" is '  RELPART prescriptions_formulary_drug_cd_during_created@VbeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), formulary_drug_cd@N VARCHAR(50), during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_formulary_drug_cd_until_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_until_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "formulary_drug_cd" VARCHAR(50), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_formulary_drug_cd_until_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_until_created" is '  RELPART prescriptions_formulary_drug_cd_until_created@VxeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), formulary_drug_cd@N VARCHAR(50), until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_formulary_drug_cd_since_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_since_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "formulary_drug_cd" VARCHAR(50), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_formulary_drug_cd_since_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_since_lifespan" is '  RELPART prescriptions_formulary_drug_cd_since_lifespan@VbxTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), formulary_drug_cd@N VARCHAR(50), since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_formulary_drug_cd_during_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_during_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "formulary_drug_cd" VARCHAR(50), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_formulary_drug_cd_during_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_during_lifespan" is '  RELPART prescriptions_formulary_drug_cd_during_lifespan@VbeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), formulary_drug_cd@N VARCHAR(50), during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan, during} 
';

-- Table prescriptions_formulary_drug_cd_until_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_until_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "formulary_drug_cd" VARCHAR(50), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_formulary_drug_cd_until_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_until_lifespan" is '  RELPART prescriptions_formulary_drug_cd_until_lifespan@VxeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), formulary_drug_cd@N VARCHAR(50), until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_gsn_since_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_gsn_since_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "gsn" VARCHAR(255), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_gsn_since_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_gsn_since_created" is '  RELPART prescriptions_gsn_since_created@VbxTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), gsn@N VARCHAR(255), since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_gsn_during_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_gsn_during_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "gsn" VARCHAR(255), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_gsn_during_created_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_gsn_during_created" is '  RELPART prescriptions_gsn_during_created@VbeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), gsn@N VARCHAR(255), during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_gsn_until_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_gsn_until_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "gsn" VARCHAR(255), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_gsn_until_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_gsn_until_created" is '  RELPART prescriptions_gsn_until_created@VxeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), gsn@N VARCHAR(255), until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_gsn_since_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_gsn_since_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "gsn" VARCHAR(255), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_gsn_since_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_gsn_since_lifespan" is '  RELPART prescriptions_gsn_since_lifespan@VbxTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), gsn@N VARCHAR(255), since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_gsn_during_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_gsn_during_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "gsn" VARCHAR(255), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_gsn_during_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_gsn_during_lifespan" is '  RELPART prescriptions_gsn_during_lifespan@VbeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), gsn@N VARCHAR(255), during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan, during} 
';

-- Table prescriptions_gsn_until_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_gsn_until_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "gsn" VARCHAR(255), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_gsn_until_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_gsn_until_lifespan" is '  RELPART prescriptions_gsn_until_lifespan@VxeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), gsn@N VARCHAR(255), until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_ndc_since_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_ndc_since_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "ndc" VARCHAR(25), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_ndc_since_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_ndc_since_created" is '  RELPART prescriptions_ndc_since_created@VbxTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), ndc@N VARCHAR(25), since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_ndc_during_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_ndc_during_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "ndc" VARCHAR(25), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_ndc_during_created_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_ndc_during_created" is '  RELPART prescriptions_ndc_during_created@VbeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), ndc@N VARCHAR(25), during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_ndc_until_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_ndc_until_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "ndc" VARCHAR(25), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_ndc_until_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_ndc_until_created" is '  RELPART prescriptions_ndc_until_created@VxeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), ndc@N VARCHAR(25), until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_ndc_since_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_ndc_since_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "ndc" VARCHAR(25), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_ndc_since_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_ndc_since_lifespan" is '  RELPART prescriptions_ndc_since_lifespan@VbxTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), ndc@N VARCHAR(25), since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_ndc_during_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_ndc_during_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "ndc" VARCHAR(25), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_ndc_during_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_ndc_during_lifespan" is '  RELPART prescriptions_ndc_during_lifespan@VbeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), ndc@N VARCHAR(25), during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan, during} 
';

-- Table prescriptions_ndc_until_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_ndc_until_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "ndc" VARCHAR(25), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_ndc_until_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_ndc_until_lifespan" is '  RELPART prescriptions_ndc_until_lifespan@VxeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), ndc@N VARCHAR(25), until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_prod_strength_since_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_since_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "prod_strength" VARCHAR(255), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_prod_strength_since_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_since_created" is '  RELPART prescriptions_prod_strength_since_created@VbxTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), prod_strength@N VARCHAR(255), since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_prod_strength_during_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_during_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "prod_strength" VARCHAR(255), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_prod_strength_during_created_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_during_created" is '  RELPART prescriptions_prod_strength_during_created@VbeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), prod_strength@N VARCHAR(255), during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_prod_strength_until_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_until_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "prod_strength" VARCHAR(255), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_prod_strength_until_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_until_created" is '  RELPART prescriptions_prod_strength_until_created@VxeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), prod_strength@N VARCHAR(255), until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_prod_strength_since_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_since_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "prod_strength" VARCHAR(255), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_prod_strength_since_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_since_lifespan" is '  RELPART prescriptions_prod_strength_since_lifespan@VbxTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), prod_strength@N VARCHAR(255), since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_prod_strength_during_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_during_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "prod_strength" VARCHAR(255), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_prod_strength_during_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_during_lifespan" is '  RELPART prescriptions_prod_strength_during_lifespan@VbeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), prod_strength@N VARCHAR(255), during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan, during} 
';

-- Table prescriptions_prod_strength_until_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_until_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "prod_strength" VARCHAR(255), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_prod_strength_until_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_until_lifespan" is '  RELPART prescriptions_prod_strength_until_lifespan@VxeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), prod_strength@N VARCHAR(255), until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_form_rx_since_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_since_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_rx" VARCHAR(25), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_form_rx_since_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_since_created" is '  RELPART prescriptions_form_rx_since_created@VbxTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_rx@N VARCHAR(25), since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_form_rx_during_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_during_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_rx" VARCHAR(25), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_form_rx_during_created_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_during_created" is '  RELPART prescriptions_form_rx_during_created@VbeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_rx@N VARCHAR(25), during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_form_rx_until_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_until_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_rx" VARCHAR(25), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_form_rx_until_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_until_created" is '  RELPART prescriptions_form_rx_until_created@VxeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_rx@N VARCHAR(25), until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_form_rx_since_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_since_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_rx" VARCHAR(25), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_form_rx_since_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_since_lifespan" is '  RELPART prescriptions_form_rx_since_lifespan@VbxTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_rx@N VARCHAR(25), since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_form_rx_during_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_during_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_rx" VARCHAR(25), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_form_rx_during_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_during_lifespan" is '  RELPART prescriptions_form_rx_during_lifespan@VbeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_rx@N VARCHAR(25), during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan, during} 
';

-- Table prescriptions_form_rx_until_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_until_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_rx" VARCHAR(25), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_form_rx_until_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_until_lifespan" is '  RELPART prescriptions_form_rx_until_lifespan@VxeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_rx@N VARCHAR(25), until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_dose_val_rx_since_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_since_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "dose_val_rx" VARCHAR(100), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_dose_val_rx_since_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_since_created" is '  RELPART prescriptions_dose_val_rx_since_created@VbxTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), dose_val_rx@N VARCHAR(100), since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_dose_val_rx_during_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_during_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "dose_val_rx" VARCHAR(100), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_dose_val_rx_during_created_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_during_created" is '  RELPART prescriptions_dose_val_rx_during_created@VbeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), dose_val_rx@N VARCHAR(100), during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_dose_val_rx_until_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_until_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "dose_val_rx" VARCHAR(100), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_dose_val_rx_until_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_until_created" is '  RELPART prescriptions_dose_val_rx_until_created@VxeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), dose_val_rx@N VARCHAR(100), until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_dose_val_rx_since_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_since_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "dose_val_rx" VARCHAR(100), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_dose_val_rx_since_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_since_lifespan" is '  RELPART prescriptions_dose_val_rx_since_lifespan@VbxTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), dose_val_rx@N VARCHAR(100), since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_dose_val_rx_during_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_during_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "dose_val_rx" VARCHAR(100), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_dose_val_rx_during_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_during_lifespan" is '  RELPART prescriptions_dose_val_rx_during_lifespan@VbeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), dose_val_rx@N VARCHAR(100), during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan, during} 
';

-- Table prescriptions_dose_val_rx_until_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_until_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "dose_val_rx" VARCHAR(100), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_dose_val_rx_until_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_until_lifespan" is '  RELPART prescriptions_dose_val_rx_until_lifespan@VxeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), dose_val_rx@N VARCHAR(100), until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_dose_unit_rx_since_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_since_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "dose_unit_rx" VARCHAR(50), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_dose_unit_rx_since_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_since_created" is '  RELPART prescriptions_dose_unit_rx_since_created@VbxTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), dose_unit_rx@N VARCHAR(50), since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_dose_unit_rx_during_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_during_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "dose_unit_rx" VARCHAR(50), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_dose_unit_rx_during_created_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_during_created" is '  RELPART prescriptions_dose_unit_rx_during_created@VbeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), dose_unit_rx@N VARCHAR(50), during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_dose_unit_rx_until_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_until_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "dose_unit_rx" VARCHAR(50), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_dose_unit_rx_until_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_until_created" is '  RELPART prescriptions_dose_unit_rx_until_created@VxeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), dose_unit_rx@N VARCHAR(50), until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_dose_unit_rx_since_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_since_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "dose_unit_rx" VARCHAR(50), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_dose_unit_rx_since_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_since_lifespan" is '  RELPART prescriptions_dose_unit_rx_since_lifespan@VbxTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), dose_unit_rx@N VARCHAR(50), since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_dose_unit_rx_during_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_during_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "dose_unit_rx" VARCHAR(50), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_dose_unit_rx_during_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_during_lifespan" is '  RELPART prescriptions_dose_unit_rx_during_lifespan@VbeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), dose_unit_rx@N VARCHAR(50), during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan, during} 
';

-- Table prescriptions_dose_unit_rx_until_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_until_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "dose_unit_rx" VARCHAR(50), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_dose_unit_rx_until_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_until_lifespan" is '  RELPART prescriptions_dose_unit_rx_until_lifespan@VxeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), dose_unit_rx@N VARCHAR(50), until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_form_val_disp_since_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_since_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_val_disp" VARCHAR(50), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_form_val_disp_since_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_since_created" is '  RELPART prescriptions_form_val_disp_since_created@VbxTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_val_disp@N VARCHAR(50), since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_form_val_disp_during_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_during_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_val_disp" VARCHAR(50), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_form_val_disp_during_created_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_during_created" is '  RELPART prescriptions_form_val_disp_during_created@VbeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_val_disp@N VARCHAR(50), during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_form_val_disp_until_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_until_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_val_disp" VARCHAR(50), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_form_val_disp_until_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_until_created" is '  RELPART prescriptions_form_val_disp_until_created@VxeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_val_disp@N VARCHAR(50), until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_form_val_disp_since_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_since_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_val_disp" VARCHAR(50), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_form_val_disp_since_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_since_lifespan" is '  RELPART prescriptions_form_val_disp_since_lifespan@VbxTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_val_disp@N VARCHAR(50), since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_form_val_disp_during_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_during_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_val_disp" VARCHAR(50), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_form_val_disp_during_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_during_lifespan" is '  RELPART prescriptions_form_val_disp_during_lifespan@VbeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_val_disp@N VARCHAR(50), during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan, during} 
';

-- Table prescriptions_form_val_disp_until_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_until_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_val_disp" VARCHAR(50), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_form_val_disp_until_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_until_lifespan" is '  RELPART prescriptions_form_val_disp_until_lifespan@VxeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_val_disp@N VARCHAR(50), until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_form_unit_disp_since_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_since_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_unit_disp" VARCHAR(50), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_form_unit_disp_since_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_since_created" is '  RELPART prescriptions_form_unit_disp_since_created@VbxTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_unit_disp@N VARCHAR(50), since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_form_unit_disp_during_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_during_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_unit_disp" VARCHAR(50), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_form_unit_disp_during_created_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_during_created" is '  RELPART prescriptions_form_unit_disp_during_created@VbeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_unit_disp@N VARCHAR(50), during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_form_unit_disp_until_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_until_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_unit_disp" VARCHAR(50), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_form_unit_disp_until_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_until_created" is '  RELPART prescriptions_form_unit_disp_until_created@VxeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_unit_disp@N VARCHAR(50), until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_form_unit_disp_since_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_since_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_unit_disp" VARCHAR(50), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_form_unit_disp_since_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_since_lifespan" is '  RELPART prescriptions_form_unit_disp_since_lifespan@VbxTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_unit_disp@N VARCHAR(50), since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_form_unit_disp_during_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_during_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_unit_disp" VARCHAR(50), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_form_unit_disp_during_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_during_lifespan" is '  RELPART prescriptions_form_unit_disp_during_lifespan@VbeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_unit_disp@N VARCHAR(50), during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan, during} 
';

-- Table prescriptions_form_unit_disp_until_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_until_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "form_unit_disp" VARCHAR(50), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_form_unit_disp_until_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_until_lifespan" is '  RELPART prescriptions_form_unit_disp_until_lifespan@VxeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), form_unit_disp@N VARCHAR(50), until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_doses_per_24_hrs_since_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_since_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "doses_per_24_hrs" FLOAT4, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_doses_per_24_hrs_since_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_since_created" is '  RELPART prescriptions_doses_per_24_hrs_since_created@VbxTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), doses_per_24_hrs@N FLOAT4, since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_doses_per_24_hrs_during_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_during_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "doses_per_24_hrs" FLOAT4, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_doses_per_24_hrs_during_created_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_during_created" is '  RELPART prescriptions_doses_per_24_hrs_during_created@VbeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), doses_per_24_hrs@N FLOAT4, during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_doses_per_24_hrs_until_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_until_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "doses_per_24_hrs" FLOAT4, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_doses_per_24_hrs_until_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_until_created" is '  RELPART prescriptions_doses_per_24_hrs_until_created@VxeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), doses_per_24_hrs@N FLOAT4, until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_doses_per_24_hrs_since_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_since_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "doses_per_24_hrs" FLOAT4, 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_doses_per_24_hrs_since_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_since_lifespan" is '  RELPART prescriptions_doses_per_24_hrs_since_lifespan@VbxTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), doses_per_24_hrs@N FLOAT4, since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_doses_per_24_hrs_during_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_during_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "doses_per_24_hrs" FLOAT4, 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_doses_per_24_hrs_during_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_during_lifespan" is '  RELPART prescriptions_doses_per_24_hrs_during_lifespan@VbeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), doses_per_24_hrs@N FLOAT4, during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan, during} 
';

-- Table prescriptions_doses_per_24_hrs_until_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_until_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "doses_per_24_hrs" FLOAT4, 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_doses_per_24_hrs_until_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_until_lifespan" is '  RELPART prescriptions_doses_per_24_hrs_until_lifespan@VxeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), doses_per_24_hrs@N FLOAT4, until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_route_since_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_route_since_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "route" VARCHAR(50), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_route_since_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_route_since_created" is '  RELPART prescriptions_route_since_created@VbxTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), route@N VARCHAR(50), since@Vbx VBX_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_route_during_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_route_during_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "route" VARCHAR(50), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_route_during_created_cc00 primary key ("pharmacy_id", "drug_type", "drug", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_route_during_created" is '  RELPART prescriptions_route_during_created@VbeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), route@N VARCHAR(50), during@Vbe VBE_INTERVAL, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug, during} 
';

-- Table prescriptions_route_until_created
create table "mimiciv_hosp@VT@UHF"."prescriptions_route_until_created"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "route" VARCHAR(50), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "created" "mimiciv_hosp@VT@UHF"."TBX_POINT",
  constraint prescriptions_route_until_created_cc00 primary key ("pharmacy_id", "drug_type", "drug"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_route_until_created" is '  RELPART prescriptions_route_until_created@VxeTbx
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), route@N VARCHAR(50), until@Vxe VXE_POINT, created@Tbx TBX_POINT}
   KEY {pharmacy_id, drug_type, drug} 
';

-- Table prescriptions_route_since_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_route_since_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "route" VARCHAR(50), 
  "since" "mimiciv_hosp@VT@UHF"."VBX_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_route_since_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_route_since_lifespan" is '  RELPART prescriptions_route_since_lifespan@VbxTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), route@N VARCHAR(50), since@Vbx VBX_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

-- Table prescriptions_route_during_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_route_during_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "route" VARCHAR(50), 
  "during" "mimiciv_hosp@VT@UHF"."VBE_INTERVAL", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_route_during_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan", "during" without overlaps));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_route_during_lifespan" is '  RELPART prescriptions_route_during_lifespan@VbeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), route@N VARCHAR(50), during@Vbe VBE_INTERVAL, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan, during} 
';

-- Table prescriptions_route_until_lifespan
create table "mimiciv_hosp@VT@UHF"."prescriptions_route_until_lifespan"
(
  "pharmacy_id" INT4 not null, 
  "drug_type" VARCHAR(20) not null, 
  "drug" VARCHAR(255) not null, 
  "route" VARCHAR(50), 
  "until" "mimiciv_hosp@VT@UHF"."VXE_POINT", 
  "lifespan" "mimiciv_hosp@VT@UHF"."TBE_INTERVAL",
  constraint prescriptions_route_until_lifespan_cc00 primary key ("pharmacy_id", "drug_type", "drug", "lifespan"));

comment on table "mimiciv_hosp@VT@UHF"."prescriptions_route_until_lifespan" is '  RELPART prescriptions_route_until_lifespan@VxeTbe
    {pharmacy_id@N INT4, drug_type@N VARCHAR(20), drug@N VARCHAR(255), route@N VARCHAR(50), until@Vxe VXE_POINT, lifespan@Tbe TBE_INTERVAL}
   KEY {pharmacy_id, drug_type, drug, lifespan} 
';

