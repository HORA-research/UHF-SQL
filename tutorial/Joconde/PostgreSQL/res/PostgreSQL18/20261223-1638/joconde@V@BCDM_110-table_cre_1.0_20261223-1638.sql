/*
-- =========================================================================== A
Schema     : joconde@V@BCDM
Creation   : 20261223-1638
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : 
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create tables
-- =========================================================================== A
*/

-- Table artwork_during
create table "joconde@V@BCDM"."artwork_during"
(
  "artid" VARCHAR(10) not null, 
  "title" VARCHAR(100) not null, 
  "during" "joconde@V@BCDM"."VBE_INTERVAL",
  constraint artwork_during_cc00 primary key ("artid", "during" without overlaps));

comment on table "joconde@V@BCDM"."artwork_during" is '  RELPART artwork_during@Vbe
    {artid@N VARCHAR(10), title@N VARCHAR(100), during@Vbe VBE_INTERVAL}
   KEY {artid, during} 
';

-- Table artlocation_during
create table "joconde@V@BCDM"."artlocation_during"
(
  "artid" VARCHAR(10) not null, 
  "site" VARCHAR(60) not null, 
  "city" VARCHAR(60) not null, 
  "during" "joconde@V@BCDM"."VBE_INTERVAL",
  constraint artlocation_during_cc00 primary key ("artid", "during" without overlaps));

comment on table "joconde@V@BCDM"."artlocation_during" is '  RELPART artlocation_during@Vbe
    {artid@N VARCHAR(10), site@N VARCHAR(60), city@N VARCHAR(60), during@Vbe VBE_INTERVAL}
   KEY {artid, during} 
';

-- Table artowner_during
create table "joconde@V@BCDM"."artowner_during"
(
  "artid" VARCHAR(10) not null, 
  "name" VARCHAR(60) not null, 
  "during" "joconde@V@BCDM"."VBE_INTERVAL",
  constraint artowner_during_cc00 primary key ("artid", "during" without overlaps));

comment on table "joconde@V@BCDM"."artowner_during" is '  RELPART artowner_during@Vbe
    {artid@N VARCHAR(10), name@N VARCHAR(60), during@Vbe VBE_INTERVAL}
   KEY {artid, during} 
';

