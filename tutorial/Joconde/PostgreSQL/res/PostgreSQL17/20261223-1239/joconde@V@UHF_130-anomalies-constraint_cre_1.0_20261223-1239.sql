/*
-- =========================================================================== A
Schema     : joconde@V@UHF
Creation   : 20261223-1239
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : PostgreSQL 17
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create temporal constraints
-- =========================================================================== A
*/

-- No redundancy constraint for artwork_title_during
alter table "joconde@V@UHF"."artwork_title_during"
  add constraint artwork_title_during_redundancy
  exclude using gist("artid" WITH =, "title" WITH =,"during" WITH &&);

comment on constraint artwork_title_during_redundancy on "joconde@V@UHF"."artwork_title_during" is 'Check redundancy constraint for artwork_title_during';

-- No redundancy constraint for artwork_history
alter table "joconde@V@UHF"."artwork_history"
  add constraint artwork_history_redundancy
  exclude using gist("artid" WITH =,"valid_time" WITH &&);

comment on constraint artwork_history_redundancy on "joconde@V@UHF"."artwork_history" is 'Check redundancy constraint for artwork_history';

-- No redundancy constraint for artlocation_history
alter table "joconde@V@UHF"."artlocation_history"
  add constraint artlocation_history_redundancy
  exclude using gist("artid" WITH =,"valid_time" WITH &&);

comment on constraint artlocation_history_redundancy on "joconde@V@UHF"."artlocation_history" is 'Check redundancy constraint for artlocation_history';

-- No redundancy constraint for artlocation_site_during
alter table "joconde@V@UHF"."artlocation_site_during"
  add constraint artlocation_site_during_redundancy
  exclude using gist("artid" WITH =, "site" WITH =,"during" WITH &&);

comment on constraint artlocation_site_during_redundancy on "joconde@V@UHF"."artlocation_site_during" is 'Check redundancy constraint for artlocation_site_during';

-- No redundancy constraint for artlocation_city_during
alter table "joconde@V@UHF"."artlocation_city_during"
  add constraint artlocation_city_during_redundancy
  exclude using gist("artid" WITH =, "city" WITH =,"during" WITH &&);

comment on constraint artlocation_city_during_redundancy on "joconde@V@UHF"."artlocation_city_during" is 'Check redundancy constraint for artlocation_city_during';

-- No redundancy constraint for artowner_name_during
alter table "joconde@V@UHF"."artowner_name_during"
  add constraint artowner_name_during_redundancy
  exclude using gist("artid" WITH =, "name" WITH =,"during" WITH &&);

comment on constraint artowner_name_during_redundancy on "joconde@V@UHF"."artowner_name_during" is 'Check redundancy constraint for artowner_name_during';

-- No redundancy constraint for artowner_history
alter table "joconde@V@UHF"."artowner_history"
  add constraint artowner_history_redundancy
  exclude using gist("artid" WITH =,"valid_time" WITH &&);

comment on constraint artowner_history_redundancy on "joconde@V@UHF"."artowner_history" is 'Check redundancy constraint for artowner_history';

-- No contradiction constraint for artwork_title_during
alter table "joconde@V@UHF"."artwork_title_during"
  add constraint artwork_title_during_contradiction
exclude using gist("artid" WITH =, "title" WITH <>, "during" WITH &&);

comment on constraint artwork_title_during_contradiction on "joconde@V@UHF"."artwork_title_during" is 'Check contradiction constraint';

-- No contradiction constraint for artlocation_site_during
alter table "joconde@V@UHF"."artlocation_site_during"
  add constraint artlocation_site_during_contradiction
exclude using gist("artid" WITH =, "site" WITH <>, "during" WITH &&);

comment on constraint artlocation_site_during_contradiction on "joconde@V@UHF"."artlocation_site_during" is 'Check contradiction constraint';

-- No contradiction constraint for artlocation_city_during
alter table "joconde@V@UHF"."artlocation_city_during"
  add constraint artlocation_city_during_contradiction
exclude using gist("artid" WITH =, "city" WITH <>, "during" WITH &&);

comment on constraint artlocation_city_during_contradiction on "joconde@V@UHF"."artlocation_city_during" is 'Check contradiction constraint';

-- No contradiction constraint for artowner_name_during
alter table "joconde@V@UHF"."artowner_name_during"
  add constraint artowner_name_during_contradiction
exclude using gist("artid" WITH =, "name" WITH <>, "during" WITH &&);

comment on constraint artowner_name_during_contradiction on "joconde@V@UHF"."artowner_name_during" is 'Check contradiction constraint';

-- No circumlocution constraint for artwork_title_during
alter table "joconde@V@UHF"."artwork_title_during"
  add constraint artwork_title_during_circumlocution
  exclude using gist("artid" WITH = , "title" WITH =,"during" WITH -|-);

 comment on constraint artwork_title_during_circumlocution on "joconde@V@UHF"."artwork_title_during" is 'Check circumlocution constraint for artwork_title_during';

-- No circumlocution constraint for artwork_history
alter table "joconde@V@UHF"."artwork_history"
  add constraint artwork_history_circumlocution
  exclude using gist("artid" WITH = ,"valid_time" WITH -|-);

 comment on constraint artwork_history_circumlocution on "joconde@V@UHF"."artwork_history" is 'Check circumlocution constraint for artwork_history';

-- No circumlocution constraint for artlocation_history
alter table "joconde@V@UHF"."artlocation_history"
  add constraint artlocation_history_circumlocution
  exclude using gist("artid" WITH = ,"valid_time" WITH -|-);

 comment on constraint artlocation_history_circumlocution on "joconde@V@UHF"."artlocation_history" is 'Check circumlocution constraint for artlocation_history';

-- No circumlocution constraint for artlocation_site_during
alter table "joconde@V@UHF"."artlocation_site_during"
  add constraint artlocation_site_during_circumlocution
  exclude using gist("artid" WITH = , "site" WITH =,"during" WITH -|-);

 comment on constraint artlocation_site_during_circumlocution on "joconde@V@UHF"."artlocation_site_during" is 'Check circumlocution constraint for artlocation_site_during';

-- No circumlocution constraint for artlocation_city_during
alter table "joconde@V@UHF"."artlocation_city_during"
  add constraint artlocation_city_during_circumlocution
  exclude using gist("artid" WITH = , "city" WITH =,"during" WITH -|-);

 comment on constraint artlocation_city_during_circumlocution on "joconde@V@UHF"."artlocation_city_during" is 'Check circumlocution constraint for artlocation_city_during';

-- No circumlocution constraint for artowner_name_during
alter table "joconde@V@UHF"."artowner_name_during"
  add constraint artowner_name_during_circumlocution
  exclude using gist("artid" WITH = , "name" WITH =,"during" WITH -|-);

 comment on constraint artowner_name_during_circumlocution on "joconde@V@UHF"."artowner_name_during" is 'Check circumlocution constraint for artowner_name_during';

-- No circumlocution constraint for artowner_history
alter table "joconde@V@UHF"."artowner_history"
  add constraint artowner_history_circumlocution
  exclude using gist("artid" WITH = ,"valid_time" WITH -|-);

 comment on constraint artowner_history_circumlocution on "joconde@V@UHF"."artowner_history" is 'Check circumlocution constraint for artowner_history';

