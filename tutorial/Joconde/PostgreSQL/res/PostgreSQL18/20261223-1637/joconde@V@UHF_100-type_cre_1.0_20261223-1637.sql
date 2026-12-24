/*
-- =========================================================================== A
Schema     : joconde@V@UHF
Creation   : 20261223-1637
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : PostgreSQL 18
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create temporal domains
-- =========================================================================== A
*/

-- Domain VBX_POINT 
create domain "joconde@V@UHF"."VBX_POINT"
  as "UHF"."Point"
;

-- Domain VBE_INTERVAL 
create domain "joconde@V@UHF"."VBE_INTERVAL"
  as "UHF"."Interval"
;

-- Domain VXE_POINT 
create domain "joconde@V@UHF"."VXE_POINT"
  as "UHF"."Point"
;

