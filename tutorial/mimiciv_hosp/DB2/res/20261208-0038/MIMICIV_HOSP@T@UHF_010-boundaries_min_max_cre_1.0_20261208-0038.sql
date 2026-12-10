/*
-- =========================================================================== A
Schema      : MIMICIV_HOSP@T@UHF
Creation    : 20261208-0038
Encoding    : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme  : IBM DB2 11.5
Responsable : uhf
Version     : 1.0
Status      : dev
Objet       : Create temporal min and max boundary functions
-- =========================================================================== A
*/

create or replace function "MIMICIV_HOSP@T@UHF"."mintimestamp"()
returns TIMESTAMP(12)
language sql
return timestamp('0001-01-01 00:00:00.000000');

create or replace function "MIMICIV_HOSP@T@UHF"."maxtimestamp"()
returns TIMESTAMP(12)
language sql
return timestamp('9999-12-30 00:00:00.000000');

create or replace function "MIMICIV_HOSP@T@UHF"."uhf_tbx_start"(p_transaction_start TIMESTAMP(12))
returns TIMESTAMP(12)
language sql
return cast(p_transaction_start as TIMESTAMP(12));

create or replace function "MIMICIV_HOSP@T@UHF"."uhf_tbx_end"()
returns TIMESTAMP(12)
language sql
return "MIMICIV_HOSP@T@UHF"."maxtimestamp"();

