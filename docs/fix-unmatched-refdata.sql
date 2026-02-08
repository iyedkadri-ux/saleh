-- Complète les tables de référence à partir des liens non résolus
-- Objectif : réduire les unmatched (match texte -> recordid) sans modifier les tables existantes.

START TRANSACTION;

-- =========================
-- 1) Ajouter les PRESENTATIONS manquantes
-- =========================

INSERT INTO presents (itemname, abname, subvalue, addedat, updatedat)
SELECT x.present_name, '', '', NOW(), NOW()
FROM (
    SELECT DISTINCT NULLIF(TRIM(present_name), '') AS present_name
    FROM medic_present_link
    WHERE present_name IS NOT NULL AND present_recordid IS NULL
) x
WHERE x.present_name IS NOT NULL
  AND NOT EXISTS (
      SELECT 1
      FROM presents p
      WHERE UPPER(TRIM(p.itemname)) = UPPER(TRIM(x.present_name))
  );

-- =========================
-- 2) Ajouter les DCI manquantes
-- =========================

INSERT INTO dci (itemname, subvalue, iteminfo, addedat, updatedat)
SELECT x.dci_name, '', '', NOW(), NOW()
FROM (
    SELECT DISTINCT NULLIF(TRIM(dci_name), '') AS dci_name
    FROM medic_dci_link
    WHERE dci_name IS NOT NULL AND dci_recordid IS NULL
) x
WHERE x.dci_name IS NOT NULL
  AND NOT EXISTS (
      SELECT 1
      FROM dci d
      WHERE UPPER(TRIM(d.itemname)) = UPPER(TRIM(x.dci_name))
  );

-- =========================
-- 3) Résoudre les recordid dans les tables de lien
-- =========================

UPDATE medic_present_link l
JOIN presents p
  ON UPPER(TRIM(p.itemname)) = UPPER(TRIM(l.present_name))
SET l.present_recordid = p.recordid,
    l.updatedat = NOW()
WHERE l.present_name IS NOT NULL
  AND l.present_recordid IS NULL;

UPDATE medic_dci_link l
JOIN dci d
  ON UPPER(TRIM(d.itemname)) = UPPER(TRIM(l.dci_name))
SET l.dci_recordid = d.recordid,
    l.updatedat = NOW()
WHERE l.dci_name IS NOT NULL
  AND l.dci_recordid IS NULL;

COMMIT;
