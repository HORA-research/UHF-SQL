/*
-- =========================================================================== A
Exemple    : joconde
Encodage   : UTF-8, sans BOM, fin de ligne Unix (LF)
Plateforme : IBM DB2
Version    : 0.1.0a
Statut     : stable
Objet      : Schéma de joconde pour tester la construction d'un schéma UHF.
-- =========================================================================== A
*/

--
create schema "joconde";
--
set schema 'joconde';
--
create table joconde.ArtWork
(
    artId  varchar(10)  not null,
    title  varchar(100)  not null
);

create table joconde.ArtOwner
(
    artId varchar(10) not null,
    name  varchar(60) not null
);

create table joconde.ArtLocation
(
    artId varchar(10) not null,
    site  varchar(60) not null,
    city  varchar(60) not null
);
--
/*
-- =========================================================================== Z
Auteur   : Zeineb.Zaiet@usherbrooke.ca
-- =========================================================================== Z
*/
