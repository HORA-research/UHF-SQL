/*
-- =========================================================================== A
Exemple    : joconde
Encodage   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : IBM DB2
Version    : 1.0.0a
Statut     : stable
Objet      : Insertion de données
-- =========================================================================== A
*/

-- ArtWork@V
INSERT INTO "JOCONDE@V@UHF"."ARTWORK_history" ("ARTID", "valid_time_start", "valid_time_end")
VALUES ('RF321', '1873-01-01-00.00.00', '9999-12-31-00.00.00'),
       ('RF2775', '1877-01-01-00.00.00', '9999-12-31-00.00.00'),
       ('RF195216', '1746-01-01-00.00.00', '9999-12-31-00.00.00');

-- ArtWork_title@Vbx
INSERT INTO "JOCONDE@V@UHF"."ARTWORK_TITLE_since" ("ARTID", "TITLE", "since")
VALUES ('RF321', 'Vénus et les trois Grâces offrant des présents à une jeune fille',
        CAST(TIMESTAMP('2025-01-01-00.00.00') AS "JOCONDE@V@UHF"."VBX_POINT")),
       ('RF2775', 'La Gare Saint Lazare', CAST(TIMESTAMP('1877-01-01-00.00.00') AS "JOCONDE@V@UHF"."VBX_POINT")),
       ('RF195216', 'Conversation dans un parc', CAST(TIMESTAMP('1997-01-01-00.00.00') AS "JOCONDE@V@UHF"."VBX_POINT"));

-- ArtWork_title@Vbe
INSERT INTO "JOCONDE@V@UHF"."ARTWORK_TITLE_during" ("ARTID", "TITLE", "during_start", "during_end")
VALUES ('RF195216', 'Portrait de Thomas Sandby et de sa femme', '1877-01-01-00.00.00', '1891-01-01-00.00.00'),
       ('RF195216', 'Portrait de Thomas Gainsborough et de sa femme', '1806-01-01-00.00.00', '1877-01-01-00.00.00');

-- ArtWork_title@Vxe
INSERT INTO "JOCONDE@V@UHF"."ARTWORK_TITLE_until" ("ARTID", "TITLE", "until")
VALUES ('RF195216', 'Portrait de Paul Sandby et de sa femme',
        CAST(TIMESTAMP('1998-01-01-00.00.00') AS "JOCONDE@V@UHF"."VXE_POINT"));

-- ArtLocation@V
INSERT INTO "JOCONDE@V@UHF"."ARTLOCATION_history" ("ARTID", "valid_time_start", "valid_time_end")
VALUES ('RF321', '1873-01-01-00.00.00', '9999-12-31-00.00.00'),
       ('RF2775', '1877-01-01-00.00.00', '9999-12-31-00.00.00'),
       ('RF195216', '1746-01-01-00.00.00', '9999-12-31-00.00.00');

-- ArtLocation_city@Vbx
INSERT INTO "JOCONDE@V@UHF"."ARTLOCATION_CITY_since" ("ARTID", "CITY", "since")
VALUES ('RF321', 'Paris', CAST(TIMESTAMP('1882-01-01-00.00.00') AS "JOCONDE@V@UHF"."VBX_POINT")),
       ('RF2775', 'Paris', CAST(TIMESTAMP('1896-01-01-00.00.00') AS "JOCONDE@V@UHF"."VBX_POINT")),
       ('RF195216', 'Paris', CAST(TIMESTAMP('1952-01-01-00.00.00') AS "JOCONDE@V@UHF"."VBX_POINT"));

-- ArtLocation_site@Vbx
INSERT INTO "JOCONDE@V@UHF"."ARTLOCATION_SITE_since" ("ARTID", "SITE", "since")
VALUES ('RF321', 'Musée du Louvre', CAST(TIMESTAMP('1882-01-01-00.00.00') AS "JOCONDE@V@UHF"."VBX_POINT")),
       ('RF2775', 'Musée d''Orsay', CAST(TIMESTAMP('1986-01-01-00.00.00') AS "JOCONDE@V@UHF"."VBX_POINT")),
       ('RF195216', 'Musée du Louvre', CAST(TIMESTAMP('1952-01-01-00.00.00') AS "JOCONDE@V@UHF"."VBX_POINT"));

-- ArtLocation_site@Vbe
INSERT INTO "JOCONDE@V@UHF"."ARTLOCATION_SITE_during" ("ARTID", "SITE", "during_start", "during_end")
VALUES ('RF321', 'Villa Bardini', '1881-01-01-00.00.00', '1882-01-01-00.00.00'),
       ('RF2775', 'La maison du Petit-Gennevilliers', '1878-01-01-00.00.00', '1896-01-01-00.00.00'),
       ('RF2775', 'Musée Luxembourg', '1896-01-01-00.00.00', '1930-01-01-00.00.00'),
       ('RF2775', 'Musée du Louvre', '1930-01-01-00.00.00', '1947-01-01-00.00.00'),
       ('RF2775', 'Jeu de Paume', '1947-01-01-00.00.00', '1986-01-01-00.00.00');

-- ArtLocation_city@Vbe
INSERT INTO "JOCONDE@V@UHF"."ARTLOCATION_CITY_during" ("ARTID", "CITY", "during_start", "during_end")
VALUES ('RF321', 'Florence', '1873-01-01-00.00.00', '1882-01-01-00.00.00'),
       ('RF2775', 'Gennevilliers', '1878-01-01-00.00.00', '1896-01-01-00.00.00');

-- ArtLocation_site@Vxe
INSERT INTO "JOCONDE@V@UHF"."ARTLOCATION_SITE_until" ("ARTID", "SITE", "until")
VALUES ('RF321', 'Villa Lemmi', CAST(TIMESTAMP('1881-01-01-00.00.00') AS "JOCONDE@V@UHF"."VXE_POINT"));

-- ArtLocation_city@Vxe : vide

-- ArtOwner@V
INSERT INTO "JOCONDE@V@UHF"."ARTOWNER_history" ("ARTID", "valid_time_start", "valid_time_end")
VALUES ('RF321', '1873-01-01-00.00.00', '9999-12-31-00.00.00'),
       ('RF2775', '1877-01-01-00.00.00', '9999-12-31-00.00.00'),
       ('RF195216', '1746-01-01-00.00.00', '9999-12-31-00.00.00');

-- ArtOwner_name@Vxe : vide

-- ArtOwner_name@Vbx
INSERT INTO "JOCONDE@V@UHF"."ARTOWNER_NAME_since" ("ARTID", "NAME", "since")
VALUES ('RF321', 'État français', CAST(TIMESTAMP('1882-01-01-00.00.00') AS "JOCONDE@V@UHF"."VBX_POINT")),
       ('RF2775', 'État français', CAST(TIMESTAMP('1896-01-01-00.00.00') AS "JOCONDE@V@UHF"."VBX_POINT")),
       ('RF195216', 'État français', CAST(TIMESTAMP('1952-01-01-00.00.00') AS "JOCONDE@V@UHF"."VBX_POINT"));

-- ArtOwner_name@Vbe
INSERT INTO "JOCONDE@V@UHF"."ARTOWNER_NAME_during" ("ARTID", "NAME", "during_start", "during_end")
VALUES ('RF321', 'Paolo Lemmi', '1873-01-01-00.00.00', '1881-01-01-00.00.00'),
       ('RF321', 'Stefano Bardini', '1881-01-01-00.00.00', '1882-01-01-00.00.00'),
       ('RF2775', 'Gustave Caillebotte', '1878-01-01-00.00.00', '1894-01-01-00.00.00');

--
/*
-- =========================================================================== Z
Contributeurs :
  (CK)  Christina.Khnaisser@USherbrooke.ca
  (ZZ)  Zeineb.Zaiet@USherbrooke.ca
-- -----------------------------------------------------------------------------
-- Fin de table_ins.sql
-- =========================================================================== Z
*/