/*
-- =========================================================================== A
Exemple : Joconde
Encodage : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateform : PostgreSQL 9.6+
Version : 1.0.0a
Statut : stable
Objet : Insertion de données
-- =========================================================================== A
*/
--

-- ArtWork@V
INSERT INTO "joconde@V@UHF"."artwork_history" ("artid", "valid_time")
VALUES ('RF321', '[1873,9999)'),
       ('RF2775', '[1877,9999)'),
       ('RF195216', '[1746,9999)');

-- ArtWork_title@Vbx
INSERT INTO "joconde@V@UHF"."artwork_title_since" ("artid", "title", "since")
VALUES ('RF321', 'Vénus et les trois Grâces offrant des présents à une jeune fille', '2025'),
       ('RF2775', 'La Gare Saint Lazare', '1877'),
       ('RF195216', 'Conversation dans un parc', '1997');

-- ArtWork_title@Vbe
INSERT INTO "joconde@V@UHF"."artwork_title_during" ("artid", "title", "during")
VALUES ('RF195216', 'Portrait de Thomas Sandby et de sa femme', '[1877,1890]'),
       ('RF195216', 'Portrait de Thomas Gainsborough et de sa femme', '[1806,1876]');

-- ArtWork_title@Vxe
INSERT INTO "joconde@V@UHF"."artwork_title_until" ("artid", "title", "until")
VALUES ('RF195216', 'Portrait de Paul Sandby et de sa femme', '1997');

-- ArtLocation@V
INSERT INTO "joconde@V@UHF"."artlocation_history" ("artid", "valid_time")
VALUES ('RF321', '[1873,9999)'),
       ('RF2775', '[1877,9999)'),
       ('RF195216', '[1746,9999)');

-- ArtLocation_city@Vbx
INSERT INTO "joconde@V@UHF"."artlocation_city_since" ("artid", "city", "since")
VALUES ('RF321', 'Paris', '1882'),
       ('RF2775', 'Paris', '1896'),
       ('RF195216', 'Paris', '1952');

-- ArtLocation_site@Vbx
INSERT INTO "joconde@V@UHF"."artlocation_site_since" ("artid", "site", "since")
VALUES ('RF321', 'Musée du Louvre', '1882'),
       ('RF2775', 'Musée d''Orsay', '1986'),
       ('RF195216', 'Musée du Louvre', '1952');

-- ArtLocation_site@Vbe
INSERT INTO "joconde@V@UHF"."artlocation_site_during" ("artid", "site", "during")
VALUES ('RF321', 'Villa Bardini', '[1881,1881]'),
       ('RF2775', 'La maison du Petit-Gennevilliers', '[1878,1895]'),
       ('RF2775', 'Musée Luxembourg', '[1896,1929]'),
       ('RF2775', 'Musée du Louvre', '[1930,1946]'),
       ('RF2775', 'Jeu de Paume', '[1947,1985]');

-- ArtLocation_city@Vbe
INSERT INTO "joconde@V@UHF"."artlocation_city_during" ("artid", "city", "during")
VALUES ('RF321', 'Florence', '[1873,1881]'),
       ('RF2775', 'Gennevilliers', '[1878,1895]');

-- ArtLocation_site@Vxe
INSERT INTO "joconde@V@UHF"."artlocation_site_until" ("artid", "site", "until")
VALUES ('RF321', 'Villa Lemmi', '1880');

-- ArtLocation_city@Vxe : vide

-- ArtOwner@V
INSERT INTO "joconde@V@UHF"."artowner_history" ("artid", "valid_time")
VALUES ('RF321', '[1873,9999)'),
       ('RF2775', '[1877,9999)'),
       ('RF195216', '[1746,9999)');

-- ArtOwner_name@Vxe : vide

-- ArtOwner_name@Vbx
INSERT INTO "joconde@V@UHF"."artowner_name_since" ("artid", "name", "since")
VALUES ('RF321', 'État français', '1882'),
       ('RF2775', 'État français', '1896'),
       ('RF195216', 'État français', '1952');

-- ArtOwner_name@Vbe
INSERT INTO "joconde@V@UHF"."artowner_name_during" ("artid", "name", "during")
VALUES ('RF321', 'Paolo Lemmi', '[1873,1880]'),
       ('RF321', 'Stefano Bardini', '[1881,1881]'),
       ('RF2775', 'Gustave Caillebotte', '[1878,1893]');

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
