# Schéma relationnel (inféré) — MEDICDB

Ce schéma **n’est pas basé sur des Foreign Keys** (la base MEDICDB en contient 0). Il est **inféré** à partir des champs des modèles (surtout `Medic`) et de la présence de tables de référence (`dci`, `family`, `labos`, `formes`, `voie`, `presents`, `specialites`, etc.).

Objectif : te donner une vision « relationnelle » métier (ce qui *devrait* être des relations), même si la base actuelle stocke beaucoup de liens sous forme de **texte**.

---

## Relations clés (métier)

### Medic → DCI (1 → 4)
- `Medic.dci1`, `Medic.dci2`, `Medic.dci3`, `Medic.dci4` (string)
- correspondance logique vers `Dci.itemname` (string)
- Donc : **1 Medic référence 0..4 DCI**.

### Medic → Familles (1 → 3)
- `Medic.fam1`, `Medic.fam2`, `Medic.fam3` (string)
- correspondance logique vers `Families.itemname`

### Medic → Labo (N → 1)
- `Medic.labo` (string)
- correspondance logique vers `Labos.itemname`

### Medic → Forme / Voie (N → 1)
- `Medic.forme` (string) → `Formes.itemname`
- `Medic.voie` (string) → `Voies.itemname`

### Medic → Présentation (N → 1)
- `Medic.present` (string) → `Presents.itemname`

### Medic → Stock (1 → N)
- Table `stock` contient `Stock.medicid` (int)
- Le modèle `Medic` contient `recordid` (int)
- Relation logique : `Stock.medicid` **pointe** vers `Medic.recordid`.

### Medic ↔ Specialites via Specmedic (N ↔ N)
- Table de jointure `specmedic` avec :
  - `Specmedic.medicid` (int) → `Medic.recordid`
  - `Specmedic.specid` (int) → `Specialites.recordid`

---

## ERD (Mermaid)

```mermaid
erDiagram
  medic {
    int recordid PK
    string itemname
    string dci1
    string dci2
    string dci3
    string dci4
    string fam1
    string fam2
    string fam3
    string labo
    string forme
    string voie
    string present
  }

  dci {
    int recordid PK
    string itemname
  }

  family {
    int recordid PK
    string itemname
  }

  labos {
    int recordid PK
    string itemname
  }

  formes {
    int recordid PK
    string itemname
  }

  voie {
    int recordid PK
    string itemname
  }

  presents {
    int recordid PK
    string itemname
  }

  stock {
    int recordid PK
    int medicid
    string medicname
  }

  specialites {
    int recordid PK
    string itemname
  }

  specmedic {
    int recordid PK
    int medicid
    int specid
  }

  %% --- relations (INFERÉES) ---
  %% DCI 1..4 : ce ne sont pas des FK, mais une correspondance par itemname
  medic }o--o{ dci : "dci1..dci4 -> dci.itemname (match texte)"

  %% Familles 1..3 (match texte)
  medic }o--o{ family : "fam1..fam3 -> family.itemname (match texte)"

  %% Labo / Forme / Voie / Présentation (match texte)
  medic }o--|| labos : "labo -> labos.itemname (match texte)"
  medic }o--|| formes : "forme -> formes.itemname (match texte)"
  medic }o--|| voie : "voie -> voie.itemname (match texte)"
  medic }o--|| presents : "present -> presents.itemname (match texte)"

  %% Stock (clé int logique)
  medic ||--o{ stock : "stock.medicid -> medic.recordid (logique)"

  %% Spécialités via table de jointure
  medic ||--o{ specmedic : "specmedic.medicid"
  specialites ||--o{ specmedic : "specmedic.specid"
```

---

## Notes importantes

- Les liens marqués « match texte » sont fragiles : casse, espaces, abréviations, doublons…
- Pour un vrai schéma relationnel robuste, il faudrait (plus tard) :
  - des colonnes `...Id` (int) dans `medic` (ex: `formeId`, `voieId`, `laboId`, etc.)
  - + des contraintes FK en DB
  - + des propriétés de navigation EF (`FormeNavigation`, etc.)

Ce fichier n’implique aucun changement de code : il documente juste les relations métier attendues.
