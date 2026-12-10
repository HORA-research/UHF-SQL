/*
-- =========================================================================== A
Schema     : mimiciv_hosp@T@UHF
Creation   : 20261208-0051
Encoding   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : PostgreSQL 18
Responsable : uhf
Version : 1.0
Status  : dev
Objet   : Drop tables
-- =========================================================================== A
*/

drop table "mimiciv_hosp@T@UHF"."patients_created" cascade;

drop table "mimiciv_hosp@T@UHF"."patients_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."patients_gender_created" cascade;

drop table "mimiciv_hosp@T@UHF"."patients_gender_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."patients_anchor_age_created" cascade;

drop table "mimiciv_hosp@T@UHF"."patients_anchor_age_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."patients_anchor_year_created" cascade;

drop table "mimiciv_hosp@T@UHF"."patients_anchor_year_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."patients_anchor_year_group_created" cascade;

drop table "mimiciv_hosp@T@UHF"."patients_anchor_year_group_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."patients_dod_created" cascade;

drop table "mimiciv_hosp@T@UHF"."patients_dod_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_created" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_subject_id_created" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_subject_id_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_admittime_created" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_admittime_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_dischtime_created" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_dischtime_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_deathtime_created" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_deathtime_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_admission_type_created" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_admission_type_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_admit_provider_id_created" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_admit_provider_id_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_admission_location_created" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_admission_location_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_discharge_location_created" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_discharge_location_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_insurance_created" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_insurance_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_language_created" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_language_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_marital_status_created" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_marital_status_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_race_created" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_race_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_edregtime_created" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_edregtime_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_edouttime_created" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_edouttime_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_hospital_expire_flag_created" cascade;

drop table "mimiciv_hosp@T@UHF"."admissions_hospital_expire_flag_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."transfers_created" cascade;

drop table "mimiciv_hosp@T@UHF"."transfers_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."transfers_subject_id_created" cascade;

drop table "mimiciv_hosp@T@UHF"."transfers_subject_id_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."transfers_hadm_id_created" cascade;

drop table "mimiciv_hosp@T@UHF"."transfers_hadm_id_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."transfers_eventtype_created" cascade;

drop table "mimiciv_hosp@T@UHF"."transfers_eventtype_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."transfers_careunit_created" cascade;

drop table "mimiciv_hosp@T@UHF"."transfers_careunit_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."transfers_intime_created" cascade;

drop table "mimiciv_hosp@T@UHF"."transfers_intime_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."transfers_outtime_created" cascade;

drop table "mimiciv_hosp@T@UHF"."transfers_outtime_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_created" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_subject_id_created" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_subject_id_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_hadm_id_created" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_hadm_id_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_poe_id_created" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_poe_id_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_poe_seq_created" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_poe_seq_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_order_provider_id_created" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_order_provider_id_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_starttime_created" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_starttime_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_stoptime_created" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_stoptime_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_formulary_drug_cd_created" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_formulary_drug_cd_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_gsn_created" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_gsn_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_ndc_created" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_ndc_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_prod_strength_created" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_prod_strength_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_form_rx_created" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_form_rx_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_dose_val_rx_created" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_dose_val_rx_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_dose_unit_rx_created" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_dose_unit_rx_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_form_val_disp_created" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_form_val_disp_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_form_unit_disp_created" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_form_unit_disp_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_doses_per_24_hrs_created" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_doses_per_24_hrs_lifespan" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_route_created" cascade;

drop table "mimiciv_hosp@T@UHF"."prescriptions_route_lifespan" cascade;

