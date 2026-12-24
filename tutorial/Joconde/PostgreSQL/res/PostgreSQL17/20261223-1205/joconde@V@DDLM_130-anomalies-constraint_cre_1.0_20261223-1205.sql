/*
-- =========================================================================== A
Schema     : joconde@V@DDLM
Creation   : 20261223-1205
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : 
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create temporal constraints
-- =========================================================================== A
*/

-- No redundancy constraint for artwork_title_during
alter table "joconde@V@DDLM"."artwork_title_during"
  add constraint artwork_title_during_redundancy
  exclude using gist("artid" WITH =, "title" WITH =,"during" WITH &&);

comment on constraint artwork_title_during_redundancy on "joconde@V@DDLM"."artwork_title_during" is 'Check redundancy constraint for artwork_title_during';

-- No redundancy constraint for artwork_during
alter table "joconde@V@DDLM"."artwork_during"
  add constraint artwork_during_redundancy
  exclude using gist("artid" WITH =,"during" WITH &&);

comment on constraint artwork_during_redundancy on "joconde@V@DDLM"."artwork_during" is 'Check redundancy constraint for artwork_during';

-- No redundancy constraint for artlocation_during
alter table "joconde@V@DDLM"."artlocation_during"
  add constraint artlocation_during_redundancy
  exclude using gist("artid" WITH =,"during" WITH &&);

comment on constraint artlocation_during_redundancy on "joconde@V@DDLM"."artlocation_during" is 'Check redundancy constraint for artlocation_during';

-- No redundancy constraint for artlocation_site_during
alter table "joconde@V@DDLM"."artlocation_site_during"
  add constraint artlocation_site_during_redundancy
  exclude using gist("artid" WITH =, "site" WITH =,"during" WITH &&);

comment on constraint artlocation_site_during_redundancy on "joconde@V@DDLM"."artlocation_site_during" is 'Check redundancy constraint for artlocation_site_during';

-- No redundancy constraint for artlocation_city_during
alter table "joconde@V@DDLM"."artlocation_city_during"
  add constraint artlocation_city_during_redundancy
  exclude using gist("artid" WITH =, "city" WITH =,"during" WITH &&);

comment on constraint artlocation_city_during_redundancy on "joconde@V@DDLM"."artlocation_city_during" is 'Check redundancy constraint for artlocation_city_during';

-- No redundancy constraint for artowner_name_during
alter table "joconde@V@DDLM"."artowner_name_during"
  add constraint artowner_name_during_redundancy
  exclude using gist("artid" WITH =, "name" WITH =,"during" WITH &&);

comment on constraint artowner_name_during_redundancy on "joconde@V@DDLM"."artowner_name_during" is 'Check redundancy constraint for artowner_name_during';

-- No redundancy constraint for artowner_during
alter table "joconde@V@DDLM"."artowner_during"
  add constraint artowner_during_redundancy
  exclude using gist("artid" WITH =,"during" WITH &&);

comment on constraint artowner_during_redundancy on "joconde@V@DDLM"."artowner_during" is 'Check redundancy constraint for artowner_during';

-- No contradiction constraint for artwork_title_during
alter table "joconde@V@DDLM"."artwork_title_during"
  add constraint artwork_title_during_contradiction
exclude using gist("artid" WITH =, "title" WITH <>, "during" WITH &&);

comment on constraint artwork_title_during_contradiction on "joconde@V@DDLM"."artwork_title_during" is 'Check contradiction constraint';

-- No contradiction constraint for artlocation_site_during
alter table "joconde@V@DDLM"."artlocation_site_during"
  add constraint artlocation_site_during_contradiction
exclude using gist("artid" WITH =, "site" WITH <>, "during" WITH &&);

comment on constraint artlocation_site_during_contradiction on "joconde@V@DDLM"."artlocation_site_during" is 'Check contradiction constraint';

-- No contradiction constraint for artlocation_city_during
alter table "joconde@V@DDLM"."artlocation_city_during"
  add constraint artlocation_city_during_contradiction
exclude using gist("artid" WITH =, "city" WITH <>, "during" WITH &&);

comment on constraint artlocation_city_during_contradiction on "joconde@V@DDLM"."artlocation_city_during" is 'Check contradiction constraint';

-- No contradiction constraint for artowner_name_during
alter table "joconde@V@DDLM"."artowner_name_during"
  add constraint artowner_name_during_contradiction
exclude using gist("artid" WITH =, "name" WITH <>, "during" WITH &&);

comment on constraint artowner_name_during_contradiction on "joconde@V@DDLM"."artowner_name_during" is 'Check contradiction constraint';

-- No circumlocution constraint for artwork_title_during
alter table "joconde@V@DDLM"."artwork_title_during"
  add constraint artwork_title_during_circumlocution
  exclude using gist("artid" WITH = , "title" WITH =,"during" WITH -|-);

 comment on constraint artwork_title_during_circumlocution on "joconde@V@DDLM"."artwork_title_during" is 'Check circumlocution constraint for artwork_title_during';

-- No circumlocution constraint for artwork_during
alter table "joconde@V@DDLM"."artwork_during"
  add constraint artwork_during_circumlocution
  exclude using gist("artid" WITH = ,"during" WITH -|-);

 comment on constraint artwork_during_circumlocution on "joconde@V@DDLM"."artwork_during" is 'Check circumlocution constraint for artwork_during';

-- No circumlocution constraint for artlocation_during
alter table "joconde@V@DDLM"."artlocation_during"
  add constraint artlocation_during_circumlocution
  exclude using gist("artid" WITH = ,"during" WITH -|-);

 comment on constraint artlocation_during_circumlocution on "joconde@V@DDLM"."artlocation_during" is 'Check circumlocution constraint for artlocation_during';

-- No circumlocution constraint for artlocation_site_during
alter table "joconde@V@DDLM"."artlocation_site_during"
  add constraint artlocation_site_during_circumlocution
  exclude using gist("artid" WITH = , "site" WITH =,"during" WITH -|-);

 comment on constraint artlocation_site_during_circumlocution on "joconde@V@DDLM"."artlocation_site_during" is 'Check circumlocution constraint for artlocation_site_during';

-- No circumlocution constraint for artlocation_city_during
alter table "joconde@V@DDLM"."artlocation_city_during"
  add constraint artlocation_city_during_circumlocution
  exclude using gist("artid" WITH = , "city" WITH =,"during" WITH -|-);

 comment on constraint artlocation_city_during_circumlocution on "joconde@V@DDLM"."artlocation_city_during" is 'Check circumlocution constraint for artlocation_city_during';

-- No circumlocution constraint for artowner_name_during
alter table "joconde@V@DDLM"."artowner_name_during"
  add constraint artowner_name_during_circumlocution
  exclude using gist("artid" WITH = , "name" WITH =,"during" WITH -|-);

 comment on constraint artowner_name_during_circumlocution on "joconde@V@DDLM"."artowner_name_during" is 'Check circumlocution constraint for artowner_name_during';

-- No circumlocution constraint for artowner_during
alter table "joconde@V@DDLM"."artowner_during"
  add constraint artowner_during_circumlocution
  exclude using gist("artid" WITH = ,"during" WITH -|-);

 comment on constraint artowner_during_circumlocution on "joconde@V@DDLM"."artowner_during" is 'Check circumlocution constraint for artowner_during';

