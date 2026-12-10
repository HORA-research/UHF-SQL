/*
-- =========================================================================== A
Schema     : mimiciv_hosp@V@UHF
Creation   : 20261208-0049
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : PostgreSQL 18
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Drop tables
-- =========================================================================== A
*/

drop table "mimiciv_hosp@V@UHF"."patients_history" cascade;

drop table "mimiciv_hosp@V@UHF"."patients_gender_since" cascade;

drop table "mimiciv_hosp@V@UHF"."patients_gender_during" cascade;

drop table "mimiciv_hosp@V@UHF"."patients_gender_until" cascade;

drop table "mimiciv_hosp@V@UHF"."patients_anchor_age_since" cascade;

drop table "mimiciv_hosp@V@UHF"."patients_anchor_age_during" cascade;

drop table "mimiciv_hosp@V@UHF"."patients_anchor_age_until" cascade;

drop table "mimiciv_hosp@V@UHF"."patients_anchor_year_since" cascade;

drop table "mimiciv_hosp@V@UHF"."patients_anchor_year_during" cascade;

drop table "mimiciv_hosp@V@UHF"."patients_anchor_year_until" cascade;

drop table "mimiciv_hosp@V@UHF"."patients_anchor_year_group_since" cascade;

drop table "mimiciv_hosp@V@UHF"."patients_anchor_year_group_during" cascade;

drop table "mimiciv_hosp@V@UHF"."patients_anchor_year_group_until" cascade;

drop table "mimiciv_hosp@V@UHF"."patients_dod_since" cascade;

drop table "mimiciv_hosp@V@UHF"."patients_dod_during" cascade;

drop table "mimiciv_hosp@V@UHF"."patients_dod_until" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_history" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_subject_id_since" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_subject_id_during" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_subject_id_until" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_admittime_since" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_admittime_during" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_admittime_until" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_dischtime_since" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_dischtime_during" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_dischtime_until" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_deathtime_since" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_deathtime_during" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_deathtime_until" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_admission_type_since" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_admission_type_during" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_admission_type_until" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_admit_provider_id_since" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_admit_provider_id_during" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_admit_provider_id_until" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_admission_location_since" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_admission_location_during" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_admission_location_until" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_discharge_location_since" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_discharge_location_during" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_discharge_location_until" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_insurance_since" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_insurance_during" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_insurance_until" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_language_since" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_language_during" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_language_until" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_marital_status_since" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_marital_status_during" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_marital_status_until" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_race_since" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_race_during" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_race_until" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_edregtime_since" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_edregtime_during" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_edregtime_until" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_edouttime_since" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_edouttime_during" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_edouttime_until" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_hospital_expire_flag_since" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_hospital_expire_flag_during" cascade;

drop table "mimiciv_hosp@V@UHF"."admissions_hospital_expire_flag_until" cascade;

drop table "mimiciv_hosp@V@UHF"."transfers_history" cascade;

drop table "mimiciv_hosp@V@UHF"."transfers_subject_id_since" cascade;

drop table "mimiciv_hosp@V@UHF"."transfers_subject_id_during" cascade;

drop table "mimiciv_hosp@V@UHF"."transfers_subject_id_until" cascade;

drop table "mimiciv_hosp@V@UHF"."transfers_hadm_id_since" cascade;

drop table "mimiciv_hosp@V@UHF"."transfers_hadm_id_during" cascade;

drop table "mimiciv_hosp@V@UHF"."transfers_hadm_id_until" cascade;

drop table "mimiciv_hosp@V@UHF"."transfers_eventtype_since" cascade;

drop table "mimiciv_hosp@V@UHF"."transfers_eventtype_during" cascade;

drop table "mimiciv_hosp@V@UHF"."transfers_eventtype_until" cascade;

drop table "mimiciv_hosp@V@UHF"."transfers_careunit_since" cascade;

drop table "mimiciv_hosp@V@UHF"."transfers_careunit_during" cascade;

drop table "mimiciv_hosp@V@UHF"."transfers_careunit_until" cascade;

drop table "mimiciv_hosp@V@UHF"."transfers_intime_since" cascade;

drop table "mimiciv_hosp@V@UHF"."transfers_intime_during" cascade;

drop table "mimiciv_hosp@V@UHF"."transfers_intime_until" cascade;

drop table "mimiciv_hosp@V@UHF"."transfers_outtime_since" cascade;

drop table "mimiciv_hosp@V@UHF"."transfers_outtime_during" cascade;

drop table "mimiciv_hosp@V@UHF"."transfers_outtime_until" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_history" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_subject_id_since" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_subject_id_during" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_subject_id_until" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_hadm_id_since" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_hadm_id_during" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_hadm_id_until" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_poe_id_since" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_poe_id_during" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_poe_id_until" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_poe_seq_since" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_poe_seq_during" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_poe_seq_until" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_order_provider_id_since" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_order_provider_id_during" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_order_provider_id_until" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_starttime_since" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_starttime_during" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_starttime_until" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_stoptime_since" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_stoptime_during" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_stoptime_until" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_formulary_drug_cd_since" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_formulary_drug_cd_during" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_formulary_drug_cd_until" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_gsn_since" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_gsn_during" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_gsn_until" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_ndc_since" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_ndc_during" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_ndc_until" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_prod_strength_since" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_prod_strength_during" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_prod_strength_until" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_form_rx_since" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_form_rx_during" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_form_rx_until" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_dose_val_rx_since" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_dose_val_rx_during" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_dose_val_rx_until" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_dose_unit_rx_since" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_dose_unit_rx_during" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_dose_unit_rx_until" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_form_val_disp_since" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_form_val_disp_during" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_form_val_disp_until" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_form_unit_disp_since" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_form_unit_disp_during" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_form_unit_disp_until" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_doses_per_24_hrs_since" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_doses_per_24_hrs_during" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_doses_per_24_hrs_until" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_route_since" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_route_during" cascade;

drop table "mimiciv_hosp@V@UHF"."prescriptions_route_until" cascade;

