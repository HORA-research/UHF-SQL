/*
-- =========================================================================== A
Schema      : MIMICIV_HOSP@VT@UHF
Creation    : 20261208-0035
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
-- PATIENTS_history_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : PATIENTS_history_created
create or replace trigger "PATIENTS_history_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."valid_time_start" < N."valid_time_end"
      and N."valid_time_start" < T."valid_time_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : PATIENTS_history_created
create or replace trigger "PATIENTS_history_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."valid_time_start" < N."valid_time_end"
      and N."valid_time_start" < T."valid_time_end"
      and not (
        T."SUBJECT_ID" = O."SUBJECT_ID"
        and T."valid_time_start" = O."valid_time_start"
        and T."valid_time_end" = O."valid_time_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- PATIENTS_history_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : PATIENTS_history_created
create or replace trigger "PATIENTS_history_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and (T."valid_time_end" = N."valid_time_start"
           or T."valid_time_start" = N."valid_time_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : PATIENTS_history_created
create or replace trigger "PATIENTS_history_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_history_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and (T."valid_time_end" = N."valid_time_start"
           or T."valid_time_start" = N."valid_time_end")
      and not (
        T."SUBJECT_ID" = O."SUBJECT_ID"
        and T."valid_time_start" = O."valid_time_start"
        and T."valid_time_end" = O."valid_time_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- PATIENTS_GENDER_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : PATIENTS_GENDER_during_created
create or replace trigger "PATIENTS_GENDER_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."GENDER" = N."GENDER"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : PATIENTS_GENDER_during_created
create or replace trigger "PATIENTS_GENDER_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."GENDER" = N."GENDER"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."SUBJECT_ID" = O."SUBJECT_ID"
        and T."GENDER" = O."GENDER"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- PATIENTS_GENDER_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : PATIENTS_GENDER_during_created
create or replace trigger "PATIENTS_GENDER_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."GENDER" = N."GENDER"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : PATIENTS_GENDER_during_created
create or replace trigger "PATIENTS_GENDER_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."GENDER" = N."GENDER"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."SUBJECT_ID" = O."SUBJECT_ID"
        and T."GENDER" = O."GENDER"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- PATIENTS_GENDER_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : PATIENTS_GENDER_during_created
create or replace trigger "PATIENTS_GENDER_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."GENDER" <> N."GENDER"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : PATIENTS_GENDER_during_created
create or replace trigger "PATIENTS_GENDER_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_GENDER_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."GENDER" <> N."GENDER"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."SUBJECT_ID" = O."SUBJECT_ID"
        and T."GENDER" = O."GENDER"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- PATIENTS_ANCHOR_AGE_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : PATIENTS_ANCHOR_AGE_during_created
create or replace trigger "PATIENTS_ANCHOR_AGE_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."ANCHOR_AGE" = N."ANCHOR_AGE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : PATIENTS_ANCHOR_AGE_during_created
create or replace trigger "PATIENTS_ANCHOR_AGE_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."ANCHOR_AGE" = N."ANCHOR_AGE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."SUBJECT_ID" = O."SUBJECT_ID"
        and T."ANCHOR_AGE" = O."ANCHOR_AGE"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- PATIENTS_ANCHOR_AGE_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : PATIENTS_ANCHOR_AGE_during_created
create or replace trigger "PATIENTS_ANCHOR_AGE_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."ANCHOR_AGE" = N."ANCHOR_AGE"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : PATIENTS_ANCHOR_AGE_during_created
create or replace trigger "PATIENTS_ANCHOR_AGE_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."ANCHOR_AGE" = N."ANCHOR_AGE"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."SUBJECT_ID" = O."SUBJECT_ID"
        and T."ANCHOR_AGE" = O."ANCHOR_AGE"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- PATIENTS_ANCHOR_AGE_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : PATIENTS_ANCHOR_AGE_during_created
create or replace trigger "PATIENTS_ANCHOR_AGE_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."ANCHOR_AGE" <> N."ANCHOR_AGE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : PATIENTS_ANCHOR_AGE_during_created
create or replace trigger "PATIENTS_ANCHOR_AGE_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_AGE_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."ANCHOR_AGE" <> N."ANCHOR_AGE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."SUBJECT_ID" = O."SUBJECT_ID"
        and T."ANCHOR_AGE" = O."ANCHOR_AGE"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- PATIENTS_ANCHOR_YEAR_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : PATIENTS_ANCHOR_YEAR_during_created
create or replace trigger "PATIENTS_ANCHOR_YEAR_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."ANCHOR_YEAR" = N."ANCHOR_YEAR"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : PATIENTS_ANCHOR_YEAR_during_created
create or replace trigger "PATIENTS_ANCHOR_YEAR_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."ANCHOR_YEAR" = N."ANCHOR_YEAR"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."SUBJECT_ID" = O."SUBJECT_ID"
        and T."ANCHOR_YEAR" = O."ANCHOR_YEAR"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- PATIENTS_ANCHOR_YEAR_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : PATIENTS_ANCHOR_YEAR_during_created
create or replace trigger "PATIENTS_ANCHOR_YEAR_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."ANCHOR_YEAR" = N."ANCHOR_YEAR"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : PATIENTS_ANCHOR_YEAR_during_created
create or replace trigger "PATIENTS_ANCHOR_YEAR_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."ANCHOR_YEAR" = N."ANCHOR_YEAR"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."SUBJECT_ID" = O."SUBJECT_ID"
        and T."ANCHOR_YEAR" = O."ANCHOR_YEAR"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- PATIENTS_ANCHOR_YEAR_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : PATIENTS_ANCHOR_YEAR_during_created
create or replace trigger "PATIENTS_ANCHOR_YEAR_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."ANCHOR_YEAR" <> N."ANCHOR_YEAR"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : PATIENTS_ANCHOR_YEAR_during_created
create or replace trigger "PATIENTS_ANCHOR_YEAR_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."ANCHOR_YEAR" <> N."ANCHOR_YEAR"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."SUBJECT_ID" = O."SUBJECT_ID"
        and T."ANCHOR_YEAR" = O."ANCHOR_YEAR"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- PATIENTS_ANCHOR_YEAR_GROUP_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : PATIENTS_ANCHOR_YEAR_GROUP_during_created
create or replace trigger "PATIENTS_ANCHOR_YEAR_GROUP_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."ANCHOR_YEAR_GROUP" = N."ANCHOR_YEAR_GROUP"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : PATIENTS_ANCHOR_YEAR_GROUP_during_created
create or replace trigger "PATIENTS_ANCHOR_YEAR_GROUP_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."ANCHOR_YEAR_GROUP" = N."ANCHOR_YEAR_GROUP"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."SUBJECT_ID" = O."SUBJECT_ID"
        and T."ANCHOR_YEAR_GROUP" = O."ANCHOR_YEAR_GROUP"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- PATIENTS_ANCHOR_YEAR_GROUP_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : PATIENTS_ANCHOR_YEAR_GROUP_during_created
create or replace trigger "PATIENTS_ANCHOR_YEAR_GROUP_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."ANCHOR_YEAR_GROUP" = N."ANCHOR_YEAR_GROUP"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : PATIENTS_ANCHOR_YEAR_GROUP_during_created
create or replace trigger "PATIENTS_ANCHOR_YEAR_GROUP_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."ANCHOR_YEAR_GROUP" = N."ANCHOR_YEAR_GROUP"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."SUBJECT_ID" = O."SUBJECT_ID"
        and T."ANCHOR_YEAR_GROUP" = O."ANCHOR_YEAR_GROUP"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- PATIENTS_ANCHOR_YEAR_GROUP_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : PATIENTS_ANCHOR_YEAR_GROUP_during_created
create or replace trigger "PATIENTS_ANCHOR_YEAR_GROUP_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."ANCHOR_YEAR_GROUP" <> N."ANCHOR_YEAR_GROUP"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : PATIENTS_ANCHOR_YEAR_GROUP_during_created
create or replace trigger "PATIENTS_ANCHOR_YEAR_GROUP_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_ANCHOR_YEAR_GROUP_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."ANCHOR_YEAR_GROUP" <> N."ANCHOR_YEAR_GROUP"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."SUBJECT_ID" = O."SUBJECT_ID"
        and T."ANCHOR_YEAR_GROUP" = O."ANCHOR_YEAR_GROUP"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- PATIENTS_DOD_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : PATIENTS_DOD_during_created
create or replace trigger "PATIENTS_DOD_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."DOD" = N."DOD"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : PATIENTS_DOD_during_created
create or replace trigger "PATIENTS_DOD_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."DOD" = N."DOD"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."SUBJECT_ID" = O."SUBJECT_ID"
        and T."DOD" = O."DOD"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- PATIENTS_DOD_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : PATIENTS_DOD_during_created
create or replace trigger "PATIENTS_DOD_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."DOD" = N."DOD"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : PATIENTS_DOD_during_created
create or replace trigger "PATIENTS_DOD_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."DOD" = N."DOD"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."SUBJECT_ID" = O."SUBJECT_ID"
        and T."DOD" = O."DOD"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- PATIENTS_DOD_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : PATIENTS_DOD_during_created
create or replace trigger "PATIENTS_DOD_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."DOD" <> N."DOD"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : PATIENTS_DOD_during_created
create or replace trigger "PATIENTS_DOD_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PATIENTS_DOD_during_created" T
    where T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."DOD" <> N."DOD"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."SUBJECT_ID" = O."SUBJECT_ID"
        and T."DOD" = O."DOD"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_history_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : ADMISSIONS_history_created
create or replace trigger "ADMISSIONS_history_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."valid_time_start" < N."valid_time_end"
      and N."valid_time_start" < T."valid_time_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : ADMISSIONS_history_created
create or replace trigger "ADMISSIONS_history_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."valid_time_start" < N."valid_time_end"
      and N."valid_time_start" < T."valid_time_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."valid_time_start" = O."valid_time_start"
        and T."valid_time_end" = O."valid_time_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_history_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : ADMISSIONS_history_created
create or replace trigger "ADMISSIONS_history_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_created" T
    where T."HADM_ID" = N."HADM_ID"
      and (T."valid_time_end" = N."valid_time_start"
           or T."valid_time_start" = N."valid_time_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : ADMISSIONS_history_created
create or replace trigger "ADMISSIONS_history_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_history_created" T
    where T."HADM_ID" = N."HADM_ID"
      and (T."valid_time_end" = N."valid_time_start"
           or T."valid_time_start" = N."valid_time_end")
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."valid_time_start" = O."valid_time_start"
        and T."valid_time_end" = O."valid_time_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_SUBJECT_ID_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : ADMISSIONS_SUBJECT_ID_during_created
create or replace trigger "ADMISSIONS_SUBJECT_ID_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : ADMISSIONS_SUBJECT_ID_during_created
create or replace trigger "ADMISSIONS_SUBJECT_ID_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."SUBJECT_ID" = O."SUBJECT_ID"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_SUBJECT_ID_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : ADMISSIONS_SUBJECT_ID_during_created
create or replace trigger "ADMISSIONS_SUBJECT_ID_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."SUBJECT_ID" = N."SUBJECT_ID"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : ADMISSIONS_SUBJECT_ID_during_created
create or replace trigger "ADMISSIONS_SUBJECT_ID_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."SUBJECT_ID" = N."SUBJECT_ID"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."SUBJECT_ID" = O."SUBJECT_ID"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_SUBJECT_ID_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : ADMISSIONS_SUBJECT_ID_during_created
create or replace trigger "ADMISSIONS_SUBJECT_ID_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."SUBJECT_ID" <> N."SUBJECT_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : ADMISSIONS_SUBJECT_ID_during_created
create or replace trigger "ADMISSIONS_SUBJECT_ID_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_SUBJECT_ID_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."SUBJECT_ID" <> N."SUBJECT_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."SUBJECT_ID" = O."SUBJECT_ID"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_ADMITTIME_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : ADMISSIONS_ADMITTIME_during_created
create or replace trigger "ADMISSIONS_ADMITTIME_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."ADMITTIME" = N."ADMITTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : ADMISSIONS_ADMITTIME_during_created
create or replace trigger "ADMISSIONS_ADMITTIME_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."ADMITTIME" = N."ADMITTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."ADMITTIME" = O."ADMITTIME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_ADMITTIME_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : ADMISSIONS_ADMITTIME_during_created
create or replace trigger "ADMISSIONS_ADMITTIME_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."ADMITTIME" = N."ADMITTIME"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : ADMISSIONS_ADMITTIME_during_created
create or replace trigger "ADMISSIONS_ADMITTIME_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."ADMITTIME" = N."ADMITTIME"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."ADMITTIME" = O."ADMITTIME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_ADMITTIME_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : ADMISSIONS_ADMITTIME_during_created
create or replace trigger "ADMISSIONS_ADMITTIME_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."ADMITTIME" <> N."ADMITTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : ADMISSIONS_ADMITTIME_during_created
create or replace trigger "ADMISSIONS_ADMITTIME_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMITTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."ADMITTIME" <> N."ADMITTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."ADMITTIME" = O."ADMITTIME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_DISCHTIME_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : ADMISSIONS_DISCHTIME_during_created
create or replace trigger "ADMISSIONS_DISCHTIME_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."DISCHTIME" = N."DISCHTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : ADMISSIONS_DISCHTIME_during_created
create or replace trigger "ADMISSIONS_DISCHTIME_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."DISCHTIME" = N."DISCHTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."DISCHTIME" = O."DISCHTIME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_DISCHTIME_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : ADMISSIONS_DISCHTIME_during_created
create or replace trigger "ADMISSIONS_DISCHTIME_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."DISCHTIME" = N."DISCHTIME"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : ADMISSIONS_DISCHTIME_during_created
create or replace trigger "ADMISSIONS_DISCHTIME_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."DISCHTIME" = N."DISCHTIME"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."DISCHTIME" = O."DISCHTIME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_DISCHTIME_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : ADMISSIONS_DISCHTIME_during_created
create or replace trigger "ADMISSIONS_DISCHTIME_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."DISCHTIME" <> N."DISCHTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : ADMISSIONS_DISCHTIME_during_created
create or replace trigger "ADMISSIONS_DISCHTIME_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."DISCHTIME" <> N."DISCHTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."DISCHTIME" = O."DISCHTIME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_DEATHTIME_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : ADMISSIONS_DEATHTIME_during_created
create or replace trigger "ADMISSIONS_DEATHTIME_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."DEATHTIME" = N."DEATHTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : ADMISSIONS_DEATHTIME_during_created
create or replace trigger "ADMISSIONS_DEATHTIME_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."DEATHTIME" = N."DEATHTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."DEATHTIME" = O."DEATHTIME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_DEATHTIME_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : ADMISSIONS_DEATHTIME_during_created
create or replace trigger "ADMISSIONS_DEATHTIME_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."DEATHTIME" = N."DEATHTIME"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : ADMISSIONS_DEATHTIME_during_created
create or replace trigger "ADMISSIONS_DEATHTIME_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."DEATHTIME" = N."DEATHTIME"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."DEATHTIME" = O."DEATHTIME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_DEATHTIME_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : ADMISSIONS_DEATHTIME_during_created
create or replace trigger "ADMISSIONS_DEATHTIME_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."DEATHTIME" <> N."DEATHTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : ADMISSIONS_DEATHTIME_during_created
create or replace trigger "ADMISSIONS_DEATHTIME_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DEATHTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."DEATHTIME" <> N."DEATHTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."DEATHTIME" = O."DEATHTIME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_ADMISSION_TYPE_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : ADMISSIONS_ADMISSION_TYPE_during_created
create or replace trigger "ADMISSIONS_ADMISSION_TYPE_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."ADMISSION_TYPE" = N."ADMISSION_TYPE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : ADMISSIONS_ADMISSION_TYPE_during_created
create or replace trigger "ADMISSIONS_ADMISSION_TYPE_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."ADMISSION_TYPE" = N."ADMISSION_TYPE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."ADMISSION_TYPE" = O."ADMISSION_TYPE"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_ADMISSION_TYPE_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : ADMISSIONS_ADMISSION_TYPE_during_created
create or replace trigger "ADMISSIONS_ADMISSION_TYPE_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."ADMISSION_TYPE" = N."ADMISSION_TYPE"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : ADMISSIONS_ADMISSION_TYPE_during_created
create or replace trigger "ADMISSIONS_ADMISSION_TYPE_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."ADMISSION_TYPE" = N."ADMISSION_TYPE"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."ADMISSION_TYPE" = O."ADMISSION_TYPE"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_ADMISSION_TYPE_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : ADMISSIONS_ADMISSION_TYPE_during_created
create or replace trigger "ADMISSIONS_ADMISSION_TYPE_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."ADMISSION_TYPE" <> N."ADMISSION_TYPE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : ADMISSIONS_ADMISSION_TYPE_during_created
create or replace trigger "ADMISSIONS_ADMISSION_TYPE_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_TYPE_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."ADMISSION_TYPE" <> N."ADMISSION_TYPE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."ADMISSION_TYPE" = O."ADMISSION_TYPE"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_ADMIT_PROVIDER_ID_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : ADMISSIONS_ADMIT_PROVIDER_ID_during_created
create or replace trigger "ADMISSIONS_ADMIT_PROVIDER_ID_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."ADMIT_PROVIDER_ID" = N."ADMIT_PROVIDER_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : ADMISSIONS_ADMIT_PROVIDER_ID_during_created
create or replace trigger "ADMISSIONS_ADMIT_PROVIDER_ID_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."ADMIT_PROVIDER_ID" = N."ADMIT_PROVIDER_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."ADMIT_PROVIDER_ID" = O."ADMIT_PROVIDER_ID"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_ADMIT_PROVIDER_ID_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : ADMISSIONS_ADMIT_PROVIDER_ID_during_created
create or replace trigger "ADMISSIONS_ADMIT_PROVIDER_ID_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."ADMIT_PROVIDER_ID" = N."ADMIT_PROVIDER_ID"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : ADMISSIONS_ADMIT_PROVIDER_ID_during_created
create or replace trigger "ADMISSIONS_ADMIT_PROVIDER_ID_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."ADMIT_PROVIDER_ID" = N."ADMIT_PROVIDER_ID"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."ADMIT_PROVIDER_ID" = O."ADMIT_PROVIDER_ID"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_ADMIT_PROVIDER_ID_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : ADMISSIONS_ADMIT_PROVIDER_ID_during_created
create or replace trigger "ADMISSIONS_ADMIT_PROVIDER_ID_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."ADMIT_PROVIDER_ID" <> N."ADMIT_PROVIDER_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : ADMISSIONS_ADMIT_PROVIDER_ID_during_created
create or replace trigger "ADMISSIONS_ADMIT_PROVIDER_ID_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMIT_PROVIDER_ID_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."ADMIT_PROVIDER_ID" <> N."ADMIT_PROVIDER_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."ADMIT_PROVIDER_ID" = O."ADMIT_PROVIDER_ID"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_ADMISSION_LOCATION_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : ADMISSIONS_ADMISSION_LOCATION_during_created
create or replace trigger "ADMISSIONS_ADMISSION_LOCATION_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."ADMISSION_LOCATION" = N."ADMISSION_LOCATION"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : ADMISSIONS_ADMISSION_LOCATION_during_created
create or replace trigger "ADMISSIONS_ADMISSION_LOCATION_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."ADMISSION_LOCATION" = N."ADMISSION_LOCATION"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."ADMISSION_LOCATION" = O."ADMISSION_LOCATION"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_ADMISSION_LOCATION_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : ADMISSIONS_ADMISSION_LOCATION_during_created
create or replace trigger "ADMISSIONS_ADMISSION_LOCATION_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."ADMISSION_LOCATION" = N."ADMISSION_LOCATION"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : ADMISSIONS_ADMISSION_LOCATION_during_created
create or replace trigger "ADMISSIONS_ADMISSION_LOCATION_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."ADMISSION_LOCATION" = N."ADMISSION_LOCATION"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."ADMISSION_LOCATION" = O."ADMISSION_LOCATION"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_ADMISSION_LOCATION_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : ADMISSIONS_ADMISSION_LOCATION_during_created
create or replace trigger "ADMISSIONS_ADMISSION_LOCATION_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."ADMISSION_LOCATION" <> N."ADMISSION_LOCATION"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : ADMISSIONS_ADMISSION_LOCATION_during_created
create or replace trigger "ADMISSIONS_ADMISSION_LOCATION_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_ADMISSION_LOCATION_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."ADMISSION_LOCATION" <> N."ADMISSION_LOCATION"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."ADMISSION_LOCATION" = O."ADMISSION_LOCATION"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_DISCHARGE_LOCATION_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : ADMISSIONS_DISCHARGE_LOCATION_during_created
create or replace trigger "ADMISSIONS_DISCHARGE_LOCATION_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."DISCHARGE_LOCATION" = N."DISCHARGE_LOCATION"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : ADMISSIONS_DISCHARGE_LOCATION_during_created
create or replace trigger "ADMISSIONS_DISCHARGE_LOCATION_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."DISCHARGE_LOCATION" = N."DISCHARGE_LOCATION"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."DISCHARGE_LOCATION" = O."DISCHARGE_LOCATION"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_DISCHARGE_LOCATION_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : ADMISSIONS_DISCHARGE_LOCATION_during_created
create or replace trigger "ADMISSIONS_DISCHARGE_LOCATION_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."DISCHARGE_LOCATION" = N."DISCHARGE_LOCATION"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : ADMISSIONS_DISCHARGE_LOCATION_during_created
create or replace trigger "ADMISSIONS_DISCHARGE_LOCATION_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."DISCHARGE_LOCATION" = N."DISCHARGE_LOCATION"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."DISCHARGE_LOCATION" = O."DISCHARGE_LOCATION"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_DISCHARGE_LOCATION_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : ADMISSIONS_DISCHARGE_LOCATION_during_created
create or replace trigger "ADMISSIONS_DISCHARGE_LOCATION_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."DISCHARGE_LOCATION" <> N."DISCHARGE_LOCATION"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : ADMISSIONS_DISCHARGE_LOCATION_during_created
create or replace trigger "ADMISSIONS_DISCHARGE_LOCATION_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_DISCHARGE_LOCATION_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."DISCHARGE_LOCATION" <> N."DISCHARGE_LOCATION"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."DISCHARGE_LOCATION" = O."DISCHARGE_LOCATION"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_INSURANCE_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : ADMISSIONS_INSURANCE_during_created
create or replace trigger "ADMISSIONS_INSURANCE_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."INSURANCE" = N."INSURANCE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : ADMISSIONS_INSURANCE_during_created
create or replace trigger "ADMISSIONS_INSURANCE_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."INSURANCE" = N."INSURANCE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."INSURANCE" = O."INSURANCE"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_INSURANCE_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : ADMISSIONS_INSURANCE_during_created
create or replace trigger "ADMISSIONS_INSURANCE_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."INSURANCE" = N."INSURANCE"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : ADMISSIONS_INSURANCE_during_created
create or replace trigger "ADMISSIONS_INSURANCE_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."INSURANCE" = N."INSURANCE"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."INSURANCE" = O."INSURANCE"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_INSURANCE_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : ADMISSIONS_INSURANCE_during_created
create or replace trigger "ADMISSIONS_INSURANCE_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."INSURANCE" <> N."INSURANCE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : ADMISSIONS_INSURANCE_during_created
create or replace trigger "ADMISSIONS_INSURANCE_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_INSURANCE_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."INSURANCE" <> N."INSURANCE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."INSURANCE" = O."INSURANCE"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_LANGUAGE_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : ADMISSIONS_LANGUAGE_during_created
create or replace trigger "ADMISSIONS_LANGUAGE_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."LANGUAGE" = N."LANGUAGE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : ADMISSIONS_LANGUAGE_during_created
create or replace trigger "ADMISSIONS_LANGUAGE_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."LANGUAGE" = N."LANGUAGE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."LANGUAGE" = O."LANGUAGE"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_LANGUAGE_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : ADMISSIONS_LANGUAGE_during_created
create or replace trigger "ADMISSIONS_LANGUAGE_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."LANGUAGE" = N."LANGUAGE"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : ADMISSIONS_LANGUAGE_during_created
create or replace trigger "ADMISSIONS_LANGUAGE_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."LANGUAGE" = N."LANGUAGE"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."LANGUAGE" = O."LANGUAGE"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_LANGUAGE_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : ADMISSIONS_LANGUAGE_during_created
create or replace trigger "ADMISSIONS_LANGUAGE_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."LANGUAGE" <> N."LANGUAGE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : ADMISSIONS_LANGUAGE_during_created
create or replace trigger "ADMISSIONS_LANGUAGE_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_LANGUAGE_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."LANGUAGE" <> N."LANGUAGE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."LANGUAGE" = O."LANGUAGE"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_MARITAL_STATUS_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : ADMISSIONS_MARITAL_STATUS_during_created
create or replace trigger "ADMISSIONS_MARITAL_STATUS_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."MARITAL_STATUS" = N."MARITAL_STATUS"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : ADMISSIONS_MARITAL_STATUS_during_created
create or replace trigger "ADMISSIONS_MARITAL_STATUS_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."MARITAL_STATUS" = N."MARITAL_STATUS"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."MARITAL_STATUS" = O."MARITAL_STATUS"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_MARITAL_STATUS_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : ADMISSIONS_MARITAL_STATUS_during_created
create or replace trigger "ADMISSIONS_MARITAL_STATUS_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."MARITAL_STATUS" = N."MARITAL_STATUS"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : ADMISSIONS_MARITAL_STATUS_during_created
create or replace trigger "ADMISSIONS_MARITAL_STATUS_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."MARITAL_STATUS" = N."MARITAL_STATUS"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."MARITAL_STATUS" = O."MARITAL_STATUS"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_MARITAL_STATUS_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : ADMISSIONS_MARITAL_STATUS_during_created
create or replace trigger "ADMISSIONS_MARITAL_STATUS_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."MARITAL_STATUS" <> N."MARITAL_STATUS"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : ADMISSIONS_MARITAL_STATUS_during_created
create or replace trigger "ADMISSIONS_MARITAL_STATUS_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_MARITAL_STATUS_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."MARITAL_STATUS" <> N."MARITAL_STATUS"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."MARITAL_STATUS" = O."MARITAL_STATUS"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_RACE_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : ADMISSIONS_RACE_during_created
create or replace trigger "ADMISSIONS_RACE_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."RACE" = N."RACE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : ADMISSIONS_RACE_during_created
create or replace trigger "ADMISSIONS_RACE_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."RACE" = N."RACE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."RACE" = O."RACE"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_RACE_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : ADMISSIONS_RACE_during_created
create or replace trigger "ADMISSIONS_RACE_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."RACE" = N."RACE"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : ADMISSIONS_RACE_during_created
create or replace trigger "ADMISSIONS_RACE_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."RACE" = N."RACE"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."RACE" = O."RACE"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_RACE_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : ADMISSIONS_RACE_during_created
create or replace trigger "ADMISSIONS_RACE_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."RACE" <> N."RACE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : ADMISSIONS_RACE_during_created
create or replace trigger "ADMISSIONS_RACE_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_RACE_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."RACE" <> N."RACE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."RACE" = O."RACE"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_EDREGTIME_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : ADMISSIONS_EDREGTIME_during_created
create or replace trigger "ADMISSIONS_EDREGTIME_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."EDREGTIME" = N."EDREGTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : ADMISSIONS_EDREGTIME_during_created
create or replace trigger "ADMISSIONS_EDREGTIME_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."EDREGTIME" = N."EDREGTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."EDREGTIME" = O."EDREGTIME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_EDREGTIME_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : ADMISSIONS_EDREGTIME_during_created
create or replace trigger "ADMISSIONS_EDREGTIME_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."EDREGTIME" = N."EDREGTIME"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : ADMISSIONS_EDREGTIME_during_created
create or replace trigger "ADMISSIONS_EDREGTIME_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."EDREGTIME" = N."EDREGTIME"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."EDREGTIME" = O."EDREGTIME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_EDREGTIME_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : ADMISSIONS_EDREGTIME_during_created
create or replace trigger "ADMISSIONS_EDREGTIME_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."EDREGTIME" <> N."EDREGTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : ADMISSIONS_EDREGTIME_during_created
create or replace trigger "ADMISSIONS_EDREGTIME_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDREGTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."EDREGTIME" <> N."EDREGTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."EDREGTIME" = O."EDREGTIME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_EDOUTTIME_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : ADMISSIONS_EDOUTTIME_during_created
create or replace trigger "ADMISSIONS_EDOUTTIME_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."EDOUTTIME" = N."EDOUTTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : ADMISSIONS_EDOUTTIME_during_created
create or replace trigger "ADMISSIONS_EDOUTTIME_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."EDOUTTIME" = N."EDOUTTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."EDOUTTIME" = O."EDOUTTIME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_EDOUTTIME_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : ADMISSIONS_EDOUTTIME_during_created
create or replace trigger "ADMISSIONS_EDOUTTIME_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."EDOUTTIME" = N."EDOUTTIME"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : ADMISSIONS_EDOUTTIME_during_created
create or replace trigger "ADMISSIONS_EDOUTTIME_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."EDOUTTIME" = N."EDOUTTIME"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."EDOUTTIME" = O."EDOUTTIME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_EDOUTTIME_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : ADMISSIONS_EDOUTTIME_during_created
create or replace trigger "ADMISSIONS_EDOUTTIME_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."EDOUTTIME" <> N."EDOUTTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : ADMISSIONS_EDOUTTIME_during_created
create or replace trigger "ADMISSIONS_EDOUTTIME_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_EDOUTTIME_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."EDOUTTIME" <> N."EDOUTTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."EDOUTTIME" = O."EDOUTTIME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created
create or replace trigger "ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."HOSPITAL_EXPIRE_FLAG" = N."HOSPITAL_EXPIRE_FLAG"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created
create or replace trigger "ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."HOSPITAL_EXPIRE_FLAG" = N."HOSPITAL_EXPIRE_FLAG"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."HOSPITAL_EXPIRE_FLAG" = O."HOSPITAL_EXPIRE_FLAG"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created
create or replace trigger "ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."HOSPITAL_EXPIRE_FLAG" = N."HOSPITAL_EXPIRE_FLAG"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created
create or replace trigger "ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."HOSPITAL_EXPIRE_FLAG" = N."HOSPITAL_EXPIRE_FLAG"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."HOSPITAL_EXPIRE_FLAG" = O."HOSPITAL_EXPIRE_FLAG"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created
create or replace trigger "ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."HOSPITAL_EXPIRE_FLAG" <> N."HOSPITAL_EXPIRE_FLAG"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created
create or replace trigger "ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."ADMISSIONS_HOSPITAL_EXPIRE_FLAG_during_created" T
    where T."HADM_ID" = N."HADM_ID"
      and T."HOSPITAL_EXPIRE_FLAG" <> N."HOSPITAL_EXPIRE_FLAG"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."HADM_ID" = O."HADM_ID"
        and T."HOSPITAL_EXPIRE_FLAG" = O."HOSPITAL_EXPIRE_FLAG"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- TRANSFERS_history_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : TRANSFERS_history_created
create or replace trigger "TRANSFERS_history_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."valid_time_start" < N."valid_time_end"
      and N."valid_time_start" < T."valid_time_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : TRANSFERS_history_created
create or replace trigger "TRANSFERS_history_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."valid_time_start" < N."valid_time_end"
      and N."valid_time_start" < T."valid_time_end"
      and not (
        T."TRANSFER_ID" = O."TRANSFER_ID"
        and T."valid_time_start" = O."valid_time_start"
        and T."valid_time_end" = O."valid_time_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- TRANSFERS_history_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : TRANSFERS_history_created
create or replace trigger "TRANSFERS_history_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and (T."valid_time_end" = N."valid_time_start"
           or T."valid_time_start" = N."valid_time_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : TRANSFERS_history_created
create or replace trigger "TRANSFERS_history_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_history_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and (T."valid_time_end" = N."valid_time_start"
           or T."valid_time_start" = N."valid_time_end")
      and not (
        T."TRANSFER_ID" = O."TRANSFER_ID"
        and T."valid_time_start" = O."valid_time_start"
        and T."valid_time_end" = O."valid_time_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- TRANSFERS_SUBJECT_ID_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : TRANSFERS_SUBJECT_ID_during_created
create or replace trigger "TRANSFERS_SUBJECT_ID_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : TRANSFERS_SUBJECT_ID_during_created
create or replace trigger "TRANSFERS_SUBJECT_ID_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."TRANSFER_ID" = O."TRANSFER_ID"
        and T."SUBJECT_ID" = O."SUBJECT_ID"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- TRANSFERS_SUBJECT_ID_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : TRANSFERS_SUBJECT_ID_during_created
create or replace trigger "TRANSFERS_SUBJECT_ID_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."SUBJECT_ID" = N."SUBJECT_ID"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : TRANSFERS_SUBJECT_ID_during_created
create or replace trigger "TRANSFERS_SUBJECT_ID_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."SUBJECT_ID" = N."SUBJECT_ID"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."TRANSFER_ID" = O."TRANSFER_ID"
        and T."SUBJECT_ID" = O."SUBJECT_ID"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- TRANSFERS_SUBJECT_ID_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : TRANSFERS_SUBJECT_ID_during_created
create or replace trigger "TRANSFERS_SUBJECT_ID_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."SUBJECT_ID" <> N."SUBJECT_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : TRANSFERS_SUBJECT_ID_during_created
create or replace trigger "TRANSFERS_SUBJECT_ID_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_SUBJECT_ID_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."SUBJECT_ID" <> N."SUBJECT_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."TRANSFER_ID" = O."TRANSFER_ID"
        and T."SUBJECT_ID" = O."SUBJECT_ID"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- TRANSFERS_HADM_ID_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : TRANSFERS_HADM_ID_during_created
create or replace trigger "TRANSFERS_HADM_ID_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."HADM_ID" = N."HADM_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : TRANSFERS_HADM_ID_during_created
create or replace trigger "TRANSFERS_HADM_ID_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."HADM_ID" = N."HADM_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."TRANSFER_ID" = O."TRANSFER_ID"
        and T."HADM_ID" = O."HADM_ID"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- TRANSFERS_HADM_ID_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : TRANSFERS_HADM_ID_during_created
create or replace trigger "TRANSFERS_HADM_ID_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."HADM_ID" = N."HADM_ID"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : TRANSFERS_HADM_ID_during_created
create or replace trigger "TRANSFERS_HADM_ID_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."HADM_ID" = N."HADM_ID"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."TRANSFER_ID" = O."TRANSFER_ID"
        and T."HADM_ID" = O."HADM_ID"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- TRANSFERS_HADM_ID_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : TRANSFERS_HADM_ID_during_created
create or replace trigger "TRANSFERS_HADM_ID_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."HADM_ID" <> N."HADM_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : TRANSFERS_HADM_ID_during_created
create or replace trigger "TRANSFERS_HADM_ID_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_HADM_ID_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."HADM_ID" <> N."HADM_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."TRANSFER_ID" = O."TRANSFER_ID"
        and T."HADM_ID" = O."HADM_ID"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- TRANSFERS_EVENTTYPE_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : TRANSFERS_EVENTTYPE_during_created
create or replace trigger "TRANSFERS_EVENTTYPE_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."EVENTTYPE" = N."EVENTTYPE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : TRANSFERS_EVENTTYPE_during_created
create or replace trigger "TRANSFERS_EVENTTYPE_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."EVENTTYPE" = N."EVENTTYPE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."TRANSFER_ID" = O."TRANSFER_ID"
        and T."EVENTTYPE" = O."EVENTTYPE"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- TRANSFERS_EVENTTYPE_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : TRANSFERS_EVENTTYPE_during_created
create or replace trigger "TRANSFERS_EVENTTYPE_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."EVENTTYPE" = N."EVENTTYPE"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : TRANSFERS_EVENTTYPE_during_created
create or replace trigger "TRANSFERS_EVENTTYPE_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."EVENTTYPE" = N."EVENTTYPE"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."TRANSFER_ID" = O."TRANSFER_ID"
        and T."EVENTTYPE" = O."EVENTTYPE"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- TRANSFERS_EVENTTYPE_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : TRANSFERS_EVENTTYPE_during_created
create or replace trigger "TRANSFERS_EVENTTYPE_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."EVENTTYPE" <> N."EVENTTYPE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : TRANSFERS_EVENTTYPE_during_created
create or replace trigger "TRANSFERS_EVENTTYPE_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_EVENTTYPE_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."EVENTTYPE" <> N."EVENTTYPE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."TRANSFER_ID" = O."TRANSFER_ID"
        and T."EVENTTYPE" = O."EVENTTYPE"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- TRANSFERS_CAREUNIT_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : TRANSFERS_CAREUNIT_during_created
create or replace trigger "TRANSFERS_CAREUNIT_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."CAREUNIT" = N."CAREUNIT"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : TRANSFERS_CAREUNIT_during_created
create or replace trigger "TRANSFERS_CAREUNIT_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."CAREUNIT" = N."CAREUNIT"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."TRANSFER_ID" = O."TRANSFER_ID"
        and T."CAREUNIT" = O."CAREUNIT"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- TRANSFERS_CAREUNIT_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : TRANSFERS_CAREUNIT_during_created
create or replace trigger "TRANSFERS_CAREUNIT_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."CAREUNIT" = N."CAREUNIT"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : TRANSFERS_CAREUNIT_during_created
create or replace trigger "TRANSFERS_CAREUNIT_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."CAREUNIT" = N."CAREUNIT"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."TRANSFER_ID" = O."TRANSFER_ID"
        and T."CAREUNIT" = O."CAREUNIT"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- TRANSFERS_CAREUNIT_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : TRANSFERS_CAREUNIT_during_created
create or replace trigger "TRANSFERS_CAREUNIT_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."CAREUNIT" <> N."CAREUNIT"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : TRANSFERS_CAREUNIT_during_created
create or replace trigger "TRANSFERS_CAREUNIT_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_CAREUNIT_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."CAREUNIT" <> N."CAREUNIT"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."TRANSFER_ID" = O."TRANSFER_ID"
        and T."CAREUNIT" = O."CAREUNIT"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- TRANSFERS_INTIME_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : TRANSFERS_INTIME_during_created
create or replace trigger "TRANSFERS_INTIME_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."INTIME" = N."INTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : TRANSFERS_INTIME_during_created
create or replace trigger "TRANSFERS_INTIME_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."INTIME" = N."INTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."TRANSFER_ID" = O."TRANSFER_ID"
        and T."INTIME" = O."INTIME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- TRANSFERS_INTIME_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : TRANSFERS_INTIME_during_created
create or replace trigger "TRANSFERS_INTIME_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."INTIME" = N."INTIME"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : TRANSFERS_INTIME_during_created
create or replace trigger "TRANSFERS_INTIME_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."INTIME" = N."INTIME"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."TRANSFER_ID" = O."TRANSFER_ID"
        and T."INTIME" = O."INTIME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- TRANSFERS_INTIME_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : TRANSFERS_INTIME_during_created
create or replace trigger "TRANSFERS_INTIME_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."INTIME" <> N."INTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : TRANSFERS_INTIME_during_created
create or replace trigger "TRANSFERS_INTIME_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_INTIME_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."INTIME" <> N."INTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."TRANSFER_ID" = O."TRANSFER_ID"
        and T."INTIME" = O."INTIME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- TRANSFERS_OUTTIME_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : TRANSFERS_OUTTIME_during_created
create or replace trigger "TRANSFERS_OUTTIME_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."OUTTIME" = N."OUTTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : TRANSFERS_OUTTIME_during_created
create or replace trigger "TRANSFERS_OUTTIME_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."OUTTIME" = N."OUTTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."TRANSFER_ID" = O."TRANSFER_ID"
        and T."OUTTIME" = O."OUTTIME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- TRANSFERS_OUTTIME_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : TRANSFERS_OUTTIME_during_created
create or replace trigger "TRANSFERS_OUTTIME_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."OUTTIME" = N."OUTTIME"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : TRANSFERS_OUTTIME_during_created
create or replace trigger "TRANSFERS_OUTTIME_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."OUTTIME" = N."OUTTIME"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."TRANSFER_ID" = O."TRANSFER_ID"
        and T."OUTTIME" = O."OUTTIME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- TRANSFERS_OUTTIME_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : TRANSFERS_OUTTIME_during_created
create or replace trigger "TRANSFERS_OUTTIME_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."OUTTIME" <> N."OUTTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : TRANSFERS_OUTTIME_during_created
create or replace trigger "TRANSFERS_OUTTIME_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."TRANSFERS_OUTTIME_during_created" T
    where T."TRANSFER_ID" = N."TRANSFER_ID"
      and T."OUTTIME" <> N."OUTTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."TRANSFER_ID" = O."TRANSFER_ID"
        and T."OUTTIME" = O."OUTTIME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_history_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : PRESCRIPTIONS_history_created
create or replace trigger "PRESCRIPTIONS_history_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."valid_time_start" < N."valid_time_end"
      and N."valid_time_start" < T."valid_time_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : PRESCRIPTIONS_history_created
create or replace trigger "PRESCRIPTIONS_history_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."valid_time_start" < N."valid_time_end"
      and N."valid_time_start" < T."valid_time_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."valid_time_start" = O."valid_time_start"
        and T."valid_time_end" = O."valid_time_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_history_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : PRESCRIPTIONS_history_created
create or replace trigger "PRESCRIPTIONS_history_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and (T."valid_time_end" = N."valid_time_start"
           or T."valid_time_start" = N."valid_time_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : PRESCRIPTIONS_history_created
create or replace trigger "PRESCRIPTIONS_history_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_history_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and (T."valid_time_end" = N."valid_time_start"
           or T."valid_time_start" = N."valid_time_end")
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."valid_time_start" = O."valid_time_start"
        and T."valid_time_end" = O."valid_time_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_SUBJECT_ID_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : PRESCRIPTIONS_SUBJECT_ID_during_created
create or replace trigger "PRESCRIPTIONS_SUBJECT_ID_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : PRESCRIPTIONS_SUBJECT_ID_during_created
create or replace trigger "PRESCRIPTIONS_SUBJECT_ID_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."SUBJECT_ID" = N."SUBJECT_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."SUBJECT_ID" = O."SUBJECT_ID"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_SUBJECT_ID_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : PRESCRIPTIONS_SUBJECT_ID_during_created
create or replace trigger "PRESCRIPTIONS_SUBJECT_ID_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."SUBJECT_ID" = N."SUBJECT_ID"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : PRESCRIPTIONS_SUBJECT_ID_during_created
create or replace trigger "PRESCRIPTIONS_SUBJECT_ID_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."SUBJECT_ID" = N."SUBJECT_ID"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."SUBJECT_ID" = O."SUBJECT_ID"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_SUBJECT_ID_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : PRESCRIPTIONS_SUBJECT_ID_during_created
create or replace trigger "PRESCRIPTIONS_SUBJECT_ID_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."SUBJECT_ID" <> N."SUBJECT_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : PRESCRIPTIONS_SUBJECT_ID_during_created
create or replace trigger "PRESCRIPTIONS_SUBJECT_ID_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_SUBJECT_ID_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."SUBJECT_ID" <> N."SUBJECT_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."SUBJECT_ID" = O."SUBJECT_ID"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_HADM_ID_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : PRESCRIPTIONS_HADM_ID_during_created
create or replace trigger "PRESCRIPTIONS_HADM_ID_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."HADM_ID" = N."HADM_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : PRESCRIPTIONS_HADM_ID_during_created
create or replace trigger "PRESCRIPTIONS_HADM_ID_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."HADM_ID" = N."HADM_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."HADM_ID" = O."HADM_ID"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_HADM_ID_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : PRESCRIPTIONS_HADM_ID_during_created
create or replace trigger "PRESCRIPTIONS_HADM_ID_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."HADM_ID" = N."HADM_ID"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : PRESCRIPTIONS_HADM_ID_during_created
create or replace trigger "PRESCRIPTIONS_HADM_ID_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."HADM_ID" = N."HADM_ID"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."HADM_ID" = O."HADM_ID"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_HADM_ID_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : PRESCRIPTIONS_HADM_ID_during_created
create or replace trigger "PRESCRIPTIONS_HADM_ID_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."HADM_ID" <> N."HADM_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : PRESCRIPTIONS_HADM_ID_during_created
create or replace trigger "PRESCRIPTIONS_HADM_ID_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_HADM_ID_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."HADM_ID" <> N."HADM_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."HADM_ID" = O."HADM_ID"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_POE_ID_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : PRESCRIPTIONS_POE_ID_during_created
create or replace trigger "PRESCRIPTIONS_POE_ID_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."POE_ID" = N."POE_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : PRESCRIPTIONS_POE_ID_during_created
create or replace trigger "PRESCRIPTIONS_POE_ID_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."POE_ID" = N."POE_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."POE_ID" = O."POE_ID"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_POE_ID_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : PRESCRIPTIONS_POE_ID_during_created
create or replace trigger "PRESCRIPTIONS_POE_ID_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."POE_ID" = N."POE_ID"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : PRESCRIPTIONS_POE_ID_during_created
create or replace trigger "PRESCRIPTIONS_POE_ID_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."POE_ID" = N."POE_ID"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."POE_ID" = O."POE_ID"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_POE_ID_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : PRESCRIPTIONS_POE_ID_during_created
create or replace trigger "PRESCRIPTIONS_POE_ID_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."POE_ID" <> N."POE_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : PRESCRIPTIONS_POE_ID_during_created
create or replace trigger "PRESCRIPTIONS_POE_ID_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_ID_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."POE_ID" <> N."POE_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."POE_ID" = O."POE_ID"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_POE_SEQ_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : PRESCRIPTIONS_POE_SEQ_during_created
create or replace trigger "PRESCRIPTIONS_POE_SEQ_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."POE_SEQ" = N."POE_SEQ"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : PRESCRIPTIONS_POE_SEQ_during_created
create or replace trigger "PRESCRIPTIONS_POE_SEQ_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."POE_SEQ" = N."POE_SEQ"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."POE_SEQ" = O."POE_SEQ"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_POE_SEQ_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : PRESCRIPTIONS_POE_SEQ_during_created
create or replace trigger "PRESCRIPTIONS_POE_SEQ_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."POE_SEQ" = N."POE_SEQ"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : PRESCRIPTIONS_POE_SEQ_during_created
create or replace trigger "PRESCRIPTIONS_POE_SEQ_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."POE_SEQ" = N."POE_SEQ"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."POE_SEQ" = O."POE_SEQ"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_POE_SEQ_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : PRESCRIPTIONS_POE_SEQ_during_created
create or replace trigger "PRESCRIPTIONS_POE_SEQ_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."POE_SEQ" <> N."POE_SEQ"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : PRESCRIPTIONS_POE_SEQ_during_created
create or replace trigger "PRESCRIPTIONS_POE_SEQ_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_POE_SEQ_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."POE_SEQ" <> N."POE_SEQ"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."POE_SEQ" = O."POE_SEQ"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created
create or replace trigger "PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."ORDER_PROVIDER_ID" = N."ORDER_PROVIDER_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created
create or replace trigger "PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."ORDER_PROVIDER_ID" = N."ORDER_PROVIDER_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."ORDER_PROVIDER_ID" = O."ORDER_PROVIDER_ID"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created
create or replace trigger "PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."ORDER_PROVIDER_ID" = N."ORDER_PROVIDER_ID"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created
create or replace trigger "PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."ORDER_PROVIDER_ID" = N."ORDER_PROVIDER_ID"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."ORDER_PROVIDER_ID" = O."ORDER_PROVIDER_ID"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created
create or replace trigger "PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."ORDER_PROVIDER_ID" <> N."ORDER_PROVIDER_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created
create or replace trigger "PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ORDER_PROVIDER_ID_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."ORDER_PROVIDER_ID" <> N."ORDER_PROVIDER_ID"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."ORDER_PROVIDER_ID" = O."ORDER_PROVIDER_ID"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_STARTTIME_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : PRESCRIPTIONS_STARTTIME_during_created
create or replace trigger "PRESCRIPTIONS_STARTTIME_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."STARTTIME" = N."STARTTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : PRESCRIPTIONS_STARTTIME_during_created
create or replace trigger "PRESCRIPTIONS_STARTTIME_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."STARTTIME" = N."STARTTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."STARTTIME" = O."STARTTIME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_STARTTIME_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : PRESCRIPTIONS_STARTTIME_during_created
create or replace trigger "PRESCRIPTIONS_STARTTIME_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."STARTTIME" = N."STARTTIME"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : PRESCRIPTIONS_STARTTIME_during_created
create or replace trigger "PRESCRIPTIONS_STARTTIME_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."STARTTIME" = N."STARTTIME"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."STARTTIME" = O."STARTTIME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_STARTTIME_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : PRESCRIPTIONS_STARTTIME_during_created
create or replace trigger "PRESCRIPTIONS_STARTTIME_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."STARTTIME" <> N."STARTTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : PRESCRIPTIONS_STARTTIME_during_created
create or replace trigger "PRESCRIPTIONS_STARTTIME_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STARTTIME_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."STARTTIME" <> N."STARTTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."STARTTIME" = O."STARTTIME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_STOPTIME_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : PRESCRIPTIONS_STOPTIME_during_created
create or replace trigger "PRESCRIPTIONS_STOPTIME_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."STOPTIME" = N."STOPTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : PRESCRIPTIONS_STOPTIME_during_created
create or replace trigger "PRESCRIPTIONS_STOPTIME_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."STOPTIME" = N."STOPTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."STOPTIME" = O."STOPTIME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_STOPTIME_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : PRESCRIPTIONS_STOPTIME_during_created
create or replace trigger "PRESCRIPTIONS_STOPTIME_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."STOPTIME" = N."STOPTIME"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : PRESCRIPTIONS_STOPTIME_during_created
create or replace trigger "PRESCRIPTIONS_STOPTIME_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."STOPTIME" = N."STOPTIME"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."STOPTIME" = O."STOPTIME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_STOPTIME_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : PRESCRIPTIONS_STOPTIME_during_created
create or replace trigger "PRESCRIPTIONS_STOPTIME_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."STOPTIME" <> N."STOPTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : PRESCRIPTIONS_STOPTIME_during_created
create or replace trigger "PRESCRIPTIONS_STOPTIME_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_STOPTIME_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."STOPTIME" <> N."STOPTIME"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."STOPTIME" = O."STOPTIME"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created
create or replace trigger "PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."FORMULARY_DRUG_CD" = N."FORMULARY_DRUG_CD"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created
create or replace trigger "PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."FORMULARY_DRUG_CD" = N."FORMULARY_DRUG_CD"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."FORMULARY_DRUG_CD" = O."FORMULARY_DRUG_CD"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created
create or replace trigger "PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."FORMULARY_DRUG_CD" = N."FORMULARY_DRUG_CD"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created
create or replace trigger "PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."FORMULARY_DRUG_CD" = N."FORMULARY_DRUG_CD"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."FORMULARY_DRUG_CD" = O."FORMULARY_DRUG_CD"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created
create or replace trigger "PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."FORMULARY_DRUG_CD" <> N."FORMULARY_DRUG_CD"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created
create or replace trigger "PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORMULARY_DRUG_CD_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."FORMULARY_DRUG_CD" <> N."FORMULARY_DRUG_CD"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."FORMULARY_DRUG_CD" = O."FORMULARY_DRUG_CD"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_GSN_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : PRESCRIPTIONS_GSN_during_created
create or replace trigger "PRESCRIPTIONS_GSN_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."GSN" = N."GSN"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : PRESCRIPTIONS_GSN_during_created
create or replace trigger "PRESCRIPTIONS_GSN_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."GSN" = N."GSN"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."GSN" = O."GSN"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_GSN_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : PRESCRIPTIONS_GSN_during_created
create or replace trigger "PRESCRIPTIONS_GSN_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."GSN" = N."GSN"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : PRESCRIPTIONS_GSN_during_created
create or replace trigger "PRESCRIPTIONS_GSN_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."GSN" = N."GSN"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."GSN" = O."GSN"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_GSN_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : PRESCRIPTIONS_GSN_during_created
create or replace trigger "PRESCRIPTIONS_GSN_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."GSN" <> N."GSN"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : PRESCRIPTIONS_GSN_during_created
create or replace trigger "PRESCRIPTIONS_GSN_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_GSN_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."GSN" <> N."GSN"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."GSN" = O."GSN"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_NDC_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : PRESCRIPTIONS_NDC_during_created
create or replace trigger "PRESCRIPTIONS_NDC_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."NDC" = N."NDC"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : PRESCRIPTIONS_NDC_during_created
create or replace trigger "PRESCRIPTIONS_NDC_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."NDC" = N."NDC"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."NDC" = O."NDC"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_NDC_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : PRESCRIPTIONS_NDC_during_created
create or replace trigger "PRESCRIPTIONS_NDC_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."NDC" = N."NDC"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : PRESCRIPTIONS_NDC_during_created
create or replace trigger "PRESCRIPTIONS_NDC_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."NDC" = N."NDC"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."NDC" = O."NDC"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_NDC_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : PRESCRIPTIONS_NDC_during_created
create or replace trigger "PRESCRIPTIONS_NDC_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."NDC" <> N."NDC"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : PRESCRIPTIONS_NDC_during_created
create or replace trigger "PRESCRIPTIONS_NDC_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_NDC_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."NDC" <> N."NDC"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."NDC" = O."NDC"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_PROD_STRENGTH_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : PRESCRIPTIONS_PROD_STRENGTH_during_created
create or replace trigger "PRESCRIPTIONS_PROD_STRENGTH_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."PROD_STRENGTH" = N."PROD_STRENGTH"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : PRESCRIPTIONS_PROD_STRENGTH_during_created
create or replace trigger "PRESCRIPTIONS_PROD_STRENGTH_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."PROD_STRENGTH" = N."PROD_STRENGTH"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."PROD_STRENGTH" = O."PROD_STRENGTH"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_PROD_STRENGTH_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : PRESCRIPTIONS_PROD_STRENGTH_during_created
create or replace trigger "PRESCRIPTIONS_PROD_STRENGTH_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."PROD_STRENGTH" = N."PROD_STRENGTH"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : PRESCRIPTIONS_PROD_STRENGTH_during_created
create or replace trigger "PRESCRIPTIONS_PROD_STRENGTH_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."PROD_STRENGTH" = N."PROD_STRENGTH"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."PROD_STRENGTH" = O."PROD_STRENGTH"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_PROD_STRENGTH_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : PRESCRIPTIONS_PROD_STRENGTH_during_created
create or replace trigger "PRESCRIPTIONS_PROD_STRENGTH_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."PROD_STRENGTH" <> N."PROD_STRENGTH"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : PRESCRIPTIONS_PROD_STRENGTH_during_created
create or replace trigger "PRESCRIPTIONS_PROD_STRENGTH_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_PROD_STRENGTH_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."PROD_STRENGTH" <> N."PROD_STRENGTH"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."PROD_STRENGTH" = O."PROD_STRENGTH"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_FORM_RX_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : PRESCRIPTIONS_FORM_RX_during_created
create or replace trigger "PRESCRIPTIONS_FORM_RX_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."FORM_RX" = N."FORM_RX"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : PRESCRIPTIONS_FORM_RX_during_created
create or replace trigger "PRESCRIPTIONS_FORM_RX_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."FORM_RX" = N."FORM_RX"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."FORM_RX" = O."FORM_RX"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_FORM_RX_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : PRESCRIPTIONS_FORM_RX_during_created
create or replace trigger "PRESCRIPTIONS_FORM_RX_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."FORM_RX" = N."FORM_RX"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : PRESCRIPTIONS_FORM_RX_during_created
create or replace trigger "PRESCRIPTIONS_FORM_RX_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."FORM_RX" = N."FORM_RX"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."FORM_RX" = O."FORM_RX"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_FORM_RX_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : PRESCRIPTIONS_FORM_RX_during_created
create or replace trigger "PRESCRIPTIONS_FORM_RX_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."FORM_RX" <> N."FORM_RX"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : PRESCRIPTIONS_FORM_RX_during_created
create or replace trigger "PRESCRIPTIONS_FORM_RX_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_RX_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."FORM_RX" <> N."FORM_RX"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."FORM_RX" = O."FORM_RX"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_DOSE_VAL_RX_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : PRESCRIPTIONS_DOSE_VAL_RX_during_created
create or replace trigger "PRESCRIPTIONS_DOSE_VAL_RX_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."DOSE_VAL_RX" = N."DOSE_VAL_RX"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : PRESCRIPTIONS_DOSE_VAL_RX_during_created
create or replace trigger "PRESCRIPTIONS_DOSE_VAL_RX_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."DOSE_VAL_RX" = N."DOSE_VAL_RX"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."DOSE_VAL_RX" = O."DOSE_VAL_RX"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_DOSE_VAL_RX_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : PRESCRIPTIONS_DOSE_VAL_RX_during_created
create or replace trigger "PRESCRIPTIONS_DOSE_VAL_RX_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."DOSE_VAL_RX" = N."DOSE_VAL_RX"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : PRESCRIPTIONS_DOSE_VAL_RX_during_created
create or replace trigger "PRESCRIPTIONS_DOSE_VAL_RX_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."DOSE_VAL_RX" = N."DOSE_VAL_RX"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."DOSE_VAL_RX" = O."DOSE_VAL_RX"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_DOSE_VAL_RX_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : PRESCRIPTIONS_DOSE_VAL_RX_during_created
create or replace trigger "PRESCRIPTIONS_DOSE_VAL_RX_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."DOSE_VAL_RX" <> N."DOSE_VAL_RX"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : PRESCRIPTIONS_DOSE_VAL_RX_during_created
create or replace trigger "PRESCRIPTIONS_DOSE_VAL_RX_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_VAL_RX_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."DOSE_VAL_RX" <> N."DOSE_VAL_RX"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."DOSE_VAL_RX" = O."DOSE_VAL_RX"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_DOSE_UNIT_RX_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : PRESCRIPTIONS_DOSE_UNIT_RX_during_created
create or replace trigger "PRESCRIPTIONS_DOSE_UNIT_RX_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."DOSE_UNIT_RX" = N."DOSE_UNIT_RX"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : PRESCRIPTIONS_DOSE_UNIT_RX_during_created
create or replace trigger "PRESCRIPTIONS_DOSE_UNIT_RX_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."DOSE_UNIT_RX" = N."DOSE_UNIT_RX"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."DOSE_UNIT_RX" = O."DOSE_UNIT_RX"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_DOSE_UNIT_RX_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : PRESCRIPTIONS_DOSE_UNIT_RX_during_created
create or replace trigger "PRESCRIPTIONS_DOSE_UNIT_RX_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."DOSE_UNIT_RX" = N."DOSE_UNIT_RX"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : PRESCRIPTIONS_DOSE_UNIT_RX_during_created
create or replace trigger "PRESCRIPTIONS_DOSE_UNIT_RX_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."DOSE_UNIT_RX" = N."DOSE_UNIT_RX"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."DOSE_UNIT_RX" = O."DOSE_UNIT_RX"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_DOSE_UNIT_RX_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : PRESCRIPTIONS_DOSE_UNIT_RX_during_created
create or replace trigger "PRESCRIPTIONS_DOSE_UNIT_RX_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."DOSE_UNIT_RX" <> N."DOSE_UNIT_RX"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : PRESCRIPTIONS_DOSE_UNIT_RX_during_created
create or replace trigger "PRESCRIPTIONS_DOSE_UNIT_RX_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSE_UNIT_RX_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."DOSE_UNIT_RX" <> N."DOSE_UNIT_RX"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."DOSE_UNIT_RX" = O."DOSE_UNIT_RX"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_FORM_VAL_DISP_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : PRESCRIPTIONS_FORM_VAL_DISP_during_created
create or replace trigger "PRESCRIPTIONS_FORM_VAL_DISP_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."FORM_VAL_DISP" = N."FORM_VAL_DISP"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : PRESCRIPTIONS_FORM_VAL_DISP_during_created
create or replace trigger "PRESCRIPTIONS_FORM_VAL_DISP_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."FORM_VAL_DISP" = N."FORM_VAL_DISP"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."FORM_VAL_DISP" = O."FORM_VAL_DISP"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_FORM_VAL_DISP_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : PRESCRIPTIONS_FORM_VAL_DISP_during_created
create or replace trigger "PRESCRIPTIONS_FORM_VAL_DISP_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."FORM_VAL_DISP" = N."FORM_VAL_DISP"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : PRESCRIPTIONS_FORM_VAL_DISP_during_created
create or replace trigger "PRESCRIPTIONS_FORM_VAL_DISP_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."FORM_VAL_DISP" = N."FORM_VAL_DISP"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."FORM_VAL_DISP" = O."FORM_VAL_DISP"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_FORM_VAL_DISP_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : PRESCRIPTIONS_FORM_VAL_DISP_during_created
create or replace trigger "PRESCRIPTIONS_FORM_VAL_DISP_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."FORM_VAL_DISP" <> N."FORM_VAL_DISP"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : PRESCRIPTIONS_FORM_VAL_DISP_during_created
create or replace trigger "PRESCRIPTIONS_FORM_VAL_DISP_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_VAL_DISP_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."FORM_VAL_DISP" <> N."FORM_VAL_DISP"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."FORM_VAL_DISP" = O."FORM_VAL_DISP"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_FORM_UNIT_DISP_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : PRESCRIPTIONS_FORM_UNIT_DISP_during_created
create or replace trigger "PRESCRIPTIONS_FORM_UNIT_DISP_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."FORM_UNIT_DISP" = N."FORM_UNIT_DISP"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : PRESCRIPTIONS_FORM_UNIT_DISP_during_created
create or replace trigger "PRESCRIPTIONS_FORM_UNIT_DISP_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."FORM_UNIT_DISP" = N."FORM_UNIT_DISP"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."FORM_UNIT_DISP" = O."FORM_UNIT_DISP"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_FORM_UNIT_DISP_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : PRESCRIPTIONS_FORM_UNIT_DISP_during_created
create or replace trigger "PRESCRIPTIONS_FORM_UNIT_DISP_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."FORM_UNIT_DISP" = N."FORM_UNIT_DISP"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : PRESCRIPTIONS_FORM_UNIT_DISP_during_created
create or replace trigger "PRESCRIPTIONS_FORM_UNIT_DISP_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."FORM_UNIT_DISP" = N."FORM_UNIT_DISP"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."FORM_UNIT_DISP" = O."FORM_UNIT_DISP"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_FORM_UNIT_DISP_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : PRESCRIPTIONS_FORM_UNIT_DISP_during_created
create or replace trigger "PRESCRIPTIONS_FORM_UNIT_DISP_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."FORM_UNIT_DISP" <> N."FORM_UNIT_DISP"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : PRESCRIPTIONS_FORM_UNIT_DISP_during_created
create or replace trigger "PRESCRIPTIONS_FORM_UNIT_DISP_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_FORM_UNIT_DISP_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."FORM_UNIT_DISP" <> N."FORM_UNIT_DISP"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."FORM_UNIT_DISP" = O."FORM_UNIT_DISP"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_DOSES_PER_24_HRS_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : PRESCRIPTIONS_DOSES_PER_24_HRS_during_created
create or replace trigger "PRESCRIPTIONS_DOSES_PER_24_HRS_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."DOSES_PER_24_HRS" = N."DOSES_PER_24_HRS"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : PRESCRIPTIONS_DOSES_PER_24_HRS_during_created
create or replace trigger "PRESCRIPTIONS_DOSES_PER_24_HRS_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."DOSES_PER_24_HRS" = N."DOSES_PER_24_HRS"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."DOSES_PER_24_HRS" = O."DOSES_PER_24_HRS"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_DOSES_PER_24_HRS_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : PRESCRIPTIONS_DOSES_PER_24_HRS_during_created
create or replace trigger "PRESCRIPTIONS_DOSES_PER_24_HRS_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."DOSES_PER_24_HRS" = N."DOSES_PER_24_HRS"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : PRESCRIPTIONS_DOSES_PER_24_HRS_during_created
create or replace trigger "PRESCRIPTIONS_DOSES_PER_24_HRS_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."DOSES_PER_24_HRS" = N."DOSES_PER_24_HRS"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."DOSES_PER_24_HRS" = O."DOSES_PER_24_HRS"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_DOSES_PER_24_HRS_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : PRESCRIPTIONS_DOSES_PER_24_HRS_during_created
create or replace trigger "PRESCRIPTIONS_DOSES_PER_24_HRS_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."DOSES_PER_24_HRS" <> N."DOSES_PER_24_HRS"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : PRESCRIPTIONS_DOSES_PER_24_HRS_during_created
create or replace trigger "PRESCRIPTIONS_DOSES_PER_24_HRS_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_DOSES_PER_24_HRS_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."DOSES_PER_24_HRS" <> N."DOSES_PER_24_HRS"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."DOSES_PER_24_HRS" = O."DOSES_PER_24_HRS"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_ROUTE_during_created : REDUNDANCY
------------------------------------------------------------

-- Temporal redundancy constraint (insert) for : PRESCRIPTIONS_ROUTE_during_created
create or replace trigger "PRESCRIPTIONS_ROUTE_during_created_redundancy_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."ROUTE" = N."ROUTE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

-- Temporal redundancy constraint (update) for : PRESCRIPTIONS_ROUTE_during_created
create or replace trigger "PRESCRIPTIONS_ROUTE_during_created_redundancy_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."ROUTE" = N."ROUTE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."ROUTE" = O."ROUTE"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75000'
      set message_text = 'Temporal redundancy anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_ROUTE_during_created : CIRCUMLOCUTION
------------------------------------------------------------

-- Temporal circumlocution constraint (insert) for : PRESCRIPTIONS_ROUTE_during_created
create or replace trigger "PRESCRIPTIONS_ROUTE_during_created_circumlocution_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."ROUTE" = N."ROUTE"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

-- Temporal circumlocution constraint (update) for : PRESCRIPTIONS_ROUTE_during_created
create or replace trigger "PRESCRIPTIONS_ROUTE_during_created_circumlocution_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."ROUTE" = N."ROUTE"
      and (T."during_end" = N."during_start"
           or T."during_start" = N."during_end")
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."ROUTE" = O."ROUTE"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75001'
      set message_text = 'Temporal circumlocution anomaly';
  end if;
end@

------------------------------------------------------------
-- PRESCRIPTIONS_ROUTE_during_created : CONTRADICTION
------------------------------------------------------------

-- Temporal contradiction constraint (insert) for : PRESCRIPTIONS_ROUTE_during_created
create or replace trigger "PRESCRIPTIONS_ROUTE_during_created_contradiction_ins_trg"
  no cascade before insert on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_during_created"
  referencing new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."ROUTE" <> N."ROUTE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

-- Temporal contradiction constraint (update) for : PRESCRIPTIONS_ROUTE_during_created
create or replace trigger "PRESCRIPTIONS_ROUTE_during_created_contradiction_upd_trg"
  no cascade before update on "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_during_created"
  referencing old as O new as N
  for each row
begin atomic
  if exists (
    select 1
    from "MIMICIV_HOSP@VT@UHF"."PRESCRIPTIONS_ROUTE_during_created" T
    where T."PHARMACY_ID" = N."PHARMACY_ID"
      and T."DRUG_TYPE" = N."DRUG_TYPE"
      and T."DRUG" = N."DRUG"
      and T."ROUTE" <> N."ROUTE"
      and T."during_start" < N."during_end"
      and N."during_start" < T."during_end"
      and not (
        T."PHARMACY_ID" = O."PHARMACY_ID"
                and T."DRUG_TYPE" = O."DRUG_TYPE"
                and T."DRUG" = O."DRUG"
        and T."ROUTE" = O."ROUTE"
        and T."during_start" = O."during_start"
        and T."during_end" = O."during_end"
      )
  ) then
    signal sqlstate '75002'
      set message_text = 'Temporal contradiction anomaly';
  end if;
end@

--#SET TERMINATOR ;
