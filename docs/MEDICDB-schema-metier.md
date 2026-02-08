# Schéma métier (ERD) — AVICENNA / MEDICDB

Ce schéma est une **vue métier** : il décrit les **concepts** et leurs **relations**.

Important : dans la base actuelle, ces relations ne sont **pas** matérialisées par des Foreign Keys (FK=0). Plusieurs liens sont stockés sous forme de **texte** dans `medic` (ex: `medic.forme`, `medic.voie`, `medic.labo`, `medic.dci1..4`).

---

## Mapping rapide (métier → tables/champs)

- **Médicament** → table `medic` (PK: `recordid`)
- **DCI** → table `dci` (champ de référence: `itemname`)
  - Liens : `medic.dci1..dci4` (texte) ~ `dci.itemname`
- **Famille thérapeutique** → table `family` (champ `itemname`)
  - Liens : `medic.fam1..fam3` (texte) ~ `family.itemname`
- **Laboratoire** → table `labos` (champ `itemname`)
  - Lien : `medic.labo` (texte) ~ `labos.itemname`
- **Forme** → table `formes` (champ `itemname`)
  - Lien : `medic.forme` (texte) ~ `formes.itemname`
- **Voie** → table `voie` (champ `itemname`)
  - Lien : `medic.voie` (texte) ~ `voie.itemname`
- **Présentation** → table `presents` (champ `itemname`)
  - Lien : `medic.present` (texte) ~ `presents.itemname`
- **Stock** → table `stock`
  - Lien logique : `stock.medicid` (int) → `medic.recordid`
- **Spécialité** → table `specialites`
  - N↔N via table `specmedic` (`specmedic.medicid`, `specmedic.specid`)

---

## ERD (métier)

```mermaid
erDiagram
  MEDICAMENT {
    int id
    string nom
    string codeBarres
  }

  DCI {
    int id
    string nom
  }

  FAMILLE {
    int id
    string nom
  }

  LABO {
    int id
    string nom
  }

  FORME {
    int id
    string nom
  }

  VOIE {
    int id
    string nom
  }

  PRESENTATION {
    int id
    string nom
  }

  STOCK_LIGNE {
    int id
    int medicamentId
    int quantite
    date datePeremption
  }

  SPECIALITE {
    int id
    string nom
  }

  MEDIC_SPECIALITE {
    int id
    int medicamentId
    int specialiteId
  }

  %% --- relations (métier) ---

  %% 1 médicament contient 0..4 DCI (dci1..dci4)
  MEDICAMENT ||--o{ DCI : "0..4 (composition)"

  %% 1 médicament peut appartenir à 0..3 familles (fam1..fam3)
  MEDICAMENT ||--o{ FAMILLE : "0..3 (classification)"

  %% 1 labo fabrique 0..N médicaments
  LABO ||--o{ MEDICAMENT : "fabrique"

  %% 1 forme/voie/présentation sont partagées par 0..N médicaments
  FORME ||--o{ MEDICAMENT : "forme"
  VOIE ||--o{ MEDICAMENT : "voie"
  PRESENTATION ||--o{ MEDICAMENT : "présentation"

  %% 1 médicament a 0..N lignes de stock
  MEDICAMENT ||--o{ STOCK_LIGNE : "stock"

  %% N↔N médicament ↔ spécialité via table d'association
  MEDICAMENT ||--o{ MEDIC_SPECIALITE : "assoc"
  SPECIALITE ||--o{ MEDIC_SPECIALITE : "assoc"
```

---

## Remarque (qualité de donnée)

Comme plusieurs relations sont basées sur des champs texte, la relation métier dépend de la **qualité de normalisation** (trim/uppercase, doublons, abréviations). Pour un relationnel strict, il faudrait des colonnes `...Id` + FK + navigations EF Core.
