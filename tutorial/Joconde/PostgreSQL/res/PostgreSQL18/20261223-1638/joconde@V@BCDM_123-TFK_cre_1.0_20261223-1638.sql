/*
-- =========================================================================== A
Schema     : joconde@V@BCDM
Creation   : 20261223-1638
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : 
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create the referential key constraint functions
-- =========================================================================== A
*/

-- Temporal foreign key : artlocation_during -> artwork_during
alter table "joconde@V@BCDM"."artlocation_during"
  add constraint artlocation_fk0 foreign key ("artid", period "during")
    references "joconde@V@BCDM"."artwork_during" ("artid", period "during");

-- Temporal foreign key : artowner_during -> artwork_during
alter table "joconde@V@BCDM"."artowner_during"
  add constraint artowner_fk0 foreign key ("artid", period "during")
    references "joconde@V@BCDM"."artwork_during" ("artid", period "during");

