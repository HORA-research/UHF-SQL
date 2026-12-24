/*
-- =========================================================================== A
Schema     : joconde@V@DDLM
Creation   : 20261223-1205
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : 
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create history views
-- =========================================================================== A
*/

create or replace view "joconde@V@DDLM".artwork_history AS
  with grouping as
    (
      select "artid" , 
             "UHF".uhf_interval("since" , "UHF".uhf_last())  as "valid_time"
      from "joconde@V@DDLM"."artwork_since"
      union
      select "artid" , 
             "during"  as "valid_time"
      from "joconde@V@DDLM"."artwork_during"
    )
  select *
  from grouping;

create or replace view "joconde@V@DDLM".artwork_title_history AS
  with grouping as
    (
      select "artid" , 
             "title" , 
             "UHF".uhf_interval("title_since" , "UHF".uhf_last())  as "valid_time"
      from "joconde@V@DDLM"."artwork_since"
      union
      select "artid" , 
             "title" , 
             "during"  as "valid_time"
      from "joconde@V@DDLM"."artwork_title_during"
    )
  select *
  from grouping;

create or replace view "joconde@V@DDLM".artlocation_history AS
  with grouping as
    (
      select "artid" , 
             "UHF".uhf_interval("since" , "UHF".uhf_last())  as "valid_time"
      from "joconde@V@DDLM"."artlocation_since"
      union
      select "artid" , 
             "during"  as "valid_time"
      from "joconde@V@DDLM"."artlocation_during"
    )
  select *
  from grouping;

create or replace view "joconde@V@DDLM".artlocation_site_history AS
  with grouping as
    (
      select "artid" , 
             "site" , 
             "UHF".uhf_interval("site_since" , "UHF".uhf_last())  as "valid_time"
      from "joconde@V@DDLM"."artlocation_since"
      union
      select "artid" , 
             "site" , 
             "during"  as "valid_time"
      from "joconde@V@DDLM"."artlocation_site_during"
    )
  select *
  from grouping;

create or replace view "joconde@V@DDLM".artlocation_city_history AS
  with grouping as
    (
      select "artid" , 
             "city" , 
             "UHF".uhf_interval("city_since" , "UHF".uhf_last())  as "valid_time"
      from "joconde@V@DDLM"."artlocation_since"
      union
      select "artid" , 
             "city" , 
             "during"  as "valid_time"
      from "joconde@V@DDLM"."artlocation_city_during"
    )
  select *
  from grouping;

create or replace view "joconde@V@DDLM".artowner_history AS
  with grouping as
    (
      select "artid" , 
             "UHF".uhf_interval("since" , "UHF".uhf_last())  as "valid_time"
      from "joconde@V@DDLM"."artowner_since"
      union
      select "artid" , 
             "during"  as "valid_time"
      from "joconde@V@DDLM"."artowner_during"
    )
  select *
  from grouping;

create or replace view "joconde@V@DDLM".artowner_name_history AS
  with grouping as
    (
      select "artid" , 
             "name" , 
             "UHF".uhf_interval("name_since" , "UHF".uhf_last())  as "valid_time"
      from "joconde@V@DDLM"."artowner_since"
      union
      select "artid" , 
             "name" , 
             "during"  as "valid_time"
      from "joconde@V@DDLM"."artowner_name_during"
    )
  select *
  from grouping;

