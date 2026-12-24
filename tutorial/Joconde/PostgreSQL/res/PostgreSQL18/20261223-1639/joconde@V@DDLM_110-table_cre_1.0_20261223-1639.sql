/*
-- =========================================================================== A
Schema     : joconde@V@DDLM
Creation   : 20261223-1639
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : 
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create tables
-- =========================================================================== A
*/

-- Table artwork_since
create table "joconde@V@DDLM"."artwork_since"
(
  "artid" VARCHAR(10) not null, 
  "title" VARCHAR(100) not null, 
  "since" "joconde@V@DDLM"."VBX_POINT", 
  "title_since" "joconde@V@DDLM"."VBX_POINT",
  constraint artwork_since_cc00 primary key ("artid"));

comment on table "joconde@V@DDLM"."artwork_since" is '  RELPART artwork_since@Vbx
    {artid@N VARCHAR(10), title@N VARCHAR(100), since@Vbx VBX_POINT, title_since@Vbx VBX_POINT}
   KEY {artid} 
';

-- Table artwork_during
create table "joconde@V@DDLM"."artwork_during"
(
  "artid" VARCHAR(10) not null, 
  "during" "joconde@V@DDLM"."VBE_INTERVAL",
  constraint artwork_during_cc00 primary key ("artid", "during" without overlaps));

comment on table "joconde@V@DDLM"."artwork_during" is '  RELPART artwork_during@Vbe
    {artid@N VARCHAR(10), during@Vbe VBE_INTERVAL}
   KEY {artid, during} 
';

-- Table artwork_title_during
create table "joconde@V@DDLM"."artwork_title_during"
(
  "artid" VARCHAR(10) not null, 
  "title" VARCHAR(100) not null, 
  "during" "joconde@V@DDLM"."VBE_INTERVAL",
  constraint artwork_title_during_cc00 primary key ("artid", "during" without overlaps));

comment on table "joconde@V@DDLM"."artwork_title_during" is '  RELPART artwork_title_during@Vbe
    {artid@N VARCHAR(10), title@N VARCHAR(100), during@Vbe VBE_INTERVAL}
   KEY {artid, during} 
';

-- Table artlocation_since
create table "joconde@V@DDLM"."artlocation_since"
(
  "artid" VARCHAR(10) not null, 
  "site" VARCHAR(60) not null, 
  "city" VARCHAR(60) not null, 
  "since" "joconde@V@DDLM"."VBX_POINT", 
  "site_since" "joconde@V@DDLM"."VBX_POINT", 
  "city_since" "joconde@V@DDLM"."VBX_POINT",
  constraint artlocation_since_cc00 primary key ("artid"));

comment on table "joconde@V@DDLM"."artlocation_since" is '  RELPART artlocation_since@Vbx
    {artid@N VARCHAR(10), site@N VARCHAR(60), city@N VARCHAR(60), since@Vbx VBX_POINT, site_since@Vbx VBX_POINT, city_since@Vbx VBX_POINT}
   KEY {artid} 
';

-- Table artlocation_during
create table "joconde@V@DDLM"."artlocation_during"
(
  "artid" VARCHAR(10) not null, 
  "during" "joconde@V@DDLM"."VBE_INTERVAL",
  constraint artlocation_during_cc00 primary key ("artid", "during" without overlaps));

comment on table "joconde@V@DDLM"."artlocation_during" is '  RELPART artlocation_during@Vbe
    {artid@N VARCHAR(10), during@Vbe VBE_INTERVAL}
   KEY {artid, during} 
';

-- Table artlocation_site_during
create table "joconde@V@DDLM"."artlocation_site_during"
(
  "artid" VARCHAR(10) not null, 
  "site" VARCHAR(60) not null, 
  "during" "joconde@V@DDLM"."VBE_INTERVAL",
  constraint artlocation_site_during_cc00 primary key ("artid", "during" without overlaps));

comment on table "joconde@V@DDLM"."artlocation_site_during" is '  RELPART artlocation_site_during@Vbe
    {artid@N VARCHAR(10), site@N VARCHAR(60), during@Vbe VBE_INTERVAL}
   KEY {artid, during} 
';

-- Table artlocation_city_during
create table "joconde@V@DDLM"."artlocation_city_during"
(
  "artid" VARCHAR(10) not null, 
  "city" VARCHAR(60) not null, 
  "during" "joconde@V@DDLM"."VBE_INTERVAL",
  constraint artlocation_city_during_cc00 primary key ("artid", "during" without overlaps));

comment on table "joconde@V@DDLM"."artlocation_city_during" is '  RELPART artlocation_city_during@Vbe
    {artid@N VARCHAR(10), city@N VARCHAR(60), during@Vbe VBE_INTERVAL}
   KEY {artid, during} 
';

-- Table artowner_since
create table "joconde@V@DDLM"."artowner_since"
(
  "artid" VARCHAR(10) not null, 
  "name" VARCHAR(60) not null, 
  "since" "joconde@V@DDLM"."VBX_POINT", 
  "name_since" "joconde@V@DDLM"."VBX_POINT",
  constraint artowner_since_cc00 primary key ("artid"));

comment on table "joconde@V@DDLM"."artowner_since" is '  RELPART artowner_since@Vbx
    {artid@N VARCHAR(10), name@N VARCHAR(60), since@Vbx VBX_POINT, name_since@Vbx VBX_POINT}
   KEY {artid} 
';

-- Table artowner_during
create table "joconde@V@DDLM"."artowner_during"
(
  "artid" VARCHAR(10) not null, 
  "during" "joconde@V@DDLM"."VBE_INTERVAL",
  constraint artowner_during_cc00 primary key ("artid", "during" without overlaps));

comment on table "joconde@V@DDLM"."artowner_during" is '  RELPART artowner_during@Vbe
    {artid@N VARCHAR(10), during@Vbe VBE_INTERVAL}
   KEY {artid, during} 
';

-- Table artowner_name_during
create table "joconde@V@DDLM"."artowner_name_during"
(
  "artid" VARCHAR(10) not null, 
  "name" VARCHAR(60) not null, 
  "during" "joconde@V@DDLM"."VBE_INTERVAL",
  constraint artowner_name_during_cc00 primary key ("artid", "during" without overlaps));

comment on table "joconde@V@DDLM"."artowner_name_during" is '  RELPART artowner_name_during@Vbe
    {artid@N VARCHAR(10), name@N VARCHAR(60), during@Vbe VBE_INTERVAL}
   KEY {artid, during} 
';

