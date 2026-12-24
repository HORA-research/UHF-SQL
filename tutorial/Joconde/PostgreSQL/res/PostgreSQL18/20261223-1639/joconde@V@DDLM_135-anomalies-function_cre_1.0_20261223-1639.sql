/*
-- =========================================================================== A
Schema     : joconde@V@DDLM
Creation   : 20261223-1639
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : 
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create the constraint functions.
  Assertion that cannot be defined directly using constraints
-- =========================================================================== A
*/

-- Temporal redundancy check for : artwork_history
create or replace function "joconde@V@DDLM".artwork_history_noredundancy_check
  (artid_ VARCHAR(10))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "artid"
           , "UHF".unfold("valid_time") as point
      from "joconde@V@DDLM".artwork_history
      where "artid" = artid_
    ),
    anomalies as
      (
        select "artid"
             , point
             , count(*) as count
        from unpack
        group by "artid", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'artwork_history relation has no redundancies';
    return true;
  else
    raise warning 'artwork_history relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : artwork_title_history
create or replace function "joconde@V@DDLM".artwork_title_history_nocontradiction_check
  (artid_ VARCHAR(10))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "artid"
        , "title"
        , "UHF".unfold("valid_time") as point
      from "joconde@V@DDLM".artwork_title_history
      where "artid" = artid_
    ),
  anomalies as
    (
      select "artid"
           , point
           , array_agg(distinct "title") as contradictions
      from unpack
      group by "artid", point
      having count("title") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'artwork_title_history relation has no contradiction';
    return true;
  ELSE
    raise warning 'artwork_title_history has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : artwork_title_history -> artwork_history
create or replace function "joconde@V@DDLM".artwork_title_history_artwork_history_denseness_check
  (artid_ VARCHAR(10))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "artid"
           , "UHF".unfold("valid_time") as point
           , 'artwork_title_history' as source
      from "joconde@V@DDLM".artwork_title_history
      where "artid" = artid_
      union
      select "artid"
           , "UHF".unfold("valid_time") as point
           , 'artwork_history' as source
      from "joconde@V@DDLM".artwork_history
      where "artid" = artid_
    ),
    anomalies as
    (
      select "artid"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "artid", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'artwork_title_history and artwork_history are dense';
    return true;
  else
    raise warning 'artwork_title_history and artwork_history are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : artwork_title_history
create or replace function "joconde@V@DDLM".artwork_title_history_noredundancy_check
  (artid_ VARCHAR(10), title_ VARCHAR(100))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "artid", "title"
           , "UHF".unfold("valid_time") as point
      from "joconde@V@DDLM".artwork_title_history
      where "artid" = artid_ and "title" = title_
    ),
    anomalies as
      (
        select "artid", "title"
             , point
             , count(*) as count
        from unpack
        group by "artid", "title", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'artwork_title_history relation has no redundancies';
    return true;
  else
    raise warning 'artwork_title_history relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : artlocation_history
create or replace function "joconde@V@DDLM".artlocation_history_noredundancy_check
  (artid_ VARCHAR(10))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "artid"
           , "UHF".unfold("valid_time") as point
      from "joconde@V@DDLM".artlocation_history
      where "artid" = artid_
    ),
    anomalies as
      (
        select "artid"
             , point
             , count(*) as count
        from unpack
        group by "artid", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'artlocation_history relation has no redundancies';
    return true;
  else
    raise warning 'artlocation_history relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : artlocation_site_history
create or replace function "joconde@V@DDLM".artlocation_site_history_nocontradiction_check
  (artid_ VARCHAR(10))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "artid"
        , "site"
        , "UHF".unfold("valid_time") as point
      from "joconde@V@DDLM".artlocation_site_history
      where "artid" = artid_
    ),
  anomalies as
    (
      select "artid"
           , point
           , array_agg(distinct "site") as contradictions
      from unpack
      group by "artid", point
      having count("site") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'artlocation_site_history relation has no contradiction';
    return true;
  ELSE
    raise warning 'artlocation_site_history has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : artlocation_site_history -> artlocation_history
create or replace function "joconde@V@DDLM".artlocation_site_history_artlocation_history_denseness_check
  (artid_ VARCHAR(10))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "artid"
           , "UHF".unfold("valid_time") as point
           , 'artlocation_site_history' as source
      from "joconde@V@DDLM".artlocation_site_history
      where "artid" = artid_
      union
      select "artid"
           , "UHF".unfold("valid_time") as point
           , 'artlocation_history' as source
      from "joconde@V@DDLM".artlocation_history
      where "artid" = artid_
    ),
    anomalies as
    (
      select "artid"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "artid", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'artlocation_site_history and artlocation_history are dense';
    return true;
  else
    raise warning 'artlocation_site_history and artlocation_history are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : artlocation_site_history
create or replace function "joconde@V@DDLM".artlocation_site_history_noredundancy_check
  (artid_ VARCHAR(10), site_ VARCHAR(60))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "artid", "site"
           , "UHF".unfold("valid_time") as point
      from "joconde@V@DDLM".artlocation_site_history
      where "artid" = artid_ and "site" = site_
    ),
    anomalies as
      (
        select "artid", "site"
             , point
             , count(*) as count
        from unpack
        group by "artid", "site", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'artlocation_site_history relation has no redundancies';
    return true;
  else
    raise warning 'artlocation_site_history relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : artlocation_city_history
create or replace function "joconde@V@DDLM".artlocation_city_history_nocontradiction_check
  (artid_ VARCHAR(10))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "artid"
        , "city"
        , "UHF".unfold("valid_time") as point
      from "joconde@V@DDLM".artlocation_city_history
      where "artid" = artid_
    ),
  anomalies as
    (
      select "artid"
           , point
           , array_agg(distinct "city") as contradictions
      from unpack
      group by "artid", point
      having count("city") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'artlocation_city_history relation has no contradiction';
    return true;
  ELSE
    raise warning 'artlocation_city_history has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : artlocation_city_history -> artlocation_history
create or replace function "joconde@V@DDLM".artlocation_city_history_artlocation_history_denseness_check
  (artid_ VARCHAR(10))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "artid"
           , "UHF".unfold("valid_time") as point
           , 'artlocation_city_history' as source
      from "joconde@V@DDLM".artlocation_city_history
      where "artid" = artid_
      union
      select "artid"
           , "UHF".unfold("valid_time") as point
           , 'artlocation_history' as source
      from "joconde@V@DDLM".artlocation_history
      where "artid" = artid_
    ),
    anomalies as
    (
      select "artid"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "artid", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'artlocation_city_history and artlocation_history are dense';
    return true;
  else
    raise warning 'artlocation_city_history and artlocation_history are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : artlocation_city_history
create or replace function "joconde@V@DDLM".artlocation_city_history_noredundancy_check
  (artid_ VARCHAR(10), city_ VARCHAR(60))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "artid", "city"
           , "UHF".unfold("valid_time") as point
      from "joconde@V@DDLM".artlocation_city_history
      where "artid" = artid_ and "city" = city_
    ),
    anomalies as
      (
        select "artid", "city"
             , point
             , count(*) as count
        from unpack
        group by "artid", "city", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'artlocation_city_history relation has no redundancies';
    return true;
  else
    raise warning 'artlocation_city_history relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : artowner_history
create or replace function "joconde@V@DDLM".artowner_history_noredundancy_check
  (artid_ VARCHAR(10))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "artid"
           , "UHF".unfold("valid_time") as point
      from "joconde@V@DDLM".artowner_history
      where "artid" = artid_
    ),
    anomalies as
      (
        select "artid"
             , point
             , count(*) as count
        from unpack
        group by "artid", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'artowner_history relation has no redundancies';
    return true;
  else
    raise warning 'artowner_history relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal contradiction check for : artowner_name_history
create or replace function "joconde@V@DDLM".artowner_name_history_nocontradiction_check
  (artid_ VARCHAR(10))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "artid"
        , "name"
        , "UHF".unfold("valid_time") as point
      from "joconde@V@DDLM".artowner_name_history
      where "artid" = artid_
    ),
  anomalies as
    (
      select "artid"
           , point
           , array_agg(distinct "name") as contradictions
      from unpack
      group by "artid", point
      having count("name") > 1
    )
  select * into _rec
  from anomalies
  where array_length(contradictions, 1) > 1;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'artowner_name_history relation has no contradiction';
    return true;
  ELSE
    raise warning 'artowner_name_history has % contradiction', _nbTuple;
    return false;
  end if;
end
$$;

-- Temporal denseness check for : artowner_name_history -> artowner_history
create or replace function "joconde@V@DDLM".artowner_name_history_artowner_history_denseness_check
  (artid_ VARCHAR(10))
  returns Boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "artid"
           , "UHF".unfold("valid_time") as point
           , 'artowner_name_history' as source
      from "joconde@V@DDLM".artowner_name_history
      where "artid" = artid_
      union
      select "artid"
           , "UHF".unfold("valid_time") as point
           , 'artowner_history' as source
      from "joconde@V@DDLM".artowner_history
      where "artid" = artid_
    ),
    anomalies as
    (
      select "artid"
           , point
           , array_agg(distinct source) as sources
      from unpack
      group by "artid", point
    )
  select * into _rec
  from anomalies
  where array_length(sources, 1) < 2;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'artowner_name_history and artowner_history are dense';
    return true;
  else
    raise warning 'artowner_name_history and artowner_history are not dense';
    return false;
  end if;
end
$$;

-- Temporal redundancy check for : artowner_name_history
create or replace function "joconde@V@DDLM".artowner_name_history_noredundancy_check
  (artid_ VARCHAR(10), name_ VARCHAR(60))
  returns boolean
  language 'plpgsql'
  volatile
as
$$
declare
  _rec RECORD;
  _nbTuple INT;
begin
  with unpack as
    (
      select "artid", "name"
           , "UHF".unfold("valid_time") as point
      from "joconde@V@DDLM".artowner_name_history
      where "artid" = artid_ and "name" = name_
    ),
    anomalies as
      (
        select "artid", "name"
             , point
             , count(*) as count
        from unpack
        group by "artid", "name", point
        having count(*) > 1
      )
  select * into _rec
  from anomalies;
  --
  get diagnostics _nbTuple = row_count;
  if (_nbTuple = 0) then
    raise notice 'artowner_name_history relation has no redundancies';
    return true;
  else
    raise warning 'artowner_name_history relation has % redundancies', _nbTuple;
    return false;
  end if;
end
$$;

