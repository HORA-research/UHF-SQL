/*
-- =========================================================================== A
Schema      : MIMICIV_HOSP@V@UHF
Creation    : 20261208-0033
Encoding    : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme  : IBM DB2 11.5
Responsable : uhf
Version     : 1.0
Status      : dev
Objet       : Create temporal min and max boundary functions
-- =========================================================================== A
*/

create or replace function "MIMICIV_HOSP@V@UHF"."mintimestamp"()
returns TIMESTAMP(12)
language sql
return timestamp('0001-01-01 00:00:00.000000');

create or replace function "MIMICIV_HOSP@V@UHF"."maxtimestamp"()
returns TIMESTAMP(12)
language sql
return timestamp('9999-12-30 00:00:00.000000');

create or replace function "MIMICIV_HOSP@V@UHF"."uhf_bx_start"(p_vbx_point "MIMICIV_HOSP@V@UHF"."VBX_POINT")
returns TIMESTAMP(12)
language sql
return cast(p_vbx_point as TIMESTAMP(12));

create or replace function "MIMICIV_HOSP@V@UHF"."uhf_bx_end"()
returns TIMESTAMP(12)
language sql
return "MIMICIV_HOSP@V@UHF"."maxtimestamp"();

create or replace function "MIMICIV_HOSP@V@UHF"."uhf_xe_start"()
returns TIMESTAMP(12)
language sql
return "MIMICIV_HOSP@V@UHF"."mintimestamp"();

create or replace function "MIMICIV_HOSP@V@UHF"."uhf_xe_end"(p_vxe_point "MIMICIV_HOSP@V@UHF"."VXE_POINT")
returns TIMESTAMP(12)
language sql
return cast(p_vxe_point as TIMESTAMP(12));

