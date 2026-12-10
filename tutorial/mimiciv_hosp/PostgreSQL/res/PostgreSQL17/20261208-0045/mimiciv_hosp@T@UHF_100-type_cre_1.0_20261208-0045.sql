/*
-- =========================================================================== A
Schema     : mimiciv_hosp@T@UHF
Creation   : 20261208-0045
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : PostgreSQL 17
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create temporal domains
-- =========================================================================== A
*/

-- Domain TBX_POINT 
create domain "mimiciv_hosp@T@UHF"."TBX_POINT"
  as "UHF"."Point"
;

-- Domain TBE_INTERVAL 
create domain "mimiciv_hosp@T@UHF"."TBE_INTERVAL"
  as "UHF"."Interval"
;

