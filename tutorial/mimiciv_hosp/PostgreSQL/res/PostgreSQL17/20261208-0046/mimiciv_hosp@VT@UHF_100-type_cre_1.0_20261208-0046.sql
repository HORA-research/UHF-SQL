/*
-- =========================================================================== A
Schema     : mimiciv_hosp@VT@UHF
Creation   : 20261208-0046
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : PostgreSQL 17
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create temporal domains
-- =========================================================================== A
*/

-- Domain VBX_POINT 
create domain "mimiciv_hosp@VT@UHF"."VBX_POINT"
  as "UHF"."Point"
;

-- Domain TBX_POINT 
create domain "mimiciv_hosp@VT@UHF"."TBX_POINT"
  as "UHF"."Point"
;

-- Domain VBE_INTERVAL 
create domain "mimiciv_hosp@VT@UHF"."VBE_INTERVAL"
  as "UHF"."Interval"
;

-- Domain VXE_POINT 
create domain "mimiciv_hosp@VT@UHF"."VXE_POINT"
  as "UHF"."Point"
;

-- Domain TBE_INTERVAL 
create domain "mimiciv_hosp@VT@UHF"."TBE_INTERVAL"
  as "UHF"."Interval"
;

