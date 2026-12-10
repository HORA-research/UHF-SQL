/*
-- =========================================================================== A
Schema     : mimiciv_hosp@V@UHF
Creation   : 20261208-0043
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : PostgreSQL 17
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create temporal constraints
-- =========================================================================== A
*/

-- No redundancy constraint for patients_dod_during
alter table "mimiciv_hosp@V@UHF"."patients_dod_during"
  add constraint patients_dod_during_redundancy
  exclude using gist("subject_id" WITH =, "dod" WITH =,"during" WITH &&);

comment on constraint patients_dod_during_redundancy on "mimiciv_hosp@V@UHF"."patients_dod_during" is 'Check redundancy constraint for patients_dod_during';

-- No redundancy constraint for patients_gender_during
alter table "mimiciv_hosp@V@UHF"."patients_gender_during"
  add constraint patients_gender_during_redundancy
  exclude using gist("subject_id" WITH =, "gender" WITH =,"during" WITH &&);

comment on constraint patients_gender_during_redundancy on "mimiciv_hosp@V@UHF"."patients_gender_during" is 'Check redundancy constraint for patients_gender_during';

-- No redundancy constraint for patients_anchor_year_during
alter table "mimiciv_hosp@V@UHF"."patients_anchor_year_during"
  add constraint patients_anchor_year_during_redundancy
  exclude using gist("subject_id" WITH =, "anchor_year" WITH =,"during" WITH &&);

comment on constraint patients_anchor_year_during_redundancy on "mimiciv_hosp@V@UHF"."patients_anchor_year_during" is 'Check redundancy constraint for patients_anchor_year_during';

-- No redundancy constraint for patients_anchor_year_group_during
alter table "mimiciv_hosp@V@UHF"."patients_anchor_year_group_during"
  add constraint patients_anchor_year_group_during_redundancy
  exclude using gist("subject_id" WITH =, "anchor_year_group" WITH =,"during" WITH &&);

comment on constraint patients_anchor_year_group_during_redundancy on "mimiciv_hosp@V@UHF"."patients_anchor_year_group_during" is 'Check redundancy constraint for patients_anchor_year_group_during';

-- No redundancy constraint for patients_history
alter table "mimiciv_hosp@V@UHF"."patients_history"
  add constraint patients_history_redundancy
  exclude using gist("subject_id" WITH =,"valid_time" WITH &&);

comment on constraint patients_history_redundancy on "mimiciv_hosp@V@UHF"."patients_history" is 'Check redundancy constraint for patients_history';

-- No redundancy constraint for patients_anchor_age_during
alter table "mimiciv_hosp@V@UHF"."patients_anchor_age_during"
  add constraint patients_anchor_age_during_redundancy
  exclude using gist("subject_id" WITH =, "anchor_age" WITH =,"during" WITH &&);

comment on constraint patients_anchor_age_during_redundancy on "mimiciv_hosp@V@UHF"."patients_anchor_age_during" is 'Check redundancy constraint for patients_anchor_age_during';

-- No redundancy constraint for admissions_language_during
alter table "mimiciv_hosp@V@UHF"."admissions_language_during"
  add constraint admissions_language_during_redundancy
  exclude using gist("hadm_id" WITH =, "language" WITH =,"during" WITH &&);

comment on constraint admissions_language_during_redundancy on "mimiciv_hosp@V@UHF"."admissions_language_during" is 'Check redundancy constraint for admissions_language_during';

-- No redundancy constraint for admissions_race_during
alter table "mimiciv_hosp@V@UHF"."admissions_race_during"
  add constraint admissions_race_during_redundancy
  exclude using gist("hadm_id" WITH =, "race" WITH =,"during" WITH &&);

comment on constraint admissions_race_during_redundancy on "mimiciv_hosp@V@UHF"."admissions_race_during" is 'Check redundancy constraint for admissions_race_during';

-- No redundancy constraint for admissions_edouttime_during
alter table "mimiciv_hosp@V@UHF"."admissions_edouttime_during"
  add constraint admissions_edouttime_during_redundancy
  exclude using gist("hadm_id" WITH =, "edouttime" WITH =,"during" WITH &&);

comment on constraint admissions_edouttime_during_redundancy on "mimiciv_hosp@V@UHF"."admissions_edouttime_during" is 'Check redundancy constraint for admissions_edouttime_during';

-- No redundancy constraint for admissions_deathtime_during
alter table "mimiciv_hosp@V@UHF"."admissions_deathtime_during"
  add constraint admissions_deathtime_during_redundancy
  exclude using gist("hadm_id" WITH =, "deathtime" WITH =,"during" WITH &&);

comment on constraint admissions_deathtime_during_redundancy on "mimiciv_hosp@V@UHF"."admissions_deathtime_during" is 'Check redundancy constraint for admissions_deathtime_during';

-- No redundancy constraint for admissions_admission_type_during
alter table "mimiciv_hosp@V@UHF"."admissions_admission_type_during"
  add constraint admissions_admission_type_during_redundancy
  exclude using gist("hadm_id" WITH =, "admission_type" WITH =,"during" WITH &&);

comment on constraint admissions_admission_type_during_redundancy on "mimiciv_hosp@V@UHF"."admissions_admission_type_during" is 'Check redundancy constraint for admissions_admission_type_during';

-- No redundancy constraint for admissions_marital_status_during
alter table "mimiciv_hosp@V@UHF"."admissions_marital_status_during"
  add constraint admissions_marital_status_during_redundancy
  exclude using gist("hadm_id" WITH =, "marital_status" WITH =,"during" WITH &&);

comment on constraint admissions_marital_status_during_redundancy on "mimiciv_hosp@V@UHF"."admissions_marital_status_during" is 'Check redundancy constraint for admissions_marital_status_during';

-- No redundancy constraint for admissions_hospital_expire_flag_during
alter table "mimiciv_hosp@V@UHF"."admissions_hospital_expire_flag_during"
  add constraint admissions_hospital_expire_flag_during_redundancy
  exclude using gist("hadm_id" WITH =, "hospital_expire_flag" WITH =,"during" WITH &&);

comment on constraint admissions_hospital_expire_flag_during_redundancy on "mimiciv_hosp@V@UHF"."admissions_hospital_expire_flag_during" is 'Check redundancy constraint for admissions_hospital_expire_flag_during';

-- No redundancy constraint for admissions_insurance_during
alter table "mimiciv_hosp@V@UHF"."admissions_insurance_during"
  add constraint admissions_insurance_during_redundancy
  exclude using gist("hadm_id" WITH =, "insurance" WITH =,"during" WITH &&);

comment on constraint admissions_insurance_during_redundancy on "mimiciv_hosp@V@UHF"."admissions_insurance_during" is 'Check redundancy constraint for admissions_insurance_during';

-- No redundancy constraint for admissions_discharge_location_during
alter table "mimiciv_hosp@V@UHF"."admissions_discharge_location_during"
  add constraint admissions_discharge_location_during_redundancy
  exclude using gist("hadm_id" WITH =, "discharge_location" WITH =,"during" WITH &&);

comment on constraint admissions_discharge_location_during_redundancy on "mimiciv_hosp@V@UHF"."admissions_discharge_location_during" is 'Check redundancy constraint for admissions_discharge_location_during';

-- No redundancy constraint for admissions_subject_id_during
alter table "mimiciv_hosp@V@UHF"."admissions_subject_id_during"
  add constraint admissions_subject_id_during_redundancy
  exclude using gist("hadm_id" WITH =, "subject_id" WITH =,"during" WITH &&);

comment on constraint admissions_subject_id_during_redundancy on "mimiciv_hosp@V@UHF"."admissions_subject_id_during" is 'Check redundancy constraint for admissions_subject_id_during';

-- No redundancy constraint for admissions_admission_location_during
alter table "mimiciv_hosp@V@UHF"."admissions_admission_location_during"
  add constraint admissions_admission_location_during_redundancy
  exclude using gist("hadm_id" WITH =, "admission_location" WITH =,"during" WITH &&);

comment on constraint admissions_admission_location_during_redundancy on "mimiciv_hosp@V@UHF"."admissions_admission_location_during" is 'Check redundancy constraint for admissions_admission_location_during';

-- No redundancy constraint for admissions_history
alter table "mimiciv_hosp@V@UHF"."admissions_history"
  add constraint admissions_history_redundancy
  exclude using gist("hadm_id" WITH =,"valid_time" WITH &&);

comment on constraint admissions_history_redundancy on "mimiciv_hosp@V@UHF"."admissions_history" is 'Check redundancy constraint for admissions_history';

-- No redundancy constraint for admissions_admit_provider_id_during
alter table "mimiciv_hosp@V@UHF"."admissions_admit_provider_id_during"
  add constraint admissions_admit_provider_id_during_redundancy
  exclude using gist("hadm_id" WITH =, "admit_provider_id" WITH =,"during" WITH &&);

comment on constraint admissions_admit_provider_id_during_redundancy on "mimiciv_hosp@V@UHF"."admissions_admit_provider_id_during" is 'Check redundancy constraint for admissions_admit_provider_id_during';

-- No redundancy constraint for admissions_edregtime_during
alter table "mimiciv_hosp@V@UHF"."admissions_edregtime_during"
  add constraint admissions_edregtime_during_redundancy
  exclude using gist("hadm_id" WITH =, "edregtime" WITH =,"during" WITH &&);

comment on constraint admissions_edregtime_during_redundancy on "mimiciv_hosp@V@UHF"."admissions_edregtime_during" is 'Check redundancy constraint for admissions_edregtime_during';

-- No redundancy constraint for admissions_dischtime_during
alter table "mimiciv_hosp@V@UHF"."admissions_dischtime_during"
  add constraint admissions_dischtime_during_redundancy
  exclude using gist("hadm_id" WITH =, "dischtime" WITH =,"during" WITH &&);

comment on constraint admissions_dischtime_during_redundancy on "mimiciv_hosp@V@UHF"."admissions_dischtime_during" is 'Check redundancy constraint for admissions_dischtime_during';

-- No redundancy constraint for admissions_admittime_during
alter table "mimiciv_hosp@V@UHF"."admissions_admittime_during"
  add constraint admissions_admittime_during_redundancy
  exclude using gist("hadm_id" WITH =, "admittime" WITH =,"during" WITH &&);

comment on constraint admissions_admittime_during_redundancy on "mimiciv_hosp@V@UHF"."admissions_admittime_during" is 'Check redundancy constraint for admissions_admittime_during';

-- No redundancy constraint for transfers_eventtype_during
alter table "mimiciv_hosp@V@UHF"."transfers_eventtype_during"
  add constraint transfers_eventtype_during_redundancy
  exclude using gist("transfer_id" WITH =, "eventtype" WITH =,"during" WITH &&);

comment on constraint transfers_eventtype_during_redundancy on "mimiciv_hosp@V@UHF"."transfers_eventtype_during" is 'Check redundancy constraint for transfers_eventtype_during';

-- No redundancy constraint for transfers_history
alter table "mimiciv_hosp@V@UHF"."transfers_history"
  add constraint transfers_history_redundancy
  exclude using gist("transfer_id" WITH =,"valid_time" WITH &&);

comment on constraint transfers_history_redundancy on "mimiciv_hosp@V@UHF"."transfers_history" is 'Check redundancy constraint for transfers_history';

-- No redundancy constraint for transfers_subject_id_during
alter table "mimiciv_hosp@V@UHF"."transfers_subject_id_during"
  add constraint transfers_subject_id_during_redundancy
  exclude using gist("transfer_id" WITH =, "subject_id" WITH =,"during" WITH &&);

comment on constraint transfers_subject_id_during_redundancy on "mimiciv_hosp@V@UHF"."transfers_subject_id_during" is 'Check redundancy constraint for transfers_subject_id_during';

-- No redundancy constraint for transfers_hadm_id_during
alter table "mimiciv_hosp@V@UHF"."transfers_hadm_id_during"
  add constraint transfers_hadm_id_during_redundancy
  exclude using gist("transfer_id" WITH =, "hadm_id" WITH =,"during" WITH &&);

comment on constraint transfers_hadm_id_during_redundancy on "mimiciv_hosp@V@UHF"."transfers_hadm_id_during" is 'Check redundancy constraint for transfers_hadm_id_during';

-- No redundancy constraint for transfers_intime_during
alter table "mimiciv_hosp@V@UHF"."transfers_intime_during"
  add constraint transfers_intime_during_redundancy
  exclude using gist("transfer_id" WITH =, "intime" WITH =,"during" WITH &&);

comment on constraint transfers_intime_during_redundancy on "mimiciv_hosp@V@UHF"."transfers_intime_during" is 'Check redundancy constraint for transfers_intime_during';

-- No redundancy constraint for transfers_careunit_during
alter table "mimiciv_hosp@V@UHF"."transfers_careunit_during"
  add constraint transfers_careunit_during_redundancy
  exclude using gist("transfer_id" WITH =, "careunit" WITH =,"during" WITH &&);

comment on constraint transfers_careunit_during_redundancy on "mimiciv_hosp@V@UHF"."transfers_careunit_during" is 'Check redundancy constraint for transfers_careunit_during';

-- No redundancy constraint for transfers_outtime_during
alter table "mimiciv_hosp@V@UHF"."transfers_outtime_during"
  add constraint transfers_outtime_during_redundancy
  exclude using gist("transfer_id" WITH =, "outtime" WITH =,"during" WITH &&);

comment on constraint transfers_outtime_during_redundancy on "mimiciv_hosp@V@UHF"."transfers_outtime_during" is 'Check redundancy constraint for transfers_outtime_during';

-- No redundancy constraint for prescriptions_doses_per_24_hrs_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_doses_per_24_hrs_during"
  add constraint prescriptions_doses_per_24_hrs_during_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "doses_per_24_hrs" WITH =,"during" WITH &&);

comment on constraint prescriptions_doses_per_24_hrs_during_redundancy on "mimiciv_hosp@V@UHF"."prescriptions_doses_per_24_hrs_during" is 'Check redundancy constraint for prescriptions_doses_per_24_hrs_during';

-- No redundancy constraint for prescriptions_form_unit_disp_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_form_unit_disp_during"
  add constraint prescriptions_form_unit_disp_during_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "form_unit_disp" WITH =,"during" WITH &&);

comment on constraint prescriptions_form_unit_disp_during_redundancy on "mimiciv_hosp@V@UHF"."prescriptions_form_unit_disp_during" is 'Check redundancy constraint for prescriptions_form_unit_disp_during';

-- No redundancy constraint for prescriptions_dose_val_rx_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_dose_val_rx_during"
  add constraint prescriptions_dose_val_rx_during_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "dose_val_rx" WITH =,"during" WITH &&);

comment on constraint prescriptions_dose_val_rx_during_redundancy on "mimiciv_hosp@V@UHF"."prescriptions_dose_val_rx_during" is 'Check redundancy constraint for prescriptions_dose_val_rx_during';

-- No redundancy constraint for prescriptions_order_provider_id_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_order_provider_id_during"
  add constraint prescriptions_order_provider_id_during_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "order_provider_id" WITH =,"during" WITH &&);

comment on constraint prescriptions_order_provider_id_during_redundancy on "mimiciv_hosp@V@UHF"."prescriptions_order_provider_id_during" is 'Check redundancy constraint for prescriptions_order_provider_id_during';

-- No redundancy constraint for prescriptions_formulary_drug_cd_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_formulary_drug_cd_during"
  add constraint prescriptions_formulary_drug_cd_during_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "formulary_drug_cd" WITH =,"during" WITH &&);

comment on constraint prescriptions_formulary_drug_cd_during_redundancy on "mimiciv_hosp@V@UHF"."prescriptions_formulary_drug_cd_during" is 'Check redundancy constraint for prescriptions_formulary_drug_cd_during';

-- No redundancy constraint for prescriptions_route_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_route_during"
  add constraint prescriptions_route_during_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "route" WITH =,"during" WITH &&);

comment on constraint prescriptions_route_during_redundancy on "mimiciv_hosp@V@UHF"."prescriptions_route_during" is 'Check redundancy constraint for prescriptions_route_during';

-- No redundancy constraint for prescriptions_starttime_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_starttime_during"
  add constraint prescriptions_starttime_during_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "starttime" WITH =,"during" WITH &&);

comment on constraint prescriptions_starttime_during_redundancy on "mimiciv_hosp@V@UHF"."prescriptions_starttime_during" is 'Check redundancy constraint for prescriptions_starttime_during';

-- No redundancy constraint for prescriptions_form_rx_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_form_rx_during"
  add constraint prescriptions_form_rx_during_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "form_rx" WITH =,"during" WITH &&);

comment on constraint prescriptions_form_rx_during_redundancy on "mimiciv_hosp@V@UHF"."prescriptions_form_rx_during" is 'Check redundancy constraint for prescriptions_form_rx_during';

-- No redundancy constraint for prescriptions_subject_id_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_subject_id_during"
  add constraint prescriptions_subject_id_during_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "subject_id" WITH =,"during" WITH &&);

comment on constraint prescriptions_subject_id_during_redundancy on "mimiciv_hosp@V@UHF"."prescriptions_subject_id_during" is 'Check redundancy constraint for prescriptions_subject_id_during';

-- No redundancy constraint for prescriptions_hadm_id_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_hadm_id_during"
  add constraint prescriptions_hadm_id_during_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "hadm_id" WITH =,"during" WITH &&);

comment on constraint prescriptions_hadm_id_during_redundancy on "mimiciv_hosp@V@UHF"."prescriptions_hadm_id_during" is 'Check redundancy constraint for prescriptions_hadm_id_during';

-- No redundancy constraint for prescriptions_ndc_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_ndc_during"
  add constraint prescriptions_ndc_during_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "ndc" WITH =,"during" WITH &&);

comment on constraint prescriptions_ndc_during_redundancy on "mimiciv_hosp@V@UHF"."prescriptions_ndc_during" is 'Check redundancy constraint for prescriptions_ndc_during';

-- No redundancy constraint for prescriptions_gsn_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_gsn_during"
  add constraint prescriptions_gsn_during_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "gsn" WITH =,"during" WITH &&);

comment on constraint prescriptions_gsn_during_redundancy on "mimiciv_hosp@V@UHF"."prescriptions_gsn_during" is 'Check redundancy constraint for prescriptions_gsn_during';

-- No redundancy constraint for prescriptions_prod_strength_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_prod_strength_during"
  add constraint prescriptions_prod_strength_during_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "prod_strength" WITH =,"during" WITH &&);

comment on constraint prescriptions_prod_strength_during_redundancy on "mimiciv_hosp@V@UHF"."prescriptions_prod_strength_during" is 'Check redundancy constraint for prescriptions_prod_strength_during';

-- No redundancy constraint for prescriptions_poe_id_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_poe_id_during"
  add constraint prescriptions_poe_id_during_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "poe_id" WITH =,"during" WITH &&);

comment on constraint prescriptions_poe_id_during_redundancy on "mimiciv_hosp@V@UHF"."prescriptions_poe_id_during" is 'Check redundancy constraint for prescriptions_poe_id_during';

-- No redundancy constraint for prescriptions_stoptime_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_stoptime_during"
  add constraint prescriptions_stoptime_during_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "stoptime" WITH =,"during" WITH &&);

comment on constraint prescriptions_stoptime_during_redundancy on "mimiciv_hosp@V@UHF"."prescriptions_stoptime_during" is 'Check redundancy constraint for prescriptions_stoptime_during';

-- No redundancy constraint for prescriptions_form_val_disp_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_form_val_disp_during"
  add constraint prescriptions_form_val_disp_during_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "form_val_disp" WITH =,"during" WITH &&);

comment on constraint prescriptions_form_val_disp_during_redundancy on "mimiciv_hosp@V@UHF"."prescriptions_form_val_disp_during" is 'Check redundancy constraint for prescriptions_form_val_disp_during';

-- No redundancy constraint for prescriptions_dose_unit_rx_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_dose_unit_rx_during"
  add constraint prescriptions_dose_unit_rx_during_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "dose_unit_rx" WITH =,"during" WITH &&);

comment on constraint prescriptions_dose_unit_rx_during_redundancy on "mimiciv_hosp@V@UHF"."prescriptions_dose_unit_rx_during" is 'Check redundancy constraint for prescriptions_dose_unit_rx_during';

-- No redundancy constraint for prescriptions_history
alter table "mimiciv_hosp@V@UHF"."prescriptions_history"
  add constraint prescriptions_history_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =,"valid_time" WITH &&);

comment on constraint prescriptions_history_redundancy on "mimiciv_hosp@V@UHF"."prescriptions_history" is 'Check redundancy constraint for prescriptions_history';

-- No redundancy constraint for prescriptions_poe_seq_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_poe_seq_during"
  add constraint prescriptions_poe_seq_during_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "poe_seq" WITH =,"during" WITH &&);

comment on constraint prescriptions_poe_seq_during_redundancy on "mimiciv_hosp@V@UHF"."prescriptions_poe_seq_during" is 'Check redundancy constraint for prescriptions_poe_seq_during';

-- No contradiction constraint for patients_dod_during
alter table "mimiciv_hosp@V@UHF"."patients_dod_during"
  add constraint patients_dod_during_contradiction
exclude using gist("subject_id" WITH =, "dod" WITH <>, "during" WITH &&);

comment on constraint patients_dod_during_contradiction on "mimiciv_hosp@V@UHF"."patients_dod_during" is 'Check contradiction constraint';

-- No contradiction constraint for patients_gender_during
alter table "mimiciv_hosp@V@UHF"."patients_gender_during"
  add constraint patients_gender_during_contradiction
exclude using gist("subject_id" WITH =, "gender" WITH <>, "during" WITH &&);

comment on constraint patients_gender_during_contradiction on "mimiciv_hosp@V@UHF"."patients_gender_during" is 'Check contradiction constraint';

-- No contradiction constraint for patients_anchor_year_during
alter table "mimiciv_hosp@V@UHF"."patients_anchor_year_during"
  add constraint patients_anchor_year_during_contradiction
exclude using gist("subject_id" WITH =, "anchor_year" WITH <>, "during" WITH &&);

comment on constraint patients_anchor_year_during_contradiction on "mimiciv_hosp@V@UHF"."patients_anchor_year_during" is 'Check contradiction constraint';

-- No contradiction constraint for patients_anchor_year_group_during
alter table "mimiciv_hosp@V@UHF"."patients_anchor_year_group_during"
  add constraint patients_anchor_year_group_during_contradiction
exclude using gist("subject_id" WITH =, "anchor_year_group" WITH <>, "during" WITH &&);

comment on constraint patients_anchor_year_group_during_contradiction on "mimiciv_hosp@V@UHF"."patients_anchor_year_group_during" is 'Check contradiction constraint';

-- No contradiction constraint for patients_anchor_age_during
alter table "mimiciv_hosp@V@UHF"."patients_anchor_age_during"
  add constraint patients_anchor_age_during_contradiction
exclude using gist("subject_id" WITH =, "anchor_age" WITH <>, "during" WITH &&);

comment on constraint patients_anchor_age_during_contradiction on "mimiciv_hosp@V@UHF"."patients_anchor_age_during" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_language_during
alter table "mimiciv_hosp@V@UHF"."admissions_language_during"
  add constraint admissions_language_during_contradiction
exclude using gist("hadm_id" WITH =, "language" WITH <>, "during" WITH &&);

comment on constraint admissions_language_during_contradiction on "mimiciv_hosp@V@UHF"."admissions_language_during" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_race_during
alter table "mimiciv_hosp@V@UHF"."admissions_race_during"
  add constraint admissions_race_during_contradiction
exclude using gist("hadm_id" WITH =, "race" WITH <>, "during" WITH &&);

comment on constraint admissions_race_during_contradiction on "mimiciv_hosp@V@UHF"."admissions_race_during" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_edouttime_during
alter table "mimiciv_hosp@V@UHF"."admissions_edouttime_during"
  add constraint admissions_edouttime_during_contradiction
exclude using gist("hadm_id" WITH =, "edouttime" WITH <>, "during" WITH &&);

comment on constraint admissions_edouttime_during_contradiction on "mimiciv_hosp@V@UHF"."admissions_edouttime_during" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_deathtime_during
alter table "mimiciv_hosp@V@UHF"."admissions_deathtime_during"
  add constraint admissions_deathtime_during_contradiction
exclude using gist("hadm_id" WITH =, "deathtime" WITH <>, "during" WITH &&);

comment on constraint admissions_deathtime_during_contradiction on "mimiciv_hosp@V@UHF"."admissions_deathtime_during" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_admission_type_during
alter table "mimiciv_hosp@V@UHF"."admissions_admission_type_during"
  add constraint admissions_admission_type_during_contradiction
exclude using gist("hadm_id" WITH =, "admission_type" WITH <>, "during" WITH &&);

comment on constraint admissions_admission_type_during_contradiction on "mimiciv_hosp@V@UHF"."admissions_admission_type_during" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_marital_status_during
alter table "mimiciv_hosp@V@UHF"."admissions_marital_status_during"
  add constraint admissions_marital_status_during_contradiction
exclude using gist("hadm_id" WITH =, "marital_status" WITH <>, "during" WITH &&);

comment on constraint admissions_marital_status_during_contradiction on "mimiciv_hosp@V@UHF"."admissions_marital_status_during" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_hospital_expire_flag_during
alter table "mimiciv_hosp@V@UHF"."admissions_hospital_expire_flag_during"
  add constraint admissions_hospital_expire_flag_during_contradiction
exclude using gist("hadm_id" WITH =, "hospital_expire_flag" WITH <>, "during" WITH &&);

comment on constraint admissions_hospital_expire_flag_during_contradiction on "mimiciv_hosp@V@UHF"."admissions_hospital_expire_flag_during" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_insurance_during
alter table "mimiciv_hosp@V@UHF"."admissions_insurance_during"
  add constraint admissions_insurance_during_contradiction
exclude using gist("hadm_id" WITH =, "insurance" WITH <>, "during" WITH &&);

comment on constraint admissions_insurance_during_contradiction on "mimiciv_hosp@V@UHF"."admissions_insurance_during" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_discharge_location_during
alter table "mimiciv_hosp@V@UHF"."admissions_discharge_location_during"
  add constraint admissions_discharge_location_during_contradiction
exclude using gist("hadm_id" WITH =, "discharge_location" WITH <>, "during" WITH &&);

comment on constraint admissions_discharge_location_during_contradiction on "mimiciv_hosp@V@UHF"."admissions_discharge_location_during" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_subject_id_during
alter table "mimiciv_hosp@V@UHF"."admissions_subject_id_during"
  add constraint admissions_subject_id_during_contradiction
exclude using gist("hadm_id" WITH =, "subject_id" WITH <>, "during" WITH &&);

comment on constraint admissions_subject_id_during_contradiction on "mimiciv_hosp@V@UHF"."admissions_subject_id_during" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_admission_location_during
alter table "mimiciv_hosp@V@UHF"."admissions_admission_location_during"
  add constraint admissions_admission_location_during_contradiction
exclude using gist("hadm_id" WITH =, "admission_location" WITH <>, "during" WITH &&);

comment on constraint admissions_admission_location_during_contradiction on "mimiciv_hosp@V@UHF"."admissions_admission_location_during" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_admit_provider_id_during
alter table "mimiciv_hosp@V@UHF"."admissions_admit_provider_id_during"
  add constraint admissions_admit_provider_id_during_contradiction
exclude using gist("hadm_id" WITH =, "admit_provider_id" WITH <>, "during" WITH &&);

comment on constraint admissions_admit_provider_id_during_contradiction on "mimiciv_hosp@V@UHF"."admissions_admit_provider_id_during" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_edregtime_during
alter table "mimiciv_hosp@V@UHF"."admissions_edregtime_during"
  add constraint admissions_edregtime_during_contradiction
exclude using gist("hadm_id" WITH =, "edregtime" WITH <>, "during" WITH &&);

comment on constraint admissions_edregtime_during_contradiction on "mimiciv_hosp@V@UHF"."admissions_edregtime_during" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_dischtime_during
alter table "mimiciv_hosp@V@UHF"."admissions_dischtime_during"
  add constraint admissions_dischtime_during_contradiction
exclude using gist("hadm_id" WITH =, "dischtime" WITH <>, "during" WITH &&);

comment on constraint admissions_dischtime_during_contradiction on "mimiciv_hosp@V@UHF"."admissions_dischtime_during" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_admittime_during
alter table "mimiciv_hosp@V@UHF"."admissions_admittime_during"
  add constraint admissions_admittime_during_contradiction
exclude using gist("hadm_id" WITH =, "admittime" WITH <>, "during" WITH &&);

comment on constraint admissions_admittime_during_contradiction on "mimiciv_hosp@V@UHF"."admissions_admittime_during" is 'Check contradiction constraint';

-- No contradiction constraint for transfers_eventtype_during
alter table "mimiciv_hosp@V@UHF"."transfers_eventtype_during"
  add constraint transfers_eventtype_during_contradiction
exclude using gist("transfer_id" WITH =, "eventtype" WITH <>, "during" WITH &&);

comment on constraint transfers_eventtype_during_contradiction on "mimiciv_hosp@V@UHF"."transfers_eventtype_during" is 'Check contradiction constraint';

-- No contradiction constraint for transfers_subject_id_during
alter table "mimiciv_hosp@V@UHF"."transfers_subject_id_during"
  add constraint transfers_subject_id_during_contradiction
exclude using gist("transfer_id" WITH =, "subject_id" WITH <>, "during" WITH &&);

comment on constraint transfers_subject_id_during_contradiction on "mimiciv_hosp@V@UHF"."transfers_subject_id_during" is 'Check contradiction constraint';

-- No contradiction constraint for transfers_hadm_id_during
alter table "mimiciv_hosp@V@UHF"."transfers_hadm_id_during"
  add constraint transfers_hadm_id_during_contradiction
exclude using gist("transfer_id" WITH =, "hadm_id" WITH <>, "during" WITH &&);

comment on constraint transfers_hadm_id_during_contradiction on "mimiciv_hosp@V@UHF"."transfers_hadm_id_during" is 'Check contradiction constraint';

-- No contradiction constraint for transfers_intime_during
alter table "mimiciv_hosp@V@UHF"."transfers_intime_during"
  add constraint transfers_intime_during_contradiction
exclude using gist("transfer_id" WITH =, "intime" WITH <>, "during" WITH &&);

comment on constraint transfers_intime_during_contradiction on "mimiciv_hosp@V@UHF"."transfers_intime_during" is 'Check contradiction constraint';

-- No contradiction constraint for transfers_careunit_during
alter table "mimiciv_hosp@V@UHF"."transfers_careunit_during"
  add constraint transfers_careunit_during_contradiction
exclude using gist("transfer_id" WITH =, "careunit" WITH <>, "during" WITH &&);

comment on constraint transfers_careunit_during_contradiction on "mimiciv_hosp@V@UHF"."transfers_careunit_during" is 'Check contradiction constraint';

-- No contradiction constraint for transfers_outtime_during
alter table "mimiciv_hosp@V@UHF"."transfers_outtime_during"
  add constraint transfers_outtime_during_contradiction
exclude using gist("transfer_id" WITH =, "outtime" WITH <>, "during" WITH &&);

comment on constraint transfers_outtime_during_contradiction on "mimiciv_hosp@V@UHF"."transfers_outtime_during" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_doses_per_24_hrs_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_doses_per_24_hrs_during"
  add constraint prescriptions_doses_per_24_hrs_during_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "doses_per_24_hrs" WITH <>, "during" WITH &&);

comment on constraint prescriptions_doses_per_24_hrs_during_contradiction on "mimiciv_hosp@V@UHF"."prescriptions_doses_per_24_hrs_during" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_form_unit_disp_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_form_unit_disp_during"
  add constraint prescriptions_form_unit_disp_during_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "form_unit_disp" WITH <>, "during" WITH &&);

comment on constraint prescriptions_form_unit_disp_during_contradiction on "mimiciv_hosp@V@UHF"."prescriptions_form_unit_disp_during" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_dose_val_rx_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_dose_val_rx_during"
  add constraint prescriptions_dose_val_rx_during_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "dose_val_rx" WITH <>, "during" WITH &&);

comment on constraint prescriptions_dose_val_rx_during_contradiction on "mimiciv_hosp@V@UHF"."prescriptions_dose_val_rx_during" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_order_provider_id_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_order_provider_id_during"
  add constraint prescriptions_order_provider_id_during_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "order_provider_id" WITH <>, "during" WITH &&);

comment on constraint prescriptions_order_provider_id_during_contradiction on "mimiciv_hosp@V@UHF"."prescriptions_order_provider_id_during" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_formulary_drug_cd_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_formulary_drug_cd_during"
  add constraint prescriptions_formulary_drug_cd_during_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "formulary_drug_cd" WITH <>, "during" WITH &&);

comment on constraint prescriptions_formulary_drug_cd_during_contradiction on "mimiciv_hosp@V@UHF"."prescriptions_formulary_drug_cd_during" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_route_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_route_during"
  add constraint prescriptions_route_during_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "route" WITH <>, "during" WITH &&);

comment on constraint prescriptions_route_during_contradiction on "mimiciv_hosp@V@UHF"."prescriptions_route_during" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_starttime_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_starttime_during"
  add constraint prescriptions_starttime_during_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "starttime" WITH <>, "during" WITH &&);

comment on constraint prescriptions_starttime_during_contradiction on "mimiciv_hosp@V@UHF"."prescriptions_starttime_during" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_form_rx_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_form_rx_during"
  add constraint prescriptions_form_rx_during_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "form_rx" WITH <>, "during" WITH &&);

comment on constraint prescriptions_form_rx_during_contradiction on "mimiciv_hosp@V@UHF"."prescriptions_form_rx_during" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_subject_id_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_subject_id_during"
  add constraint prescriptions_subject_id_during_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "subject_id" WITH <>, "during" WITH &&);

comment on constraint prescriptions_subject_id_during_contradiction on "mimiciv_hosp@V@UHF"."prescriptions_subject_id_during" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_hadm_id_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_hadm_id_during"
  add constraint prescriptions_hadm_id_during_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "hadm_id" WITH <>, "during" WITH &&);

comment on constraint prescriptions_hadm_id_during_contradiction on "mimiciv_hosp@V@UHF"."prescriptions_hadm_id_during" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_ndc_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_ndc_during"
  add constraint prescriptions_ndc_during_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "ndc" WITH <>, "during" WITH &&);

comment on constraint prescriptions_ndc_during_contradiction on "mimiciv_hosp@V@UHF"."prescriptions_ndc_during" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_gsn_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_gsn_during"
  add constraint prescriptions_gsn_during_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "gsn" WITH <>, "during" WITH &&);

comment on constraint prescriptions_gsn_during_contradiction on "mimiciv_hosp@V@UHF"."prescriptions_gsn_during" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_prod_strength_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_prod_strength_during"
  add constraint prescriptions_prod_strength_during_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "prod_strength" WITH <>, "during" WITH &&);

comment on constraint prescriptions_prod_strength_during_contradiction on "mimiciv_hosp@V@UHF"."prescriptions_prod_strength_during" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_poe_id_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_poe_id_during"
  add constraint prescriptions_poe_id_during_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "poe_id" WITH <>, "during" WITH &&);

comment on constraint prescriptions_poe_id_during_contradiction on "mimiciv_hosp@V@UHF"."prescriptions_poe_id_during" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_stoptime_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_stoptime_during"
  add constraint prescriptions_stoptime_during_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "stoptime" WITH <>, "during" WITH &&);

comment on constraint prescriptions_stoptime_during_contradiction on "mimiciv_hosp@V@UHF"."prescriptions_stoptime_during" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_form_val_disp_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_form_val_disp_during"
  add constraint prescriptions_form_val_disp_during_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "form_val_disp" WITH <>, "during" WITH &&);

comment on constraint prescriptions_form_val_disp_during_contradiction on "mimiciv_hosp@V@UHF"."prescriptions_form_val_disp_during" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_dose_unit_rx_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_dose_unit_rx_during"
  add constraint prescriptions_dose_unit_rx_during_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "dose_unit_rx" WITH <>, "during" WITH &&);

comment on constraint prescriptions_dose_unit_rx_during_contradiction on "mimiciv_hosp@V@UHF"."prescriptions_dose_unit_rx_during" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_poe_seq_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_poe_seq_during"
  add constraint prescriptions_poe_seq_during_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "poe_seq" WITH <>, "during" WITH &&);

comment on constraint prescriptions_poe_seq_during_contradiction on "mimiciv_hosp@V@UHF"."prescriptions_poe_seq_during" is 'Check contradiction constraint';

-- No circumlocution constraint for patients_dod_during
alter table "mimiciv_hosp@V@UHF"."patients_dod_during"
  add constraint patients_dod_during_circumlocution
  exclude using gist("subject_id" WITH = , "dod" WITH =,"during" WITH -|-);

 comment on constraint patients_dod_during_circumlocution on "mimiciv_hosp@V@UHF"."patients_dod_during" is 'Check circumlocution constraint for patients_dod_during';

-- No circumlocution constraint for patients_gender_during
alter table "mimiciv_hosp@V@UHF"."patients_gender_during"
  add constraint patients_gender_during_circumlocution
  exclude using gist("subject_id" WITH = , "gender" WITH =,"during" WITH -|-);

 comment on constraint patients_gender_during_circumlocution on "mimiciv_hosp@V@UHF"."patients_gender_during" is 'Check circumlocution constraint for patients_gender_during';

-- No circumlocution constraint for patients_anchor_year_during
alter table "mimiciv_hosp@V@UHF"."patients_anchor_year_during"
  add constraint patients_anchor_year_during_circumlocution
  exclude using gist("subject_id" WITH = , "anchor_year" WITH =,"during" WITH -|-);

 comment on constraint patients_anchor_year_during_circumlocution on "mimiciv_hosp@V@UHF"."patients_anchor_year_during" is 'Check circumlocution constraint for patients_anchor_year_during';

-- No circumlocution constraint for patients_anchor_year_group_during
alter table "mimiciv_hosp@V@UHF"."patients_anchor_year_group_during"
  add constraint patients_anchor_year_group_during_circumlocution
  exclude using gist("subject_id" WITH = , "anchor_year_group" WITH =,"during" WITH -|-);

 comment on constraint patients_anchor_year_group_during_circumlocution on "mimiciv_hosp@V@UHF"."patients_anchor_year_group_during" is 'Check circumlocution constraint for patients_anchor_year_group_during';

-- No circumlocution constraint for patients_history
alter table "mimiciv_hosp@V@UHF"."patients_history"
  add constraint patients_history_circumlocution
  exclude using gist("subject_id" WITH = ,"valid_time" WITH -|-);

 comment on constraint patients_history_circumlocution on "mimiciv_hosp@V@UHF"."patients_history" is 'Check circumlocution constraint for patients_history';

-- No circumlocution constraint for patients_anchor_age_during
alter table "mimiciv_hosp@V@UHF"."patients_anchor_age_during"
  add constraint patients_anchor_age_during_circumlocution
  exclude using gist("subject_id" WITH = , "anchor_age" WITH =,"during" WITH -|-);

 comment on constraint patients_anchor_age_during_circumlocution on "mimiciv_hosp@V@UHF"."patients_anchor_age_during" is 'Check circumlocution constraint for patients_anchor_age_during';

-- No circumlocution constraint for admissions_language_during
alter table "mimiciv_hosp@V@UHF"."admissions_language_during"
  add constraint admissions_language_during_circumlocution
  exclude using gist("hadm_id" WITH = , "language" WITH =,"during" WITH -|-);

 comment on constraint admissions_language_during_circumlocution on "mimiciv_hosp@V@UHF"."admissions_language_during" is 'Check circumlocution constraint for admissions_language_during';

-- No circumlocution constraint for admissions_race_during
alter table "mimiciv_hosp@V@UHF"."admissions_race_during"
  add constraint admissions_race_during_circumlocution
  exclude using gist("hadm_id" WITH = , "race" WITH =,"during" WITH -|-);

 comment on constraint admissions_race_during_circumlocution on "mimiciv_hosp@V@UHF"."admissions_race_during" is 'Check circumlocution constraint for admissions_race_during';

-- No circumlocution constraint for admissions_edouttime_during
alter table "mimiciv_hosp@V@UHF"."admissions_edouttime_during"
  add constraint admissions_edouttime_during_circumlocution
  exclude using gist("hadm_id" WITH = , "edouttime" WITH =,"during" WITH -|-);

 comment on constraint admissions_edouttime_during_circumlocution on "mimiciv_hosp@V@UHF"."admissions_edouttime_during" is 'Check circumlocution constraint for admissions_edouttime_during';

-- No circumlocution constraint for admissions_deathtime_during
alter table "mimiciv_hosp@V@UHF"."admissions_deathtime_during"
  add constraint admissions_deathtime_during_circumlocution
  exclude using gist("hadm_id" WITH = , "deathtime" WITH =,"during" WITH -|-);

 comment on constraint admissions_deathtime_during_circumlocution on "mimiciv_hosp@V@UHF"."admissions_deathtime_during" is 'Check circumlocution constraint for admissions_deathtime_during';

-- No circumlocution constraint for admissions_admission_type_during
alter table "mimiciv_hosp@V@UHF"."admissions_admission_type_during"
  add constraint admissions_admission_type_during_circumlocution
  exclude using gist("hadm_id" WITH = , "admission_type" WITH =,"during" WITH -|-);

 comment on constraint admissions_admission_type_during_circumlocution on "mimiciv_hosp@V@UHF"."admissions_admission_type_during" is 'Check circumlocution constraint for admissions_admission_type_during';

-- No circumlocution constraint for admissions_marital_status_during
alter table "mimiciv_hosp@V@UHF"."admissions_marital_status_during"
  add constraint admissions_marital_status_during_circumlocution
  exclude using gist("hadm_id" WITH = , "marital_status" WITH =,"during" WITH -|-);

 comment on constraint admissions_marital_status_during_circumlocution on "mimiciv_hosp@V@UHF"."admissions_marital_status_during" is 'Check circumlocution constraint for admissions_marital_status_during';

-- No circumlocution constraint for admissions_hospital_expire_flag_during
alter table "mimiciv_hosp@V@UHF"."admissions_hospital_expire_flag_during"
  add constraint admissions_hospital_expire_flag_during_circumlocution
  exclude using gist("hadm_id" WITH = , "hospital_expire_flag" WITH =,"during" WITH -|-);

 comment on constraint admissions_hospital_expire_flag_during_circumlocution on "mimiciv_hosp@V@UHF"."admissions_hospital_expire_flag_during" is 'Check circumlocution constraint for admissions_hospital_expire_flag_during';

-- No circumlocution constraint for admissions_insurance_during
alter table "mimiciv_hosp@V@UHF"."admissions_insurance_during"
  add constraint admissions_insurance_during_circumlocution
  exclude using gist("hadm_id" WITH = , "insurance" WITH =,"during" WITH -|-);

 comment on constraint admissions_insurance_during_circumlocution on "mimiciv_hosp@V@UHF"."admissions_insurance_during" is 'Check circumlocution constraint for admissions_insurance_during';

-- No circumlocution constraint for admissions_discharge_location_during
alter table "mimiciv_hosp@V@UHF"."admissions_discharge_location_during"
  add constraint admissions_discharge_location_during_circumlocution
  exclude using gist("hadm_id" WITH = , "discharge_location" WITH =,"during" WITH -|-);

 comment on constraint admissions_discharge_location_during_circumlocution on "mimiciv_hosp@V@UHF"."admissions_discharge_location_during" is 'Check circumlocution constraint for admissions_discharge_location_during';

-- No circumlocution constraint for admissions_subject_id_during
alter table "mimiciv_hosp@V@UHF"."admissions_subject_id_during"
  add constraint admissions_subject_id_during_circumlocution
  exclude using gist("hadm_id" WITH = , "subject_id" WITH =,"during" WITH -|-);

 comment on constraint admissions_subject_id_during_circumlocution on "mimiciv_hosp@V@UHF"."admissions_subject_id_during" is 'Check circumlocution constraint for admissions_subject_id_during';

-- No circumlocution constraint for admissions_admission_location_during
alter table "mimiciv_hosp@V@UHF"."admissions_admission_location_during"
  add constraint admissions_admission_location_during_circumlocution
  exclude using gist("hadm_id" WITH = , "admission_location" WITH =,"during" WITH -|-);

 comment on constraint admissions_admission_location_during_circumlocution on "mimiciv_hosp@V@UHF"."admissions_admission_location_during" is 'Check circumlocution constraint for admissions_admission_location_during';

-- No circumlocution constraint for admissions_history
alter table "mimiciv_hosp@V@UHF"."admissions_history"
  add constraint admissions_history_circumlocution
  exclude using gist("hadm_id" WITH = ,"valid_time" WITH -|-);

 comment on constraint admissions_history_circumlocution on "mimiciv_hosp@V@UHF"."admissions_history" is 'Check circumlocution constraint for admissions_history';

-- No circumlocution constraint for admissions_admit_provider_id_during
alter table "mimiciv_hosp@V@UHF"."admissions_admit_provider_id_during"
  add constraint admissions_admit_provider_id_during_circumlocution
  exclude using gist("hadm_id" WITH = , "admit_provider_id" WITH =,"during" WITH -|-);

 comment on constraint admissions_admit_provider_id_during_circumlocution on "mimiciv_hosp@V@UHF"."admissions_admit_provider_id_during" is 'Check circumlocution constraint for admissions_admit_provider_id_during';

-- No circumlocution constraint for admissions_edregtime_during
alter table "mimiciv_hosp@V@UHF"."admissions_edregtime_during"
  add constraint admissions_edregtime_during_circumlocution
  exclude using gist("hadm_id" WITH = , "edregtime" WITH =,"during" WITH -|-);

 comment on constraint admissions_edregtime_during_circumlocution on "mimiciv_hosp@V@UHF"."admissions_edregtime_during" is 'Check circumlocution constraint for admissions_edregtime_during';

-- No circumlocution constraint for admissions_dischtime_during
alter table "mimiciv_hosp@V@UHF"."admissions_dischtime_during"
  add constraint admissions_dischtime_during_circumlocution
  exclude using gist("hadm_id" WITH = , "dischtime" WITH =,"during" WITH -|-);

 comment on constraint admissions_dischtime_during_circumlocution on "mimiciv_hosp@V@UHF"."admissions_dischtime_during" is 'Check circumlocution constraint for admissions_dischtime_during';

-- No circumlocution constraint for admissions_admittime_during
alter table "mimiciv_hosp@V@UHF"."admissions_admittime_during"
  add constraint admissions_admittime_during_circumlocution
  exclude using gist("hadm_id" WITH = , "admittime" WITH =,"during" WITH -|-);

 comment on constraint admissions_admittime_during_circumlocution on "mimiciv_hosp@V@UHF"."admissions_admittime_during" is 'Check circumlocution constraint for admissions_admittime_during';

-- No circumlocution constraint for transfers_eventtype_during
alter table "mimiciv_hosp@V@UHF"."transfers_eventtype_during"
  add constraint transfers_eventtype_during_circumlocution
  exclude using gist("transfer_id" WITH = , "eventtype" WITH =,"during" WITH -|-);

 comment on constraint transfers_eventtype_during_circumlocution on "mimiciv_hosp@V@UHF"."transfers_eventtype_during" is 'Check circumlocution constraint for transfers_eventtype_during';

-- No circumlocution constraint for transfers_history
alter table "mimiciv_hosp@V@UHF"."transfers_history"
  add constraint transfers_history_circumlocution
  exclude using gist("transfer_id" WITH = ,"valid_time" WITH -|-);

 comment on constraint transfers_history_circumlocution on "mimiciv_hosp@V@UHF"."transfers_history" is 'Check circumlocution constraint for transfers_history';

-- No circumlocution constraint for transfers_subject_id_during
alter table "mimiciv_hosp@V@UHF"."transfers_subject_id_during"
  add constraint transfers_subject_id_during_circumlocution
  exclude using gist("transfer_id" WITH = , "subject_id" WITH =,"during" WITH -|-);

 comment on constraint transfers_subject_id_during_circumlocution on "mimiciv_hosp@V@UHF"."transfers_subject_id_during" is 'Check circumlocution constraint for transfers_subject_id_during';

-- No circumlocution constraint for transfers_hadm_id_during
alter table "mimiciv_hosp@V@UHF"."transfers_hadm_id_during"
  add constraint transfers_hadm_id_during_circumlocution
  exclude using gist("transfer_id" WITH = , "hadm_id" WITH =,"during" WITH -|-);

 comment on constraint transfers_hadm_id_during_circumlocution on "mimiciv_hosp@V@UHF"."transfers_hadm_id_during" is 'Check circumlocution constraint for transfers_hadm_id_during';

-- No circumlocution constraint for transfers_intime_during
alter table "mimiciv_hosp@V@UHF"."transfers_intime_during"
  add constraint transfers_intime_during_circumlocution
  exclude using gist("transfer_id" WITH = , "intime" WITH =,"during" WITH -|-);

 comment on constraint transfers_intime_during_circumlocution on "mimiciv_hosp@V@UHF"."transfers_intime_during" is 'Check circumlocution constraint for transfers_intime_during';

-- No circumlocution constraint for transfers_careunit_during
alter table "mimiciv_hosp@V@UHF"."transfers_careunit_during"
  add constraint transfers_careunit_during_circumlocution
  exclude using gist("transfer_id" WITH = , "careunit" WITH =,"during" WITH -|-);

 comment on constraint transfers_careunit_during_circumlocution on "mimiciv_hosp@V@UHF"."transfers_careunit_during" is 'Check circumlocution constraint for transfers_careunit_during';

-- No circumlocution constraint for transfers_outtime_during
alter table "mimiciv_hosp@V@UHF"."transfers_outtime_during"
  add constraint transfers_outtime_during_circumlocution
  exclude using gist("transfer_id" WITH = , "outtime" WITH =,"during" WITH -|-);

 comment on constraint transfers_outtime_during_circumlocution on "mimiciv_hosp@V@UHF"."transfers_outtime_during" is 'Check circumlocution constraint for transfers_outtime_during';

-- No circumlocution constraint for prescriptions_doses_per_24_hrs_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_doses_per_24_hrs_during"
  add constraint prescriptions_doses_per_24_hrs_during_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "doses_per_24_hrs" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_doses_per_24_hrs_during_circumlocution on "mimiciv_hosp@V@UHF"."prescriptions_doses_per_24_hrs_during" is 'Check circumlocution constraint for prescriptions_doses_per_24_hrs_during';

-- No circumlocution constraint for prescriptions_form_unit_disp_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_form_unit_disp_during"
  add constraint prescriptions_form_unit_disp_during_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "form_unit_disp" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_form_unit_disp_during_circumlocution on "mimiciv_hosp@V@UHF"."prescriptions_form_unit_disp_during" is 'Check circumlocution constraint for prescriptions_form_unit_disp_during';

-- No circumlocution constraint for prescriptions_dose_val_rx_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_dose_val_rx_during"
  add constraint prescriptions_dose_val_rx_during_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "dose_val_rx" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_dose_val_rx_during_circumlocution on "mimiciv_hosp@V@UHF"."prescriptions_dose_val_rx_during" is 'Check circumlocution constraint for prescriptions_dose_val_rx_during';

-- No circumlocution constraint for prescriptions_order_provider_id_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_order_provider_id_during"
  add constraint prescriptions_order_provider_id_during_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "order_provider_id" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_order_provider_id_during_circumlocution on "mimiciv_hosp@V@UHF"."prescriptions_order_provider_id_during" is 'Check circumlocution constraint for prescriptions_order_provider_id_during';

-- No circumlocution constraint for prescriptions_formulary_drug_cd_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_formulary_drug_cd_during"
  add constraint prescriptions_formulary_drug_cd_during_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "formulary_drug_cd" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_formulary_drug_cd_during_circumlocution on "mimiciv_hosp@V@UHF"."prescriptions_formulary_drug_cd_during" is 'Check circumlocution constraint for prescriptions_formulary_drug_cd_during';

-- No circumlocution constraint for prescriptions_route_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_route_during"
  add constraint prescriptions_route_during_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "route" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_route_during_circumlocution on "mimiciv_hosp@V@UHF"."prescriptions_route_during" is 'Check circumlocution constraint for prescriptions_route_during';

-- No circumlocution constraint for prescriptions_starttime_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_starttime_during"
  add constraint prescriptions_starttime_during_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "starttime" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_starttime_during_circumlocution on "mimiciv_hosp@V@UHF"."prescriptions_starttime_during" is 'Check circumlocution constraint for prescriptions_starttime_during';

-- No circumlocution constraint for prescriptions_form_rx_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_form_rx_during"
  add constraint prescriptions_form_rx_during_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "form_rx" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_form_rx_during_circumlocution on "mimiciv_hosp@V@UHF"."prescriptions_form_rx_during" is 'Check circumlocution constraint for prescriptions_form_rx_during';

-- No circumlocution constraint for prescriptions_subject_id_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_subject_id_during"
  add constraint prescriptions_subject_id_during_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "subject_id" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_subject_id_during_circumlocution on "mimiciv_hosp@V@UHF"."prescriptions_subject_id_during" is 'Check circumlocution constraint for prescriptions_subject_id_during';

-- No circumlocution constraint for prescriptions_hadm_id_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_hadm_id_during"
  add constraint prescriptions_hadm_id_during_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "hadm_id" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_hadm_id_during_circumlocution on "mimiciv_hosp@V@UHF"."prescriptions_hadm_id_during" is 'Check circumlocution constraint for prescriptions_hadm_id_during';

-- No circumlocution constraint for prescriptions_ndc_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_ndc_during"
  add constraint prescriptions_ndc_during_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "ndc" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_ndc_during_circumlocution on "mimiciv_hosp@V@UHF"."prescriptions_ndc_during" is 'Check circumlocution constraint for prescriptions_ndc_during';

-- No circumlocution constraint for prescriptions_gsn_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_gsn_during"
  add constraint prescriptions_gsn_during_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "gsn" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_gsn_during_circumlocution on "mimiciv_hosp@V@UHF"."prescriptions_gsn_during" is 'Check circumlocution constraint for prescriptions_gsn_during';

-- No circumlocution constraint for prescriptions_prod_strength_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_prod_strength_during"
  add constraint prescriptions_prod_strength_during_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "prod_strength" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_prod_strength_during_circumlocution on "mimiciv_hosp@V@UHF"."prescriptions_prod_strength_during" is 'Check circumlocution constraint for prescriptions_prod_strength_during';

-- No circumlocution constraint for prescriptions_poe_id_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_poe_id_during"
  add constraint prescriptions_poe_id_during_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "poe_id" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_poe_id_during_circumlocution on "mimiciv_hosp@V@UHF"."prescriptions_poe_id_during" is 'Check circumlocution constraint for prescriptions_poe_id_during';

-- No circumlocution constraint for prescriptions_stoptime_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_stoptime_during"
  add constraint prescriptions_stoptime_during_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "stoptime" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_stoptime_during_circumlocution on "mimiciv_hosp@V@UHF"."prescriptions_stoptime_during" is 'Check circumlocution constraint for prescriptions_stoptime_during';

-- No circumlocution constraint for prescriptions_form_val_disp_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_form_val_disp_during"
  add constraint prescriptions_form_val_disp_during_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "form_val_disp" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_form_val_disp_during_circumlocution on "mimiciv_hosp@V@UHF"."prescriptions_form_val_disp_during" is 'Check circumlocution constraint for prescriptions_form_val_disp_during';

-- No circumlocution constraint for prescriptions_dose_unit_rx_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_dose_unit_rx_during"
  add constraint prescriptions_dose_unit_rx_during_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "dose_unit_rx" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_dose_unit_rx_during_circumlocution on "mimiciv_hosp@V@UHF"."prescriptions_dose_unit_rx_during" is 'Check circumlocution constraint for prescriptions_dose_unit_rx_during';

-- No circumlocution constraint for prescriptions_history
alter table "mimiciv_hosp@V@UHF"."prescriptions_history"
  add constraint prescriptions_history_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = ,"valid_time" WITH -|-);

 comment on constraint prescriptions_history_circumlocution on "mimiciv_hosp@V@UHF"."prescriptions_history" is 'Check circumlocution constraint for prescriptions_history';

-- No circumlocution constraint for prescriptions_poe_seq_during
alter table "mimiciv_hosp@V@UHF"."prescriptions_poe_seq_during"
  add constraint prescriptions_poe_seq_during_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "poe_seq" WITH =,"during" WITH -|-);

 comment on constraint prescriptions_poe_seq_during_circumlocution on "mimiciv_hosp@V@UHF"."prescriptions_poe_seq_during" is 'Check circumlocution constraint for prescriptions_poe_seq_during';

