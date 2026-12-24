/*
-- =========================================================================== A
Schema     : joconde@V@UHF
Creation   : 20261223-1637
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : PostgreSQL 18
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create tables
-- =========================================================================== A
*/

-- Table artwork_history
create table "joconde@V@UHF"."artwork_history"
(
  "artid" VARCHAR(10) not null, 
  "valid_time" "joconde@V@UHF"."VBE_INTERVAL",
  constraint artwork_during_cc00 primary key ("artid", "valid_time" without overlaps));

comment on table "joconde@V@UHF"."artwork_history" is '  RELPART artwork_history@Vbe
    {artid@N VARCHAR(10), valid_time@Vbe VBE_INTERVAL}
   KEY {artid, valid_time} 
';

-- Table artwork_title_since
create table "joconde@V@UHF"."artwork_title_since"
(
  "artid" VARCHAR(10) not null, 
  "title" VARCHAR(100) not null, 
  "since" "joconde@V@UHF"."VBX_POINT",
  constraint artwork_title_since_cc00 primary key ("artid"));

comment on table "joconde@V@UHF"."artwork_title_since" is '  RELPART artwork_title_since@Vbx
    {artid@N VARCHAR(10), title@N VARCHAR(100), since@Vbx VBX_POINT}
   KEY {artid} 
';

-- Table artwork_title_during
create table "joconde@V@UHF"."artwork_title_during"
(
  "artid" VARCHAR(10) not null, 
  "title" VARCHAR(100) not null, 
  "during" "joconde@V@UHF"."VBE_INTERVAL",
  constraint artwork_title_during_cc00 primary key ("artid", "during" without overlaps));

comment on table "joconde@V@UHF"."artwork_title_during" is '  RELPART artwork_title_during@Vbe
    {artid@N VARCHAR(10), title@N VARCHAR(100), during@Vbe VBE_INTERVAL}
   KEY {artid, during} 
';

-- Table artwork_title_until
create table "joconde@V@UHF"."artwork_title_until"
(
  "artid" VARCHAR(10) not null, 
  "title" VARCHAR(100) not null, 
  "until" "joconde@V@UHF"."VXE_POINT",
  constraint artwork_title_until_cc00 primary key ("artid"));

comment on table "joconde@V@UHF"."artwork_title_until" is '  RELPART artwork_title_until@Vxe
    {artid@N VARCHAR(10), title@N VARCHAR(100), until@Vxe VXE_POINT}
   KEY {artid} 
';

-- Table artlocation_history
create table "joconde@V@UHF"."artlocation_history"
(
  "artid" VARCHAR(10) not null, 
  "valid_time" "joconde@V@UHF"."VBE_INTERVAL",
  constraint artlocation_during_cc00 primary key ("artid", "valid_time" without overlaps));

comment on table "joconde@V@UHF"."artlocation_history" is '  RELPART artlocation_history@Vbe
    {artid@N VARCHAR(10), valid_time@Vbe VBE_INTERVAL}
   KEY {artid, valid_time} 
';

-- Table artlocation_site_since
create table "joconde@V@UHF"."artlocation_site_since"
(
  "artid" VARCHAR(10) not null, 
  "site" VARCHAR(60) not null, 
  "since" "joconde@V@UHF"."VBX_POINT",
  constraint artlocation_site_since_cc00 primary key ("artid"));

comment on table "joconde@V@UHF"."artlocation_site_since" is '  RELPART artlocation_site_since@Vbx
    {artid@N VARCHAR(10), site@N VARCHAR(60), since@Vbx VBX_POINT}
   KEY {artid} 
';

-- Table artlocation_site_during
create table "joconde@V@UHF"."artlocation_site_during"
(
  "artid" VARCHAR(10) not null, 
  "site" VARCHAR(60) not null, 
  "during" "joconde@V@UHF"."VBE_INTERVAL",
  constraint artlocation_site_during_cc00 primary key ("artid", "during" without overlaps));

comment on table "joconde@V@UHF"."artlocation_site_during" is '  RELPART artlocation_site_during@Vbe
    {artid@N VARCHAR(10), site@N VARCHAR(60), during@Vbe VBE_INTERVAL}
   KEY {artid, during} 
';

-- Table artlocation_site_until
create table "joconde@V@UHF"."artlocation_site_until"
(
  "artid" VARCHAR(10) not null, 
  "site" VARCHAR(60) not null, 
  "until" "joconde@V@UHF"."VXE_POINT",
  constraint artlocation_site_until_cc00 primary key ("artid"));

comment on table "joconde@V@UHF"."artlocation_site_until" is '  RELPART artlocation_site_until@Vxe
    {artid@N VARCHAR(10), site@N VARCHAR(60), until@Vxe VXE_POINT}
   KEY {artid} 
';

-- Table artlocation_city_since
create table "joconde@V@UHF"."artlocation_city_since"
(
  "artid" VARCHAR(10) not null, 
  "city" VARCHAR(60) not null, 
  "since" "joconde@V@UHF"."VBX_POINT",
  constraint artlocation_city_since_cc00 primary key ("artid"));

comment on table "joconde@V@UHF"."artlocation_city_since" is '  RELPART artlocation_city_since@Vbx
    {artid@N VARCHAR(10), city@N VARCHAR(60), since@Vbx VBX_POINT}
   KEY {artid} 
';

-- Table artlocation_city_during
create table "joconde@V@UHF"."artlocation_city_during"
(
  "artid" VARCHAR(10) not null, 
  "city" VARCHAR(60) not null, 
  "during" "joconde@V@UHF"."VBE_INTERVAL",
  constraint artlocation_city_during_cc00 primary key ("artid", "during" without overlaps));

comment on table "joconde@V@UHF"."artlocation_city_during" is '  RELPART artlocation_city_during@Vbe
    {artid@N VARCHAR(10), city@N VARCHAR(60), during@Vbe VBE_INTERVAL}
   KEY {artid, during} 
';

-- Table artlocation_city_until
create table "joconde@V@UHF"."artlocation_city_until"
(
  "artid" VARCHAR(10) not null, 
  "city" VARCHAR(60) not null, 
  "until" "joconde@V@UHF"."VXE_POINT",
  constraint artlocation_city_until_cc00 primary key ("artid"));

comment on table "joconde@V@UHF"."artlocation_city_until" is '  RELPART artlocation_city_until@Vxe
    {artid@N VARCHAR(10), city@N VARCHAR(60), until@Vxe VXE_POINT}
   KEY {artid} 
';

-- Table artowner_history
create table "joconde@V@UHF"."artowner_history"
(
  "artid" VARCHAR(10) not null, 
  "valid_time" "joconde@V@UHF"."VBE_INTERVAL",
  constraint artowner_during_cc00 primary key ("artid", "valid_time" without overlaps));

comment on table "joconde@V@UHF"."artowner_history" is '  RELPART artowner_history@Vbe
    {artid@N VARCHAR(10), valid_time@Vbe VBE_INTERVAL}
   KEY {artid, valid_time} 
';

-- Table artowner_name_since
create table "joconde@V@UHF"."artowner_name_since"
(
  "artid" VARCHAR(10) not null, 
  "name" VARCHAR(60) not null, 
  "since" "joconde@V@UHF"."VBX_POINT",
  constraint artowner_name_since_cc00 primary key ("artid"));

comment on table "joconde@V@UHF"."artowner_name_since" is '  RELPART artowner_name_since@Vbx
    {artid@N VARCHAR(10), name@N VARCHAR(60), since@Vbx VBX_POINT}
   KEY {artid} 
';

-- Table artowner_name_during
create table "joconde@V@UHF"."artowner_name_during"
(
  "artid" VARCHAR(10) not null, 
  "name" VARCHAR(60) not null, 
  "during" "joconde@V@UHF"."VBE_INTERVAL",
  constraint artowner_name_during_cc00 primary key ("artid", "during" without overlaps));

comment on table "joconde@V@UHF"."artowner_name_during" is '  RELPART artowner_name_during@Vbe
    {artid@N VARCHAR(10), name@N VARCHAR(60), during@Vbe VBE_INTERVAL}
   KEY {artid, during} 
';

-- Table artowner_name_until
create table "joconde@V@UHF"."artowner_name_until"
(
  "artid" VARCHAR(10) not null, 
  "name" VARCHAR(60) not null, 
  "until" "joconde@V@UHF"."VXE_POINT",
  constraint artowner_name_until_cc00 primary key ("artid"));

comment on table "joconde@V@UHF"."artowner_name_until" is '  RELPART artowner_name_until@Vxe
    {artid@N VARCHAR(10), name@N VARCHAR(60), until@Vxe VXE_POINT}
   KEY {artid} 
';

