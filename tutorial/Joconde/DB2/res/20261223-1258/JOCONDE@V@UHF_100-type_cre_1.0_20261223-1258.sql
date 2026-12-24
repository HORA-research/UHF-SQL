/*
-- =========================================================================== A
Schema      : JOCONDE@V@UHF
Creation    : 20261223-1258
Encoding    : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme  : IBM DB2 11.5
Responsable : uhf
Version     : 1.0
Status      : dev
Objet       : Create temporal domains
-- =========================================================================== A
*/

-- Type VBX_POINT
create distinct type "JOCONDE@V@UHF"."VBX_POINT"
as timestamp(12)
with comparisons;

-- Type VXE_POINT
create distinct type "JOCONDE@V@UHF"."VXE_POINT"
as timestamp(12)
with comparisons;

