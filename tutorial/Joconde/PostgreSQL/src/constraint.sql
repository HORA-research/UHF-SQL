---------------------------
---------------------------
-- Creating Primary Keys --
---------------------------
---------------------------

-- ArtWork

ALTER TABLE joconde.ArtWork
    ADD CONSTRAINT artWork_ck0
        PRIMARY KEY (artId);

-- ArtOwner

ALTER TABLE joconde.ArtOwner
    ADD CONSTRAINT artOwner_ck0
        PRIMARY KEY (artId);

-- ArtLocation

ALTER TABLE joconde.ArtLocation
    ADD CONSTRAINT artLocation_ck0
        PRIMARY KEY (artId);

---------------------------
---------------------------
-- Creating Foreign Keys --
---------------------------
---------------------------

-- ArtOwner

ALTER TABLE joconde.ArtOwner
    ADD CONSTRAINT artOwner_fk0
        FOREIGN KEY (artId)
            REFERENCES joconde.ArtWork (artId);

-- ArtLocation

ALTER TABLE joconde.ArtLocation
    ADD CONSTRAINT artLocation_fk0
        FOREIGN KEY (artId)
            REFERENCES joconde.ArtWork (artId);