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
INSERT INTO "joconde@V@BCDM"."artwork_during" ("artid", "title", "during")
VALUES ('RF321', 'Vénus et les trois Grâces offrant des présents à une jeune fille', '[1873,9999)'),
       ('RF2775', 'La Gare Saint Lazare', '[1877,9999)'),
       ('RF195216', 'Conversation dans un parc', '[1997,9999)'),
       ('RF195216', 'Portrait de Thomas Sandby et de sa femme', '[1877,1890]'),
       ('RF195216', 'Portrait de Thomas Gainsborough et de sa femme', '[1806,1876]');

-- ArtLocation@V
INSERT INTO "joconde@V@BCDM"."artlocation_during" ("artid", "site", "city", "during")
VALUES ('RF321', 'Villa Bardini', 'Florence', '[1881,1881]'),
       ('RF321', 'Musée du Louvre', 'Paris', '[1882,9999)'),
       ('RF2775', 'La maison du Petit-Gennevilliers', 'Gennevilliers', '[1878,1895]'),
       ('RF2775', 'Musée Luxembourg', 'Paris', '[1896,1929]'),
       ('RF2775', 'Musée du Louvre', 'Paris', '[1930,1946]'),
       ('RF2775', 'Jeu de Paume', 'Paris', '[1947,1985]'),
       ('RF2775', 'Musée d''Orsay', 'Paris', '[1986,9999)'),
       ('RF195216', 'Musée du Louvre', 'Paris', '[1952,9999)');

-- ArtOwner@V
INSERT INTO "joconde@V@BCDM"."artowner_during" ("artid", "name", "during")
VALUES ('RF321', 'Paolo Lemmi', '[1873,1880]'),
       ('RF321', 'Stefano Bardini', '[1881,1881]'),
       ('RF321', 'État français', '[1882,9999)'),
       ('RF2775', 'Claude Monet', '[1877,1877]'),
       ('RF2775', 'Gustave Caillebotte', '[1878,1893]'),
       ('RF2775', 'État français', '[1896,9999)'),
       ('RF195216', 'État français', '[1952,9999)');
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
