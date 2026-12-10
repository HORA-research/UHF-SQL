/*
-- =========================================================================== A
Schema     : mimiciv_hosp@T@UHF
Creation   : 20261208-0045
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : PostgreSQL 17
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Create temporal constraints
-- =========================================================================== A
*/

-- No redundancy constraint for patients_anchor_year_lifespan
alter table "mimiciv_hosp@T@UHF"."patients_anchor_year_lifespan"
  add constraint patients_anchor_year_lifespan_redundancy
  exclude using gist("subject_id" WITH =, "anchor_year" WITH =,"lifespan" WITH &&);

comment on constraint patients_anchor_year_lifespan_redundancy on "mimiciv_hosp@T@UHF"."patients_anchor_year_lifespan" is 'Check redundancy constraint for patients_anchor_year_lifespan';

-- No redundancy constraint for patients_dod_lifespan
alter table "mimiciv_hosp@T@UHF"."patients_dod_lifespan"
  add constraint patients_dod_lifespan_redundancy
  exclude using gist("subject_id" WITH =, "dod" WITH =,"lifespan" WITH &&);

comment on constraint patients_dod_lifespan_redundancy on "mimiciv_hosp@T@UHF"."patients_dod_lifespan" is 'Check redundancy constraint for patients_dod_lifespan';

-- No redundancy constraint for patients_anchor_year_group_lifespan
alter table "mimiciv_hosp@T@UHF"."patients_anchor_year_group_lifespan"
  add constraint patients_anchor_year_group_lifespan_redundancy
  exclude using gist("subject_id" WITH =, "anchor_year_group" WITH =,"lifespan" WITH &&);

comment on constraint patients_anchor_year_group_lifespan_redundancy on "mimiciv_hosp@T@UHF"."patients_anchor_year_group_lifespan" is 'Check redundancy constraint for patients_anchor_year_group_lifespan';

-- No redundancy constraint for patients_gender_lifespan
alter table "mimiciv_hosp@T@UHF"."patients_gender_lifespan"
  add constraint patients_gender_lifespan_redundancy
  exclude using gist("subject_id" WITH =, "gender" WITH =,"lifespan" WITH &&);

comment on constraint patients_gender_lifespan_redundancy on "mimiciv_hosp@T@UHF"."patients_gender_lifespan" is 'Check redundancy constraint for patients_gender_lifespan';

-- No redundancy constraint for patients_anchor_age_lifespan
alter table "mimiciv_hosp@T@UHF"."patients_anchor_age_lifespan"
  add constraint patients_anchor_age_lifespan_redundancy
  exclude using gist("subject_id" WITH =, "anchor_age" WITH =,"lifespan" WITH &&);

comment on constraint patients_anchor_age_lifespan_redundancy on "mimiciv_hosp@T@UHF"."patients_anchor_age_lifespan" is 'Check redundancy constraint for patients_anchor_age_lifespan';

-- No redundancy constraint for patients_lifespan
alter table "mimiciv_hosp@T@UHF"."patients_lifespan"
  add constraint patients_lifespan_redundancy
  exclude using gist("subject_id" WITH =,"lifespan" WITH &&);

comment on constraint patients_lifespan_redundancy on "mimiciv_hosp@T@UHF"."patients_lifespan" is 'Check redundancy constraint for patients_lifespan';

-- No redundancy constraint for admissions_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_lifespan"
  add constraint admissions_lifespan_redundancy
  exclude using gist("hadm_id" WITH =,"lifespan" WITH &&);

comment on constraint admissions_lifespan_redundancy on "mimiciv_hosp@T@UHF"."admissions_lifespan" is 'Check redundancy constraint for admissions_lifespan';

-- No redundancy constraint for admissions_subject_id_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_subject_id_lifespan"
  add constraint admissions_subject_id_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "subject_id" WITH =,"lifespan" WITH &&);

comment on constraint admissions_subject_id_lifespan_redundancy on "mimiciv_hosp@T@UHF"."admissions_subject_id_lifespan" is 'Check redundancy constraint for admissions_subject_id_lifespan';

-- No redundancy constraint for admissions_admission_location_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_admission_location_lifespan"
  add constraint admissions_admission_location_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "admission_location" WITH =,"lifespan" WITH &&);

comment on constraint admissions_admission_location_lifespan_redundancy on "mimiciv_hosp@T@UHF"."admissions_admission_location_lifespan" is 'Check redundancy constraint for admissions_admission_location_lifespan';

-- No redundancy constraint for admissions_edregtime_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_edregtime_lifespan"
  add constraint admissions_edregtime_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "edregtime" WITH =,"lifespan" WITH &&);

comment on constraint admissions_edregtime_lifespan_redundancy on "mimiciv_hosp@T@UHF"."admissions_edregtime_lifespan" is 'Check redundancy constraint for admissions_edregtime_lifespan';

-- No redundancy constraint for admissions_admittime_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_admittime_lifespan"
  add constraint admissions_admittime_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "admittime" WITH =,"lifespan" WITH &&);

comment on constraint admissions_admittime_lifespan_redundancy on "mimiciv_hosp@T@UHF"."admissions_admittime_lifespan" is 'Check redundancy constraint for admissions_admittime_lifespan';

-- No redundancy constraint for admissions_insurance_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_insurance_lifespan"
  add constraint admissions_insurance_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "insurance" WITH =,"lifespan" WITH &&);

comment on constraint admissions_insurance_lifespan_redundancy on "mimiciv_hosp@T@UHF"."admissions_insurance_lifespan" is 'Check redundancy constraint for admissions_insurance_lifespan';

-- No redundancy constraint for admissions_dischtime_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_dischtime_lifespan"
  add constraint admissions_dischtime_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "dischtime" WITH =,"lifespan" WITH &&);

comment on constraint admissions_dischtime_lifespan_redundancy on "mimiciv_hosp@T@UHF"."admissions_dischtime_lifespan" is 'Check redundancy constraint for admissions_dischtime_lifespan';

-- No redundancy constraint for admissions_language_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_language_lifespan"
  add constraint admissions_language_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "language" WITH =,"lifespan" WITH &&);

comment on constraint admissions_language_lifespan_redundancy on "mimiciv_hosp@T@UHF"."admissions_language_lifespan" is 'Check redundancy constraint for admissions_language_lifespan';

-- No redundancy constraint for admissions_race_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_race_lifespan"
  add constraint admissions_race_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "race" WITH =,"lifespan" WITH &&);

comment on constraint admissions_race_lifespan_redundancy on "mimiciv_hosp@T@UHF"."admissions_race_lifespan" is 'Check redundancy constraint for admissions_race_lifespan';

-- No redundancy constraint for admissions_admission_type_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_admission_type_lifespan"
  add constraint admissions_admission_type_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "admission_type" WITH =,"lifespan" WITH &&);

comment on constraint admissions_admission_type_lifespan_redundancy on "mimiciv_hosp@T@UHF"."admissions_admission_type_lifespan" is 'Check redundancy constraint for admissions_admission_type_lifespan';

-- No redundancy constraint for admissions_discharge_location_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_discharge_location_lifespan"
  add constraint admissions_discharge_location_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "discharge_location" WITH =,"lifespan" WITH &&);

comment on constraint admissions_discharge_location_lifespan_redundancy on "mimiciv_hosp@T@UHF"."admissions_discharge_location_lifespan" is 'Check redundancy constraint for admissions_discharge_location_lifespan';

-- No redundancy constraint for admissions_marital_status_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_marital_status_lifespan"
  add constraint admissions_marital_status_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "marital_status" WITH =,"lifespan" WITH &&);

comment on constraint admissions_marital_status_lifespan_redundancy on "mimiciv_hosp@T@UHF"."admissions_marital_status_lifespan" is 'Check redundancy constraint for admissions_marital_status_lifespan';

-- No redundancy constraint for admissions_hospital_expire_flag_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_hospital_expire_flag_lifespan"
  add constraint admissions_hospital_expire_flag_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "hospital_expire_flag" WITH =,"lifespan" WITH &&);

comment on constraint admissions_hospital_expire_flag_lifespan_redundancy on "mimiciv_hosp@T@UHF"."admissions_hospital_expire_flag_lifespan" is 'Check redundancy constraint for admissions_hospital_expire_flag_lifespan';

-- No redundancy constraint for admissions_edouttime_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_edouttime_lifespan"
  add constraint admissions_edouttime_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "edouttime" WITH =,"lifespan" WITH &&);

comment on constraint admissions_edouttime_lifespan_redundancy on "mimiciv_hosp@T@UHF"."admissions_edouttime_lifespan" is 'Check redundancy constraint for admissions_edouttime_lifespan';

-- No redundancy constraint for admissions_deathtime_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_deathtime_lifespan"
  add constraint admissions_deathtime_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "deathtime" WITH =,"lifespan" WITH &&);

comment on constraint admissions_deathtime_lifespan_redundancy on "mimiciv_hosp@T@UHF"."admissions_deathtime_lifespan" is 'Check redundancy constraint for admissions_deathtime_lifespan';

-- No redundancy constraint for admissions_admit_provider_id_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_admit_provider_id_lifespan"
  add constraint admissions_admit_provider_id_lifespan_redundancy
  exclude using gist("hadm_id" WITH =, "admit_provider_id" WITH =,"lifespan" WITH &&);

comment on constraint admissions_admit_provider_id_lifespan_redundancy on "mimiciv_hosp@T@UHF"."admissions_admit_provider_id_lifespan" is 'Check redundancy constraint for admissions_admit_provider_id_lifespan';

-- No redundancy constraint for transfers_lifespan
alter table "mimiciv_hosp@T@UHF"."transfers_lifespan"
  add constraint transfers_lifespan_redundancy
  exclude using gist("transfer_id" WITH =,"lifespan" WITH &&);

comment on constraint transfers_lifespan_redundancy on "mimiciv_hosp@T@UHF"."transfers_lifespan" is 'Check redundancy constraint for transfers_lifespan';

-- No redundancy constraint for transfers_intime_lifespan
alter table "mimiciv_hosp@T@UHF"."transfers_intime_lifespan"
  add constraint transfers_intime_lifespan_redundancy
  exclude using gist("transfer_id" WITH =, "intime" WITH =,"lifespan" WITH &&);

comment on constraint transfers_intime_lifespan_redundancy on "mimiciv_hosp@T@UHF"."transfers_intime_lifespan" is 'Check redundancy constraint for transfers_intime_lifespan';

-- No redundancy constraint for transfers_eventtype_lifespan
alter table "mimiciv_hosp@T@UHF"."transfers_eventtype_lifespan"
  add constraint transfers_eventtype_lifespan_redundancy
  exclude using gist("transfer_id" WITH =, "eventtype" WITH =,"lifespan" WITH &&);

comment on constraint transfers_eventtype_lifespan_redundancy on "mimiciv_hosp@T@UHF"."transfers_eventtype_lifespan" is 'Check redundancy constraint for transfers_eventtype_lifespan';

-- No redundancy constraint for transfers_careunit_lifespan
alter table "mimiciv_hosp@T@UHF"."transfers_careunit_lifespan"
  add constraint transfers_careunit_lifespan_redundancy
  exclude using gist("transfer_id" WITH =, "careunit" WITH =,"lifespan" WITH &&);

comment on constraint transfers_careunit_lifespan_redundancy on "mimiciv_hosp@T@UHF"."transfers_careunit_lifespan" is 'Check redundancy constraint for transfers_careunit_lifespan';

-- No redundancy constraint for transfers_hadm_id_lifespan
alter table "mimiciv_hosp@T@UHF"."transfers_hadm_id_lifespan"
  add constraint transfers_hadm_id_lifespan_redundancy
  exclude using gist("transfer_id" WITH =, "hadm_id" WITH =,"lifespan" WITH &&);

comment on constraint transfers_hadm_id_lifespan_redundancy on "mimiciv_hosp@T@UHF"."transfers_hadm_id_lifespan" is 'Check redundancy constraint for transfers_hadm_id_lifespan';

-- No redundancy constraint for transfers_outtime_lifespan
alter table "mimiciv_hosp@T@UHF"."transfers_outtime_lifespan"
  add constraint transfers_outtime_lifespan_redundancy
  exclude using gist("transfer_id" WITH =, "outtime" WITH =,"lifespan" WITH &&);

comment on constraint transfers_outtime_lifespan_redundancy on "mimiciv_hosp@T@UHF"."transfers_outtime_lifespan" is 'Check redundancy constraint for transfers_outtime_lifespan';

-- No redundancy constraint for transfers_subject_id_lifespan
alter table "mimiciv_hosp@T@UHF"."transfers_subject_id_lifespan"
  add constraint transfers_subject_id_lifespan_redundancy
  exclude using gist("transfer_id" WITH =, "subject_id" WITH =,"lifespan" WITH &&);

comment on constraint transfers_subject_id_lifespan_redundancy on "mimiciv_hosp@T@UHF"."transfers_subject_id_lifespan" is 'Check redundancy constraint for transfers_subject_id_lifespan';

-- No redundancy constraint for prescriptions_hadm_id_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_hadm_id_lifespan"
  add constraint prescriptions_hadm_id_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "hadm_id" WITH =,"lifespan" WITH &&);

comment on constraint prescriptions_hadm_id_lifespan_redundancy on "mimiciv_hosp@T@UHF"."prescriptions_hadm_id_lifespan" is 'Check redundancy constraint for prescriptions_hadm_id_lifespan';

-- No redundancy constraint for prescriptions_ndc_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_ndc_lifespan"
  add constraint prescriptions_ndc_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "ndc" WITH =,"lifespan" WITH &&);

comment on constraint prescriptions_ndc_lifespan_redundancy on "mimiciv_hosp@T@UHF"."prescriptions_ndc_lifespan" is 'Check redundancy constraint for prescriptions_ndc_lifespan';

-- No redundancy constraint for prescriptions_poe_id_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_poe_id_lifespan"
  add constraint prescriptions_poe_id_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "poe_id" WITH =,"lifespan" WITH &&);

comment on constraint prescriptions_poe_id_lifespan_redundancy on "mimiciv_hosp@T@UHF"."prescriptions_poe_id_lifespan" is 'Check redundancy constraint for prescriptions_poe_id_lifespan';

-- No redundancy constraint for prescriptions_gsn_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_gsn_lifespan"
  add constraint prescriptions_gsn_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "gsn" WITH =,"lifespan" WITH &&);

comment on constraint prescriptions_gsn_lifespan_redundancy on "mimiciv_hosp@T@UHF"."prescriptions_gsn_lifespan" is 'Check redundancy constraint for prescriptions_gsn_lifespan';

-- No redundancy constraint for prescriptions_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_lifespan"
  add constraint prescriptions_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =,"lifespan" WITH &&);

comment on constraint prescriptions_lifespan_redundancy on "mimiciv_hosp@T@UHF"."prescriptions_lifespan" is 'Check redundancy constraint for prescriptions_lifespan';

-- No redundancy constraint for prescriptions_dose_unit_rx_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_dose_unit_rx_lifespan"
  add constraint prescriptions_dose_unit_rx_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "dose_unit_rx" WITH =,"lifespan" WITH &&);

comment on constraint prescriptions_dose_unit_rx_lifespan_redundancy on "mimiciv_hosp@T@UHF"."prescriptions_dose_unit_rx_lifespan" is 'Check redundancy constraint for prescriptions_dose_unit_rx_lifespan';

-- No redundancy constraint for prescriptions_subject_id_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_subject_id_lifespan"
  add constraint prescriptions_subject_id_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "subject_id" WITH =,"lifespan" WITH &&);

comment on constraint prescriptions_subject_id_lifespan_redundancy on "mimiciv_hosp@T@UHF"."prescriptions_subject_id_lifespan" is 'Check redundancy constraint for prescriptions_subject_id_lifespan';

-- No redundancy constraint for prescriptions_stoptime_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_stoptime_lifespan"
  add constraint prescriptions_stoptime_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "stoptime" WITH =,"lifespan" WITH &&);

comment on constraint prescriptions_stoptime_lifespan_redundancy on "mimiciv_hosp@T@UHF"."prescriptions_stoptime_lifespan" is 'Check redundancy constraint for prescriptions_stoptime_lifespan';

-- No redundancy constraint for prescriptions_form_val_disp_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_form_val_disp_lifespan"
  add constraint prescriptions_form_val_disp_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "form_val_disp" WITH =,"lifespan" WITH &&);

comment on constraint prescriptions_form_val_disp_lifespan_redundancy on "mimiciv_hosp@T@UHF"."prescriptions_form_val_disp_lifespan" is 'Check redundancy constraint for prescriptions_form_val_disp_lifespan';

-- No redundancy constraint for prescriptions_poe_seq_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_poe_seq_lifespan"
  add constraint prescriptions_poe_seq_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "poe_seq" WITH =,"lifespan" WITH &&);

comment on constraint prescriptions_poe_seq_lifespan_redundancy on "mimiciv_hosp@T@UHF"."prescriptions_poe_seq_lifespan" is 'Check redundancy constraint for prescriptions_poe_seq_lifespan';

-- No redundancy constraint for prescriptions_form_unit_disp_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_form_unit_disp_lifespan"
  add constraint prescriptions_form_unit_disp_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "form_unit_disp" WITH =,"lifespan" WITH &&);

comment on constraint prescriptions_form_unit_disp_lifespan_redundancy on "mimiciv_hosp@T@UHF"."prescriptions_form_unit_disp_lifespan" is 'Check redundancy constraint for prescriptions_form_unit_disp_lifespan';

-- No redundancy constraint for prescriptions_dose_val_rx_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_dose_val_rx_lifespan"
  add constraint prescriptions_dose_val_rx_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "dose_val_rx" WITH =,"lifespan" WITH &&);

comment on constraint prescriptions_dose_val_rx_lifespan_redundancy on "mimiciv_hosp@T@UHF"."prescriptions_dose_val_rx_lifespan" is 'Check redundancy constraint for prescriptions_dose_val_rx_lifespan';

-- No redundancy constraint for prescriptions_doses_per_24_hrs_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_doses_per_24_hrs_lifespan"
  add constraint prescriptions_doses_per_24_hrs_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "doses_per_24_hrs" WITH =,"lifespan" WITH &&);

comment on constraint prescriptions_doses_per_24_hrs_lifespan_redundancy on "mimiciv_hosp@T@UHF"."prescriptions_doses_per_24_hrs_lifespan" is 'Check redundancy constraint for prescriptions_doses_per_24_hrs_lifespan';

-- No redundancy constraint for prescriptions_route_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_route_lifespan"
  add constraint prescriptions_route_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "route" WITH =,"lifespan" WITH &&);

comment on constraint prescriptions_route_lifespan_redundancy on "mimiciv_hosp@T@UHF"."prescriptions_route_lifespan" is 'Check redundancy constraint for prescriptions_route_lifespan';

-- No redundancy constraint for prescriptions_order_provider_id_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_order_provider_id_lifespan"
  add constraint prescriptions_order_provider_id_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "order_provider_id" WITH =,"lifespan" WITH &&);

comment on constraint prescriptions_order_provider_id_lifespan_redundancy on "mimiciv_hosp@T@UHF"."prescriptions_order_provider_id_lifespan" is 'Check redundancy constraint for prescriptions_order_provider_id_lifespan';

-- No redundancy constraint for prescriptions_formulary_drug_cd_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_formulary_drug_cd_lifespan"
  add constraint prescriptions_formulary_drug_cd_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "formulary_drug_cd" WITH =,"lifespan" WITH &&);

comment on constraint prescriptions_formulary_drug_cd_lifespan_redundancy on "mimiciv_hosp@T@UHF"."prescriptions_formulary_drug_cd_lifespan" is 'Check redundancy constraint for prescriptions_formulary_drug_cd_lifespan';

-- No redundancy constraint for prescriptions_prod_strength_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_prod_strength_lifespan"
  add constraint prescriptions_prod_strength_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "prod_strength" WITH =,"lifespan" WITH &&);

comment on constraint prescriptions_prod_strength_lifespan_redundancy on "mimiciv_hosp@T@UHF"."prescriptions_prod_strength_lifespan" is 'Check redundancy constraint for prescriptions_prod_strength_lifespan';

-- No redundancy constraint for prescriptions_form_rx_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_form_rx_lifespan"
  add constraint prescriptions_form_rx_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "form_rx" WITH =,"lifespan" WITH &&);

comment on constraint prescriptions_form_rx_lifespan_redundancy on "mimiciv_hosp@T@UHF"."prescriptions_form_rx_lifespan" is 'Check redundancy constraint for prescriptions_form_rx_lifespan';

-- No redundancy constraint for prescriptions_starttime_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_starttime_lifespan"
  add constraint prescriptions_starttime_lifespan_redundancy
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "starttime" WITH =,"lifespan" WITH &&);

comment on constraint prescriptions_starttime_lifespan_redundancy on "mimiciv_hosp@T@UHF"."prescriptions_starttime_lifespan" is 'Check redundancy constraint for prescriptions_starttime_lifespan';

-- No contradiction constraint for patients_anchor_year_lifespan
alter table "mimiciv_hosp@T@UHF"."patients_anchor_year_lifespan"
  add constraint patients_anchor_year_lifespan_contradiction
exclude using gist("subject_id" WITH =, "anchor_year" WITH <>, "lifespan" WITH &&);

comment on constraint patients_anchor_year_lifespan_contradiction on "mimiciv_hosp@T@UHF"."patients_anchor_year_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for patients_dod_lifespan
alter table "mimiciv_hosp@T@UHF"."patients_dod_lifespan"
  add constraint patients_dod_lifespan_contradiction
exclude using gist("subject_id" WITH =, "dod" WITH <>, "lifespan" WITH &&);

comment on constraint patients_dod_lifespan_contradiction on "mimiciv_hosp@T@UHF"."patients_dod_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for patients_anchor_year_group_lifespan
alter table "mimiciv_hosp@T@UHF"."patients_anchor_year_group_lifespan"
  add constraint patients_anchor_year_group_lifespan_contradiction
exclude using gist("subject_id" WITH =, "anchor_year_group" WITH <>, "lifespan" WITH &&);

comment on constraint patients_anchor_year_group_lifespan_contradiction on "mimiciv_hosp@T@UHF"."patients_anchor_year_group_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for patients_gender_lifespan
alter table "mimiciv_hosp@T@UHF"."patients_gender_lifespan"
  add constraint patients_gender_lifespan_contradiction
exclude using gist("subject_id" WITH =, "gender" WITH <>, "lifespan" WITH &&);

comment on constraint patients_gender_lifespan_contradiction on "mimiciv_hosp@T@UHF"."patients_gender_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for patients_anchor_age_lifespan
alter table "mimiciv_hosp@T@UHF"."patients_anchor_age_lifespan"
  add constraint patients_anchor_age_lifespan_contradiction
exclude using gist("subject_id" WITH =, "anchor_age" WITH <>, "lifespan" WITH &&);

comment on constraint patients_anchor_age_lifespan_contradiction on "mimiciv_hosp@T@UHF"."patients_anchor_age_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_subject_id_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_subject_id_lifespan"
  add constraint admissions_subject_id_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "subject_id" WITH <>, "lifespan" WITH &&);

comment on constraint admissions_subject_id_lifespan_contradiction on "mimiciv_hosp@T@UHF"."admissions_subject_id_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_admission_location_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_admission_location_lifespan"
  add constraint admissions_admission_location_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "admission_location" WITH <>, "lifespan" WITH &&);

comment on constraint admissions_admission_location_lifespan_contradiction on "mimiciv_hosp@T@UHF"."admissions_admission_location_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_edregtime_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_edregtime_lifespan"
  add constraint admissions_edregtime_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "edregtime" WITH <>, "lifespan" WITH &&);

comment on constraint admissions_edregtime_lifespan_contradiction on "mimiciv_hosp@T@UHF"."admissions_edregtime_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_admittime_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_admittime_lifespan"
  add constraint admissions_admittime_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "admittime" WITH <>, "lifespan" WITH &&);

comment on constraint admissions_admittime_lifespan_contradiction on "mimiciv_hosp@T@UHF"."admissions_admittime_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_insurance_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_insurance_lifespan"
  add constraint admissions_insurance_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "insurance" WITH <>, "lifespan" WITH &&);

comment on constraint admissions_insurance_lifespan_contradiction on "mimiciv_hosp@T@UHF"."admissions_insurance_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_dischtime_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_dischtime_lifespan"
  add constraint admissions_dischtime_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "dischtime" WITH <>, "lifespan" WITH &&);

comment on constraint admissions_dischtime_lifespan_contradiction on "mimiciv_hosp@T@UHF"."admissions_dischtime_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_language_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_language_lifespan"
  add constraint admissions_language_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "language" WITH <>, "lifespan" WITH &&);

comment on constraint admissions_language_lifespan_contradiction on "mimiciv_hosp@T@UHF"."admissions_language_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_race_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_race_lifespan"
  add constraint admissions_race_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "race" WITH <>, "lifespan" WITH &&);

comment on constraint admissions_race_lifespan_contradiction on "mimiciv_hosp@T@UHF"."admissions_race_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_admission_type_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_admission_type_lifespan"
  add constraint admissions_admission_type_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "admission_type" WITH <>, "lifespan" WITH &&);

comment on constraint admissions_admission_type_lifespan_contradiction on "mimiciv_hosp@T@UHF"."admissions_admission_type_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_discharge_location_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_discharge_location_lifespan"
  add constraint admissions_discharge_location_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "discharge_location" WITH <>, "lifespan" WITH &&);

comment on constraint admissions_discharge_location_lifespan_contradiction on "mimiciv_hosp@T@UHF"."admissions_discharge_location_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_marital_status_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_marital_status_lifespan"
  add constraint admissions_marital_status_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "marital_status" WITH <>, "lifespan" WITH &&);

comment on constraint admissions_marital_status_lifespan_contradiction on "mimiciv_hosp@T@UHF"."admissions_marital_status_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_hospital_expire_flag_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_hospital_expire_flag_lifespan"
  add constraint admissions_hospital_expire_flag_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "hospital_expire_flag" WITH <>, "lifespan" WITH &&);

comment on constraint admissions_hospital_expire_flag_lifespan_contradiction on "mimiciv_hosp@T@UHF"."admissions_hospital_expire_flag_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_edouttime_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_edouttime_lifespan"
  add constraint admissions_edouttime_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "edouttime" WITH <>, "lifespan" WITH &&);

comment on constraint admissions_edouttime_lifespan_contradiction on "mimiciv_hosp@T@UHF"."admissions_edouttime_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_deathtime_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_deathtime_lifespan"
  add constraint admissions_deathtime_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "deathtime" WITH <>, "lifespan" WITH &&);

comment on constraint admissions_deathtime_lifespan_contradiction on "mimiciv_hosp@T@UHF"."admissions_deathtime_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for admissions_admit_provider_id_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_admit_provider_id_lifespan"
  add constraint admissions_admit_provider_id_lifespan_contradiction
exclude using gist("hadm_id" WITH =, "admit_provider_id" WITH <>, "lifespan" WITH &&);

comment on constraint admissions_admit_provider_id_lifespan_contradiction on "mimiciv_hosp@T@UHF"."admissions_admit_provider_id_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for transfers_intime_lifespan
alter table "mimiciv_hosp@T@UHF"."transfers_intime_lifespan"
  add constraint transfers_intime_lifespan_contradiction
exclude using gist("transfer_id" WITH =, "intime" WITH <>, "lifespan" WITH &&);

comment on constraint transfers_intime_lifespan_contradiction on "mimiciv_hosp@T@UHF"."transfers_intime_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for transfers_eventtype_lifespan
alter table "mimiciv_hosp@T@UHF"."transfers_eventtype_lifespan"
  add constraint transfers_eventtype_lifespan_contradiction
exclude using gist("transfer_id" WITH =, "eventtype" WITH <>, "lifespan" WITH &&);

comment on constraint transfers_eventtype_lifespan_contradiction on "mimiciv_hosp@T@UHF"."transfers_eventtype_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for transfers_careunit_lifespan
alter table "mimiciv_hosp@T@UHF"."transfers_careunit_lifespan"
  add constraint transfers_careunit_lifespan_contradiction
exclude using gist("transfer_id" WITH =, "careunit" WITH <>, "lifespan" WITH &&);

comment on constraint transfers_careunit_lifespan_contradiction on "mimiciv_hosp@T@UHF"."transfers_careunit_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for transfers_hadm_id_lifespan
alter table "mimiciv_hosp@T@UHF"."transfers_hadm_id_lifespan"
  add constraint transfers_hadm_id_lifespan_contradiction
exclude using gist("transfer_id" WITH =, "hadm_id" WITH <>, "lifespan" WITH &&);

comment on constraint transfers_hadm_id_lifespan_contradiction on "mimiciv_hosp@T@UHF"."transfers_hadm_id_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for transfers_outtime_lifespan
alter table "mimiciv_hosp@T@UHF"."transfers_outtime_lifespan"
  add constraint transfers_outtime_lifespan_contradiction
exclude using gist("transfer_id" WITH =, "outtime" WITH <>, "lifespan" WITH &&);

comment on constraint transfers_outtime_lifespan_contradiction on "mimiciv_hosp@T@UHF"."transfers_outtime_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for transfers_subject_id_lifespan
alter table "mimiciv_hosp@T@UHF"."transfers_subject_id_lifespan"
  add constraint transfers_subject_id_lifespan_contradiction
exclude using gist("transfer_id" WITH =, "subject_id" WITH <>, "lifespan" WITH &&);

comment on constraint transfers_subject_id_lifespan_contradiction on "mimiciv_hosp@T@UHF"."transfers_subject_id_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_hadm_id_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_hadm_id_lifespan"
  add constraint prescriptions_hadm_id_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "hadm_id" WITH <>, "lifespan" WITH &&);

comment on constraint prescriptions_hadm_id_lifespan_contradiction on "mimiciv_hosp@T@UHF"."prescriptions_hadm_id_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_ndc_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_ndc_lifespan"
  add constraint prescriptions_ndc_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "ndc" WITH <>, "lifespan" WITH &&);

comment on constraint prescriptions_ndc_lifespan_contradiction on "mimiciv_hosp@T@UHF"."prescriptions_ndc_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_poe_id_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_poe_id_lifespan"
  add constraint prescriptions_poe_id_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "poe_id" WITH <>, "lifespan" WITH &&);

comment on constraint prescriptions_poe_id_lifespan_contradiction on "mimiciv_hosp@T@UHF"."prescriptions_poe_id_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_gsn_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_gsn_lifespan"
  add constraint prescriptions_gsn_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "gsn" WITH <>, "lifespan" WITH &&);

comment on constraint prescriptions_gsn_lifespan_contradiction on "mimiciv_hosp@T@UHF"."prescriptions_gsn_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_dose_unit_rx_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_dose_unit_rx_lifespan"
  add constraint prescriptions_dose_unit_rx_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "dose_unit_rx" WITH <>, "lifespan" WITH &&);

comment on constraint prescriptions_dose_unit_rx_lifespan_contradiction on "mimiciv_hosp@T@UHF"."prescriptions_dose_unit_rx_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_subject_id_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_subject_id_lifespan"
  add constraint prescriptions_subject_id_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "subject_id" WITH <>, "lifespan" WITH &&);

comment on constraint prescriptions_subject_id_lifespan_contradiction on "mimiciv_hosp@T@UHF"."prescriptions_subject_id_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_stoptime_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_stoptime_lifespan"
  add constraint prescriptions_stoptime_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "stoptime" WITH <>, "lifespan" WITH &&);

comment on constraint prescriptions_stoptime_lifespan_contradiction on "mimiciv_hosp@T@UHF"."prescriptions_stoptime_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_form_val_disp_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_form_val_disp_lifespan"
  add constraint prescriptions_form_val_disp_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "form_val_disp" WITH <>, "lifespan" WITH &&);

comment on constraint prescriptions_form_val_disp_lifespan_contradiction on "mimiciv_hosp@T@UHF"."prescriptions_form_val_disp_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_poe_seq_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_poe_seq_lifespan"
  add constraint prescriptions_poe_seq_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "poe_seq" WITH <>, "lifespan" WITH &&);

comment on constraint prescriptions_poe_seq_lifespan_contradiction on "mimiciv_hosp@T@UHF"."prescriptions_poe_seq_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_form_unit_disp_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_form_unit_disp_lifespan"
  add constraint prescriptions_form_unit_disp_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "form_unit_disp" WITH <>, "lifespan" WITH &&);

comment on constraint prescriptions_form_unit_disp_lifespan_contradiction on "mimiciv_hosp@T@UHF"."prescriptions_form_unit_disp_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_dose_val_rx_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_dose_val_rx_lifespan"
  add constraint prescriptions_dose_val_rx_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "dose_val_rx" WITH <>, "lifespan" WITH &&);

comment on constraint prescriptions_dose_val_rx_lifespan_contradiction on "mimiciv_hosp@T@UHF"."prescriptions_dose_val_rx_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_doses_per_24_hrs_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_doses_per_24_hrs_lifespan"
  add constraint prescriptions_doses_per_24_hrs_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "doses_per_24_hrs" WITH <>, "lifespan" WITH &&);

comment on constraint prescriptions_doses_per_24_hrs_lifespan_contradiction on "mimiciv_hosp@T@UHF"."prescriptions_doses_per_24_hrs_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_route_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_route_lifespan"
  add constraint prescriptions_route_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "route" WITH <>, "lifespan" WITH &&);

comment on constraint prescriptions_route_lifespan_contradiction on "mimiciv_hosp@T@UHF"."prescriptions_route_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_order_provider_id_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_order_provider_id_lifespan"
  add constraint prescriptions_order_provider_id_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "order_provider_id" WITH <>, "lifespan" WITH &&);

comment on constraint prescriptions_order_provider_id_lifespan_contradiction on "mimiciv_hosp@T@UHF"."prescriptions_order_provider_id_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_formulary_drug_cd_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_formulary_drug_cd_lifespan"
  add constraint prescriptions_formulary_drug_cd_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "formulary_drug_cd" WITH <>, "lifespan" WITH &&);

comment on constraint prescriptions_formulary_drug_cd_lifespan_contradiction on "mimiciv_hosp@T@UHF"."prescriptions_formulary_drug_cd_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_prod_strength_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_prod_strength_lifespan"
  add constraint prescriptions_prod_strength_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "prod_strength" WITH <>, "lifespan" WITH &&);

comment on constraint prescriptions_prod_strength_lifespan_contradiction on "mimiciv_hosp@T@UHF"."prescriptions_prod_strength_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_form_rx_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_form_rx_lifespan"
  add constraint prescriptions_form_rx_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "form_rx" WITH <>, "lifespan" WITH &&);

comment on constraint prescriptions_form_rx_lifespan_contradiction on "mimiciv_hosp@T@UHF"."prescriptions_form_rx_lifespan" is 'Check contradiction constraint';

-- No contradiction constraint for prescriptions_starttime_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_starttime_lifespan"
  add constraint prescriptions_starttime_lifespan_contradiction
exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH =, "starttime" WITH <>, "lifespan" WITH &&);

comment on constraint prescriptions_starttime_lifespan_contradiction on "mimiciv_hosp@T@UHF"."prescriptions_starttime_lifespan" is 'Check contradiction constraint';

-- No circumlocution constraint for patients_anchor_year_lifespan
alter table "mimiciv_hosp@T@UHF"."patients_anchor_year_lifespan"
  add constraint patients_anchor_year_lifespan_circumlocution
  exclude using gist("subject_id" WITH = , "anchor_year" WITH =,"lifespan" WITH -|-);

 comment on constraint patients_anchor_year_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."patients_anchor_year_lifespan" is 'Check circumlocution constraint for patients_anchor_year_lifespan';

-- No circumlocution constraint for patients_dod_lifespan
alter table "mimiciv_hosp@T@UHF"."patients_dod_lifespan"
  add constraint patients_dod_lifespan_circumlocution
  exclude using gist("subject_id" WITH = , "dod" WITH =,"lifespan" WITH -|-);

 comment on constraint patients_dod_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."patients_dod_lifespan" is 'Check circumlocution constraint for patients_dod_lifespan';

-- No circumlocution constraint for patients_anchor_year_group_lifespan
alter table "mimiciv_hosp@T@UHF"."patients_anchor_year_group_lifespan"
  add constraint patients_anchor_year_group_lifespan_circumlocution
  exclude using gist("subject_id" WITH = , "anchor_year_group" WITH =,"lifespan" WITH -|-);

 comment on constraint patients_anchor_year_group_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."patients_anchor_year_group_lifespan" is 'Check circumlocution constraint for patients_anchor_year_group_lifespan';

-- No circumlocution constraint for patients_gender_lifespan
alter table "mimiciv_hosp@T@UHF"."patients_gender_lifespan"
  add constraint patients_gender_lifespan_circumlocution
  exclude using gist("subject_id" WITH = , "gender" WITH =,"lifespan" WITH -|-);

 comment on constraint patients_gender_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."patients_gender_lifespan" is 'Check circumlocution constraint for patients_gender_lifespan';

-- No circumlocution constraint for patients_anchor_age_lifespan
alter table "mimiciv_hosp@T@UHF"."patients_anchor_age_lifespan"
  add constraint patients_anchor_age_lifespan_circumlocution
  exclude using gist("subject_id" WITH = , "anchor_age" WITH =,"lifespan" WITH -|-);

 comment on constraint patients_anchor_age_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."patients_anchor_age_lifespan" is 'Check circumlocution constraint for patients_anchor_age_lifespan';

-- No circumlocution constraint for patients_lifespan
alter table "mimiciv_hosp@T@UHF"."patients_lifespan"
  add constraint patients_lifespan_circumlocution
  exclude using gist("subject_id" WITH = ,"lifespan" WITH -|-);

 comment on constraint patients_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."patients_lifespan" is 'Check circumlocution constraint for patients_lifespan';

-- No circumlocution constraint for admissions_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_lifespan"
  add constraint admissions_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = ,"lifespan" WITH -|-);

 comment on constraint admissions_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."admissions_lifespan" is 'Check circumlocution constraint for admissions_lifespan';

-- No circumlocution constraint for admissions_subject_id_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_subject_id_lifespan"
  add constraint admissions_subject_id_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "subject_id" WITH =,"lifespan" WITH -|-);

 comment on constraint admissions_subject_id_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."admissions_subject_id_lifespan" is 'Check circumlocution constraint for admissions_subject_id_lifespan';

-- No circumlocution constraint for admissions_admission_location_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_admission_location_lifespan"
  add constraint admissions_admission_location_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "admission_location" WITH =,"lifespan" WITH -|-);

 comment on constraint admissions_admission_location_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."admissions_admission_location_lifespan" is 'Check circumlocution constraint for admissions_admission_location_lifespan';

-- No circumlocution constraint for admissions_edregtime_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_edregtime_lifespan"
  add constraint admissions_edregtime_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "edregtime" WITH =,"lifespan" WITH -|-);

 comment on constraint admissions_edregtime_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."admissions_edregtime_lifespan" is 'Check circumlocution constraint for admissions_edregtime_lifespan';

-- No circumlocution constraint for admissions_admittime_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_admittime_lifespan"
  add constraint admissions_admittime_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "admittime" WITH =,"lifespan" WITH -|-);

 comment on constraint admissions_admittime_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."admissions_admittime_lifespan" is 'Check circumlocution constraint for admissions_admittime_lifespan';

-- No circumlocution constraint for admissions_insurance_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_insurance_lifespan"
  add constraint admissions_insurance_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "insurance" WITH =,"lifespan" WITH -|-);

 comment on constraint admissions_insurance_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."admissions_insurance_lifespan" is 'Check circumlocution constraint for admissions_insurance_lifespan';

-- No circumlocution constraint for admissions_dischtime_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_dischtime_lifespan"
  add constraint admissions_dischtime_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "dischtime" WITH =,"lifespan" WITH -|-);

 comment on constraint admissions_dischtime_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."admissions_dischtime_lifespan" is 'Check circumlocution constraint for admissions_dischtime_lifespan';

-- No circumlocution constraint for admissions_language_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_language_lifespan"
  add constraint admissions_language_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "language" WITH =,"lifespan" WITH -|-);

 comment on constraint admissions_language_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."admissions_language_lifespan" is 'Check circumlocution constraint for admissions_language_lifespan';

-- No circumlocution constraint for admissions_race_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_race_lifespan"
  add constraint admissions_race_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "race" WITH =,"lifespan" WITH -|-);

 comment on constraint admissions_race_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."admissions_race_lifespan" is 'Check circumlocution constraint for admissions_race_lifespan';

-- No circumlocution constraint for admissions_admission_type_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_admission_type_lifespan"
  add constraint admissions_admission_type_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "admission_type" WITH =,"lifespan" WITH -|-);

 comment on constraint admissions_admission_type_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."admissions_admission_type_lifespan" is 'Check circumlocution constraint for admissions_admission_type_lifespan';

-- No circumlocution constraint for admissions_discharge_location_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_discharge_location_lifespan"
  add constraint admissions_discharge_location_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "discharge_location" WITH =,"lifespan" WITH -|-);

 comment on constraint admissions_discharge_location_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."admissions_discharge_location_lifespan" is 'Check circumlocution constraint for admissions_discharge_location_lifespan';

-- No circumlocution constraint for admissions_marital_status_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_marital_status_lifespan"
  add constraint admissions_marital_status_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "marital_status" WITH =,"lifespan" WITH -|-);

 comment on constraint admissions_marital_status_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."admissions_marital_status_lifespan" is 'Check circumlocution constraint for admissions_marital_status_lifespan';

-- No circumlocution constraint for admissions_hospital_expire_flag_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_hospital_expire_flag_lifespan"
  add constraint admissions_hospital_expire_flag_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "hospital_expire_flag" WITH =,"lifespan" WITH -|-);

 comment on constraint admissions_hospital_expire_flag_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."admissions_hospital_expire_flag_lifespan" is 'Check circumlocution constraint for admissions_hospital_expire_flag_lifespan';

-- No circumlocution constraint for admissions_edouttime_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_edouttime_lifespan"
  add constraint admissions_edouttime_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "edouttime" WITH =,"lifespan" WITH -|-);

 comment on constraint admissions_edouttime_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."admissions_edouttime_lifespan" is 'Check circumlocution constraint for admissions_edouttime_lifespan';

-- No circumlocution constraint for admissions_deathtime_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_deathtime_lifespan"
  add constraint admissions_deathtime_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "deathtime" WITH =,"lifespan" WITH -|-);

 comment on constraint admissions_deathtime_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."admissions_deathtime_lifespan" is 'Check circumlocution constraint for admissions_deathtime_lifespan';

-- No circumlocution constraint for admissions_admit_provider_id_lifespan
alter table "mimiciv_hosp@T@UHF"."admissions_admit_provider_id_lifespan"
  add constraint admissions_admit_provider_id_lifespan_circumlocution
  exclude using gist("hadm_id" WITH = , "admit_provider_id" WITH =,"lifespan" WITH -|-);

 comment on constraint admissions_admit_provider_id_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."admissions_admit_provider_id_lifespan" is 'Check circumlocution constraint for admissions_admit_provider_id_lifespan';

-- No circumlocution constraint for transfers_lifespan
alter table "mimiciv_hosp@T@UHF"."transfers_lifespan"
  add constraint transfers_lifespan_circumlocution
  exclude using gist("transfer_id" WITH = ,"lifespan" WITH -|-);

 comment on constraint transfers_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."transfers_lifespan" is 'Check circumlocution constraint for transfers_lifespan';

-- No circumlocution constraint for transfers_intime_lifespan
alter table "mimiciv_hosp@T@UHF"."transfers_intime_lifespan"
  add constraint transfers_intime_lifespan_circumlocution
  exclude using gist("transfer_id" WITH = , "intime" WITH =,"lifespan" WITH -|-);

 comment on constraint transfers_intime_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."transfers_intime_lifespan" is 'Check circumlocution constraint for transfers_intime_lifespan';

-- No circumlocution constraint for transfers_eventtype_lifespan
alter table "mimiciv_hosp@T@UHF"."transfers_eventtype_lifespan"
  add constraint transfers_eventtype_lifespan_circumlocution
  exclude using gist("transfer_id" WITH = , "eventtype" WITH =,"lifespan" WITH -|-);

 comment on constraint transfers_eventtype_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."transfers_eventtype_lifespan" is 'Check circumlocution constraint for transfers_eventtype_lifespan';

-- No circumlocution constraint for transfers_careunit_lifespan
alter table "mimiciv_hosp@T@UHF"."transfers_careunit_lifespan"
  add constraint transfers_careunit_lifespan_circumlocution
  exclude using gist("transfer_id" WITH = , "careunit" WITH =,"lifespan" WITH -|-);

 comment on constraint transfers_careunit_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."transfers_careunit_lifespan" is 'Check circumlocution constraint for transfers_careunit_lifespan';

-- No circumlocution constraint for transfers_hadm_id_lifespan
alter table "mimiciv_hosp@T@UHF"."transfers_hadm_id_lifespan"
  add constraint transfers_hadm_id_lifespan_circumlocution
  exclude using gist("transfer_id" WITH = , "hadm_id" WITH =,"lifespan" WITH -|-);

 comment on constraint transfers_hadm_id_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."transfers_hadm_id_lifespan" is 'Check circumlocution constraint for transfers_hadm_id_lifespan';

-- No circumlocution constraint for transfers_outtime_lifespan
alter table "mimiciv_hosp@T@UHF"."transfers_outtime_lifespan"
  add constraint transfers_outtime_lifespan_circumlocution
  exclude using gist("transfer_id" WITH = , "outtime" WITH =,"lifespan" WITH -|-);

 comment on constraint transfers_outtime_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."transfers_outtime_lifespan" is 'Check circumlocution constraint for transfers_outtime_lifespan';

-- No circumlocution constraint for transfers_subject_id_lifespan
alter table "mimiciv_hosp@T@UHF"."transfers_subject_id_lifespan"
  add constraint transfers_subject_id_lifespan_circumlocution
  exclude using gist("transfer_id" WITH = , "subject_id" WITH =,"lifespan" WITH -|-);

 comment on constraint transfers_subject_id_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."transfers_subject_id_lifespan" is 'Check circumlocution constraint for transfers_subject_id_lifespan';

-- No circumlocution constraint for prescriptions_hadm_id_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_hadm_id_lifespan"
  add constraint prescriptions_hadm_id_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "hadm_id" WITH =,"lifespan" WITH -|-);

 comment on constraint prescriptions_hadm_id_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."prescriptions_hadm_id_lifespan" is 'Check circumlocution constraint for prescriptions_hadm_id_lifespan';

-- No circumlocution constraint for prescriptions_ndc_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_ndc_lifespan"
  add constraint prescriptions_ndc_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "ndc" WITH =,"lifespan" WITH -|-);

 comment on constraint prescriptions_ndc_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."prescriptions_ndc_lifespan" is 'Check circumlocution constraint for prescriptions_ndc_lifespan';

-- No circumlocution constraint for prescriptions_poe_id_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_poe_id_lifespan"
  add constraint prescriptions_poe_id_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "poe_id" WITH =,"lifespan" WITH -|-);

 comment on constraint prescriptions_poe_id_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."prescriptions_poe_id_lifespan" is 'Check circumlocution constraint for prescriptions_poe_id_lifespan';

-- No circumlocution constraint for prescriptions_gsn_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_gsn_lifespan"
  add constraint prescriptions_gsn_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "gsn" WITH =,"lifespan" WITH -|-);

 comment on constraint prescriptions_gsn_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."prescriptions_gsn_lifespan" is 'Check circumlocution constraint for prescriptions_gsn_lifespan';

-- No circumlocution constraint for prescriptions_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_lifespan"
  add constraint prescriptions_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = ,"lifespan" WITH -|-);

 comment on constraint prescriptions_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."prescriptions_lifespan" is 'Check circumlocution constraint for prescriptions_lifespan';

-- No circumlocution constraint for prescriptions_dose_unit_rx_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_dose_unit_rx_lifespan"
  add constraint prescriptions_dose_unit_rx_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "dose_unit_rx" WITH =,"lifespan" WITH -|-);

 comment on constraint prescriptions_dose_unit_rx_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."prescriptions_dose_unit_rx_lifespan" is 'Check circumlocution constraint for prescriptions_dose_unit_rx_lifespan';

-- No circumlocution constraint for prescriptions_subject_id_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_subject_id_lifespan"
  add constraint prescriptions_subject_id_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "subject_id" WITH =,"lifespan" WITH -|-);

 comment on constraint prescriptions_subject_id_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."prescriptions_subject_id_lifespan" is 'Check circumlocution constraint for prescriptions_subject_id_lifespan';

-- No circumlocution constraint for prescriptions_stoptime_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_stoptime_lifespan"
  add constraint prescriptions_stoptime_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "stoptime" WITH =,"lifespan" WITH -|-);

 comment on constraint prescriptions_stoptime_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."prescriptions_stoptime_lifespan" is 'Check circumlocution constraint for prescriptions_stoptime_lifespan';

-- No circumlocution constraint for prescriptions_form_val_disp_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_form_val_disp_lifespan"
  add constraint prescriptions_form_val_disp_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "form_val_disp" WITH =,"lifespan" WITH -|-);

 comment on constraint prescriptions_form_val_disp_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."prescriptions_form_val_disp_lifespan" is 'Check circumlocution constraint for prescriptions_form_val_disp_lifespan';

-- No circumlocution constraint for prescriptions_poe_seq_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_poe_seq_lifespan"
  add constraint prescriptions_poe_seq_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "poe_seq" WITH =,"lifespan" WITH -|-);

 comment on constraint prescriptions_poe_seq_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."prescriptions_poe_seq_lifespan" is 'Check circumlocution constraint for prescriptions_poe_seq_lifespan';

-- No circumlocution constraint for prescriptions_form_unit_disp_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_form_unit_disp_lifespan"
  add constraint prescriptions_form_unit_disp_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "form_unit_disp" WITH =,"lifespan" WITH -|-);

 comment on constraint prescriptions_form_unit_disp_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."prescriptions_form_unit_disp_lifespan" is 'Check circumlocution constraint for prescriptions_form_unit_disp_lifespan';

-- No circumlocution constraint for prescriptions_dose_val_rx_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_dose_val_rx_lifespan"
  add constraint prescriptions_dose_val_rx_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "dose_val_rx" WITH =,"lifespan" WITH -|-);

 comment on constraint prescriptions_dose_val_rx_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."prescriptions_dose_val_rx_lifespan" is 'Check circumlocution constraint for prescriptions_dose_val_rx_lifespan';

-- No circumlocution constraint for prescriptions_doses_per_24_hrs_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_doses_per_24_hrs_lifespan"
  add constraint prescriptions_doses_per_24_hrs_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "doses_per_24_hrs" WITH =,"lifespan" WITH -|-);

 comment on constraint prescriptions_doses_per_24_hrs_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."prescriptions_doses_per_24_hrs_lifespan" is 'Check circumlocution constraint for prescriptions_doses_per_24_hrs_lifespan';

-- No circumlocution constraint for prescriptions_route_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_route_lifespan"
  add constraint prescriptions_route_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "route" WITH =,"lifespan" WITH -|-);

 comment on constraint prescriptions_route_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."prescriptions_route_lifespan" is 'Check circumlocution constraint for prescriptions_route_lifespan';

-- No circumlocution constraint for prescriptions_order_provider_id_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_order_provider_id_lifespan"
  add constraint prescriptions_order_provider_id_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "order_provider_id" WITH =,"lifespan" WITH -|-);

 comment on constraint prescriptions_order_provider_id_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."prescriptions_order_provider_id_lifespan" is 'Check circumlocution constraint for prescriptions_order_provider_id_lifespan';

-- No circumlocution constraint for prescriptions_formulary_drug_cd_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_formulary_drug_cd_lifespan"
  add constraint prescriptions_formulary_drug_cd_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "formulary_drug_cd" WITH =,"lifespan" WITH -|-);

 comment on constraint prescriptions_formulary_drug_cd_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."prescriptions_formulary_drug_cd_lifespan" is 'Check circumlocution constraint for prescriptions_formulary_drug_cd_lifespan';

-- No circumlocution constraint for prescriptions_prod_strength_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_prod_strength_lifespan"
  add constraint prescriptions_prod_strength_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "prod_strength" WITH =,"lifespan" WITH -|-);

 comment on constraint prescriptions_prod_strength_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."prescriptions_prod_strength_lifespan" is 'Check circumlocution constraint for prescriptions_prod_strength_lifespan';

-- No circumlocution constraint for prescriptions_form_rx_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_form_rx_lifespan"
  add constraint prescriptions_form_rx_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "form_rx" WITH =,"lifespan" WITH -|-);

 comment on constraint prescriptions_form_rx_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."prescriptions_form_rx_lifespan" is 'Check circumlocution constraint for prescriptions_form_rx_lifespan';

-- No circumlocution constraint for prescriptions_starttime_lifespan
alter table "mimiciv_hosp@T@UHF"."prescriptions_starttime_lifespan"
  add constraint prescriptions_starttime_lifespan_circumlocution
  exclude using gist("pharmacy_id" WITH =, "drug_type" WITH =, "drug" WITH = , "starttime" WITH =,"lifespan" WITH -|-);

 comment on constraint prescriptions_starttime_lifespan_circumlocution on "mimiciv_hosp@T@UHF"."prescriptions_starttime_lifespan" is 'Check circumlocution constraint for prescriptions_starttime_lifespan';

