/*
-- =========================================================================== A
Schema     : joconde@V@UHF
Creation   : 20261223-1637
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : PostgreSQL 18
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create the referential key constraint functions
-- =========================================================================== A
*/

-- Temporal foreign key : artlocation_history -> artwork_history
alter table "joconde@V@UHF"."artlocation_history"
  add constraint artlocation_fk0 foreign key ("artid", period "valid_time")
    references "joconde@V@UHF"."artwork_history" ("artid", period "valid_time");

-- Temporal foreign key : artowner_history -> artwork_history
alter table "joconde@V@UHF"."artowner_history"
  add constraint artowner_fk0 foreign key ("artid", period "valid_time")
    references "joconde@V@UHF"."artwork_history" ("artid", period "valid_time");

