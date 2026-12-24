/*
-- =========================================================================== A
Schema      : JOCONDE@V@UHF
Creation    : 20261223-1258
Encoding    : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme  : IBM DB2 11.5
Responsable : uhf
Version     : 1.0
Status      : dev
Objet       : Create tables
-- =========================================================================== A
*/

-- Table ARTWORK_history
create table "JOCONDE@V@UHF"."ARTWORK_history"
(
  "ARTID" VARCHAR(10) not null ,
  "valid_time_start" TIMESTAMP(12) not null,
  "valid_time_end"   TIMESTAMP(12) not null,
  period business_time ("valid_time_start", "valid_time_end"),
  constraint "ARTWORK_history_cc00" primary key ( "ARTID", business_time without overlaps)
);

-- Table ARTWORK_TITLE_since
create table "JOCONDE@V@UHF"."ARTWORK_TITLE_since"
(
  "ARTID" VARCHAR(10) not null , 
  "TITLE" VARCHAR(100) not null , 
  "since" "JOCONDE@V@UHF"."VBX_POINT" not null ,
  constraint "ARTWORK_TITLE_since_cc00" primary key ("ARTID")
);

-- Table ARTWORK_TITLE_during
create table "JOCONDE@V@UHF"."ARTWORK_TITLE_during"
(
  "ARTID" VARCHAR(10) not null , 
  "TITLE" VARCHAR(100) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "ARTWORK_TITLE_during_cc00" primary key ( "ARTID", business_time without overlaps)
);

-- Table ARTWORK_TITLE_until
create table "JOCONDE@V@UHF"."ARTWORK_TITLE_until"
(
  "ARTID" VARCHAR(10) not null , 
  "TITLE" VARCHAR(100) not null , 
  "until" "JOCONDE@V@UHF"."VXE_POINT" not null ,
  constraint "ARTWORK_TITLE_until_cc00" primary key ("ARTID")
);

-- Table ARTLOCATION_history
create table "JOCONDE@V@UHF"."ARTLOCATION_history"
(
  "ARTID" VARCHAR(10) not null ,
  "valid_time_start" TIMESTAMP(12) not null,
  "valid_time_end"   TIMESTAMP(12) not null,
  period business_time ("valid_time_start", "valid_time_end"),
  constraint "ARTLOCATION_history_cc00" primary key ( "ARTID", business_time without overlaps)
);

-- Table ARTLOCATION_SITE_since
create table "JOCONDE@V@UHF"."ARTLOCATION_SITE_since"
(
  "ARTID" VARCHAR(10) not null , 
  "SITE" VARCHAR(60) not null , 
  "since" "JOCONDE@V@UHF"."VBX_POINT" not null ,
  constraint "ARTLOCATION_SITE_since_cc00" primary key ("ARTID")
);

-- Table ARTLOCATION_SITE_during
create table "JOCONDE@V@UHF"."ARTLOCATION_SITE_during"
(
  "ARTID" VARCHAR(10) not null , 
  "SITE" VARCHAR(60) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "ARTLOCATION_SITE_during_cc00" primary key ( "ARTID", business_time without overlaps)
);

-- Table ARTLOCATION_SITE_until
create table "JOCONDE@V@UHF"."ARTLOCATION_SITE_until"
(
  "ARTID" VARCHAR(10) not null , 
  "SITE" VARCHAR(60) not null , 
  "until" "JOCONDE@V@UHF"."VXE_POINT" not null ,
  constraint "ARTLOCATION_SITE_until_cc00" primary key ("ARTID")
);

-- Table ARTLOCATION_CITY_since
create table "JOCONDE@V@UHF"."ARTLOCATION_CITY_since"
(
  "ARTID" VARCHAR(10) not null , 
  "CITY" VARCHAR(60) not null , 
  "since" "JOCONDE@V@UHF"."VBX_POINT" not null ,
  constraint "ARTLOCATION_CITY_since_cc00" primary key ("ARTID")
);

-- Table ARTLOCATION_CITY_during
create table "JOCONDE@V@UHF"."ARTLOCATION_CITY_during"
(
  "ARTID" VARCHAR(10) not null , 
  "CITY" VARCHAR(60) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "ARTLOCATION_CITY_during_cc00" primary key ( "ARTID", business_time without overlaps)
);

-- Table ARTLOCATION_CITY_until
create table "JOCONDE@V@UHF"."ARTLOCATION_CITY_until"
(
  "ARTID" VARCHAR(10) not null , 
  "CITY" VARCHAR(60) not null , 
  "until" "JOCONDE@V@UHF"."VXE_POINT" not null ,
  constraint "ARTLOCATION_CITY_until_cc00" primary key ("ARTID")
);

-- Table ARTOWNER_history
create table "JOCONDE@V@UHF"."ARTOWNER_history"
(
  "ARTID" VARCHAR(10) not null ,
  "valid_time_start" TIMESTAMP(12) not null,
  "valid_time_end"   TIMESTAMP(12) not null,
  period business_time ("valid_time_start", "valid_time_end"),
  constraint "ARTOWNER_history_cc00" primary key ( "ARTID", business_time without overlaps)
);

-- Table ARTOWNER_NAME_since
create table "JOCONDE@V@UHF"."ARTOWNER_NAME_since"
(
  "ARTID" VARCHAR(10) not null , 
  "NAME" VARCHAR(60) not null , 
  "since" "JOCONDE@V@UHF"."VBX_POINT" not null ,
  constraint "ARTOWNER_NAME_since_cc00" primary key ("ARTID")
);

-- Table ARTOWNER_NAME_during
create table "JOCONDE@V@UHF"."ARTOWNER_NAME_during"
(
  "ARTID" VARCHAR(10) not null , 
  "NAME" VARCHAR(60) not null ,
  "during_start" TIMESTAMP(12) not null,
  "during_end"   TIMESTAMP(12) not null,
  period business_time ("during_start", "during_end"),
  constraint "ARTOWNER_NAME_during_cc00" primary key ( "ARTID", business_time without overlaps)
);

-- Table ARTOWNER_NAME_until
create table "JOCONDE@V@UHF"."ARTOWNER_NAME_until"
(
  "ARTID" VARCHAR(10) not null , 
  "NAME" VARCHAR(60) not null , 
  "until" "JOCONDE@V@UHF"."VXE_POINT" not null ,
  constraint "ARTOWNER_NAME_until_cc00" primary key ("ARTID")
);

