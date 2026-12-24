/*
-- =========================================================================== A
Schema     : joconde@V@DDLM
Creation   : 20261223-1205
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : 
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create temporal domains
-- =========================================================================== A
*/

-- Domain VBX_POINT 
create domain "joconde@V@DDLM"."VBX_POINT"
  as "UHF"."Point"
;

-- Domain VBE_INTERVAL 
create domain "joconde@V@DDLM"."VBE_INTERVAL"
  as "UHF"."Interval"
;

