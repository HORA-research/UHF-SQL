/*
-- =========================================================================== A
Schema      : JOCONDE@V@UHF
Creation    : 20261223-1258
Encoding    : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme  : IBM DB2 11.5
Responsable : uhf
Version     : 1.0
Status      : dev
Objet       : Create temporal anomalies constraints
-- =========================================================================== A
*/

--#SET TERMINATOR @

------------------------------------------------------------
-- ARTWORK_history : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : ARTWORK_history
create or replace trigger "ARTWORK_history_redundancy_ins_trg"
  no cascade before insert on "JOCONDE@V@UHF"."ARTWORK_history"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTWORK_history" T
    where T."ARTID" = N."ARTID"
      and T."valid_time_start" < N."valid_time_end"
      and N."valid_time_start" < T."valid_time_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : ARTWORK_history
create or replace trigger "ARTWORK_history_redundancy_upd_trg"
  no cascade before update on "JOCONDE@V@UHF"."ARTWORK_history"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTWORK_history" T
    where T."ARTID" = N."ARTID"
      and T."valid_time_start" < N."valid_time_end"
      and N."valid_time_start" < T."valid_time_end"
      and not (
        T."ARTID" = O."ARTID"
        and T."valid_time_start" = O."valid_time_start"
        and T."valid_time_end" = O."valid_time_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- ARTWORK_history : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : ARTWORK_history
create or replace trigger "ARTWORK_history_circumlocution_ins_trg"
  no cascade before insert on "JOCONDE@V@UHF"."ARTWORK_history"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTWORK_history" T
    where T."ARTID" = N."ARTID"
      and (T."valid_time_end" = N."valid_time_start"
           or T."valid_time_start" = N."valid_time_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : ARTWORK_history
create or replace trigger "ARTWORK_history_circumlocution_upd_trg"
  no cascade before update on "JOCONDE@V@UHF"."ARTWORK_history"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTWORK_history" T
    where T."ARTID" = N."ARTID"
      and (T."valid_time_end" = N."valid_time_start"
           or T."valid_time_start" = N."valid_time_end")
      and not (
        T."ARTID" = O."ARTID"
        and T."valid_time_start" = O."valid_time_start"
        and T."valid_time_end" = O."valid_time_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- ARTWORK_TITLE_during : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : ARTWORK_TITLE_during
create or replace trigger "ARTWORK_TITLE_during_redundancy_ins_trg"
  no cascade before insert on "JOCONDE@V@UHF"."ARTWORK_TITLE_during"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTWORK_TITLE_during" T
    where T."ARTID" = N."ARTID"
      and T."TITLE" = N."TITLE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : ARTWORK_TITLE_during
create or replace trigger "ARTWORK_TITLE_during_redundancy_upd_trg"
  no cascade before update on "JOCONDE@V@UHF"."ARTWORK_TITLE_during"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTWORK_TITLE_during" T
    where T."ARTID" = N."ARTID"
      and T."TITLE" = N."TITLE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."ARTID" = O."ARTID"
        and T."TITLE" = O."TITLE"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- ARTWORK_TITLE_during : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : ARTWORK_TITLE_during
create or replace trigger "ARTWORK_TITLE_during_circumlocution_ins_trg"
  no cascade before insert on "JOCONDE@V@UHF"."ARTWORK_TITLE_during"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTWORK_TITLE_during" T
    where T."ARTID" = N."ARTID"
      and T."TITLE" = N."TITLE"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : ARTWORK_TITLE_during
create or replace trigger "ARTWORK_TITLE_during_circumlocution_upd_trg"
  no cascade before update on "JOCONDE@V@UHF"."ARTWORK_TITLE_during"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTWORK_TITLE_during" T
    where T."ARTID" = N."ARTID"
      and T."TITLE" = N."TITLE"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."ARTID" = O."ARTID"
        and T."TITLE" = O."TITLE"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- ARTWORK_TITLE_during : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : ARTWORK_TITLE_during
create or replace trigger "ARTWORK_TITLE_during_contradiction_ins_trg"
  no cascade before insert on "JOCONDE@V@UHF"."ARTWORK_TITLE_during"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTWORK_TITLE_during" T
    where T."ARTID" = N."ARTID"
      and T."TITLE" <> N."TITLE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : ARTWORK_TITLE_during
create or replace trigger "ARTWORK_TITLE_during_contradiction_upd_trg"
  no cascade before update on "JOCONDE@V@UHF"."ARTWORK_TITLE_during"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTWORK_TITLE_during" T
    where T."ARTID" = N."ARTID"
      and T."TITLE" <> N."TITLE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."ARTID" = O."ARTID"
        and T."TITLE" = O."TITLE"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- ARTLOCATION_history : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : ARTLOCATION_history
create or replace trigger "ARTLOCATION_history_redundancy_ins_trg"
  no cascade before insert on "JOCONDE@V@UHF"."ARTLOCATION_history"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTLOCATION_history" T
    where T."ARTID" = N."ARTID"
      and T."valid_time_start" < N."valid_time_end"
      and N."valid_time_start" < T."valid_time_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : ARTLOCATION_history
create or replace trigger "ARTLOCATION_history_redundancy_upd_trg"
  no cascade before update on "JOCONDE@V@UHF"."ARTLOCATION_history"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTLOCATION_history" T
    where T."ARTID" = N."ARTID"
      and T."valid_time_start" < N."valid_time_end"
      and N."valid_time_start" < T."valid_time_end"
      and not (
        T."ARTID" = O."ARTID"
        and T."valid_time_start" = O."valid_time_start"
        and T."valid_time_end" = O."valid_time_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- ARTLOCATION_history : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : ARTLOCATION_history
create or replace trigger "ARTLOCATION_history_circumlocution_ins_trg"
  no cascade before insert on "JOCONDE@V@UHF"."ARTLOCATION_history"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTLOCATION_history" T
    where T."ARTID" = N."ARTID"
      and (T."valid_time_end" = N."valid_time_start"
           or T."valid_time_start" = N."valid_time_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : ARTLOCATION_history
create or replace trigger "ARTLOCATION_history_circumlocution_upd_trg"
  no cascade before update on "JOCONDE@V@UHF"."ARTLOCATION_history"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTLOCATION_history" T
    where T."ARTID" = N."ARTID"
      and (T."valid_time_end" = N."valid_time_start"
           or T."valid_time_start" = N."valid_time_end")
      and not (
        T."ARTID" = O."ARTID"
        and T."valid_time_start" = O."valid_time_start"
        and T."valid_time_end" = O."valid_time_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- ARTLOCATION_SITE_during : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : ARTLOCATION_SITE_during
create or replace trigger "ARTLOCATION_SITE_during_redundancy_ins_trg"
  no cascade before insert on "JOCONDE@V@UHF"."ARTLOCATION_SITE_during"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTLOCATION_SITE_during" T
    where T."ARTID" = N."ARTID"
      and T."SITE" = N."SITE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : ARTLOCATION_SITE_during
create or replace trigger "ARTLOCATION_SITE_during_redundancy_upd_trg"
  no cascade before update on "JOCONDE@V@UHF"."ARTLOCATION_SITE_during"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTLOCATION_SITE_during" T
    where T."ARTID" = N."ARTID"
      and T."SITE" = N."SITE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."ARTID" = O."ARTID"
        and T."SITE" = O."SITE"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- ARTLOCATION_SITE_during : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : ARTLOCATION_SITE_during
create or replace trigger "ARTLOCATION_SITE_during_circumlocution_ins_trg"
  no cascade before insert on "JOCONDE@V@UHF"."ARTLOCATION_SITE_during"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTLOCATION_SITE_during" T
    where T."ARTID" = N."ARTID"
      and T."SITE" = N."SITE"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : ARTLOCATION_SITE_during
create or replace trigger "ARTLOCATION_SITE_during_circumlocution_upd_trg"
  no cascade before update on "JOCONDE@V@UHF"."ARTLOCATION_SITE_during"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTLOCATION_SITE_during" T
    where T."ARTID" = N."ARTID"
      and T."SITE" = N."SITE"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."ARTID" = O."ARTID"
        and T."SITE" = O."SITE"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- ARTLOCATION_SITE_during : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : ARTLOCATION_SITE_during
create or replace trigger "ARTLOCATION_SITE_during_contradiction_ins_trg"
  no cascade before insert on "JOCONDE@V@UHF"."ARTLOCATION_SITE_during"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTLOCATION_SITE_during" T
    where T."ARTID" = N."ARTID"
      and T."SITE" <> N."SITE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : ARTLOCATION_SITE_during
create or replace trigger "ARTLOCATION_SITE_during_contradiction_upd_trg"
  no cascade before update on "JOCONDE@V@UHF"."ARTLOCATION_SITE_during"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTLOCATION_SITE_during" T
    where T."ARTID" = N."ARTID"
      and T."SITE" <> N."SITE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."ARTID" = O."ARTID"
        and T."SITE" = O."SITE"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- ARTLOCATION_CITY_during : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : ARTLOCATION_CITY_during
create or replace trigger "ARTLOCATION_CITY_during_redundancy_ins_trg"
  no cascade before insert on "JOCONDE@V@UHF"."ARTLOCATION_CITY_during"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTLOCATION_CITY_during" T
    where T."ARTID" = N."ARTID"
      and T."CITY" = N."CITY"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : ARTLOCATION_CITY_during
create or replace trigger "ARTLOCATION_CITY_during_redundancy_upd_trg"
  no cascade before update on "JOCONDE@V@UHF"."ARTLOCATION_CITY_during"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTLOCATION_CITY_during" T
    where T."ARTID" = N."ARTID"
      and T."CITY" = N."CITY"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."ARTID" = O."ARTID"
        and T."CITY" = O."CITY"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- ARTLOCATION_CITY_during : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : ARTLOCATION_CITY_during
create or replace trigger "ARTLOCATION_CITY_during_circumlocution_ins_trg"
  no cascade before insert on "JOCONDE@V@UHF"."ARTLOCATION_CITY_during"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTLOCATION_CITY_during" T
    where T."ARTID" = N."ARTID"
      and T."CITY" = N."CITY"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : ARTLOCATION_CITY_during
create or replace trigger "ARTLOCATION_CITY_during_circumlocution_upd_trg"
  no cascade before update on "JOCONDE@V@UHF"."ARTLOCATION_CITY_during"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTLOCATION_CITY_during" T
    where T."ARTID" = N."ARTID"
      and T."CITY" = N."CITY"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."ARTID" = O."ARTID"
        and T."CITY" = O."CITY"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- ARTLOCATION_CITY_during : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : ARTLOCATION_CITY_during
create or replace trigger "ARTLOCATION_CITY_during_contradiction_ins_trg"
  no cascade before insert on "JOCONDE@V@UHF"."ARTLOCATION_CITY_during"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTLOCATION_CITY_during" T
    where T."ARTID" = N."ARTID"
      and T."CITY" <> N."CITY"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : ARTLOCATION_CITY_during
create or replace trigger "ARTLOCATION_CITY_during_contradiction_upd_trg"
  no cascade before update on "JOCONDE@V@UHF"."ARTLOCATION_CITY_during"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTLOCATION_CITY_during" T
    where T."ARTID" = N."ARTID"
      and T."CITY" <> N."CITY"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."ARTID" = O."ARTID"
        and T."CITY" = O."CITY"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- ARTOWNER_history : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : ARTOWNER_history
create or replace trigger "ARTOWNER_history_redundancy_ins_trg"
  no cascade before insert on "JOCONDE@V@UHF"."ARTOWNER_history"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTOWNER_history" T
    where T."ARTID" = N."ARTID"
      and T."valid_time_start" < N."valid_time_end"
      and N."valid_time_start" < T."valid_time_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : ARTOWNER_history
create or replace trigger "ARTOWNER_history_redundancy_upd_trg"
  no cascade before update on "JOCONDE@V@UHF"."ARTOWNER_history"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTOWNER_history" T
    where T."ARTID" = N."ARTID"
      and T."valid_time_start" < N."valid_time_end"
      and N."valid_time_start" < T."valid_time_end"
      and not (
        T."ARTID" = O."ARTID"
        and T."valid_time_start" = O."valid_time_start"
        and T."valid_time_end" = O."valid_time_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- ARTOWNER_history : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : ARTOWNER_history
create or replace trigger "ARTOWNER_history_circumlocution_ins_trg"
  no cascade before insert on "JOCONDE@V@UHF"."ARTOWNER_history"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTOWNER_history" T
    where T."ARTID" = N."ARTID"
      and (T."valid_time_end" = N."valid_time_start"
           or T."valid_time_start" = N."valid_time_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : ARTOWNER_history
create or replace trigger "ARTOWNER_history_circumlocution_upd_trg"
  no cascade before update on "JOCONDE@V@UHF"."ARTOWNER_history"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTOWNER_history" T
    where T."ARTID" = N."ARTID"
      and (T."valid_time_end" = N."valid_time_start"
           or T."valid_time_start" = N."valid_time_end")
      and not (
        T."ARTID" = O."ARTID"
        and T."valid_time_start" = O."valid_time_start"
        and T."valid_time_end" = O."valid_time_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- ARTOWNER_NAME_during : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : ARTOWNER_NAME_during
create or replace trigger "ARTOWNER_NAME_during_redundancy_ins_trg"
  no cascade before insert on "JOCONDE@V@UHF"."ARTOWNER_NAME_during"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTOWNER_NAME_during" T
    where T."ARTID" = N."ARTID"
      and T."NAME" = N."NAME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : ARTOWNER_NAME_during
create or replace trigger "ARTOWNER_NAME_during_redundancy_upd_trg"
  no cascade before update on "JOCONDE@V@UHF"."ARTOWNER_NAME_during"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTOWNER_NAME_during" T
    where T."ARTID" = N."ARTID"
      and T."NAME" = N."NAME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."ARTID" = O."ARTID"
        and T."NAME" = O."NAME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- ARTOWNER_NAME_during : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : ARTOWNER_NAME_during
create or replace trigger "ARTOWNER_NAME_during_circumlocution_ins_trg"
  no cascade before insert on "JOCONDE@V@UHF"."ARTOWNER_NAME_during"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTOWNER_NAME_during" T
    where T."ARTID" = N."ARTID"
      and T."NAME" = N."NAME"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : ARTOWNER_NAME_during
create or replace trigger "ARTOWNER_NAME_during_circumlocution_upd_trg"
  no cascade before update on "JOCONDE@V@UHF"."ARTOWNER_NAME_during"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTOWNER_NAME_during" T
    where T."ARTID" = N."ARTID"
      and T."NAME" = N."NAME"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."ARTID" = O."ARTID"
        and T."NAME" = O."NAME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- ARTOWNER_NAME_during : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : ARTOWNER_NAME_during
create or replace trigger "ARTOWNER_NAME_during_contradiction_ins_trg"
  no cascade before insert on "JOCONDE@V@UHF"."ARTOWNER_NAME_during"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTOWNER_NAME_during" T
    where T."ARTID" = N."ARTID"
      and T."NAME" <> N."NAME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : ARTOWNER_NAME_during
create or replace trigger "ARTOWNER_NAME_during_contradiction_upd_trg"
  no cascade before update on "JOCONDE@V@UHF"."ARTOWNER_NAME_during"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "JOCONDE@V@UHF"."ARTOWNER_NAME_during" T
    where T."ARTID" = N."ARTID"
      and T."NAME" <> N."NAME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."ARTID" = O."ARTID"
        and T."NAME" = O."NAME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

--#SET TERMINATOR ;
