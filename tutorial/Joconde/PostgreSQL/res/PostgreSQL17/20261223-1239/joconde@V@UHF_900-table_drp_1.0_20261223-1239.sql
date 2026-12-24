/*
-- =========================================================================== A
Schema     : joconde@V@UHF
Creation   : 20261223-1239
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : PostgreSQL 17
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Drop tables
-- =========================================================================== A
*/

drop table "joconde@V@UHF"."artwork_history" cascade;

drop table "joconde@V@UHF"."artwork_title_since" cascade;

drop table "joconde@V@UHF"."artwork_title_during" cascade;

drop table "joconde@V@UHF"."artwork_title_until" cascade;

drop table "joconde@V@UHF"."artlocation_history" cascade;

drop table "joconde@V@UHF"."artlocation_site_since" cascade;

drop table "joconde@V@UHF"."artlocation_site_during" cascade;

drop table "joconde@V@UHF"."artlocation_site_until" cascade;

drop table "joconde@V@UHF"."artlocation_city_since" cascade;

drop table "joconde@V@UHF"."artlocation_city_during" cascade;

drop table "joconde@V@UHF"."artlocation_city_until" cascade;

drop table "joconde@V@UHF"."artowner_history" cascade;

drop table "joconde@V@UHF"."artowner_name_since" cascade;

drop table "joconde@V@UHF"."artowner_name_during" cascade;

drop table "joconde@V@UHF"."artowner_name_until" cascade;

