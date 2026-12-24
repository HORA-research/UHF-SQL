/*
-- =========================================================================== A
Schema     : joconde@V@UHF
Creation   : 20261223-1637
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : PostgreSQL 18
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create history views
-- =========================================================================== A
*/

create or replace view "joconde@V@UHF".artwork_title_history AS
  with grouping as
    (
      select "artid" , 
             "title" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "joconde@V@UHF"."artwork_title_since"
      union
      select "artid" , 
             "title" , 
             "during"  as "valid_time"
      from "joconde@V@UHF"."artwork_title_during"
      union
      select "artid" , 
             "title" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "joconde@V@UHF"."artwork_title_until"
    )
  select *
  from grouping;

create or replace view "joconde@V@UHF".artlocation_site_history AS
  with grouping as
    (
      select "artid" , 
             "site" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "joconde@V@UHF"."artlocation_site_since"
      union
      select "artid" , 
             "site" , 
             "during"  as "valid_time"
      from "joconde@V@UHF"."artlocation_site_during"
      union
      select "artid" , 
             "site" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "joconde@V@UHF"."artlocation_site_until"
    )
  select *
  from grouping;

create or replace view "joconde@V@UHF".artlocation_city_history AS
  with grouping as
    (
      select "artid" , 
             "city" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "joconde@V@UHF"."artlocation_city_since"
      union
      select "artid" , 
             "city" , 
             "during"  as "valid_time"
      from "joconde@V@UHF"."artlocation_city_during"
      union
      select "artid" , 
             "city" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "joconde@V@UHF"."artlocation_city_until"
    )
  select *
  from grouping;

create or replace view "joconde@V@UHF".artowner_name_history AS
  with grouping as
    (
      select "artid" , 
             "name" , 
             "UHF".uhf_interval_bx("since")  as "valid_time"
      from "joconde@V@UHF"."artowner_name_since"
      union
      select "artid" , 
             "name" , 
             "during"  as "valid_time"
      from "joconde@V@UHF"."artowner_name_during"
      union
      select "artid" , 
             "name" , 
             "UHF".uhf_interval_xe("until")  as "valid_time"
      from "joconde@V@UHF"."artowner_name_until"
    )
  select *
  from grouping;

