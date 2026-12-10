---------------------------
---------------------------
-- Creating Primary Keys --
---------------------------
---------------------------

----------
-- hosp --
----------

-- admissions
ALTER TABLE mimiciv_hosp.admissions
    ADD CONSTRAINT admissions_pk
        PRIMARY KEY (hadm_id);

-- patients

ALTER TABLE mimiciv_hosp.patients
    ADD CONSTRAINT patients_pk
        PRIMARY KEY (subject_id);

-- prescriptions

ALTER TABLE mimiciv_hosp.prescriptions
    ADD CONSTRAINT prescriptions_pk
        PRIMARY KEY (pharmacy_id, drug_type, drug);

-- transfers

ALTER TABLE mimiciv_hosp.transfers
    ADD CONSTRAINT transfers_pk
        PRIMARY KEY (transfer_id);

---------------------------
---------------------------
-- Creating Foreign Keys --
---------------------------
---------------------------

----------
-- hosp --
----------

-- admissions

ALTER TABLE mimiciv_hosp.admissions
    ADD CONSTRAINT admissions_patients_fk
        FOREIGN KEY (subject_id)
            REFERENCES mimiciv_hosp.patients (subject_id);

-- prescriptions

ALTER TABLE mimiciv_hosp.prescriptions
    ADD CONSTRAINT prescriptions_patients_fk
        FOREIGN KEY (subject_id)
            REFERENCES mimiciv_hosp.patients (subject_id);

ALTER TABLE mimiciv_hosp.prescriptions
    ADD CONSTRAINT prescriptions_admissions_fk
        FOREIGN KEY (hadm_id)
            REFERENCES mimiciv_hosp.admissions (hadm_id);

-- transfers

ALTER TABLE mimiciv_hosp.transfers
    ADD CONSTRAINT transfers_patients_fk
        FOREIGN KEY (subject_id)
            REFERENCES mimiciv_hosp.patients (subject_id);