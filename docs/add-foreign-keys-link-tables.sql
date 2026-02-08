-- Ajout des contraintes relationnelles (FK) sur les tables de liaison
-- Objectif: rendre la BD "relationnelle" côté MariaDB (Designer phpMyAdmin)
-- Non destructif: ne touche pas aux tables existantes (medic, dci, etc.)

SET @db := DATABASE();
SELECT CONCAT('Using database: ', @db) AS info;

-- Idempotence: on drop uniquement si la contrainte existe déjà

-- medic_dci_link
ALTER TABLE medic_dci_link
  DROP FOREIGN KEY IF EXISTS FK_medic_dci_link_medic,
  DROP FOREIGN KEY IF EXISTS FK_medic_dci_link_dci;

ALTER TABLE medic_dci_link
  ADD CONSTRAINT FK_medic_dci_link_medic
    FOREIGN KEY (medic_recordid) REFERENCES medic(recordid)
    ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT FK_medic_dci_link_dci
    FOREIGN KEY (dci_recordid) REFERENCES dci(recordid)
    ON DELETE RESTRICT ON UPDATE CASCADE;

-- medic_family_link (note: table de référence = family)
ALTER TABLE medic_family_link
  DROP FOREIGN KEY IF EXISTS FK_medic_family_link_medic,
  DROP FOREIGN KEY IF EXISTS FK_medic_family_link_family;

ALTER TABLE medic_family_link
  ADD CONSTRAINT FK_medic_family_link_medic
    FOREIGN KEY (medic_recordid) REFERENCES medic(recordid)
    ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT FK_medic_family_link_family
    FOREIGN KEY (family_recordid) REFERENCES family(recordid)
    ON DELETE RESTRICT ON UPDATE CASCADE;

-- medic_forme_link
ALTER TABLE medic_forme_link
  DROP FOREIGN KEY IF EXISTS FK_medic_forme_link_medic,
  DROP FOREIGN KEY IF EXISTS FK_medic_forme_link_formes;

ALTER TABLE medic_forme_link
  ADD CONSTRAINT FK_medic_forme_link_medic
    FOREIGN KEY (medic_recordid) REFERENCES medic(recordid)
    ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT FK_medic_forme_link_formes
    FOREIGN KEY (forme_recordid) REFERENCES formes(recordid)
    ON DELETE RESTRICT ON UPDATE CASCADE;

-- medic_voie_link (note: table de référence = voie)
ALTER TABLE medic_voie_link
  DROP FOREIGN KEY IF EXISTS FK_medic_voie_link_medic,
  DROP FOREIGN KEY IF EXISTS FK_medic_voie_link_voie;

ALTER TABLE medic_voie_link
  ADD CONSTRAINT FK_medic_voie_link_medic
    FOREIGN KEY (medic_recordid) REFERENCES medic(recordid)
    ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT FK_medic_voie_link_voie
    FOREIGN KEY (voie_recordid) REFERENCES voie(recordid)
    ON DELETE RESTRICT ON UPDATE CASCADE;

-- medic_present_link
ALTER TABLE medic_present_link
  DROP FOREIGN KEY IF EXISTS FK_medic_present_link_medic,
  DROP FOREIGN KEY IF EXISTS FK_medic_present_link_presents;

ALTER TABLE medic_present_link
  ADD CONSTRAINT FK_medic_present_link_medic
    FOREIGN KEY (medic_recordid) REFERENCES medic(recordid)
    ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT FK_medic_present_link_presents
    FOREIGN KEY (present_recordid) REFERENCES presents(recordid)
    ON DELETE RESTRICT ON UPDATE CASCADE;

-- medic_labo_link
ALTER TABLE medic_labo_link
  DROP FOREIGN KEY IF EXISTS FK_medic_labo_link_medic,
  DROP FOREIGN KEY IF EXISTS FK_medic_labo_link_labos;

ALTER TABLE medic_labo_link
  ADD CONSTRAINT FK_medic_labo_link_medic
    FOREIGN KEY (medic_recordid) REFERENCES medic(recordid)
    ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT FK_medic_labo_link_labos
    FOREIGN KEY (labo_recordid) REFERENCES labos(recordid)
    ON DELETE RESTRICT ON UPDATE CASCADE;

-- Vérification rapide
SELECT 'FKs medic_dci_link' AS info;
SHOW CREATE TABLE medic_dci_link;
