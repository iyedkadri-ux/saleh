-- Schéma métier (non cassant) : tables de liaison dérivées de medic.*
-- Objectif : matérialiser les relations métier sans modifier les tables existantes.
-- Base : MEDICDB (MariaDB)

START TRANSACTION;

-- =========================
-- 1) Tables de liaison
-- =========================

CREATE TABLE IF NOT EXISTS medic_dci_link (
  linkid INT NOT NULL AUTO_INCREMENT,
  medic_recordid INT NOT NULL,
  slot TINYINT NOT NULL,
  dci_name VARCHAR(100) NULL,
  dci_recordid INT NULL,
  createdat DATETIME NULL,
  updatedat DATETIME NULL,
  PRIMARY KEY (linkid),
  UNIQUE KEY UX_medic_dci (medic_recordid, slot),
  KEY IX_medic_dci_dci_recordid (dci_recordid),
  KEY IX_medic_dci_dci_name (dci_name)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS medic_family_link (
  linkid INT NOT NULL AUTO_INCREMENT,
  medic_recordid INT NOT NULL,
  slot TINYINT NOT NULL,
  family_name VARCHAR(80) NULL,
  family_recordid INT NULL,
  createdat DATETIME NULL,
  updatedat DATETIME NULL,
  PRIMARY KEY (linkid),
  UNIQUE KEY UX_medic_family (medic_recordid, slot),
  KEY IX_medic_family_recordid (family_recordid),
  KEY IX_medic_family_name (family_name)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS medic_labo_link (
  linkid INT NOT NULL AUTO_INCREMENT,
  medic_recordid INT NOT NULL,
  labo_name VARCHAR(100) NULL,
  labo_recordid INT NULL,
  createdat DATETIME NULL,
  updatedat DATETIME NULL,
  PRIMARY KEY (linkid),
  UNIQUE KEY UX_medic_labo (medic_recordid),
  KEY IX_medic_labo_recordid (labo_recordid),
  KEY IX_medic_labo_name (labo_name)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS medic_forme_link (
  linkid INT NOT NULL AUTO_INCREMENT,
  medic_recordid INT NOT NULL,
  forme_name VARCHAR(50) NULL,
  forme_recordid INT NULL,
  createdat DATETIME NULL,
  updatedat DATETIME NULL,
  PRIMARY KEY (linkid),
  UNIQUE KEY UX_medic_forme (medic_recordid),
  KEY IX_medic_forme_recordid (forme_recordid),
  KEY IX_medic_forme_name (forme_name)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS medic_voie_link (
  linkid INT NOT NULL AUTO_INCREMENT,
  medic_recordid INT NOT NULL,
  voie_name VARCHAR(40) NULL,
  voie_recordid INT NULL,
  createdat DATETIME NULL,
  updatedat DATETIME NULL,
  PRIMARY KEY (linkid),
  UNIQUE KEY UX_medic_voie (medic_recordid),
  KEY IX_medic_voie_recordid (voie_recordid),
  KEY IX_medic_voie_name (voie_name)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS medic_present_link (
  linkid INT NOT NULL AUTO_INCREMENT,
  medic_recordid INT NOT NULL,
  present_name VARCHAR(80) NULL,
  present_recordid INT NULL,
  createdat DATETIME NULL,
  updatedat DATETIME NULL,
  PRIMARY KEY (linkid),
  UNIQUE KEY UX_medic_present (medic_recordid),
  KEY IX_medic_present_recordid (present_recordid),
  KEY IX_medic_present_name (present_name)
) ENGINE=InnoDB;

-- =========================
-- 2) (Re)population
-- =========================

-- On “reconstruit” à partir de medic.* pour éviter les doublons.
DELETE FROM medic_dci_link;
DELETE FROM medic_family_link;
DELETE FROM medic_labo_link;
DELETE FROM medic_forme_link;
DELETE FROM medic_voie_link;
DELETE FROM medic_present_link;

-- Helper join condition : match texte insensible à la casse et trim.

-- DCI slots 1..4
INSERT INTO medic_dci_link (medic_recordid, slot, dci_name, dci_recordid, createdat)
SELECT m.recordid, 1,
       NULLIF(TRIM(m.dci1), ''),
       d.recordid,
       NOW()
FROM medic m
LEFT JOIN dci d ON UPPER(TRIM(d.itemname)) = UPPER(TRIM(m.dci1))
WHERE NULLIF(TRIM(m.dci1), '') IS NOT NULL;

INSERT INTO medic_dci_link (medic_recordid, slot, dci_name, dci_recordid, createdat)
SELECT m.recordid, 2,
       NULLIF(TRIM(m.dci2), ''),
       d.recordid,
       NOW()
FROM medic m
LEFT JOIN dci d ON UPPER(TRIM(d.itemname)) = UPPER(TRIM(m.dci2))
WHERE NULLIF(TRIM(m.dci2), '') IS NOT NULL;

INSERT INTO medic_dci_link (medic_recordid, slot, dci_name, dci_recordid, createdat)
SELECT m.recordid, 3,
       NULLIF(TRIM(m.dci3), ''),
       d.recordid,
       NOW()
FROM medic m
LEFT JOIN dci d ON UPPER(TRIM(d.itemname)) = UPPER(TRIM(m.dci3))
WHERE NULLIF(TRIM(m.dci3), '') IS NOT NULL;

INSERT INTO medic_dci_link (medic_recordid, slot, dci_name, dci_recordid, createdat)
SELECT m.recordid, 4,
       NULLIF(TRIM(m.dci4), ''),
       d.recordid,
       NOW()
FROM medic m
LEFT JOIN dci d ON UPPER(TRIM(d.itemname)) = UPPER(TRIM(m.dci4))
WHERE NULLIF(TRIM(m.dci4), '') IS NOT NULL;

-- Families slots 1..3
INSERT INTO medic_family_link (medic_recordid, slot, family_name, family_recordid, createdat)
SELECT m.recordid, 1,
       NULLIF(TRIM(m.fam1), ''),
       f.recordid,
       NOW()
FROM medic m
LEFT JOIN family f ON UPPER(TRIM(f.itemname)) = UPPER(TRIM(m.fam1))
WHERE NULLIF(TRIM(m.fam1), '') IS NOT NULL;

INSERT INTO medic_family_link (medic_recordid, slot, family_name, family_recordid, createdat)
SELECT m.recordid, 2,
       NULLIF(TRIM(m.fam2), ''),
       f.recordid,
       NOW()
FROM medic m
LEFT JOIN family f ON UPPER(TRIM(f.itemname)) = UPPER(TRIM(m.fam2))
WHERE NULLIF(TRIM(m.fam2), '') IS NOT NULL;

INSERT INTO medic_family_link (medic_recordid, slot, family_name, family_recordid, createdat)
SELECT m.recordid, 3,
       NULLIF(TRIM(m.fam3), ''),
       f.recordid,
       NOW()
FROM medic m
LEFT JOIN family f ON UPPER(TRIM(f.itemname)) = UPPER(TRIM(m.fam3))
WHERE NULLIF(TRIM(m.fam3), '') IS NOT NULL;

-- Labo (1)
INSERT INTO medic_labo_link (medic_recordid, labo_name, labo_recordid, createdat)
SELECT m.recordid,
       NULLIF(TRIM(m.labo), ''),
       l.recordid,
       NOW()
FROM medic m
LEFT JOIN labos l ON UPPER(TRIM(l.itemname)) = UPPER(TRIM(m.labo))
WHERE NULLIF(TRIM(m.labo), '') IS NOT NULL;

-- Forme (1)
INSERT INTO medic_forme_link (medic_recordid, forme_name, forme_recordid, createdat)
SELECT m.recordid,
       NULLIF(TRIM(m.forme), ''),
       fo.recordid,
       NOW()
FROM medic m
LEFT JOIN formes fo ON UPPER(TRIM(fo.itemname)) = UPPER(TRIM(m.forme))
WHERE NULLIF(TRIM(m.forme), '') IS NOT NULL;

-- Voie (1)
INSERT INTO medic_voie_link (medic_recordid, voie_name, voie_recordid, createdat)
SELECT m.recordid,
       NULLIF(TRIM(m.voie), ''),
       v.recordid,
       NOW()
FROM medic m
LEFT JOIN voie v ON UPPER(TRIM(v.itemname)) = UPPER(TRIM(m.voie))
WHERE NULLIF(TRIM(m.voie), '') IS NOT NULL;

-- Présentation (1)
INSERT INTO medic_present_link (medic_recordid, present_name, present_recordid, createdat)
SELECT m.recordid,
       NULLIF(TRIM(m.present), ''),
       p.recordid,
       NOW()
FROM medic m
LEFT JOIN presents p ON UPPER(TRIM(p.itemname)) = UPPER(TRIM(m.present))
WHERE NULLIF(TRIM(m.present), '') IS NOT NULL;

-- =========================
-- 3) Vues pratiques (lecture)
-- =========================

CREATE OR REPLACE VIEW v_medic_dci AS
SELECT
  m.recordid AS medic_recordid,
  m.itemname AS medic_name,
  l.slot,
  l.dci_name,
  l.dci_recordid,
  d.itemname AS dci_canonical_name
FROM medic m
JOIN medic_dci_link l ON l.medic_recordid = m.recordid
LEFT JOIN dci d ON d.recordid = l.dci_recordid;

CREATE OR REPLACE VIEW v_medic_family AS
SELECT
  m.recordid AS medic_recordid,
  m.itemname AS medic_name,
  l.slot,
  l.family_name,
  l.family_recordid,
  f.itemname AS family_canonical_name
FROM medic m
JOIN medic_family_link l ON l.medic_recordid = m.recordid
LEFT JOIN family f ON f.recordid = l.family_recordid;

CREATE OR REPLACE VIEW v_medic_refs AS
SELECT
  m.recordid AS medic_recordid,
  m.itemname AS medic_name,
  labo.labo_name,
  labo.labo_recordid,
  fo.forme_name,
  fo.forme_recordid,
  v.voie_name,
  v.voie_recordid,
  pr.present_name,
  pr.present_recordid
FROM medic m
LEFT JOIN medic_labo_link labo ON labo.medic_recordid = m.recordid
LEFT JOIN medic_forme_link fo ON fo.medic_recordid = m.recordid
LEFT JOIN medic_voie_link v ON v.medic_recordid = m.recordid
LEFT JOIN medic_present_link pr ON pr.medic_recordid = m.recordid;

COMMIT;
