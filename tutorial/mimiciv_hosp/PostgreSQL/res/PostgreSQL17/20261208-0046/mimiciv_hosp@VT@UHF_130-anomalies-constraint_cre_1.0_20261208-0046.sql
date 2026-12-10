/*
-- =========================================================================== A
Schema     : mimiciv_hosp@VT@UHF
Creation   : 20261208-0046
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : PostgreSQL 17
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create temporal constraints
-- =========================================================================== A
*/

-- No redundancy constraint for patients_anchor_year_group_during_created
alter table "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_during_created"
  add constraint patients_anchor_year_group_during_created_redundancy
  exclude using gist("subject_id" WITH =, "anchor_year_group" WITH =,"during" WITH &&);

comment on constraint patients_anchor_year_group_during_created_redundancy on "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_during_created" is 'Check redundancy constraint for patients_anchor_year_group_during_created';

-- No redundancy constraint for patients_gender_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."patients_gender_during_lifespan"
  add constraint patients_gender_during_lifespan_redundancy
  exclude using gist("subject_id" WITH =, "gender" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint patients_gender_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."patients_gender_during_lifespan" is 'Check redundancy constraint for patients_gender_during_lifespan';

-- No redundancy constraint for patients_anchor_age_during_created
alter table "mimiciv_hosp@VT@UHF"."patients_anchor_age_during_created"
  add constraint patients_anchor_age_during_created_redundancy
  exclude using gist("subject_id" WITH =, "anchor_age" WITH =,"during" WITH &&);

comment on constraint patients_anchor_age_during_created_redundancy on "mimiciv_hosp@VT@UHF"."patients_anchor_age_during_created" is 'Check redundancy constraint for patients_anchor_age_during_created';

-- No redundancy constraint for patients_history_created
alter table "mimiciv_hosp@VT@UHF"."patients_history_created"
  add constraint patients_history_created_redundancy
  exclude using gist("subject_id" WITH =,"valid_time" WITH &&);

comment on constraint patients_history_created_redundancy on "mimiciv_hosp@VT@UHF"."patients_history_created" is 'Check redundancy constraint for patients_history_created';

-- No redundancy constraint for patients_dod_during_created
alter table "mimiciv_hosp@VT@UHF"."patients_dod_during_created"
  add constraint patients_dod_during_created_redundancy
  exclude using gist("subject_id" WITH =, "dod" WITH =,"during" WITH &&);

comment on constraint patients_dod_during_created_redundancy on "mimiciv_hosp@VT@UHF"."patients_dod_during_created" is 'Check redundancy constraint for patients_dod_during_created';

-- No redundancy constraint for patients_history_lifespan
alter table "mimiciv_hosp@VT@UHF"."patients_history_lifespan"
  add constraint patients_history_lifespan_redundancy
  exclude using gist("subject_id" WITH =,"lifespan" WITH &&, "valid_time" WITH &&);

comment on constraint patients_history_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."patients_history_lifespan" is 'Check redundancy constraint for patients_history_lifespan';

-- No redundancy constraint for patients_gender_during_created
alter table "mimiciv_hosp@VT@UHF"."patients_gender_during_created"
  add constraint patients_gender_during_created_redundancy
  exclude using gist("subject_id" WITH =, "gender" WITH =,"during" WITH &&);

comment on constraint patients_gender_during_created_redundancy on "mimiciv_hosp@VT@UHF"."patients_gender_during_created" is 'Check redundancy constraint for patients_gender_during_created';

-- No redundancy constraint for patients_anchor_age_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."patients_anchor_age_during_lifespan"
  add constraint patients_anchor_age_during_lifespan_redundancy
  exclude using gist("subject_id" WITH =, "anchor_age" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint patients_anchor_age_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."patients_anchor_age_during_lifespan" is 'Check redundancy constraint for patients_anchor_age_during_lifespan';

-- No redundancy constraint for patients_dod_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."patients_dod_during_lifespan"
  add constraint patients_dod_during_lifespan_redundancy
  exclude using gist("subject_id" WITH =, "dod" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint patients_dod_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."patients_dod_during_lifespan" is 'Check redundancy constraint for patients_dod_during_lifespan';

-- No redundancy constraint for patients_anchor_year_during_created
alter table "mimiciv_hosp@VT@UHF"."patients_anchor_year_during_created"
  add constraint patients_anchor_year_during_created_redundancy
  exclude using gist("subject_id" WITH =, "anchor_year" WITH =,"during" WITH &&);

comment on constraint patients_anchor_year_during_created_redundancy on "mimiciv_hosp@VT@UHF"."patients_anchor_year_during_created" is 'Check redundancy constraint for patients_anchor_year_during_created';

-- No redundancy constraint for patients_anchor_year_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."patients_anchor_year_during_lifespan"
  add constraint patients_anchor_year_during_lifespan_redundancy
  exclude using gist("subject_id" WITH =, "anchor_year" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint patients_anchor_year_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."patients_anchor_year_during_lifespan" is 'Check redundancy constraint for patients_anchor_year_during_lifespan';

-- No redundancy constraint for patients_anchor_year_group_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_during_lifespan"
  add constraint patients_anchor_year_group_during_lifespan_redundancy
  exclude using gist("subject_id" WITH =, "anchor_year_group" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint patients_anchor_year_group_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_during_lifespan" is 'Check redundancy constraint for patients_anchor_year_group_during_lifespan';

-- No redundancy constraint for admissions_admission_type_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_admission_type_during_lifespan"
  add constraint admissions_admission_type_during_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "admission_type" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_admission_type_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."admissions_admission_type_during_lifespan" is 'Check redundancy constraint for admissions_admission_type_during_lifespan';

-- No redundancy constraint for admissions_race_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_race_during_created"
  add constraint admissions_race_during_created_redundancy
  exclude using gist("hadm_id" WITH =, "race" WITH =,"during" WITH &&);

comment on constraint admissions_race_during_created_redundancy on "mimiciv_hosp@VT@UHF"."admissions_race_during_created" is 'Check redundancy constraint for admissions_race_during_created';

-- No redundancy constraint for admissions_language_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_language_during_lifespan"
  add constraint admissions_language_during_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "language" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_language_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."admissions_language_during_lifespan" is 'Check redundancy constraint for admissions_language_during_lifespan';

-- No redundancy constraint for admissions_marital_status_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_marital_status_during_created"
  add constraint admissions_marital_status_during_created_redundancy
  exclude using gist("hadm_id" WITH =, "marital_status" WITH =,"during" WITH &&);

comment on constraint admissions_marital_status_during_created_redundancy on "mimiciv_hosp@VT@UHF"."admissions_marital_status_during_created" is 'Check redundancy constraint for admissions_marital_status_during_created';

-- No redundancy constraint for admissions_edregtime_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_edregtime_during_lifespan"
  add constraint admissions_edregtime_during_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "edregtime" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_edregtime_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."admissions_edregtime_during_lifespan" is 'Check redundancy constraint for admissions_edregtime_during_lifespan';

-- No redundancy constraint for admissions_admit_provider_id_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_during_created"
  add constraint admissions_admit_provider_id_during_created_redundancy
  exclude using gist("hadm_id" WITH =, "admit_provider_id" WITH =,"during" WITH &&);

comment on constraint admissions_admit_provider_id_during_created_redundancy on "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_during_created" is 'Check redundancy constraint for admissions_admit_provider_id_during_created';

-- No redundancy constraint for admissions_edouttime_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_edouttime_during_created"
  add constraint admissions_edouttime_during_created_redundancy
  exclude using gist("hadm_id" WITH =, "edouttime" WITH =,"during" WITH &&);

comment on constraint admissions_edouttime_during_created_redundancy on "mimiciv_hosp@VT@UHF"."admissions_edouttime_during_created" is 'Check redundancy constraint for admissions_edouttime_during_created';

-- No redundancy constraint for admissions_admission_location_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_admission_location_during_created"
  add constraint admissions_admission_location_during_created_redundancy
  exclude using gist("hadm_id" WITH =, "admission_location" WITH =,"during" WITH &&);

comment on constraint admissions_admission_location_during_created_redundancy on "mimiciv_hosp@VT@UHF"."admissions_admission_location_during_created" is 'Check redundancy constraint for admissions_admission_location_during_created';

-- No redundancy constraint for admissions_insurance_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_insurance_during_lifespan"
  add constraint admissions_insurance_during_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "insurance" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_insurance_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."admissions_insurance_during_lifespan" is 'Check redundancy constraint for admissions_insurance_during_lifespan';

-- No redundancy constraint for admissions_dischtime_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_dischtime_during_lifespan"
  add constraint admissions_dischtime_during_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "dischtime" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_dischtime_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."admissions_dischtime_during_lifespan" is 'Check redundancy constraint for admissions_dischtime_during_lifespan';

-- No redundancy constraint for admissions_admittime_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_admittime_during_lifespan"
  add constraint admissions_admittime_during_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "admittime" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_admittime_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."admissions_admittime_during_lifespan" is 'Check redundancy constraint for admissions_admittime_during_lifespan';

-- No redundancy constraint for admissions_hospital_expire_flag_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_during_created"
  add constraint admissions_hospital_expire_flag_during_created_redundancy
  exclude using gist("hadm_id" WITH =, "hospital_expire_flag" WITH =,"during" WITH &&);

comment on constraint admissions_hospital_expire_flag_during_created_redundancy on "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_during_created" is 'Check redundancy constraint for admissions_hospital_expire_flag_during_created';

-- No redundancy constraint for admissions_subject_id_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_subject_id_during_lifespan"
  add constraint admissions_subject_id_during_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "subject_id" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_subject_id_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."admissions_subject_id_during_lifespan" is 'Check redundancy constraint for admissions_subject_id_during_lifespan';

-- No redundancy constraint for admissions_history_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_history_lifespan"
  add constraint admissions_history_lifespan_redundancy
  exclude using gist("hadm_id" WITH =,"lifespan" WITH &&, "valid_time" WITH &&);

comment on constraint admissions_history_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."admissions_history_lifespan" is 'Check redundancy constraint for admissions_history_lifespan';

-- No redundancy constraint for admissions_race_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_race_during_lifespan"
  add constraint admissions_race_during_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "race" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_race_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."admissions_race_during_lifespan" is 'Check redundancy constraint for admissions_race_during_lifespan';

-- No redundancy constraint for admissions_admission_location_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_admission_location_during_lifespan"
  add constraint admissions_admission_location_during_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "admission_location" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_admission_location_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."admissions_admission_location_during_lifespan" is 'Check redundancy constraint for admissions_admission_location_during_lifespan';

-- No redundancy constraint for admissions_insurance_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_insurance_during_created"
  add constraint admissions_insurance_during_created_redundancy
  exclude using gist("hadm_id" WITH =, "insurance" WITH =,"during" WITH &&);

comment on constraint admissions_insurance_during_created_redundancy on "mimiciv_hosp@VT@UHF"."admissions_insurance_during_created" is 'Check redundancy constraint for admissions_insurance_during_created';

-- No redundancy constraint for admissions_hospital_expire_flag_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_during_lifespan"
  add constraint admissions_hospital_expire_flag_during_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "hospital_expire_flag" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_hospital_expire_flag_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_during_lifespan" is 'Check redundancy constraint for admissions_hospital_expire_flag_during_lifespan';

-- No redundancy constraint for admissions_edouttime_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_edouttime_during_lifespan"
  add constraint admissions_edouttime_during_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "edouttime" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_edouttime_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."admissions_edouttime_during_lifespan" is 'Check redundancy constraint for admissions_edouttime_during_lifespan';

-- No redundancy constraint for admissions_discharge_location_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_discharge_location_during_created"
  add constraint admissions_discharge_location_during_created_redundancy
  exclude using gist("hadm_id" WITH =, "discharge_location" WITH =,"during" WITH &&);

comment on constraint admissions_discharge_location_during_created_redundancy on "mimiciv_hosp@VT@UHF"."admissions_discharge_location_during_created" is 'Check redundancy constraint for admissions_discharge_location_during_created';

-- No redundancy constraint for admissions_deathtime_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_deathtime_during_created"
  add constraint admissions_deathtime_during_created_redundancy
  exclude using gist("hadm_id" WITH =, "deathtime" WITH =,"during" WITH &&);

comment on constraint admissions_deathtime_during_created_redundancy on "mimiciv_hosp@VT@UHF"."admissions_deathtime_during_created" is 'Check redundancy constraint for admissions_deathtime_during_created';

-- No redundancy constraint for admissions_admission_type_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_admission_type_during_created"
  add constraint admissions_admission_type_during_created_redundancy
  exclude using gist("hadm_id" WITH =, "admission_type" WITH =,"during" WITH &&);

comment on constraint admissions_admission_type_during_created_redundancy on "mimiciv_hosp@VT@UHF"."admissions_admission_type_during_created" is 'Check redundancy constraint for admissions_admission_type_during_created';

-- No redundancy constraint for admissions_language_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_language_during_created"
  add constraint admissions_language_during_created_redundancy
  exclude using gist("hadm_id" WITH =, "language" WITH =,"during" WITH &&);

comment on constraint admissions_language_during_created_redundancy on "mimiciv_hosp@VT@UHF"."admissions_language_during_created" is 'Check redundancy constraint for admissions_language_during_created';

-- No redundancy constraint for admissions_marital_status_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_marital_status_during_lifespan"
  add constraint admissions_marital_status_during_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "marital_status" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_marital_status_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."admissions_marital_status_during_lifespan" is 'Check redundancy constraint for admissions_marital_status_during_lifespan';

-- No redundancy constraint for admissions_history_created
alter table "mimiciv_hosp@VT@UHF"."admissions_history_created"
  add constraint admissions_history_created_redundancy
  exclude using gist("hadm_id" WITH =,"valid_time" WITH &&);

comment on constraint admissions_history_created_redundancy on "mimiciv_hosp@VT@UHF"."admissions_history_created" is 'Check redundancy constraint for admissions_history_created';

-- No redundancy constraint for admissions_edregtime_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_edregtime_during_created"
  add constraint admissions_edregtime_during_created_redundancy
  exclude using gist("hadm_id" WITH =, "edregtime" WITH =,"during" WITH &&);

comment on constraint admissions_edregtime_during_created_redundancy on "mimiciv_hosp@VT@UHF"."admissions_edregtime_during_created" is 'Check redundancy constraint for admissions_edregtime_during_created';

-- No redundancy constraint for admissions_discharge_location_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_discharge_location_during_lifespan"
  add constraint admissions_discharge_location_during_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "discharge_location" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_discharge_location_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."admissions_discharge_location_during_lifespan" is 'Check redundancy constraint for admissions_discharge_location_during_lifespan';

-- No redundancy constraint for admissions_subject_id_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_subject_id_during_created"
  add constraint admissions_subject_id_during_created_redundancy
  exclude using gist("hadm_id" WITH =, "subject_id" WITH =,"during" WITH &&);

comment on constraint admissions_subject_id_during_created_redundancy on "mimiciv_hosp@VT@UHF"."admissions_subject_id_during_created" is 'Check redundancy constraint for admissions_subject_id_during_created';

-- No redundancy constraint for admissions_admit_provider_id_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_during_lifespan"
  add constraint admissions_admit_provider_id_during_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "admit_provider_id" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_admit_provider_id_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_during_lifespan" is 'Check redundancy constraint for admissions_admit_provider_id_during_lifespan';

-- No redundancy constraint for admissions_deathtime_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_deathtime_during_lifespan"
  add constraint admissions_deathtime_during_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "deathtime" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_deathtime_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."admissions_deathtime_during_lifespan" is 'Check redundancy constraint for admissions_deathtime_during_lifespan';

-- No redundancy constraint for admissions_admittime_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_admittime_during_created"
  add constraint admissions_admittime_during_created_redundancy
  exclude using gist("hadm_id" WITH =, "admittime" WITH =,"during" WITH &&);

comment on constraint admissions_admittime_during_created_redundancy on "mimiciv_hosp@VT@UHF"."admissions_admittime_during_created" is 'Check redundancy constraint for admissions_admittime_during_created';

-- No redundancy constraint for admissions_dischtime_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_dischtime_during_created"
  add constraint admissions_dischtime_during_created_redundancy
  exclude using gist("hadm_id" WITH =, "dischtime" WITH =,"during" WITH &&);

comment on constraint admissions_dischtime_during_created_redundancy on "mimiciv_hosp@VT@UHF"."admissions_dischtime_during_created" is 'Check redundancy constraint for admissions_dischtime_during_created';

-- No redundancy constraint for transfers_intime_during_created
alter table "mimiciv_hosp@VT@UHF"."transfers_intime_during_created"
  add constraint transfers_intime_during_created_redundancy
  exclude using gist("transfer_id" WITH =, "intime" WITH =,"during" WITH &&);

comment on constraint transfers_intime_during_created_redundancy on "mimiciv_hosp@VT@UHF"."transfers_intime_during_created" is 'Check redundancy constraint for transfers_intime_during_created';

-- No redundancy constraint for transfers_careunit_during_created
alter table "mimiciv_hosp@VT@UHF"."transfers_careunit_during_created"
  add constraint transfers_careunit_during_created_redundancy
  exclude using gist("transfer_id" WITH =, "careunit" WITH =,"during" WITH &&);

comment on constraint transfers_careunit_during_created_redundancy on "mimiciv_hosp@VT@UHF"."transfers_careunit_during_created" is 'Check redundancy constraint for transfers_careunit_during_created';

-- No redundancy constraint for transfers_outtime_during_created
alter table "mimiciv_hosp@VT@UHF"."transfers_outtime_during_created"
  add constraint transfers_outtime_during_created_redundancy
  exclude using gist("transfer_id" WITH =, "outtime" WITH =,"during" WITH &&);

comment on constraint transfers_outtime_during_created_redundancy on "mimiciv_hosp@VT@UHF"."transfers_outtime_during_created" is 'Check redundancy constraint for transfers_outtime_during_created';

-- No redundancy constraint for transfers_hadm_id_during_created
alter table "mimiciv_hosp@VT@UHF"."transfers_hadm_id_during_created"
  add constraint transfers_hadm_id_during_created_redundancy
  exclude using gist("transfer_id" WITH =, "hadm_id" WITH =,"during" WITH &&);

comment on constraint transfers_hadm_id_during_created_redundancy on "mimiciv_hosp@VT@UHF"."transfers_hadm_id_during_created" is 'Check redundancy constraint for transfers_hadm_id_during_created';

-- No redundancy constraint for transfers_history_created
alter table "mimiciv_hosp@VT@UHF"."transfers_history_created"
  add constraint transfers_history_created_redundancy
  exclude using gist("transfer_id" WITH =,"valid_time" WITH &&);

comment on constraint transfers_history_created_redundancy on "mimiciv_hosp@VT@UHF"."transfers_history_created" is 'Check redundancy constraint for transfers_history_created';

-- No redundancy constraint for transfers_subject_id_during_created
alter table "mimiciv_hosp@VT@UHF"."transfers_subject_id_during_created"
  add constraint transfers_subject_id_during_created_redundancy
  exclude using gist("transfer_id" WITH =, "subject_id" WITH =,"during" WITH &&);

comment on constraint transfers_subject_id_during_created_redundancy on "mimiciv_hosp@VT@UHF"."transfers_subject_id_during_created" is 'Check redundancy constraint for transfers_subject_id_during_created';

-- No redundancy constraint for transfers_hadm_id_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."transfers_hadm_id_during_lifespan"
  add constraint transfers_hadm_id_during_lifespan_redundancy
  exclude using gist("transfer_id" WITH =, "hadm_id" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint transfers_hadm_id_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."transfers_hadm_id_during_lifespan" is 'Check redundancy constraint for transfers_hadm_id_during_lifespan';

-- No redundancy constraint for transfers_eventtype_during_created
alter table "mimiciv_hosp@VT@UHF"."transfers_eventtype_during_created"
  add constraint transfers_eventtype_during_created_redundancy
  exclude using gist("transfer_id" WITH =, "eventtype" WITH =,"during" WITH &&);

comment on constraint transfers_eventtype_during_created_redundancy on "mimiciv_hosp@VT@UHF"."transfers_eventtype_during_created" is 'Check redundancy constraint for transfers_eventtype_during_created';

-- No redundancy constraint for transfers_outtime_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."transfers_outtime_during_lifespan"
  add constraint transfers_outtime_during_lifespan_redundancy
  exclude using gist("transfer_id" WITH =, "outtime" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint transfers_outtime_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."transfers_outtime_during_lifespan" is 'Check redundancy constraint for transfers_outtime_during_lifespan';

-- No redundancy constraint for transfers_eventtype_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."transfers_eventtype_during_lifespan"
  add constraint transfers_eventtype_during_lifespan_redundancy
  exclude using gist("transfer_id" WITH =, "eventtype" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint transfers_eventtype_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."transfers_eventtype_during_lifespan" is 'Check redundancy constraint for transfers_eventtype_during_lifespan';

-- No redundancy constraint for transfers_careunit_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."transfers_careunit_during_lifespan"
  add constraint transfers_careunit_during_lifespan_redundancy
  exclude using gist("transfer_id" WITH =, "careunit" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint transfers_careunit_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."transfers_careunit_during_lifespan" is 'Check redundancy constraint for transfers_careunit_during_lifespan';

-- No redundancy constraint for transfers_intime_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."transfers_intime_during_lifespan"
  add constraint transfers_intime_during_lifespan_redundancy
  exclude using gist("transfer_id" WITH =, "intime" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint transfers_intime_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."transfers_intime_during_lifespan" is 'Check redundancy constraint for transfers_intime_during_lifespan';

-- No redundancy constraint for transfers_history_lifespan
alter table "mimiciv_hosp@VT@UHF"."transfers_history_lifespan"
  add constraint transfers_history_lifespan_redundancy
  exclude using gist("transfer_id" WITH =,"lifespan" WITH &&, "valid_time" WITH &&);

comment on constraint transfers_history_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."transfers_history_lifespan" is 'Check redundancy constraint for transfers_history_lifespan';

-- No redundancy constraint for transfers_subject_id_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."transfers_subject_id_during_lifespan"
  add constraint transfers_subject_id_during_lifespan_redundancy
  exclude using gist("transfer_id" WITH =, "subject_id" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint transfers_subject_id_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."transfers_subject_id_during_lifespan" is 'Check redundancy constraint for transfers_subject_id_during_lifespan';

-- No redundancy constraint for prescriptions_dose_val_rx_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_during_lifespan"
  add constraint prescriptions_dose_val_rx_during_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "dose_val_rx" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_dose_val_rx_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_during_lifespan" is 'Check redundancy constraint for prescriptions_dose_val_rx_during_lifespan';

-- No redundancy constraint for prescriptions_order_provider_id_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_during_lifespan"
  add constraint prescriptions_order_provider_id_during_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "order_provider_id" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_order_provider_id_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_during_lifespan" is 'Check redundancy constraint for prescriptions_order_provider_id_during_lifespan';

-- No redundancy constraint for prescriptions_poe_id_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_during_lifespan"
  add constraint prescriptions_poe_id_during_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "poe_id" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_poe_id_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_during_lifespan" is 'Check redundancy constraint for prescriptions_poe_id_during_lifespan';

-- No redundancy constraint for prescriptions_route_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_route_during_created"
  add constraint prescriptions_route_during_created_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "route" WITH =,"during" WITH &&);

comment on constraint prescriptions_route_during_created_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_route_during_created" is 'Check redundancy constraint for prescriptions_route_during_created';

-- No redundancy constraint for prescriptions_form_unit_disp_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_during_created"
  add constraint prescriptions_form_unit_disp_during_created_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "form_unit_disp" WITH =,"during" WITH &&);

comment on constraint prescriptions_form_unit_disp_during_created_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_during_created" is 'Check redundancy constraint for prescriptions_form_unit_disp_during_created';

-- No redundancy constraint for prescriptions_doses_per_24_hrs_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_during_created"
  add constraint prescriptions_doses_per_24_hrs_during_created_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "doses_per_24_hrs" WITH =,"during" WITH &&);

comment on constraint prescriptions_doses_per_24_hrs_during_created_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_during_created" is 'Check redundancy constraint for prescriptions_doses_per_24_hrs_during_created';

-- No redundancy constraint for prescriptions_ndc_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_ndc_during_lifespan"
  add constraint prescriptions_ndc_during_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "ndc" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_ndc_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_ndc_during_lifespan" is 'Check redundancy constraint for prescriptions_ndc_during_lifespan';

-- No redundancy constraint for prescriptions_gsn_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_gsn_during_lifespan"
  add constraint prescriptions_gsn_during_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "gsn" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_gsn_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_gsn_during_lifespan" is 'Check redundancy constraint for prescriptions_gsn_during_lifespan';

-- No redundancy constraint for prescriptions_starttime_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_starttime_during_created"
  add constraint prescriptions_starttime_during_created_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "starttime" WITH =,"during" WITH &&);

comment on constraint prescriptions_starttime_during_created_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_starttime_during_created" is 'Check redundancy constraint for prescriptions_starttime_during_created';

-- No redundancy constraint for prescriptions_gsn_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_gsn_during_created"
  add constraint prescriptions_gsn_during_created_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "gsn" WITH =,"during" WITH &&);

comment on constraint prescriptions_gsn_during_created_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_gsn_during_created" is 'Check redundancy constraint for prescriptions_gsn_during_created';

-- No redundancy constraint for prescriptions_stoptime_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_during_lifespan"
  add constraint prescriptions_stoptime_during_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "stoptime" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_stoptime_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_during_lifespan" is 'Check redundancy constraint for prescriptions_stoptime_during_lifespan';

-- No redundancy constraint for prescriptions_prod_strength_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_during_created"
  add constraint prescriptions_prod_strength_during_created_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "prod_strength" WITH =,"during" WITH &&);

comment on constraint prescriptions_prod_strength_during_created_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_during_created" is 'Check redundancy constraint for prescriptions_prod_strength_during_created';

-- No redundancy constraint for prescriptions_route_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_route_during_lifespan"
  add constraint prescriptions_route_during_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "route" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_route_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_route_during_lifespan" is 'Check redundancy constraint for prescriptions_route_during_lifespan';

-- No redundancy constraint for prescriptions_ndc_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_ndc_during_created"
  add constraint prescriptions_ndc_during_created_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "ndc" WITH =,"during" WITH &&);

comment on constraint prescriptions_ndc_during_created_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_ndc_during_created" is 'Check redundancy constraint for prescriptions_ndc_during_created';

-- No redundancy constraint for prescriptions_form_rx_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_during_lifespan"
  add constraint prescriptions_form_rx_during_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "form_rx" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_form_rx_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_during_lifespan" is 'Check redundancy constraint for prescriptions_form_rx_during_lifespan';

-- No redundancy constraint for prescriptions_poe_seq_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_during_created"
  add constraint prescriptions_poe_seq_during_created_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "poe_seq" WITH =,"during" WITH &&);

comment on constraint prescriptions_poe_seq_during_created_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_during_created" is 'Check redundancy constraint for prescriptions_poe_seq_during_created';

-- No redundancy constraint for prescriptions_hadm_id_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_during_lifespan"
  add constraint prescriptions_hadm_id_during_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "hadm_id" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_hadm_id_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_during_lifespan" is 'Check redundancy constraint for prescriptions_hadm_id_during_lifespan';

-- No redundancy constraint for prescriptions_history_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_history_created"
  add constraint prescriptions_history_created_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =,"valid_time" WITH &&);

comment on constraint prescriptions_history_created_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_history_created" is 'Check redundancy constraint for prescriptions_history_created';

-- No redundancy constraint for prescriptions_subject_id_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_during_created"
  add constraint prescriptions_subject_id_during_created_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "subject_id" WITH =,"during" WITH &&);

comment on constraint prescriptions_subject_id_during_created_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_during_created" is 'Check redundancy constraint for prescriptions_subject_id_during_created';

-- No redundancy constraint for prescriptions_starttime_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_starttime_during_lifespan"
  add constraint prescriptions_starttime_during_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "starttime" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_starttime_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_starttime_during_lifespan" is 'Check redundancy constraint for prescriptions_starttime_during_lifespan';

-- No redundancy constraint for prescriptions_formulary_drug_cd_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_during_created"
  add constraint prescriptions_formulary_drug_cd_during_created_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "formulary_drug_cd" WITH =,"during" WITH &&);

comment on constraint prescriptions_formulary_drug_cd_during_created_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_during_created" is 'Check redundancy constraint for prescriptions_formulary_drug_cd_during_created';

-- No redundancy constraint for prescriptions_form_val_disp_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_during_lifespan"
  add constraint prescriptions_form_val_disp_during_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "form_val_disp" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_form_val_disp_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_during_lifespan" is 'Check redundancy constraint for prescriptions_form_val_disp_during_lifespan';

-- No redundancy constraint for prescriptions_poe_seq_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_during_lifespan"
  add constraint prescriptions_poe_seq_during_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "poe_seq" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_poe_seq_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_during_lifespan" is 'Check redundancy constraint for prescriptions_poe_seq_during_lifespan';

-- No redundancy constraint for prescriptions_dose_unit_rx_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_during_lifespan"
  add constraint prescriptions_dose_unit_rx_during_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "dose_unit_rx" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_dose_unit_rx_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_during_lifespan" is 'Check redundancy constraint for prescriptions_dose_unit_rx_during_lifespan';

-- No redundancy constraint for prescriptions_history_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_history_lifespan"
  add constraint prescriptions_history_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =,"lifespan" WITH &&, "valid_time" WITH &&);

comment on constraint prescriptions_history_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_history_lifespan" is 'Check redundancy constraint for prescriptions_history_lifespan';

-- No redundancy constraint for prescriptions_hadm_id_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_during_created"
  add constraint prescriptions_hadm_id_during_created_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "hadm_id" WITH =,"during" WITH &&);

comment on constraint prescriptions_hadm_id_during_created_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_during_created" is 'Check redundancy constraint for prescriptions_hadm_id_during_created';

-- No redundancy constraint for prescriptions_subject_id_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_during_lifespan"
  add constraint prescriptions_subject_id_during_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "subject_id" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_subject_id_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_during_lifespan" is 'Check redundancy constraint for prescriptions_subject_id_during_lifespan';

-- No redundancy constraint for prescriptions_form_rx_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_during_created"
  add constraint prescriptions_form_rx_during_created_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "form_rx" WITH =,"during" WITH &&);

comment on constraint prescriptions_form_rx_during_created_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_during_created" is 'Check redundancy constraint for prescriptions_form_rx_during_created';

-- No redundancy constraint for prescriptions_doses_per_24_hrs_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_during_lifespan"
  add constraint prescriptions_doses_per_24_hrs_during_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "doses_per_24_hrs" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_doses_per_24_hrs_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_during_lifespan" is 'Check redundancy constraint for prescriptions_doses_per_24_hrs_during_lifespan';

-- No redundancy constraint for prescriptions_order_provider_id_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_during_created"
  add constraint prescriptions_order_provider_id_during_created_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "order_provider_id" WITH =,"during" WITH &&);

comment on constraint prescriptions_order_provider_id_during_created_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_during_created" is 'Check redundancy constraint for prescriptions_order_provider_id_during_created';

-- No redundancy constraint for prescriptions_poe_id_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_during_created"
  add constraint prescriptions_poe_id_during_created_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "poe_id" WITH =,"during" WITH &&);

comment on constraint prescriptions_poe_id_during_created_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_during_created" is 'Check redundancy constraint for prescriptions_poe_id_during_created';

-- No redundancy constraint for prescriptions_dose_val_rx_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_during_created"
  add constraint prescriptions_dose_val_rx_during_created_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "dose_val_rx" WITH =,"during" WITH &&);

comment on constraint prescriptions_dose_val_rx_during_created_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_during_created" is 'Check redundancy constraint for prescriptions_dose_val_rx_during_created';

-- No redundancy constraint for prescriptions_form_unit_disp_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_during_lifespan"
  add constraint prescriptions_form_unit_disp_during_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "form_unit_disp" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_form_unit_disp_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_during_lifespan" is 'Check redundancy constraint for prescriptions_form_unit_disp_during_lifespan';

-- No redundancy constraint for prescriptions_formulary_drug_cd_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_during_lifespan"
  add constraint prescriptions_formulary_drug_cd_during_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "formulary_drug_cd" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_formulary_drug_cd_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_during_lifespan" is 'Check redundancy constraint for prescriptions_formulary_drug_cd_during_lifespan';

-- No redundancy constraint for prescriptions_prod_strength_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_during_lifespan"
  add constraint prescriptions_prod_strength_during_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "prod_strength" WITH =,"lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_prod_strength_during_lifespan_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_during_lifespan" is 'Check redundancy constraint for prescriptions_prod_strength_during_lifespan';

-- No redundancy constraint for prescriptions_form_val_disp_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_during_created"
  add constraint prescriptions_form_val_disp_during_created_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "form_val_disp" WITH =,"during" WITH &&);

comment on constraint prescriptions_form_val_disp_during_created_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_during_created" is 'Check redundancy constraint for prescriptions_form_val_disp_during_created';

-- No redundancy constraint for prescriptions_stoptime_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_during_created"
  add constraint prescriptions_stoptime_during_created_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "stoptime" WITH =,"during" WITH &&);

comment on constraint prescriptions_stoptime_during_created_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_during_created" is 'Check redundancy constraint for prescriptions_stoptime_during_created';

-- No redundancy constraint for prescriptions_dose_unit_rx_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_during_created"
  add constraint prescriptions_dose_unit_rx_during_created_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "dose_unit_rx" WITH =,"during" WITH &&);

comment on constraint prescriptions_dose_unit_rx_during_created_redundancy on "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_during_created" is 'Check redundancy constraint for prescriptions_dose_unit_rx_during_created';

-- No contradiction constraint for patients_anchor_year_group_during_created
alter table "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_during_created"
  add constraint patients_anchor_year_group_during_created_contradiction
exclude using gist("subject_id" WITH =, "anchor_year_group" WITH <>, "during" WITH &&);

comment on constraint patients_anchor_year_group_during_created_contradiction on "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for patients_gender_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."patients_gender_during_lifespan"
  add constraint patients_gender_during_lifespan_contradiction
exclude using gist("subject_id" WITH =, "gender" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint patients_gender_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."patients_gender_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for patients_anchor_age_during_created
alter table "mimiciv_hosp@VT@UHF"."patients_anchor_age_during_created"
  add constraint patients_anchor_age_during_created_contradiction
exclude using gist("subject_id" WITH =, "anchor_age" WITH <>, "during" WITH &&);

comment on constraint patients_anchor_age_during_created_contradiction on "mimiciv_hosp@VT@UHF"."patients_anchor_age_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for patients_dod_during_created
alter table "mimiciv_hosp@VT@UHF"."patients_dod_during_created"
  add constraint patients_dod_during_created_contradiction
exclude using gist("subject_id" WITH =, "dod" WITH <>, "during" WITH &&);

comment on constraint patients_dod_during_created_contradiction on "mimiciv_hosp@VT@UHF"."patients_dod_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for patients_gender_during_created
alter table "mimiciv_hosp@VT@UHF"."patients_gender_during_created"
  add constraint patients_gender_during_created_contradiction
exclude using gist("subject_id" WITH =, "gender" WITH <>, "during" WITH &&);

comment on constraint patients_gender_during_created_contradiction on "mimiciv_hosp@VT@UHF"."patients_gender_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for patients_anchor_age_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."patients_anchor_age_during_lifespan"
  add constraint patients_anchor_age_during_lifespan_contradiction
exclude using gist("subject_id" WITH =, "anchor_age" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint patients_anchor_age_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."patients_anchor_age_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for patients_dod_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."patients_dod_during_lifespan"
  add constraint patients_dod_during_lifespan_contradiction
exclude using gist("subject_id" WITH =, "dod" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint patients_dod_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."patients_dod_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for patients_anchor_year_during_created
alter table "mimiciv_hosp@VT@UHF"."patients_anchor_year_during_created"
  add constraint patients_anchor_year_during_created_contradiction
exclude using gist("subject_id" WITH =, "anchor_year" WITH <>, "during" WITH &&);

comment on constraint patients_anchor_year_during_created_contradiction on "mimiciv_hosp@VT@UHF"."patients_anchor_year_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for patients_anchor_year_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."patients_anchor_year_during_lifespan"
  add constraint patients_anchor_year_during_lifespan_contradiction
exclude using gist("subject_id" WITH =, "anchor_year" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint patients_anchor_year_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."patients_anchor_year_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for patients_anchor_year_group_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_during_lifespan"
  add constraint patients_anchor_year_group_during_lifespan_contradiction
exclude using gist("subject_id" WITH =, "anchor_year_group" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint patients_anchor_year_group_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_admission_type_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_admission_type_during_lifespan"
  add constraint admissions_admission_type_during_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "admission_type" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_admission_type_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."admissions_admission_type_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_race_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_race_during_created"
  add constraint admissions_race_during_created_contradiction
exclude using gist("hadm_id" WITH =, "race" WITH <>, "during" WITH &&);

comment on constraint admissions_race_during_created_contradiction on "mimiciv_hosp@VT@UHF"."admissions_race_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_language_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_language_during_lifespan"
  add constraint admissions_language_during_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "language" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_language_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."admissions_language_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_marital_status_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_marital_status_during_created"
  add constraint admissions_marital_status_during_created_contradiction
exclude using gist("hadm_id" WITH =, "marital_status" WITH <>, "during" WITH &&);

comment on constraint admissions_marital_status_during_created_contradiction on "mimiciv_hosp@VT@UHF"."admissions_marital_status_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_edregtime_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_edregtime_during_lifespan"
  add constraint admissions_edregtime_during_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "edregtime" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_edregtime_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."admissions_edregtime_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_admit_provider_id_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_during_created"
  add constraint admissions_admit_provider_id_during_created_contradiction
exclude using gist("hadm_id" WITH =, "admit_provider_id" WITH <>, "during" WITH &&);

comment on constraint admissions_admit_provider_id_during_created_contradiction on "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_edouttime_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_edouttime_during_created"
  add constraint admissions_edouttime_during_created_contradiction
exclude using gist("hadm_id" WITH =, "edouttime" WITH <>, "during" WITH &&);

comment on constraint admissions_edouttime_during_created_contradiction on "mimiciv_hosp@VT@UHF"."admissions_edouttime_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_admission_location_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_admission_location_during_created"
  add constraint admissions_admission_location_during_created_contradiction
exclude using gist("hadm_id" WITH =, "admission_location" WITH <>, "during" WITH &&);

comment on constraint admissions_admission_location_during_created_contradiction on "mimiciv_hosp@VT@UHF"."admissions_admission_location_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_insurance_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_insurance_during_lifespan"
  add constraint admissions_insurance_during_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "insurance" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_insurance_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."admissions_insurance_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_dischtime_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_dischtime_during_lifespan"
  add constraint admissions_dischtime_during_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "dischtime" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_dischtime_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."admissions_dischtime_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_admittime_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_admittime_during_lifespan"
  add constraint admissions_admittime_during_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "admittime" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_admittime_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."admissions_admittime_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_hospital_expire_flag_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_during_created"
  add constraint admissions_hospital_expire_flag_during_created_contradiction
exclude using gist("hadm_id" WITH =, "hospital_expire_flag" WITH <>, "during" WITH &&);

comment on constraint admissions_hospital_expire_flag_during_created_contradiction on "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_subject_id_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_subject_id_during_lifespan"
  add constraint admissions_subject_id_during_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "subject_id" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_subject_id_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."admissions_subject_id_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_race_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_race_during_lifespan"
  add constraint admissions_race_during_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "race" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_race_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."admissions_race_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_admission_location_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_admission_location_during_lifespan"
  add constraint admissions_admission_location_during_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "admission_location" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_admission_location_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."admissions_admission_location_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_insurance_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_insurance_during_created"
  add constraint admissions_insurance_during_created_contradiction
exclude using gist("hadm_id" WITH =, "insurance" WITH <>, "during" WITH &&);

comment on constraint admissions_insurance_during_created_contradiction on "mimiciv_hosp@VT@UHF"."admissions_insurance_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_hospital_expire_flag_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_during_lifespan"
  add constraint admissions_hospital_expire_flag_during_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "hospital_expire_flag" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_hospital_expire_flag_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_edouttime_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_edouttime_during_lifespan"
  add constraint admissions_edouttime_during_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "edouttime" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_edouttime_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."admissions_edouttime_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_discharge_location_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_discharge_location_during_created"
  add constraint admissions_discharge_location_during_created_contradiction
exclude using gist("hadm_id" WITH =, "discharge_location" WITH <>, "during" WITH &&);

comment on constraint admissions_discharge_location_during_created_contradiction on "mimiciv_hosp@VT@UHF"."admissions_discharge_location_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_deathtime_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_deathtime_during_created"
  add constraint admissions_deathtime_during_created_contradiction
exclude using gist("hadm_id" WITH =, "deathtime" WITH <>, "during" WITH &&);

comment on constraint admissions_deathtime_during_created_contradiction on "mimiciv_hosp@VT@UHF"."admissions_deathtime_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_admission_type_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_admission_type_during_created"
  add constraint admissions_admission_type_during_created_contradiction
exclude using gist("hadm_id" WITH =, "admission_type" WITH <>, "during" WITH &&);

comment on constraint admissions_admission_type_during_created_contradiction on "mimiciv_hosp@VT@UHF"."admissions_admission_type_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_language_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_language_during_created"
  add constraint admissions_language_during_created_contradiction
exclude using gist("hadm_id" WITH =, "language" WITH <>, "during" WITH &&);

comment on constraint admissions_language_during_created_contradiction on "mimiciv_hosp@VT@UHF"."admissions_language_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_marital_status_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_marital_status_during_lifespan"
  add constraint admissions_marital_status_during_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "marital_status" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_marital_status_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."admissions_marital_status_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_edregtime_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_edregtime_during_created"
  add constraint admissions_edregtime_during_created_contradiction
exclude using gist("hadm_id" WITH =, "edregtime" WITH <>, "during" WITH &&);

comment on constraint admissions_edregtime_during_created_contradiction on "mimiciv_hosp@VT@UHF"."admissions_edregtime_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_discharge_location_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_discharge_location_during_lifespan"
  add constraint admissions_discharge_location_during_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "discharge_location" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_discharge_location_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."admissions_discharge_location_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_subject_id_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_subject_id_during_created"
  add constraint admissions_subject_id_during_created_contradiction
exclude using gist("hadm_id" WITH =, "subject_id" WITH <>, "during" WITH &&);

comment on constraint admissions_subject_id_during_created_contradiction on "mimiciv_hosp@VT@UHF"."admissions_subject_id_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_admit_provider_id_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_during_lifespan"
  add constraint admissions_admit_provider_id_during_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "admit_provider_id" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_admit_provider_id_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_deathtime_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_deathtime_during_lifespan"
  add constraint admissions_deathtime_during_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "deathtime" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint admissions_deathtime_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."admissions_deathtime_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_admittime_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_admittime_during_created"
  add constraint admissions_admittime_during_created_contradiction
exclude using gist("hadm_id" WITH =, "admittime" WITH <>, "during" WITH &&);

comment on constraint admissions_admittime_during_created_contradiction on "mimiciv_hosp@VT@UHF"."admissions_admittime_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_dischtime_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_dischtime_during_created"
  add constraint admissions_dischtime_during_created_contradiction
exclude using gist("hadm_id" WITH =, "dischtime" WITH <>, "during" WITH &&);

comment on constraint admissions_dischtime_during_created_contradiction on "mimiciv_hosp@VT@UHF"."admissions_dischtime_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for transfers_intime_during_created
alter table "mimiciv_hosp@VT@UHF"."transfers_intime_during_created"
  add constraint transfers_intime_during_created_contradiction
exclude using gist("transfer_id" WITH =, "intime" WITH <>, "during" WITH &&);

comment on constraint transfers_intime_during_created_contradiction on "mimiciv_hosp@VT@UHF"."transfers_intime_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for transfers_careunit_during_created
alter table "mimiciv_hosp@VT@UHF"."transfers_careunit_during_created"
  add constraint transfers_careunit_during_created_contradiction
exclude using gist("transfer_id" WITH =, "careunit" WITH <>, "during" WITH &&);

comment on constraint transfers_careunit_during_created_contradiction on "mimiciv_hosp@VT@UHF"."transfers_careunit_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for transfers_outtime_during_created
alter table "mimiciv_hosp@VT@UHF"."transfers_outtime_during_created"
  add constraint transfers_outtime_during_created_contradiction
exclude using gist("transfer_id" WITH =, "outtime" WITH <>, "during" WITH &&);

comment on constraint transfers_outtime_during_created_contradiction on "mimiciv_hosp@VT@UHF"."transfers_outtime_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for transfers_hadm_id_during_created
alter table "mimiciv_hosp@VT@UHF"."transfers_hadm_id_during_created"
  add constraint transfers_hadm_id_during_created_contradiction
exclude using gist("transfer_id" WITH =, "hadm_id" WITH <>, "during" WITH &&);

comment on constraint transfers_hadm_id_during_created_contradiction on "mimiciv_hosp@VT@UHF"."transfers_hadm_id_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for transfers_subject_id_during_created
alter table "mimiciv_hosp@VT@UHF"."transfers_subject_id_during_created"
  add constraint transfers_subject_id_during_created_contradiction
exclude using gist("transfer_id" WITH =, "subject_id" WITH <>, "during" WITH &&);

comment on constraint transfers_subject_id_during_created_contradiction on "mimiciv_hosp@VT@UHF"."transfers_subject_id_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for transfers_hadm_id_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."transfers_hadm_id_during_lifespan"
  add constraint transfers_hadm_id_during_lifespan_contradiction
exclude using gist("transfer_id" WITH =, "hadm_id" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint transfers_hadm_id_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."transfers_hadm_id_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for transfers_eventtype_during_created
alter table "mimiciv_hosp@VT@UHF"."transfers_eventtype_during_created"
  add constraint transfers_eventtype_during_created_contradiction
exclude using gist("transfer_id" WITH =, "eventtype" WITH <>, "during" WITH &&);

comment on constraint transfers_eventtype_during_created_contradiction on "mimiciv_hosp@VT@UHF"."transfers_eventtype_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for transfers_outtime_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."transfers_outtime_during_lifespan"
  add constraint transfers_outtime_during_lifespan_contradiction
exclude using gist("transfer_id" WITH =, "outtime" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint transfers_outtime_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."transfers_outtime_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for transfers_eventtype_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."transfers_eventtype_during_lifespan"
  add constraint transfers_eventtype_during_lifespan_contradiction
exclude using gist("transfer_id" WITH =, "eventtype" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint transfers_eventtype_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."transfers_eventtype_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for transfers_careunit_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."transfers_careunit_during_lifespan"
  add constraint transfers_careunit_during_lifespan_contradiction
exclude using gist("transfer_id" WITH =, "careunit" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint transfers_careunit_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."transfers_careunit_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for transfers_intime_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."transfers_intime_during_lifespan"
  add constraint transfers_intime_during_lifespan_contradiction
exclude using gist("transfer_id" WITH =, "intime" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint transfers_intime_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."transfers_intime_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for transfers_subject_id_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."transfers_subject_id_during_lifespan"
  add constraint transfers_subject_id_during_lifespan_contradiction
exclude using gist("transfer_id" WITH =, "subject_id" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint transfers_subject_id_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."transfers_subject_id_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_dose_val_rx_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_during_lifespan"
  add constraint prescriptions_dose_val_rx_during_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "dose_val_rx" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_dose_val_rx_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_order_provider_id_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_during_lifespan"
  add constraint prescriptions_order_provider_id_during_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "order_provider_id" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_order_provider_id_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_poe_id_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_during_lifespan"
  add constraint prescriptions_poe_id_during_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "poe_id" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_poe_id_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_route_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_route_during_created"
  add constraint prescriptions_route_during_created_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "route" WITH <>, "during" WITH &&);

comment on constraint prescriptions_route_during_created_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_route_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_form_unit_disp_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_during_created"
  add constraint prescriptions_form_unit_disp_during_created_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "form_unit_disp" WITH <>, "during" WITH &&);

comment on constraint prescriptions_form_unit_disp_during_created_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_doses_per_24_hrs_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_during_created"
  add constraint prescriptions_doses_per_24_hrs_during_created_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "doses_per_24_hrs" WITH <>, "during" WITH &&);

comment on constraint prescriptions_doses_per_24_hrs_during_created_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_ndc_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_ndc_during_lifespan"
  add constraint prescriptions_ndc_during_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "ndc" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_ndc_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_ndc_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_gsn_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_gsn_during_lifespan"
  add constraint prescriptions_gsn_during_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "gsn" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_gsn_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_gsn_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_starttime_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_starttime_during_created"
  add constraint prescriptions_starttime_during_created_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "starttime" WITH <>, "during" WITH &&);

comment on constraint prescriptions_starttime_during_created_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_starttime_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_gsn_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_gsn_during_created"
  add constraint prescriptions_gsn_during_created_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "gsn" WITH <>, "during" WITH &&);

comment on constraint prescriptions_gsn_during_created_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_gsn_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_stoptime_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_during_lifespan"
  add constraint prescriptions_stoptime_during_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "stoptime" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_stoptime_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_prod_strength_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_during_created"
  add constraint prescriptions_prod_strength_during_created_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "prod_strength" WITH <>, "during" WITH &&);

comment on constraint prescriptions_prod_strength_during_created_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_route_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_route_during_lifespan"
  add constraint prescriptions_route_during_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "route" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_route_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_route_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_ndc_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_ndc_during_created"
  add constraint prescriptions_ndc_during_created_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "ndc" WITH <>, "during" WITH &&);

comment on constraint prescriptions_ndc_during_created_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_ndc_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_form_rx_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_during_lifespan"
  add constraint prescriptions_form_rx_during_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "form_rx" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_form_rx_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_poe_seq_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_during_created"
  add constraint prescriptions_poe_seq_during_created_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "poe_seq" WITH <>, "during" WITH &&);

comment on constraint prescriptions_poe_seq_during_created_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_hadm_id_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_during_lifespan"
  add constraint prescriptions_hadm_id_during_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "hadm_id" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_hadm_id_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_subject_id_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_during_created"
  add constraint prescriptions_subject_id_during_created_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "subject_id" WITH <>, "during" WITH &&);

comment on constraint prescriptions_subject_id_during_created_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_starttime_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_starttime_during_lifespan"
  add constraint prescriptions_starttime_during_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "starttime" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_starttime_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_starttime_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_formulary_drug_cd_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_during_created"
  add constraint prescriptions_formulary_drug_cd_during_created_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "formulary_drug_cd" WITH <>, "during" WITH &&);

comment on constraint prescriptions_formulary_drug_cd_during_created_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_form_val_disp_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_during_lifespan"
  add constraint prescriptions_form_val_disp_during_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "form_val_disp" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_form_val_disp_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_poe_seq_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_during_lifespan"
  add constraint prescriptions_poe_seq_during_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "poe_seq" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_poe_seq_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_dose_unit_rx_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_during_lifespan"
  add constraint prescriptions_dose_unit_rx_during_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "dose_unit_rx" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_dose_unit_rx_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_hadm_id_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_during_created"
  add constraint prescriptions_hadm_id_during_created_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "hadm_id" WITH <>, "during" WITH &&);

comment on constraint prescriptions_hadm_id_during_created_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_subject_id_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_during_lifespan"
  add constraint prescriptions_subject_id_during_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "subject_id" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_subject_id_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_form_rx_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_during_created"
  add constraint prescriptions_form_rx_during_created_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "form_rx" WITH <>, "during" WITH &&);

comment on constraint prescriptions_form_rx_during_created_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_doses_per_24_hrs_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_during_lifespan"
  add constraint prescriptions_doses_per_24_hrs_during_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "doses_per_24_hrs" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_doses_per_24_hrs_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_order_provider_id_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_during_created"
  add constraint prescriptions_order_provider_id_during_created_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "order_provider_id" WITH <>, "during" WITH &&);

comment on constraint prescriptions_order_provider_id_during_created_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_poe_id_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_during_created"
  add constraint prescriptions_poe_id_during_created_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "poe_id" WITH <>, "during" WITH &&);

comment on constraint prescriptions_poe_id_during_created_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_dose_val_rx_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_during_created"
  add constraint prescriptions_dose_val_rx_during_created_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "dose_val_rx" WITH <>, "during" WITH &&);

comment on constraint prescriptions_dose_val_rx_during_created_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_form_unit_disp_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_during_lifespan"
  add constraint prescriptions_form_unit_disp_during_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "form_unit_disp" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_form_unit_disp_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_formulary_drug_cd_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_during_lifespan"
  add constraint prescriptions_formulary_drug_cd_during_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "formulary_drug_cd" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_formulary_drug_cd_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_prod_strength_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_during_lifespan"
  add constraint prescriptions_prod_strength_during_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "prod_strength" WITH <>, "lifespan" WITH &&, "during" WITH &&);

comment on constraint prescriptions_prod_strength_during_lifespan_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_during_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_form_val_disp_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_during_created"
  add constraint prescriptions_form_val_disp_during_created_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "form_val_disp" WITH <>, "during" WITH &&);

comment on constraint prescriptions_form_val_disp_during_created_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_stoptime_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_during_created"
  add constraint prescriptions_stoptime_during_created_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "stoptime" WITH <>, "during" WITH &&);

comment on constraint prescriptions_stoptime_during_created_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_during_created" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_dose_unit_rx_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_during_created"
  add constraint prescriptions_dose_unit_rx_during_created_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "dose_unit_rx" WITH <>, "during" WITH &&);

comment on constraint prescriptions_dose_unit_rx_during_created_contradiction on "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_during_created" is 'Check contradiction constraint';

-- No circumlocution constraint for patients_anchor_year_group_during_created
alter table "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_during_created"
  add constraint patients_anchor_year_group_during_created_circumlocution
  exclude using gist("subject_id" WITH = , "anchor_year_group" WITH =,"during" WITH -|-);

 comment on constraint patients_anchor_year_group_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_during_created" is 'Check circumlocution constraint for patients_anchor_year_group_during_created';

-- No circumlocution constraint for patients_gender_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."patients_gender_during_lifespan"
  add constraint patients_gender_during_lifespan_circumlocution
  exclude using gist("subject_id" WITH = , "gender" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint patients_gender_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."patients_gender_during_lifespan" is 'Check circumlocution constraint for patients_gender_during_lifespan';

-- No circumlocution constraint for patients_anchor_age_during_created
alter table "mimiciv_hosp@VT@UHF"."patients_anchor_age_during_created"
  add constraint patients_anchor_age_during_created_circumlocution
  exclude using gist("subject_id" WITH = , "anchor_age" WITH =,"during" WITH -|-);

 comment on constraint patients_anchor_age_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."patients_anchor_age_during_created" is 'Check circumlocution constraint for patients_anchor_age_during_created';

-- No circumlocution constraint for patients_history_created
alter table "mimiciv_hosp@VT@UHF"."patients_history_created"
  add constraint patients_history_created_circumlocution
  exclude using gist("subject_id" WITH = ,"valid_time" WITH -|-);

 comment on constraint patients_history_created_circumlocution on "mimiciv_hosp@VT@UHF"."patients_history_created" is 'Check circumlocution constraint for patients_history_created';

-- No circumlocution constraint for patients_dod_during_created
alter table "mimiciv_hosp@VT@UHF"."patients_dod_during_created"
  add constraint patients_dod_during_created_circumlocution
  exclude using gist("subject_id" WITH = , "dod" WITH =,"during" WITH -|-);

 comment on constraint patients_dod_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."patients_dod_during_created" is 'Check circumlocution constraint for patients_dod_during_created';

-- No circumlocution constraint for patients_history_lifespan
alter table "mimiciv_hosp@VT@UHF"."patients_history_lifespan"
  add constraint patients_history_lifespan_circumlocution
  exclude using gist("subject_id" WITH = ,"lifespan" WITH -|-, "valid_time" WITH -|-);

 comment on constraint patients_history_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."patients_history_lifespan" is 'Check circumlocution constraint for patients_history_lifespan';

-- No circumlocution constraint for patients_gender_during_created
alter table "mimiciv_hosp@VT@UHF"."patients_gender_during_created"
  add constraint patients_gender_during_created_circumlocution
  exclude using gist("subject_id" WITH = , "gender" WITH =,"during" WITH -|-);

 comment on constraint patients_gender_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."patients_gender_during_created" is 'Check circumlocution constraint for patients_gender_during_created';

-- No circumlocution constraint for patients_anchor_age_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."patients_anchor_age_during_lifespan"
  add constraint patients_anchor_age_during_lifespan_circumlocution
  exclude using gist("subject_id" WITH = , "anchor_age" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint patients_anchor_age_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."patients_anchor_age_during_lifespan" is 'Check circumlocution constraint for patients_anchor_age_during_lifespan';

-- No circumlocution constraint for patients_dod_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."patients_dod_during_lifespan"
  add constraint patients_dod_during_lifespan_circumlocution
  exclude using gist("subject_id" WITH = , "dod" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint patients_dod_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."patients_dod_during_lifespan" is 'Check circumlocution constraint for patients_dod_during_lifespan';

-- No circumlocution constraint for patients_anchor_year_during_created
alter table "mimiciv_hosp@VT@UHF"."patients_anchor_year_during_created"
  add constraint patients_anchor_year_during_created_circumlocution
  exclude using gist("subject_id" WITH = , "anchor_year" WITH =,"during" WITH -|-);

 comment on constraint patients_anchor_year_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."patients_anchor_year_during_created" is 'Check circumlocution constraint for patients_anchor_year_during_created';

-- No circumlocution constraint for patients_anchor_year_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."patients_anchor_year_during_lifespan"
  add constraint patients_anchor_year_during_lifespan_circumlocution
  exclude using gist("subject_id" WITH = , "anchor_year" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint patients_anchor_year_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."patients_anchor_year_during_lifespan" is 'Check circumlocution constraint for patients_anchor_year_during_lifespan';

-- No circumlocution constraint for patients_anchor_year_group_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_during_lifespan"
  add constraint patients_anchor_year_group_during_lifespan_circumlocution
  exclude using gist("subject_id" WITH = , "anchor_year_group" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint patients_anchor_year_group_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_during_lifespan" is 'Check circumlocution constraint for patients_anchor_year_group_during_lifespan';

-- No circumlocution constraint for admissions_admission_type_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_admission_type_during_lifespan"
  add constraint admissions_admission_type_during_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "admission_type" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint admissions_admission_type_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_admission_type_during_lifespan" is 'Check circumlocution constraint for admissions_admission_type_during_lifespan';

-- No circumlocution constraint for admissions_race_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_race_during_created"
  add constraint admissions_race_during_created_circumlocution
  exclude using gist("hadm_id" WITH = , "race" WITH =,"during" WITH -|-);

 comment on constraint admissions_race_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_race_during_created" is 'Check circumlocution constraint for admissions_race_during_created';

-- No circumlocution constraint for admissions_language_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_language_during_lifespan"
  add constraint admissions_language_during_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "language" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint admissions_language_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_language_during_lifespan" is 'Check circumlocution constraint for admissions_language_during_lifespan';

-- No circumlocution constraint for admissions_marital_status_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_marital_status_during_created"
  add constraint admissions_marital_status_during_created_circumlocution
  exclude using gist("hadm_id" WITH = , "marital_status" WITH =,"during" WITH -|-);

 comment on constraint admissions_marital_status_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_marital_status_during_created" is 'Check circumlocution constraint for admissions_marital_status_during_created';

-- No circumlocution constraint for admissions_edregtime_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_edregtime_during_lifespan"
  add constraint admissions_edregtime_during_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "edregtime" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint admissions_edregtime_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_edregtime_during_lifespan" is 'Check circumlocution constraint for admissions_edregtime_during_lifespan';

-- No circumlocution constraint for admissions_admit_provider_id_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_during_created"
  add constraint admissions_admit_provider_id_during_created_circumlocution
  exclude using gist("hadm_id" WITH = , "admit_provider_id" WITH =,"during" WITH -|-);

 comment on constraint admissions_admit_provider_id_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_during_created" is 'Check circumlocution constraint for admissions_admit_provider_id_during_created';

-- No circumlocution constraint for admissions_edouttime_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_edouttime_during_created"
  add constraint admissions_edouttime_during_created_circumlocution
  exclude using gist("hadm_id" WITH = , "edouttime" WITH =,"during" WITH -|-);

 comment on constraint admissions_edouttime_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_edouttime_during_created" is 'Check circumlocution constraint for admissions_edouttime_during_created';

-- No circumlocution constraint for admissions_admission_location_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_admission_location_during_created"
  add constraint admissions_admission_location_during_created_circumlocution
  exclude using gist("hadm_id" WITH = , "admission_location" WITH =,"during" WITH -|-);

 comment on constraint admissions_admission_location_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_admission_location_during_created" is 'Check circumlocution constraint for admissions_admission_location_during_created';

-- No circumlocution constraint for admissions_insurance_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_insurance_during_lifespan"
  add constraint admissions_insurance_during_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "insurance" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint admissions_insurance_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_insurance_during_lifespan" is 'Check circumlocution constraint for admissions_insurance_during_lifespan';

-- No circumlocution constraint for admissions_dischtime_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_dischtime_during_lifespan"
  add constraint admissions_dischtime_during_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "dischtime" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint admissions_dischtime_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_dischtime_during_lifespan" is 'Check circumlocution constraint for admissions_dischtime_during_lifespan';

-- No circumlocution constraint for admissions_admittime_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_admittime_during_lifespan"
  add constraint admissions_admittime_during_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "admittime" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint admissions_admittime_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_admittime_during_lifespan" is 'Check circumlocution constraint for admissions_admittime_during_lifespan';

-- No circumlocution constraint for admissions_hospital_expire_flag_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_during_created"
  add constraint admissions_hospital_expire_flag_during_created_circumlocution
  exclude using gist("hadm_id" WITH = , "hospital_expire_flag" WITH =,"during" WITH -|-);

 comment on constraint admissions_hospital_expire_flag_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_during_created" is 'Check circumlocution constraint for admissions_hospital_expire_flag_during_created';

-- No circumlocution constraint for admissions_subject_id_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_subject_id_during_lifespan"
  add constraint admissions_subject_id_during_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "subject_id" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint admissions_subject_id_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_subject_id_during_lifespan" is 'Check circumlocution constraint for admissions_subject_id_during_lifespan';

-- No circumlocution constraint for admissions_history_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_history_lifespan"
  add constraint admissions_history_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = ,"lifespan" WITH -|-, "valid_time" WITH -|-);

 comment on constraint admissions_history_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_history_lifespan" is 'Check circumlocution constraint for admissions_history_lifespan';

-- No circumlocution constraint for admissions_race_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_race_during_lifespan"
  add constraint admissions_race_during_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "race" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint admissions_race_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_race_during_lifespan" is 'Check circumlocution constraint for admissions_race_during_lifespan';

-- No circumlocution constraint for admissions_admission_location_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_admission_location_during_lifespan"
  add constraint admissions_admission_location_during_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "admission_location" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint admissions_admission_location_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_admission_location_during_lifespan" is 'Check circumlocution constraint for admissions_admission_location_during_lifespan';

-- No circumlocution constraint for admissions_insurance_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_insurance_during_created"
  add constraint admissions_insurance_during_created_circumlocution
  exclude using gist("hadm_id" WITH = , "insurance" WITH =,"during" WITH -|-);

 comment on constraint admissions_insurance_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_insurance_during_created" is 'Check circumlocution constraint for admissions_insurance_during_created';

-- No circumlocution constraint for admissions_hospital_expire_flag_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_during_lifespan"
  add constraint admissions_hospital_expire_flag_during_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "hospital_expire_flag" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint admissions_hospital_expire_flag_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_during_lifespan" is 'Check circumlocution constraint for admissions_hospital_expire_flag_during_lifespan';

-- No circumlocution constraint for admissions_edouttime_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_edouttime_during_lifespan"
  add constraint admissions_edouttime_during_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "edouttime" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint admissions_edouttime_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_edouttime_during_lifespan" is 'Check circumlocution constraint for admissions_edouttime_during_lifespan';

-- No circumlocution constraint for admissions_discharge_location_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_discharge_location_during_created"
  add constraint admissions_discharge_location_during_created_circumlocution
  exclude using gist("hadm_id" WITH = , "discharge_location" WITH =,"during" WITH -|-);

 comment on constraint admissions_discharge_location_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_discharge_location_during_created" is 'Check circumlocution constraint for admissions_discharge_location_during_created';

-- No circumlocution constraint for admissions_deathtime_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_deathtime_during_created"
  add constraint admissions_deathtime_during_created_circumlocution
  exclude using gist("hadm_id" WITH = , "deathtime" WITH =,"during" WITH -|-);

 comment on constraint admissions_deathtime_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_deathtime_during_created" is 'Check circumlocution constraint for admissions_deathtime_during_created';

-- No circumlocution constraint for admissions_admission_type_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_admission_type_during_created"
  add constraint admissions_admission_type_during_created_circumlocution
  exclude using gist("hadm_id" WITH = , "admission_type" WITH =,"during" WITH -|-);

 comment on constraint admissions_admission_type_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_admission_type_during_created" is 'Check circumlocution constraint for admissions_admission_type_during_created';

-- No circumlocution constraint for admissions_language_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_language_during_created"
  add constraint admissions_language_during_created_circumlocution
  exclude using gist("hadm_id" WITH = , "language" WITH =,"during" WITH -|-);

 comment on constraint admissions_language_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_language_during_created" is 'Check circumlocution constraint for admissions_language_during_created';

-- No circumlocution constraint for admissions_marital_status_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_marital_status_during_lifespan"
  add constraint admissions_marital_status_during_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "marital_status" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint admissions_marital_status_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_marital_status_during_lifespan" is 'Check circumlocution constraint for admissions_marital_status_during_lifespan';

-- No circumlocution constraint for admissions_history_created
alter table "mimiciv_hosp@VT@UHF"."admissions_history_created"
  add constraint admissions_history_created_circumlocution
  exclude using gist("hadm_id" WITH = ,"valid_time" WITH -|-);

 comment on constraint admissions_history_created_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_history_created" is 'Check circumlocution constraint for admissions_history_created';

-- No circumlocution constraint for admissions_edregtime_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_edregtime_during_created"
  add constraint admissions_edregtime_during_created_circumlocution
  exclude using gist("hadm_id" WITH = , "edregtime" WITH =,"during" WITH -|-);

 comment on constraint admissions_edregtime_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_edregtime_during_created" is 'Check circumlocution constraint for admissions_edregtime_during_created';

-- No circumlocution constraint for admissions_discharge_location_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_discharge_location_during_lifespan"
  add constraint admissions_discharge_location_during_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "discharge_location" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint admissions_discharge_location_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_discharge_location_during_lifespan" is 'Check circumlocution constraint for admissions_discharge_location_during_lifespan';

-- No circumlocution constraint for admissions_subject_id_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_subject_id_during_created"
  add constraint admissions_subject_id_during_created_circumlocution
  exclude using gist("hadm_id" WITH = , "subject_id" WITH =,"during" WITH -|-);

 comment on constraint admissions_subject_id_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_subject_id_during_created" is 'Check circumlocution constraint for admissions_subject_id_during_created';

-- No circumlocution constraint for admissions_admit_provider_id_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_during_lifespan"
  add constraint admissions_admit_provider_id_during_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "admit_provider_id" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint admissions_admit_provider_id_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_during_lifespan" is 'Check circumlocution constraint for admissions_admit_provider_id_during_lifespan';

-- No circumlocution constraint for admissions_deathtime_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."admissions_deathtime_during_lifespan"
  add constraint admissions_deathtime_during_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "deathtime" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint admissions_deathtime_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_deathtime_during_lifespan" is 'Check circumlocution constraint for admissions_deathtime_during_lifespan';

-- No circumlocution constraint for admissions_admittime_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_admittime_during_created"
  add constraint admissions_admittime_during_created_circumlocution
  exclude using gist("hadm_id" WITH = , "admittime" WITH =,"during" WITH -|-);

 comment on constraint admissions_admittime_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_admittime_during_created" is 'Check circumlocution constraint for admissions_admittime_during_created';

-- No circumlocution constraint for admissions_dischtime_during_created
alter table "mimiciv_hosp@VT@UHF"."admissions_dischtime_during_created"
  add constraint admissions_dischtime_during_created_circumlocution
  exclude using gist("hadm_id" WITH = , "dischtime" WITH =,"during" WITH -|-);

 comment on constraint admissions_dischtime_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."admissions_dischtime_during_created" is 'Check circumlocution constraint for admissions_dischtime_during_created';

-- No circumlocution constraint for transfers_intime_during_created
alter table "mimiciv_hosp@VT@UHF"."transfers_intime_during_created"
  add constraint transfers_intime_during_created_circumlocution
  exclude using gist("transfer_id" WITH = , "intime" WITH =,"during" WITH -|-);

 comment on constraint transfers_intime_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."transfers_intime_during_created" is 'Check circumlocution constraint for transfers_intime_during_created';

-- No circumlocution constraint for transfers_careunit_during_created
alter table "mimiciv_hosp@VT@UHF"."transfers_careunit_during_created"
  add constraint transfers_careunit_during_created_circumlocution
  exclude using gist("transfer_id" WITH = , "careunit" WITH =,"during" WITH -|-);

 comment on constraint transfers_careunit_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."transfers_careunit_during_created" is 'Check circumlocution constraint for transfers_careunit_during_created';

-- No circumlocution constraint for transfers_outtime_during_created
alter table "mimiciv_hosp@VT@UHF"."transfers_outtime_during_created"
  add constraint transfers_outtime_during_created_circumlocution
  exclude using gist("transfer_id" WITH = , "outtime" WITH =,"during" WITH -|-);

 comment on constraint transfers_outtime_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."transfers_outtime_during_created" is 'Check circumlocution constraint for transfers_outtime_during_created';

-- No circumlocution constraint for transfers_hadm_id_during_created
alter table "mimiciv_hosp@VT@UHF"."transfers_hadm_id_during_created"
  add constraint transfers_hadm_id_during_created_circumlocution
  exclude using gist("transfer_id" WITH = , "hadm_id" WITH =,"during" WITH -|-);

 comment on constraint transfers_hadm_id_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."transfers_hadm_id_during_created" is 'Check circumlocution constraint for transfers_hadm_id_during_created';

-- No circumlocution constraint for transfers_history_created
alter table "mimiciv_hosp@VT@UHF"."transfers_history_created"
  add constraint transfers_history_created_circumlocution
  exclude using gist("transfer_id" WITH = ,"valid_time" WITH -|-);

 comment on constraint transfers_history_created_circumlocution on "mimiciv_hosp@VT@UHF"."transfers_history_created" is 'Check circumlocution constraint for transfers_history_created';

-- No circumlocution constraint for transfers_subject_id_during_created
alter table "mimiciv_hosp@VT@UHF"."transfers_subject_id_during_created"
  add constraint transfers_subject_id_during_created_circumlocution
  exclude using gist("transfer_id" WITH = , "subject_id" WITH =,"during" WITH -|-);

 comment on constraint transfers_subject_id_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."transfers_subject_id_during_created" is 'Check circumlocution constraint for transfers_subject_id_during_created';

-- No circumlocution constraint for transfers_hadm_id_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."transfers_hadm_id_during_lifespan"
  add constraint transfers_hadm_id_during_lifespan_circumlocution
  exclude using gist("transfer_id" WITH = , "hadm_id" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint transfers_hadm_id_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."transfers_hadm_id_during_lifespan" is 'Check circumlocution constraint for transfers_hadm_id_during_lifespan';

-- No circumlocution constraint for transfers_eventtype_during_created
alter table "mimiciv_hosp@VT@UHF"."transfers_eventtype_during_created"
  add constraint transfers_eventtype_during_created_circumlocution
  exclude using gist("transfer_id" WITH = , "eventtype" WITH =,"during" WITH -|-);

 comment on constraint transfers_eventtype_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."transfers_eventtype_during_created" is 'Check circumlocution constraint for transfers_eventtype_during_created';

-- No circumlocution constraint for transfers_outtime_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."transfers_outtime_during_lifespan"
  add constraint transfers_outtime_during_lifespan_circumlocution
  exclude using gist("transfer_id" WITH = , "outtime" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint transfers_outtime_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."transfers_outtime_during_lifespan" is 'Check circumlocution constraint for transfers_outtime_during_lifespan';

-- No circumlocution constraint for transfers_eventtype_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."transfers_eventtype_during_lifespan"
  add constraint transfers_eventtype_during_lifespan_circumlocution
  exclude using gist("transfer_id" WITH = , "eventtype" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint transfers_eventtype_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."transfers_eventtype_during_lifespan" is 'Check circumlocution constraint for transfers_eventtype_during_lifespan';

-- No circumlocution constraint for transfers_careunit_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."transfers_careunit_during_lifespan"
  add constraint transfers_careunit_during_lifespan_circumlocution
  exclude using gist("transfer_id" WITH = , "careunit" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint transfers_careunit_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."transfers_careunit_during_lifespan" is 'Check circumlocution constraint for transfers_careunit_during_lifespan';

-- No circumlocution constraint for transfers_intime_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."transfers_intime_during_lifespan"
  add constraint transfers_intime_during_lifespan_circumlocution
  exclude using gist("transfer_id" WITH = , "intime" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint transfers_intime_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."transfers_intime_during_lifespan" is 'Check circumlocution constraint for transfers_intime_during_lifespan';

-- No circumlocution constraint for transfers_history_lifespan
alter table "mimiciv_hosp@VT@UHF"."transfers_history_lifespan"
  add constraint transfers_history_lifespan_circumlocution
  exclude using gist("transfer_id" WITH = ,"lifespan" WITH -|-, "valid_time" WITH -|-);

 comment on constraint transfers_history_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."transfers_history_lifespan" is 'Check circumlocution constraint for transfers_history_lifespan';

-- No circumlocution constraint for transfers_subject_id_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."transfers_subject_id_during_lifespan"
  add constraint transfers_subject_id_during_lifespan_circumlocution
  exclude using gist("transfer_id" WITH = , "subject_id" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint transfers_subject_id_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."transfers_subject_id_during_lifespan" is 'Check circumlocution constraint for transfers_subject_id_during_lifespan';

-- No circumlocution constraint for prescriptions_dose_val_rx_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_during_lifespan"
  add constraint prescriptions_dose_val_rx_during_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "dose_val_rx" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint prescriptions_dose_val_rx_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_during_lifespan" is 'Check circumlocution constraint for prescriptions_dose_val_rx_during_lifespan';

-- No circumlocution constraint for prescriptions_order_provider_id_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_during_lifespan"
  add constraint prescriptions_order_provider_id_during_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "order_provider_id" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint prescriptions_order_provider_id_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_during_lifespan" is 'Check circumlocution constraint for prescriptions_order_provider_id_during_lifespan';

-- No circumlocution constraint for prescriptions_poe_id_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_during_lifespan"
  add constraint prescriptions_poe_id_during_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "poe_id" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint prescriptions_poe_id_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_during_lifespan" is 'Check circumlocution constraint for prescriptions_poe_id_during_lifespan';

-- No circumlocution constraint for prescriptions_route_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_route_during_created"
  add constraint prescriptions_route_during_created_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "route" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_route_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_route_during_created" is 'Check circumlocution constraint for prescriptions_route_during_created';

-- No circumlocution constraint for prescriptions_form_unit_disp_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_during_created"
  add constraint prescriptions_form_unit_disp_during_created_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "form_unit_disp" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_form_unit_disp_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_during_created" is 'Check circumlocution constraint for prescriptions_form_unit_disp_during_created';

-- No circumlocution constraint for prescriptions_doses_per_24_hrs_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_during_created"
  add constraint prescriptions_doses_per_24_hrs_during_created_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "doses_per_24_hrs" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_doses_per_24_hrs_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_during_created" is 'Check circumlocution constraint for prescriptions_doses_per_24_hrs_during_created';

-- No circumlocution constraint for prescriptions_ndc_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_ndc_during_lifespan"
  add constraint prescriptions_ndc_during_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "ndc" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint prescriptions_ndc_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_ndc_during_lifespan" is 'Check circumlocution constraint for prescriptions_ndc_during_lifespan';

-- No circumlocution constraint for prescriptions_gsn_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_gsn_during_lifespan"
  add constraint prescriptions_gsn_during_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "gsn" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint prescriptions_gsn_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_gsn_during_lifespan" is 'Check circumlocution constraint for prescriptions_gsn_during_lifespan';

-- No circumlocution constraint for prescriptions_starttime_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_starttime_during_created"
  add constraint prescriptions_starttime_during_created_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "starttime" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_starttime_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_starttime_during_created" is 'Check circumlocution constraint for prescriptions_starttime_during_created';

-- No circumlocution constraint for prescriptions_gsn_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_gsn_during_created"
  add constraint prescriptions_gsn_during_created_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "gsn" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_gsn_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_gsn_during_created" is 'Check circumlocution constraint for prescriptions_gsn_during_created';

-- No circumlocution constraint for prescriptions_stoptime_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_during_lifespan"
  add constraint prescriptions_stoptime_during_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "stoptime" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint prescriptions_stoptime_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_during_lifespan" is 'Check circumlocution constraint for prescriptions_stoptime_during_lifespan';

-- No circumlocution constraint for prescriptions_prod_strength_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_during_created"
  add constraint prescriptions_prod_strength_during_created_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "prod_strength" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_prod_strength_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_during_created" is 'Check circumlocution constraint for prescriptions_prod_strength_during_created';

-- No circumlocution constraint for prescriptions_route_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_route_during_lifespan"
  add constraint prescriptions_route_during_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "route" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint prescriptions_route_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_route_during_lifespan" is 'Check circumlocution constraint for prescriptions_route_during_lifespan';

-- No circumlocution constraint for prescriptions_ndc_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_ndc_during_created"
  add constraint prescriptions_ndc_during_created_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "ndc" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_ndc_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_ndc_during_created" is 'Check circumlocution constraint for prescriptions_ndc_during_created';

-- No circumlocution constraint for prescriptions_form_rx_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_during_lifespan"
  add constraint prescriptions_form_rx_during_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "form_rx" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint prescriptions_form_rx_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_during_lifespan" is 'Check circumlocution constraint for prescriptions_form_rx_during_lifespan';

-- No circumlocution constraint for prescriptions_poe_seq_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_during_created"
  add constraint prescriptions_poe_seq_during_created_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "poe_seq" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_poe_seq_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_during_created" is 'Check circumlocution constraint for prescriptions_poe_seq_during_created';

-- No circumlocution constraint for prescriptions_hadm_id_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_during_lifespan"
  add constraint prescriptions_hadm_id_during_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "hadm_id" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint prescriptions_hadm_id_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_during_lifespan" is 'Check circumlocution constraint for prescriptions_hadm_id_during_lifespan';

-- No circumlocution constraint for prescriptions_history_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_history_created"
  add constraint prescriptions_history_created_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = ,"valid_time" WITH -|-);

 comment on constraint prescriptions_history_created_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_history_created" is 'Check circumlocution constraint for prescriptions_history_created';

-- No circumlocution constraint for prescriptions_subject_id_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_during_created"
  add constraint prescriptions_subject_id_during_created_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "subject_id" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_subject_id_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_during_created" is 'Check circumlocution constraint for prescriptions_subject_id_during_created';

-- No circumlocution constraint for prescriptions_starttime_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_starttime_during_lifespan"
  add constraint prescriptions_starttime_during_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "starttime" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint prescriptions_starttime_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_starttime_during_lifespan" is 'Check circumlocution constraint for prescriptions_starttime_during_lifespan';

-- No circumlocution constraint for prescriptions_formulary_drug_cd_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_during_created"
  add constraint prescriptions_formulary_drug_cd_during_created_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "formulary_drug_cd" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_formulary_drug_cd_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_during_created" is 'Check circumlocution constraint for prescriptions_formulary_drug_cd_during_created';

-- No circumlocution constraint for prescriptions_form_val_disp_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_during_lifespan"
  add constraint prescriptions_form_val_disp_during_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "form_val_disp" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint prescriptions_form_val_disp_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_during_lifespan" is 'Check circumlocution constraint for prescriptions_form_val_disp_during_lifespan';

-- No circumlocution constraint for prescriptions_poe_seq_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_during_lifespan"
  add constraint prescriptions_poe_seq_during_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "poe_seq" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint prescriptions_poe_seq_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_during_lifespan" is 'Check circumlocution constraint for prescriptions_poe_seq_during_lifespan';

-- No circumlocution constraint for prescriptions_dose_unit_rx_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_during_lifespan"
  add constraint prescriptions_dose_unit_rx_during_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "dose_unit_rx" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint prescriptions_dose_unit_rx_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_during_lifespan" is 'Check circumlocution constraint for prescriptions_dose_unit_rx_during_lifespan';

-- No circumlocution constraint for prescriptions_history_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_history_lifespan"
  add constraint prescriptions_history_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = ,"lifespan" WITH -|-, "valid_time" WITH -|-);

 comment on constraint prescriptions_history_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_history_lifespan" is 'Check circumlocution constraint for prescriptions_history_lifespan';

-- No circumlocution constraint for prescriptions_hadm_id_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_during_created"
  add constraint prescriptions_hadm_id_during_created_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "hadm_id" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_hadm_id_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_during_created" is 'Check circumlocution constraint for prescriptions_hadm_id_during_created';

-- No circumlocution constraint for prescriptions_subject_id_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_during_lifespan"
  add constraint prescriptions_subject_id_during_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "subject_id" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint prescriptions_subject_id_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_during_lifespan" is 'Check circumlocution constraint for prescriptions_subject_id_during_lifespan';

-- No circumlocution constraint for prescriptions_form_rx_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_during_created"
  add constraint prescriptions_form_rx_during_created_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "form_rx" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_form_rx_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_during_created" is 'Check circumlocution constraint for prescriptions_form_rx_during_created';

-- No circumlocution constraint for prescriptions_doses_per_24_hrs_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_during_lifespan"
  add constraint prescriptions_doses_per_24_hrs_during_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "doses_per_24_hrs" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint prescriptions_doses_per_24_hrs_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_during_lifespan" is 'Check circumlocution constraint for prescriptions_doses_per_24_hrs_during_lifespan';

-- No circumlocution constraint for prescriptions_order_provider_id_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_during_created"
  add constraint prescriptions_order_provider_id_during_created_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "order_provider_id" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_order_provider_id_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_during_created" is 'Check circumlocution constraint for prescriptions_order_provider_id_during_created';

-- No circumlocution constraint for prescriptions_poe_id_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_during_created"
  add constraint prescriptions_poe_id_during_created_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "poe_id" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_poe_id_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_during_created" is 'Check circumlocution constraint for prescriptions_poe_id_during_created';

-- No circumlocution constraint for prescriptions_dose_val_rx_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_during_created"
  add constraint prescriptions_dose_val_rx_during_created_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "dose_val_rx" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_dose_val_rx_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_during_created" is 'Check circumlocution constraint for prescriptions_dose_val_rx_during_created';

-- No circumlocution constraint for prescriptions_form_unit_disp_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_during_lifespan"
  add constraint prescriptions_form_unit_disp_during_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "form_unit_disp" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint prescriptions_form_unit_disp_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_during_lifespan" is 'Check circumlocution constraint for prescriptions_form_unit_disp_during_lifespan';

-- No circumlocution constraint for prescriptions_formulary_drug_cd_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_during_lifespan"
  add constraint prescriptions_formulary_drug_cd_during_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "formulary_drug_cd" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint prescriptions_formulary_drug_cd_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_during_lifespan" is 'Check circumlocution constraint for prescriptions_formulary_drug_cd_during_lifespan';

-- No circumlocution constraint for prescriptions_prod_strength_during_lifespan
alter table "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_during_lifespan"
  add constraint prescriptions_prod_strength_during_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "prod_strength" WITH =,"lifespan" WITH -|-, "during" WITH -|-);

 comment on constraint prescriptions_prod_strength_during_lifespan_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_during_lifespan" is 'Check circumlocution constraint for prescriptions_prod_strength_during_lifespan';

-- No circumlocution constraint for prescriptions_form_val_disp_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_during_created"
  add constraint prescriptions_form_val_disp_during_created_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "form_val_disp" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_form_val_disp_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_during_created" is 'Check circumlocution constraint for prescriptions_form_val_disp_during_created';

-- No circumlocution constraint for prescriptions_stoptime_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_during_created"
  add constraint prescriptions_stoptime_during_created_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "stoptime" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_stoptime_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_during_created" is 'Check circumlocution constraint for prescriptions_stoptime_during_created';

-- No circumlocution constraint for prescriptions_dose_unit_rx_during_created
alter table "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_during_created"
  add constraint prescriptions_dose_unit_rx_during_created_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "dose_unit_rx" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_dose_unit_rx_during_created_circumlocution on "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_during_created" is 'Check circumlocution constraint for prescriptions_dose_unit_rx_during_created';

