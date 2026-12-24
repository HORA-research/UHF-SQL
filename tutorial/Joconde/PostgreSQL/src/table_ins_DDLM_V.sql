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

-- ArtWork@Vbx
INSERT INTO "joconde@V@DDLM"."artwork_since" ("artid", "since", "title", "title_since")
VALUES ('RF321', '1873', 'Vénus et les trois Grâces offrant des présents à une jeune fille', '2025'),
       ('RF2775', '1877', 'La Gare Saint Lazare', '1877'),
       ('RF195216', '1746', 'Conversation dans un parc', '1997');

-- ArtWork@Vbe
INSERT INTO "joconde@V@DDLM"."artwork_during" ("artid", "during")
VALUES ('RF195216', '[1746,1890]');

-- ArtWork_title@Vbe
INSERT INTO "joconde@V@DDLM"."artwork_title_during" ("artid", "title", "during")
VALUES ('RF195216', 'Portrait de Thomas Sandby et de sa femme', '[1877,1890]'),
       ('RF195216', 'Portrait de Thomas Gainsborough et de sa femme', '[1806,1876]');

-- ArtLocation@Vbx
INSERT INTO "joconde@V@DDLM"."artlocation_since" ("artid", "since", "site", "site_since", "city", "city_since")
VALUES ('RF321', '1873', 'Musée du Louvre', '1882', 'Paris', '1882'),
       ('RF2775', '1877', 'Musée d''Orsay', '1986', 'Paris', '1896'),
       ('RF195216', '1746', 'Musée du Louvre', '1952', 'Paris', '1952');

-- ArtLocation@Vbe : vide

-- ArtLocation_city@Vbe
INSERT INTO "joconde@V@DDLM"."artlocation_city_during" ("artid", "city", "during")
VALUES ('RF321', 'Florence', '[1873,1881]'),
       ('RF2775', 'Gennevilliers', '[1878,1895]');

-- ArtLocation_site@Vbe
INSERT INTO "joconde@V@DDLM"."artlocation_site_during" ("artid", "site", "during")
VALUES ('RF321', 'Villa Bardini', '[1881,1881]'),
       ('RF2775', 'La maison du Petit-Gennevilliers', '[1878,1895]'),
       ('RF2775', 'Musée Luxembourg', '[1896,1929]'),
       ('RF2775', 'Musée du Louvre', '[1930,1946]'),
       ('RF2775', 'Jeu de Paume', '[1947,1985]');

-- ArtOwner@Vbx
INSERT INTO "joconde@V@DDLM"."artowner_since" ("artid", "since", "name", "name_since")
VALUES ('RF321', '1873', 'État français', '1882'),
       ('RF2775', '1877', 'État français', '1896'),
       ('RF195216', '1746', 'État français', '1952');

-- ArtOwner@Vbe : vide

-- ArtOwner_name@Vbe
INSERT INTO "joconde@V@DDLM"."artowner_name_during" ("artid", "name", "during")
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
