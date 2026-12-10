/*
-- =========================================================================== A
Exemple    : mimic-iv
Encodage   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : IBM DB2
Version    : 0.1.0a
Statut     : stable
Objet      : Schéma hosp de mimic-iv pour tester la construction d'un schéma UHF.
-- =========================================================================== A
*/

-- CREATE BUFFERPOOL BP32K IMMEDIATE SIZE 1000 PAGESIZE 32K;
-- CREATE TABLESPACE MIMIC_TS32K PAGESIZE 32K MANAGED BY AUTOMATIC STORAGE BUFFERPOOL BP32K;

CREATE SCHEMA mimiciv_hosp;

DROP TABLE IF EXISTS mimiciv_hosp.admissions;
CREATE TABLE mimiciv_hosp.admissions
(
    subject_id INTEGER NOT NULL,
    hadm_id INTEGER NOT NULL,
    admittime TIMESTAMP NOT NULL,
    dischtime TIMESTAMP,
    deathtime TIMESTAMP,
    admission_type VARCHAR(40) NOT NULL,
    admit_provider_id VARCHAR(10),
    admission_location VARCHAR(60),
    discharge_location VARCHAR(60),
    insurance VARCHAR(255),
    language VARCHAR(25),
    marital_status VARCHAR(30),
    race VARCHAR(80),
    edregtime TIMESTAMP,
    edouttime TIMESTAMP,
    hospital_expire_flag SMALLINT
);

DROP TABLE IF EXISTS mimiciv_hosp.patients;
CREATE TABLE mimiciv_hosp.patients
(
    subject_id INTEGER NOT NULL,
    gender CHAR(1) NOT NULL,
    anchor_age SMALLINT,
    anchor_year SMALLINT NOT NULL,
    anchor_year_group VARCHAR(20) NOT NULL,
    dod DATE
);

DROP TABLE IF EXISTS mimiciv_hosp.prescriptions;
CREATE TABLE mimiciv_hosp.prescriptions
(
    subject_id INTEGER NOT NULL,
    hadm_id INTEGER NOT NULL,
    pharmacy_id INTEGER NOT NULL,
    poe_id VARCHAR(25),
    poe_seq INTEGER,
    order_provider_id VARCHAR(10),
    starttime TIMESTAMP(3),
    stoptime TIMESTAMP(3),
    drug_type VARCHAR(20) NOT NULL,
    drug VARCHAR(255) NOT NULL,
    formulary_drug_cd VARCHAR(50),
    gsn VARCHAR(255),
    ndc VARCHAR(25),
    prod_strength VARCHAR(255),
    form_rx VARCHAR(25),
    dose_val_rx VARCHAR(100),
    dose_unit_rx VARCHAR(50),
    form_val_disp VARCHAR(50),
    form_unit_disp VARCHAR(50),
    doses_per_24_hrs REAL,
    route VARCHAR(50)
);

DROP TABLE IF EXISTS mimiciv_hosp.transfers;
CREATE TABLE mimiciv_hosp.transfers
(
    subject_id INTEGER NOT NULL,
    hadm_id INTEGER,
    transfer_id INTEGER NOT NULL,
    eventtype VARCHAR(10),
    careunit VARCHAR(255),
    intime TIMESTAMP,
    outtime TIMESTAMP
);
--
/*
-- =========================================================================== Z
Auteur   : Zeineb.Zaiet@usherbrooke.ca
Création : 2026-12-07
Source   :
https://github.com/MIT-LCP/mimic-code/tree/main/mimic-iv/buildmimic/postgres
-- =========================================================================== Z
*/
