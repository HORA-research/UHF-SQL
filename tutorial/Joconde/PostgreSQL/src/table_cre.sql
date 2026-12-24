/*
-- =========================================================================== A
Exemple : Joconde
Encodage : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateform : PostgreSQL 9.6+
Version : 1.0.0a
Statut : stable
Objet : Création du schéma et des tables pour l'exemple joconde
-- =========================================================================== A
*/
--
create schema "joconde";
--
set schema 'joconde';
--
create table "joconde".ArtWork
(
  artId  varchar(10)  not null,
  title  varchar(100)  not null
);

create table "joconde".ArtOwner
(
  artId varchar(10) not null,
  name  varchar(60) not null
);

create table "joconde".ArtLocation
(
  artId varchar(10) not null,
  site  varchar(60) not null,
  city  varchar(60) not null
);
--
/*
-- =========================================================================== Z
Contributeurs :
  (ZZ)  Zeineb.Zaiet@USherbrooke.ca

Tâches projetées :


-- -----------------------------------------------------------------------------
-- Fin de table_cre.sql
-- =========================================================================== Z
*/
