/*
-- =========================================================================== A
Schema     : mimiciv_hosp@VT@UHF
Creation   : 20261208-0046
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : PostgreSQL 17
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Drop tables
-- =========================================================================== A
*/

drop table "mimiciv_hosp@VT@UHF"."patients_history_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_history_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_gender_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_gender_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_gender_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_gender_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_gender_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_gender_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_anchor_age_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_anchor_age_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_anchor_age_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_anchor_age_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_anchor_age_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_anchor_age_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_anchor_year_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_anchor_year_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_anchor_year_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_anchor_year_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_anchor_year_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_anchor_year_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_anchor_year_group_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_dod_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_dod_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_dod_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_dod_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_dod_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."patients_dod_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_history_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_history_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_subject_id_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_subject_id_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_subject_id_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_subject_id_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_subject_id_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_subject_id_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_admittime_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_admittime_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_admittime_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_admittime_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_admittime_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_admittime_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_dischtime_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_dischtime_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_dischtime_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_dischtime_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_dischtime_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_dischtime_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_deathtime_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_deathtime_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_deathtime_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_deathtime_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_deathtime_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_deathtime_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_admission_type_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_admission_type_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_admission_type_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_admission_type_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_admission_type_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_admission_type_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_admit_provider_id_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_admission_location_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_admission_location_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_admission_location_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_admission_location_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_admission_location_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_admission_location_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_discharge_location_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_discharge_location_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_discharge_location_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_discharge_location_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_discharge_location_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_discharge_location_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_insurance_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_insurance_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_insurance_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_insurance_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_insurance_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_insurance_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_language_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_language_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_language_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_language_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_language_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_language_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_marital_status_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_marital_status_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_marital_status_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_marital_status_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_marital_status_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_marital_status_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_race_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_race_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_race_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_race_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_race_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_race_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_edregtime_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_edregtime_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_edregtime_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_edregtime_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_edregtime_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_edregtime_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_edouttime_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_edouttime_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_edouttime_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_edouttime_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_edouttime_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_edouttime_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."admissions_hospital_expire_flag_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_history_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_history_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_subject_id_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_subject_id_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_subject_id_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_subject_id_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_subject_id_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_subject_id_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_hadm_id_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_hadm_id_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_hadm_id_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_hadm_id_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_hadm_id_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_hadm_id_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_eventtype_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_eventtype_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_eventtype_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_eventtype_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_eventtype_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_eventtype_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_careunit_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_careunit_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_careunit_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_careunit_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_careunit_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_careunit_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_intime_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_intime_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_intime_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_intime_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_intime_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_intime_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_outtime_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_outtime_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_outtime_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_outtime_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_outtime_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."transfers_outtime_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_history_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_history_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_subject_id_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_hadm_id_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_poe_id_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_poe_seq_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_order_provider_id_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_starttime_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_starttime_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_starttime_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_starttime_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_starttime_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_starttime_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_stoptime_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_formulary_drug_cd_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_gsn_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_gsn_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_gsn_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_gsn_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_gsn_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_gsn_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_ndc_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_ndc_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_ndc_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_ndc_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_ndc_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_ndc_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_prod_strength_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_form_rx_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_dose_val_rx_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_dose_unit_rx_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_form_val_disp_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_form_unit_disp_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_doses_per_24_hrs_until_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_route_since_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_route_during_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_route_until_created" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_route_since_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_route_during_lifespan" cascade;

drop table "mimiciv_hosp@VT@UHF"."prescriptions_route_until_lifespan" cascade;

