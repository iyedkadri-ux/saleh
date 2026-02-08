# Schéma MEDICDB (tables + clés)

Schéma généré depuis MariaDB (information_schema).

## Relations
- Foreign keys détectées: 0
- Donc le diagramme ci-dessous est un schéma **physique** (tables/colonnes) sans liens FK.

## ERD
```mermaid
erDiagram
  __EFMigrationsHistory {
    string MigrationId PK
    string ProductVersion
  }
  associates {
    int recordid PK
    string itemname
    datetime addedat
    datetime updatedat
    string address
    string email
    string gouvern
  }
  biologists {
    int recordid PK
    string itemname
    datetime addedat
    datetime updatedat
    string address
    string email
    string gouvern
  }
  catveic {
    int recordid PK
    string itemname
    datetime addedat
    datetime updatedat
    string code
    string description
    string pictogram
  }
  cilib {
    int recordid PK
    string itemname
    datetime addedat
    datetime updatedat
    string description
    int typeid
    string typename
  }
  cilist {
    int recordid PK
    int medicid
    datetime addedat
    datetime updatedat
    int ciid
    string ciname
    string description
  }
  cim10 {
    int recordid PK
    string itemname
    datetime addedat
    datetime updatedat
    string category
    string code
    int level
  }
  citypes {
    int recordid PK
    string itemname
    string subvalue
    datetime addedat
    datetime updatedat
  }
  dci {
    int recordid PK
    string itemname
    string subvalue
    datetime addedat
    datetime updatedat
    string iteminfo
  }
  dentists {
    int recordid PK
    string itemname
    datetime addedat
    datetime updatedat
    string address
    string email
    string gouvern
  }
  drugstores {
    int recordid PK
    string itemname
    datetime addedat
    datetime updatedat
    string address
    string email
    string fax
  }
  family {
    int recordid PK
    string itemname
    string subvalue
    datetime addedat
    datetime updatedat
  }
  formes {
    int recordid PK
    string itemname
    string subvalue
    string abname
    datetime addedat
    datetime updatedat
    string formgroup
  }
  gouvern {
    int recordid PK
    string itemname
    datetime addedat
    datetime updatedat
    string code
  }
  interact {
    int recordid PK
    datetime addedat
    datetime updatedat
    string conduite
    string dci1
    string dci2
    string description
  }
  labos {
    int recordid PK
    string itemname
    string subvalue
    datetime addedat
    datetime updatedat
  }
  localites {
    int recordid PK
    string itemname
    datetime addedat
    datetime updatedat
    int gouvernid
    string gouvernname
    string postalcode
  }
  medic {
    int recordid PK
    string itemname
    string medicid
    string barcode
    string dci
    string family
    string labo
  }
  poso {
    int recordid PK
    string itemname
    string subvalue
    datetime addedat
    datetime updatedat
    string conditions
    string nameformul
  }
  presents {
    int recordid PK
    string itemname
    string subvalue
    string abname
    datetime addedat
    datetime updatedat
  }
  radiologues {
    int recordid PK
    string itemname
    datetime addedat
    datetime updatedat
    string address
    string email
    string gouvern
  }
  specialites {
    int recordid PK
    string itemname
    string subvalue
    string abname
    datetime addedat
    datetime updatedat
  }
  specmedic {
    int recordid PK
    int medicid
    datetime addedat
    datetime updatedat
    string medicname
    int specid
    string specname
  }
  stock {
    int recordid PK
    int medicid
    datetime addedat
    datetime updatedat
    string batchno
    datetime expirydate
    int isalerted
  }
  voie {
    int recordid PK
    string itemname
    string subvalue
    string abname
    datetime addedat
    datetime updatedat
  }
```

