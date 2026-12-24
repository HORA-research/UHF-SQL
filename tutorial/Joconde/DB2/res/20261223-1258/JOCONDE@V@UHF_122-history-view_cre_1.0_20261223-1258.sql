/*
-- =========================================================================== A
Schema      : JOCONDE@V@UHF
Creation    : 20261223-1258
Encoding    : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme  : IBM DB2 11.5
Responsable : uhf
Version     : 1.0
Status      : dev
Objet       : Create history views
-- =========================================================================== A
*/

create or replace view "JOCONDE@V@UHF"."ARTWORK_TITLE_history" as
  with grouping as
    (
      select "ARTID", "TITLE",
             "JOCONDE@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "JOCONDE@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "JOCONDE@V@UHF"."ARTWORK_TITLE_since"
      union
      select "ARTID", "TITLE",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "JOCONDE@V@UHF"."ARTWORK_TITLE_during"
      union
      select "ARTID", "TITLE",
             "JOCONDE@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "JOCONDE@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "JOCONDE@V@UHF"."ARTWORK_TITLE_until"
    )
  select *
  from grouping;

create or replace view "JOCONDE@V@UHF"."ARTLOCATION_SITE_history" as
  with grouping as
    (
      select "ARTID", "SITE",
             "JOCONDE@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "JOCONDE@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "JOCONDE@V@UHF"."ARTLOCATION_SITE_since"
      union
      select "ARTID", "SITE",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "JOCONDE@V@UHF"."ARTLOCATION_SITE_during"
      union
      select "ARTID", "SITE",
             "JOCONDE@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "JOCONDE@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "JOCONDE@V@UHF"."ARTLOCATION_SITE_until"
    )
  select *
  from grouping;

create or replace view "JOCONDE@V@UHF"."ARTLOCATION_CITY_history" as
  with grouping as
    (
      select "ARTID", "CITY",
             "JOCONDE@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "JOCONDE@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "JOCONDE@V@UHF"."ARTLOCATION_CITY_since"
      union
      select "ARTID", "CITY",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "JOCONDE@V@UHF"."ARTLOCATION_CITY_during"
      union
      select "ARTID", "CITY",
             "JOCONDE@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "JOCONDE@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "JOCONDE@V@UHF"."ARTLOCATION_CITY_until"
    )
  select *
  from grouping;

create or replace view "JOCONDE@V@UHF"."ARTOWNER_NAME_history" as
  with grouping as
    (
      select "ARTID", "NAME",
             "JOCONDE@V@UHF"."uhf_bx_start"("since") as "valid_time_start",
             "JOCONDE@V@UHF"."uhf_bx_end"() as "valid_time_end"
      from "JOCONDE@V@UHF"."ARTOWNER_NAME_since"
      union
      select "ARTID", "NAME",
             "during_start" as "valid_time_start",
             "during_end" as "valid_time_end"
      from "JOCONDE@V@UHF"."ARTOWNER_NAME_during"
      union
      select "ARTID", "NAME",
             "JOCONDE@V@UHF"."uhf_xe_start"() as "valid_time_start",
             "JOCONDE@V@UHF"."uhf_xe_end"("until") as "valid_time_end"
      from "JOCONDE@V@UHF"."ARTOWNER_NAME_until"
    )
  select *
  from grouping;

