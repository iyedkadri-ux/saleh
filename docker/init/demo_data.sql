-- AVCNDB - Donnees de demonstration
SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE stock;
TRUNCATE TABLE interact;
TRUNCATE TABLE medic;
TRUNCATE TABLE dci;
TRUNCATE TABLE family;
TRUNCATE TABLE labos;
TRUNCATE TABLE formes;
TRUNCATE TABLE voie;
TRUNCATE TABLE presents;
TRUNCATE TABLE gouvern;
TRUNCATE TABLE cim10;
TRUNCATE TABLE citypes;

-- FAMILLES
INSERT INTO family (itemname, subvalue, addedat) VALUES
('ANTIBIOTIQUES', 'Anti-infectieux', NOW()),
('ANTALGIQUES', 'Douleur', NOW()),
('ANTI-INFLAMMATOIRES', 'Inflammation', NOW()),
('ANTIHYPERTENSEURS', 'Cardiovasculaire', NOW()),
('ANTIDIABETIQUES', 'Metabolisme', NOW()),
('ANTIHISTAMINIQUES', 'Allergie', NOW()),
('ANXIOLYTIQUES', 'Systeme nerveux', NOW()),
('ANTIDEPRESSEURS', 'Systeme nerveux', NOW()),
('ANTICOAGULANTS', 'Cardiovasculaire', NOW()),
('DIURETIQUES', 'Cardiovasculaire', NOW()),
('ANTIACIDES', 'Gastro-enterologie', NOW()),
('VITAMINES', 'Supplements', NOW());

-- DCI
INSERT INTO dci (itemname, subvalue, iteminfo, addedat) VALUES
('PARACETAMOL', 'Antalgique', 'Antalgique antipyretique palier 1', NOW()),
('IBUPROFENE', 'AINS', 'Anti-inflammatoire non steroidien', NOW()),
('AMOXICILLINE', 'Antibiotique', 'Antibiotique beta-lactamine', NOW()),
('METFORMINE', 'Biguanide', 'Antidiabetique oral', NOW()),
('AMLODIPINE', 'Inhibiteur calcique', 'Antihypertenseur', NOW()),
('OMEPRAZOLE', 'IPP', 'Inhibiteur pompe protons', NOW()),
('ATORVASTATINE', 'Statine', 'Hypolipemiant', NOW()),
('LOSARTAN', 'ARA II', 'Antagoniste angiotensine II', NOW()),
('METOPROLOL', 'Beta-bloquant', 'Beta-bloquant cardioselectif', NOW()),
('FUROSEMIDE', 'Diuretique', 'Diuretique anse', NOW()),
('ALPRAZOLAM', 'Benzodiazepine', 'Anxiolytique', NOW()),
('CETIRIZINE', 'Antihistaminique', 'Antihistaminique H1', NOW()),
('ASPIRINE', 'Antiagregant', 'Antiagregant plaquettaire', NOW()),
('DICLOFENAC', 'AINS', 'AINS puissant', NOW()),
('TRAMADOL', 'Opioide', 'Antalgique palier 2', NOW()),
('CIPROFLOXACINE', 'Fluoroquinolone', 'Antibiotique', NOW()),
('AZITHROMYCINE', 'Macrolide', 'Antibiotique macrolide', NOW()),
('PREDNISOLONE', 'Corticoide', 'Corticoide anti-inflammatoire', NOW()),
('WARFARINE', 'AVK', 'Anticoagulant AVK', NOW()),
('INSULINE', 'Hormone', 'Hormone hypoglycemiante', NOW());

-- LABORATOIRES
INSERT INTO labos (itemname, subvalue, addedat) VALUES
('SANOFI', 'France', NOW()),
('PFIZER', 'USA', NOW()),
('NOVARTIS', 'Suisse', NOW()),
('ROCHE', 'Suisse', NOW()),
('GSK', 'Royaume-Uni', NOW()),
('BAYER', 'Allemagne', NOW()),
('JOHNSON', 'USA', NOW()),
('MERCK', 'USA', NOW()),
('ABBVIE', 'USA', NOW()),
('ASTRAZENECA', 'Royaume-Uni', NOW()),
('EL KENDI', 'Algerie', NOW()),
('SAIDAL', 'Algerie', NOW()),
('BIOPHARM', 'Algerie', NOW()),
('LDM', 'Algerie', NOW()),
('PHARMALLIANCE', 'Algerie', NOW());

-- FORMES
INSERT INTO formes (itemname, subvalue, formgroup, abname, posoform, posoname, addedat) VALUES
('COMPRIME', 'Oral solide', 'ORAL', 'CPR', 'comprime', 'comprimes', NOW()),
('GELULE', 'Oral solide', 'ORAL', 'GEL', 'gelule', 'gelules', NOW()),
('SIROP', 'Oral liquide', 'ORAL', 'SIR', 'ml', 'ml', NOW()),
('INJECTABLE', 'Parenteral', 'INJ', 'INJ', 'ampoule', 'ampoules', NOW()),
('SUPPOSITOIRE', 'Rectal', 'REC', 'SUP', 'suppositoire', 'suppositoires', NOW()),
('POMMADE', 'Topique', 'TOP', 'POM', 'application', 'applications', NOW()),
('COLLYRE', 'Ophtalmique', 'OPH', 'COL', 'goutte', 'gouttes', NOW()),
('SUSPENSION BUVABLE', 'Oral liquide', 'ORAL', 'SUS', 'ml', 'ml', NOW()),
('COMPRIME EFFERVESCENT', 'Oral solide', 'ORAL', 'CPR EFF', 'comprime', 'comprimes', NOW()),
('PATCH', 'Transdermique', 'TD', 'PAT', 'patch', 'patchs', NOW()),
('SPRAY NASAL', 'Nasal', 'NAS', 'SPR', 'pulverisation', 'pulverisations', NOW()),
('CREME', 'Topique', 'TOP', 'CRM', 'application', 'applications', NOW()),
('SACHET', 'Oral solide', 'ORAL', 'SACH', 'sachet', 'sachets', NOW());

-- VOIES
INSERT INTO voie (itemname, abname, subvalue, addedat) VALUES
('ORALE', 'PO', 'Par la bouche', NOW()),
('INTRAVEINEUSE', 'IV', 'Dans la veine', NOW()),
('INTRAMUSCULAIRE', 'IM', 'Dans le muscle', NOW()),
('SOUS-CUTANEE', 'SC', 'Sous la peau', NOW()),
('RECTALE', 'REC', 'Par le rectum', NOW()),
('TOPIQUE', 'TOP', 'Sur la peau', NOW()),
('OPHTALMIQUE', 'OPH', 'Dans les yeux', NOW()),
('NASALE', 'NAS', 'Par le nez', NOW()),
('INHALATION', 'INH', 'Par les poumons', NOW()),
('TRANSDERMIQUE', 'TD', 'A travers la peau', NOW());

-- PRESENTATIONS
INSERT INTO presents (itemname, abname, subvalue, addedat) VALUES
('Boite de 10', 'B10', '10 unites', NOW()),
('Boite de 20', 'B20', '20 unites', NOW()),
('Boite de 30', 'B30', '30 unites', NOW()),
('Boite de 60', 'B60', '60 unites', NOW()),
('Flacon 100ml', 'FL100', '100 ml', NOW()),
('Flacon 200ml', 'FL200', '200 ml', NOW()),
('Tube 30g', 'T30', '30 grammes', NOW()),
('Tube 50g', 'T50', '50 grammes', NOW()),
('Ampoule 2ml', 'AMP2', '2 ml', NOW()),
('Ampoule 5ml', 'AMP5', '5 ml', NOW());

-- MEDICAMENTS
INSERT INTO medic (medicno, medicid, barcode, pctcode, amm, itemname, shortname, basename, forme, voie, formgroup, groupid, present, colisage, posology, dci1, dci2, dci3, dci4, dci, fam1, fam2, fam3, family, specialite, pediatric, veic, isap, isic, price, refprice, ictx, icamount, ocamount, pamount, tableau, pctprice, timbrepct, netprice, labo, dose1, dose2, dose3, dose4, dose5, u1, u2, u3, u4, u5, ucol, unite, nameform, indication, mgarde, monogat, ciat, addedat, isactive, rowtype, itemtype, tatouage, isotc) VALUES
(1, 'MED001', '3400930000001', 'PCT001', 'AMM001', 'DOLIPRANE 500MG CPR', 'DOLIPRANE 500', 'DOLIPRANE', 'COMPRIME', 'ORALE', 'ORAL', 1, 'Boite de 16', 16, '1 a 2 comprimes toutes les 4 a 6 heures', 'PARACETAMOL', '', '', '', 'PARACETAMOL', 'ANTALGIQUES', '', '', 'ANTALGIQUES', 'ANTALGIE', 0, 'VERT', 0, 0, 250, 200, 0, 0, 0, 0, 'A', 250, 0, 250, 'SANOFI', '500', '', '', '', '', 'MG', '', '', '', '', 'CPR', 16, 'DOLIPRANE 500MG COMPRIME', 'Douleurs et fievre', '', NOW(), NOW(), NOW(), 1, 'MED', 1, '', 1),
(2, 'MED002', '3400930000002', 'PCT002', 'AMM002', 'DOLIPRANE 1000MG CPR', 'DOLIPRANE 1000', 'DOLIPRANE', 'COMPRIME', 'ORALE', 'ORAL', 1, 'Boite de 8', 8, '1 comprime toutes les 6 a 8 heures', 'PARACETAMOL', '', '', '', 'PARACETAMOL', 'ANTALGIQUES', '', '', 'ANTALGIQUES', 'ANTALGIE', 0, 'VERT', 0, 0, 320, 260, 0, 0, 0, 0, 'A', 320, 0, 320, 'SANOFI', '1000', '', '', '', '', 'MG', '', '', '', '', 'CPR', 8, 'DOLIPRANE 1000MG COMPRIME', 'Douleurs et fievre', '', NOW(), NOW(), NOW(), 1, 'MED', 1, '', 1),
(3, 'MED003', '3400930000003', 'PCT003', 'AMM003', 'EFFERALGAN 500MG EFF', 'EFFERALGAN 500', 'EFFERALGAN', 'COMPRIME EFFERVESCENT', 'ORALE', 'ORAL', 1, 'Boite de 16', 16, '1 a 2 comprimes toutes les 4 a 6 heures', 'PARACETAMOL', '', '', '', 'PARACETAMOL', 'ANTALGIQUES', '', '', 'ANTALGIQUES', 'ANTALGIE', 0, 'VERT', 0, 0, 280, 220, 0, 0, 0, 0, 'A', 280, 0, 280, 'SANOFI', '500', '', '', '', '', 'MG', '', '', '', '', 'CPR', 16, 'EFFERALGAN 500MG EFFERVESCENT', 'Douleurs et fievre', '', NOW(), NOW(), NOW(), 1, 'MED', 1, '', 1),
(4, 'MED004', '3400930000004', 'PCT004', 'AMM004', 'ADVIL 400MG CPR', 'ADVIL 400', 'ADVIL', 'COMPRIME', 'ORALE', 'ORAL', 1, 'Boite de 20', 20, '1 comprime 3 fois par jour', 'IBUPROFENE', '', '', '', 'IBUPROFENE', 'ANTI-INFLAMMATOIRES', '', '', 'ANTI-INFLAMMATOIRES', 'RHUMATOLOGIE', 0, 'VERT', 0, 0, 450, 380, 0, 0, 0, 0, 'A', 450, 0, 450, 'PFIZER', '400', '', '', '', '', 'MG', '', '', '', '', 'CPR', 20, 'ADVIL 400MG COMPRIME', 'Douleurs et inflammation', '', NOW(), NOW(), NOW(), 1, 'MED', 1, '', 1),
(5, 'MED005', '3400930000005', 'PCT005', 'AMM005', 'NUROFEN 200MG CPR', 'NUROFEN 200', 'NUROFEN', 'COMPRIME', 'ORALE', 'ORAL', 1, 'Boite de 20', 20, '1 a 2 comprimes 3 fois par jour', 'IBUPROFENE', '', '', '', 'IBUPROFENE', 'ANTI-INFLAMMATOIRES', '', '', 'ANTI-INFLAMMATOIRES', 'RHUMATOLOGIE', 0, 'VERT', 0, 0, 380, 320, 0, 0, 0, 0, 'A', 380, 0, 380, 'ROCHE', '200', '', '', '', '', 'MG', '', '', '', '', 'CPR', 20, 'NUROFEN 200MG COMPRIME', 'Douleurs et inflammation', '', NOW(), NOW(), NOW(), 1, 'MED', 1, '', 1),
(6, 'MED006', '3400930000006', 'PCT006', 'AMM006', 'AMOXIL 500MG GEL', 'AMOXIL 500', 'AMOXIL', 'GELULE', 'ORALE', 'ORAL', 1, 'Boite de 12', 12, '1 gelule 3 fois par jour', 'AMOXICILLINE', '', '', '', 'AMOXICILLINE', 'ANTIBIOTIQUES', '', '', 'ANTIBIOTIQUES', 'INFECTIOLOGIE', 0, 'ROUGE', 1, 0, 520, 450, 0, 0, 0, 0, 'A', 520, 0, 520, 'GSK', '500', '', '', '', '', 'MG', '', '', '', '', 'GEL', 12, 'AMOXIL 500MG GELULE', 'Infections bacteriennes', '', NOW(), NOW(), NOW(), 1, 'MED', 1, '', 0),
(7, 'MED007', '3400930000007', 'PCT007', 'AMM007', 'CLAMOXYL 1G CPR', 'CLAMOXYL 1G', 'CLAMOXYL', 'COMPRIME', 'ORALE', 'ORAL', 1, 'Boite de 14', 14, '1 comprime 2 fois par jour', 'AMOXICILLINE', '', '', '', 'AMOXICILLINE', 'ANTIBIOTIQUES', '', '', 'ANTIBIOTIQUES', 'INFECTIOLOGIE', 0, 'ROUGE', 1, 0, 680, 580, 0, 0, 0, 0, 'A', 680, 0, 680, 'GSK', '1000', '', '', '', '', 'MG', '', '', '', '', 'CPR', 14, 'CLAMOXYL 1G COMPRIME', 'Infections bacteriennes', '', NOW(), NOW(), NOW(), 1, 'MED', 1, '', 0),
(8, 'MED008', '3400930000008', 'PCT008', 'AMM008', 'GLUCOPHAGE 850MG CPR', 'GLUCOPHAGE 850', 'GLUCOPHAGE', 'COMPRIME', 'ORALE', 'ORAL', 1, 'Boite de 30', 30, '1 comprime 2 a 3 fois par jour', 'METFORMINE', '', '', '', 'METFORMINE', 'ANTIDIABETIQUES', '', '', 'ANTIDIABETIQUES', 'DIABETOLOGIE', 0, 'VERT', 0, 0, 420, 350, 0, 0, 0, 0, 'A', 420, 0, 420, 'MERCK', '850', '', '', '', '', 'MG', '', '', '', '', 'CPR', 30, 'GLUCOPHAGE 850MG COMPRIME', 'Diabete type 2', '', NOW(), NOW(), NOW(), 1, 'MED', 1, '', 0),
(9, 'MED009', '3400930000009', 'PCT009', 'AMM009', 'GLUCOPHAGE 1000MG CPR', 'GLUCOPHAGE 1000', 'GLUCOPHAGE', 'COMPRIME', 'ORALE', 'ORAL', 1, 'Boite de 30', 30, '1 comprime 2 a 3 fois par jour', 'METFORMINE', '', '', '', 'METFORMINE', 'ANTIDIABETIQUES', '', '', 'ANTIDIABETIQUES', 'DIABETOLOGIE', 0, 'VERT', 0, 0, 480, 400, 0, 0, 0, 0, 'A', 480, 0, 480, 'MERCK', '1000', '', '', '', '', 'MG', '', '', '', '', 'CPR', 30, 'GLUCOPHAGE 1000MG COMPRIME', 'Diabete type 2', '', NOW(), NOW(), NOW(), 1, 'MED', 1, '', 0),
(10, 'MED010', '3400930000010', 'PCT010', 'AMM010', 'AMLOR 5MG GEL', 'AMLOR 5', 'AMLOR', 'GELULE', 'ORALE', 'ORAL', 1, 'Boite de 30', 30, '1 gelule par jour', 'AMLODIPINE', '', '', '', 'AMLODIPINE', 'ANTIHYPERTENSEURS', '', '', 'ANTIHYPERTENSEURS', 'CARDIOLOGIE', 0, 'VERT', 0, 0, 850, 720, 0, 0, 0, 0, 'A', 850, 0, 850, 'PFIZER', '5', '', '', '', '', 'MG', '', '', '', '', 'GEL', 30, 'AMLOR 5MG GELULE', 'Hypertension arterielle', '', NOW(), NOW(), NOW(), 1, 'MED', 1, '', 0),
(11, 'MED011', '3400930000011', 'PCT011', 'AMM011', 'AMLOR 10MG GEL', 'AMLOR 10', 'AMLOR', 'GELULE', 'ORALE', 'ORAL', 1, 'Boite de 30', 30, '1 gelule par jour', 'AMLODIPINE', '', '', '', 'AMLODIPINE', 'ANTIHYPERTENSEURS', '', '', 'ANTIHYPERTENSEURS', 'CARDIOLOGIE', 0, 'VERT', 0, 0, 980, 850, 0, 0, 0, 0, 'A', 980, 0, 980, 'PFIZER', '10', '', '', '', '', 'MG', '', '', '', '', 'GEL', 30, 'AMLOR 10MG GELULE', 'Hypertension arterielle', '', NOW(), NOW(), NOW(), 1, 'MED', 1, '', 0),
(12, 'MED012', '3400930000012', 'PCT012', 'AMM012', 'MOPRAL 20MG GEL', 'MOPRAL 20', 'MOPRAL', 'GELULE', 'ORALE', 'ORAL', 1, 'Boite de 14', 14, '1 gelule par jour', 'OMEPRAZOLE', '', '', '', 'OMEPRAZOLE', 'ANTIACIDES', '', '', 'ANTIACIDES', 'GASTRO-ENTEROLOGIE', 0, 'VERT', 0, 0, 650, 550, 0, 0, 0, 0, 'A', 650, 0, 650, 'ASTRAZENECA', '20', '', '', '', '', 'MG', '', '', '', '', 'GEL', 14, 'MOPRAL 20MG GELULE', 'Reflux gastro-oesophagien', '', NOW(), NOW(), NOW(), 1, 'MED', 1, '', 1),
(13, 'MED013', '3400930000013', 'PCT013', 'AMM013', 'TAHOR 10MG CPR', 'TAHOR 10', 'TAHOR', 'COMPRIME', 'ORALE', 'ORAL', 1, 'Boite de 28', 28, '1 comprime par jour le soir', 'ATORVASTATINE', '', '', '', 'ATORVASTATINE', 'ANTIHYPERTENSEURS', '', '', 'ANTIHYPERTENSEURS', 'CARDIOLOGIE', 0, 'VERT', 0, 0, 1200, 1050, 0, 0, 0, 0, 'A', 1200, 0, 1200, 'PFIZER', '10', '', '', '', '', 'MG', '', '', '', '', 'CPR', 28, 'TAHOR 10MG COMPRIME', 'Hypercholesterolemie', '', NOW(), NOW(), NOW(), 1, 'MED', 1, '', 0),
(14, 'MED014', '3400930000014', 'PCT014', 'AMM014', 'COZAAR 50MG CPR', 'COZAAR 50', 'COZAAR', 'COMPRIME', 'ORALE', 'ORAL', 1, 'Boite de 28', 28, '1 comprime par jour', 'LOSARTAN', '', '', '', 'LOSARTAN', 'ANTIHYPERTENSEURS', '', '', 'ANTIHYPERTENSEURS', 'CARDIOLOGIE', 0, 'VERT', 0, 0, 950, 820, 0, 0, 0, 0, 'A', 950, 0, 950, 'MERCK', '50', '', '', '', '', 'MG', '', '', '', '', 'CPR', 28, 'COZAAR 50MG COMPRIME', 'Hypertension arterielle', '', NOW(), NOW(), NOW(), 1, 'MED', 1, '', 0),
(15, 'MED015', '3400930000015', 'PCT015', 'AMM015', 'LOPRESSOR 100MG CPR', 'LOPRESSOR 100', 'LOPRESSOR', 'COMPRIME', 'ORALE', 'ORAL', 1, 'Boite de 30', 30, '1 comprime 2 fois par jour', 'METOPROLOL', '', '', '', 'METOPROLOL', 'ANTIHYPERTENSEURS', '', '', 'ANTIHYPERTENSEURS', 'CARDIOLOGIE', 0, 'VERT', 0, 0, 780, 680, 0, 0, 0, 0, 'A', 780, 0, 780, 'NOVARTIS', '100', '', '', '', '', 'MG', '', '', '', '', 'CPR', 30, 'LOPRESSOR 100MG COMPRIME', 'Hypertension angor', '', NOW(), NOW(), NOW(), 1, 'MED', 1, '', 0),
(16, 'MED016', '3400930000016', 'PCT016', 'AMM016', 'LASILIX 40MG CPR', 'LASILIX 40', 'LASILIX', 'COMPRIME', 'ORALE', 'ORAL', 1, 'Boite de 20', 20, '1 a 2 comprimes par jour', 'FUROSEMIDE', '', '', '', 'FUROSEMIDE', 'DIURETIQUES', '', '', 'DIURETIQUES', 'CARDIOLOGIE', 0, 'VERT', 0, 0, 320, 280, 0, 0, 0, 0, 'A', 320, 0, 320, 'SANOFI', '40', '', '', '', '', 'MG', '', '', '', '', 'CPR', 20, 'LASILIX 40MG COMPRIME', 'Oedemes HTA', '', NOW(), NOW(), NOW(), 1, 'MED', 1, '', 0),
(17, 'MED017', '3400930000017', 'PCT017', 'AMM017', 'XANAX 0.25MG CPR', 'XANAX 0.25', 'XANAX', 'COMPRIME', 'ORALE', 'ORAL', 1, 'Boite de 30', 30, '1 comprime 1 a 3 fois par jour', 'ALPRAZOLAM', '', '', '', 'ALPRAZOLAM', 'ANXIOLYTIQUES', '', '', 'ANXIOLYTIQUES', 'PSYCHIATRIE', 0, 'JAUNE', 0, 1, 450, 380, 0, 0, 0, 0, 'C', 450, 0, 450, 'PFIZER', '0.25', '', '', '', '', 'MG', '', '', '', '', 'CPR', 30, 'XANAX 0.25MG COMPRIME', 'Anxiete', '', NOW(), NOW(), NOW(), 1, 'MED', 1, '', 0),
(18, 'MED018', '3400930000018', 'PCT018', 'AMM018', 'ZYRTEC 10MG CPR', 'ZYRTEC 10', 'ZYRTEC', 'COMPRIME', 'ORALE', 'ORAL', 1, 'Boite de 15', 15, '1 comprime par jour', 'CETIRIZINE', '', '', '', 'CETIRIZINE', 'ANTIHISTAMINIQUES', '', '', 'ANTIHISTAMINIQUES', 'ALLERGOLOGIE', 0, 'VERT', 0, 0, 380, 320, 0, 0, 0, 0, 'A', 380, 0, 380, 'JOHNSON', '10', '', '', '', '', 'MG', '', '', '', '', 'CPR', 15, 'ZYRTEC 10MG COMPRIME', 'Allergies', '', NOW(), NOW(), NOW(), 1, 'MED', 1, '', 1),
(19, 'MED019', '3400930000019', 'PCT019', 'AMM019', 'KARDEGIC 75MG SACH', 'KARDEGIC 75', 'KARDEGIC', 'SACHET', 'ORALE', 'ORAL', 1, 'Boite de 30', 30, '1 sachet par jour', 'ASPIRINE', '', '', '', 'ASPIRINE', 'ANTICOAGULANTS', '', '', 'ANTICOAGULANTS', 'CARDIOLOGIE', 0, 'VERT', 0, 0, 280, 230, 0, 0, 0, 0, 'A', 280, 0, 280, 'SANOFI', '75', '', '', '', '', 'MG', '', '', '', '', 'SACH', 30, 'KARDEGIC 75MG SACHET', 'Prevention cardiovasculaire', '', NOW(), NOW(), NOW(), 1, 'MED', 1, '', 0),
(20, 'MED020', '3400930000020', 'PCT020', 'AMM020', 'VOLTARENE 50MG CPR', 'VOLTARENE 50', 'VOLTARENE', 'COMPRIME', 'ORALE', 'ORAL', 1, 'Boite de 30', 30, '1 comprime 2 a 3 fois par jour', 'DICLOFENAC', '', '', '', 'DICLOFENAC', 'ANTI-INFLAMMATOIRES', '', '', 'ANTI-INFLAMMATOIRES', 'RHUMATOLOGIE', 0, 'VERT', 0, 0, 520, 450, 0, 0, 0, 0, 'A', 520, 0, 520, 'NOVARTIS', '50', '', '', '', '', 'MG', '', '', '', '', 'CPR', 30, 'VOLTARENE 50MG COMPRIME', 'Douleurs et inflammation', '', NOW(), NOW(), NOW(), 1, 'MED', 1, '', 1),
(21, 'MED021', '3400930000021', 'PCT021', 'AMM021', 'CONTRAMAL 50MG GEL', 'CONTRAMAL 50', 'CONTRAMAL', 'GELULE', 'ORALE', 'ORAL', 1, 'Boite de 20', 20, '1 a 2 gelules toutes les 4 a 6 heures', 'TRAMADOL', '', '', '', 'TRAMADOL', 'ANTALGIQUES', '', '', 'ANTALGIQUES', 'ANTALGIE', 0, 'JAUNE', 0, 1, 620, 540, 0, 0, 0, 0, 'B', 620, 0, 620, 'PFIZER', '50', '', '', '', '', 'MG', '', '', '', '', 'GEL', 20, 'CONTRAMAL 50MG GELULE', 'Douleurs moderees a severes', '', NOW(), NOW(), NOW(), 1, 'MED', 1, '', 0),
(22, 'MED022', '3400930000022', 'PCT022', 'AMM022', 'CIFLOX 500MG CPR', 'CIFLOX 500', 'CIFLOX', 'COMPRIME', 'ORALE', 'ORAL', 1, 'Boite de 10', 10, '1 comprime 2 fois par jour', 'CIPROFLOXACINE', '', '', '', 'CIPROFLOXACINE', 'ANTIBIOTIQUES', '', '', 'ANTIBIOTIQUES', 'INFECTIOLOGIE', 0, 'ROUGE', 1, 0, 780, 680, 0, 0, 0, 0, 'A', 780, 0, 780, 'BAYER', '500', '', '', '', '', 'MG', '', '', '', '', 'CPR', 10, 'CIFLOX 500MG COMPRIME', 'Infections bacteriennes', '', NOW(), NOW(), NOW(), 1, 'MED', 1, '', 0),
(23, 'MED023', '3400930000023', 'PCT023', 'AMM023', 'ZITHROMAX 250MG CPR', 'ZITHROMAX 250', 'ZITHROMAX', 'COMPRIME', 'ORALE', 'ORAL', 1, 'Boite de 6', 6, '1 comprime par jour pendant 3 jours', 'AZITHROMYCINE', '', '', '', 'AZITHROMYCINE', 'ANTIBIOTIQUES', '', '', 'ANTIBIOTIQUES', 'INFECTIOLOGIE', 0, 'ROUGE', 1, 0, 920, 800, 0, 0, 0, 0, 'A', 920, 0, 920, 'PFIZER', '250', '', '', '', '', 'MG', '', '', '', '', 'CPR', 6, 'ZITHROMAX 250MG COMPRIME', 'Infections ORL et respiratoires', '', NOW(), NOW(), NOW(), 1, 'MED', 1, '', 0),
(24, 'MED024', '3400930000024', 'PCT024', 'AMM024', 'SOLUPRED 20MG CPR', 'SOLUPRED 20', 'SOLUPRED', 'COMPRIME', 'ORALE', 'ORAL', 1, 'Boite de 20', 20, 'Posologie selon prescription', 'PREDNISOLONE', '', '', '', 'PREDNISOLONE', 'ANTI-INFLAMMATOIRES', '', '', 'ANTI-INFLAMMATOIRES', 'RHUMATOLOGIE', 0, 'VERT', 0, 0, 450, 380, 0, 0, 0, 0, 'A', 450, 0, 450, 'SANOFI', '20', '', '', '', '', 'MG', '', '', '', '', 'CPR', 20, 'SOLUPRED 20MG COMPRIME', 'Inflammations severes', '', NOW(), NOW(), NOW(), 1, 'MED', 1, '', 0),
(25, 'MED025', '3400930000025', 'PCT025', 'AMM025', 'COUMADINE 5MG CPR', 'COUMADINE 5', 'COUMADINE', 'COMPRIME', 'ORALE', 'ORAL', 1, 'Boite de 20', 20, 'Posologie selon INR', 'WARFARINE', '', '', '', 'WARFARINE', 'ANTICOAGULANTS', '', '', 'ANTICOAGULANTS', 'CARDIOLOGIE', 0, 'ROUGE', 0, 0, 380, 320, 0, 0, 0, 0, 'A', 380, 0, 380, 'SANOFI', '5', '', '', '', '', 'MG', '', '', '', '', 'CPR', 20, 'COUMADINE 5MG COMPRIME', 'Prevention thromboembolique', '', NOW(), NOW(), NOW(), 1, 'MED', 1, '', 0);

-- INTERACTIONS
INSERT INTO interact (dci1, dci2, level, description, conduite, mecanisme, addedat) VALUES
('WARFARINE', 'ASPIRINE', 'MAJEURE', 'Risque hemorragique majore', 'Eviter association', 'Addition effets anticoagulants', NOW()),
('WARFARINE', 'IBUPROFENE', 'MAJEURE', 'Risque hemorragique majore par les AINS', 'Contre-indication', 'Deplacement liaison proteines', NOW()),
('METFORMINE', 'IBUPROFENE', 'MODEREE', 'Risque insuffisance renale aigue', 'Surveillance fonction renale', 'AINS alterent fonction renale', NOW()),
('ALPRAZOLAM', 'TRAMADOL', 'MAJEURE', 'Depression respiratoire', 'Association deconseillee', 'Addition effets depresseurs SNC', NOW()),
('CIPROFLOXACINE', 'METFORMINE', 'MODEREE', 'Risque hypoglycemie', 'Surveillance glycemique', 'Interference metabolisme metformine', NOW()),
('AMLODIPINE', 'ATORVASTATINE', 'MINEURE', 'Augmentation concentrations atorvastatine', 'Pas de precaution', 'Inhibition moderee CYP3A4', NOW()),
('LOSARTAN', 'FUROSEMIDE', 'MODEREE', 'Risque hypotension orthostatique', 'Reduire dose diuretique', 'Addition effets hypotenseurs', NOW()),
('OMEPRAZOLE', 'METFORMINE', 'MINEURE', 'Diminution possible absorption B12', 'Pas de precaution court terme', 'Reduction acidite gastrique', NOW()),
('PREDNISOLONE', 'IBUPROFENE', 'MAJEURE', 'Risque ulcerogene et hemorragique', 'Eviter association', 'Addition toxicite gastrique', NOW()),
('AZITHROMYCINE', 'WARFARINE', 'MODEREE', 'Augmentation effet anticoagulant', 'Surveillance INR', 'Inhibition metabolisme warfarine', NOW());

-- TYPES CI
INSERT INTO citypes (itemname, subvalue, addedat) VALUES
('Absolue', 'Contre-indication formelle', NOW()),
('Relative', 'Contre-indication partielle', NOW()),
('Precaution emploi', 'A utiliser avec prudence', NOW());

-- STOCK
INSERT INTO stock (medicid, medicname, quantity, minstock, maxstock, expirydate, batchno, location, isalerted, addedat) VALUES
(1, 'DOLIPRANE 500MG CPR', 150, 20, 200, '2026-06-30', 'LOT2024001', 'RAYON A1', 0, NOW()),
(2, 'DOLIPRANE 1000MG CPR', 80, 15, 150, '2026-08-15', 'LOT2024002', 'RAYON A1', 0, NOW()),
(3, 'EFFERALGAN 500MG EFF', 45, 10, 100, '2025-12-31', 'LOT2024003', 'RAYON A1', 0, NOW()),
(4, 'ADVIL 400MG CPR', 200, 25, 250, '2026-10-20', 'LOT2024004', 'RAYON A2', 0, NOW()),
(5, 'NUROFEN 200MG CPR', 120, 20, 180, '2026-05-15', 'LOT2024005', 'RAYON A2', 0, NOW()),
(6, 'AMOXIL 500MG GEL', 60, 15, 120, '2025-09-30', 'LOT2024006', 'RAYON B1', 0, NOW()),
(7, 'CLAMOXYL 1G CPR', 35, 10, 80, '2026-03-15', 'LOT2024007', 'RAYON B1', 0, NOW()),
(8, 'GLUCOPHAGE 850MG CPR', 180, 30, 250, '2026-12-31', 'LOT2024008', 'RAYON C1', 0, NOW()),
(9, 'GLUCOPHAGE 1000MG CPR', 90, 20, 150, '2026-07-20', 'LOT2024009', 'RAYON C1', 0, NOW()),
(10, 'AMLOR 5MG GEL', 55, 15, 100, '2025-11-30', 'LOT2024010', 'RAYON D1', 0, NOW()),
(11, 'AMLOR 10MG GEL', 40, 10, 80, '2026-04-15', 'LOT2024011', 'RAYON D1', 0, NOW()),
(12, 'MOPRAL 20MG GEL', 100, 25, 150, '2026-09-30', 'LOT2024012', 'RAYON E1', 0, NOW()),
(13, 'TAHOR 10MG CPR', 25, 10, 60, '2026-02-28', 'LOT2024013', 'RAYON D2', 0, NOW()),
(14, 'COZAAR 50MG CPR', 70, 15, 100, '2026-06-15', 'LOT2024014', 'RAYON D2', 0, NOW()),
(15, 'LOPRESSOR 100MG CPR', 85, 20, 120, '2026-08-30', 'LOT2024015', 'RAYON D3', 0, NOW()),
(16, 'LASILIX 40MG CPR', 130, 25, 180, '2026-11-15', 'LOT2024016', 'RAYON D4', 0, NOW()),
(17, 'XANAX 0.25MG CPR', 15, 10, 50, '2025-08-31', 'LOT2024017', 'COFFRE', 1, NOW()),
(18, 'ZYRTEC 10MG CPR', 95, 20, 150, '2026-05-20', 'LOT2024018', 'RAYON F1', 0, NOW()),
(19, 'KARDEGIC 75MG SACH', 160, 30, 200, '2026-10-10', 'LOT2024019', 'RAYON D5', 0, NOW()),
(20, 'VOLTARENE 50MG CPR', 50, 15, 100, '2026-03-31', 'LOT2024020', 'RAYON A3', 0, NOW());

-- GOUVERNORATS
INSERT INTO gouvern (itemname, code, addedat) VALUES
('TUNIS', 'TUN', NOW()),
('ARIANA', 'ARI', NOW()),
('BEN AROUS', 'BAR', NOW()),
('MANOUBA', 'MAN', NOW()),
('NABEUL', 'NAB', NOW()),
('ZAGHOUAN', 'ZAG', NOW()),
('BIZERTE', 'BIZ', NOW()),
('BEJA', 'BEJ', NOW()),
('JENDOUBA', 'JEN', NOW()),
('LE KEF', 'KEF', NOW()),
('SILIANA', 'SIL', NOW()),
('SOUSSE', 'SOU', NOW()),
('MONASTIR', 'MON', NOW()),
('MAHDIA', 'MAH', NOW()),
('SFAX', 'SFX', NOW()),
('KAIROUAN', 'KAI', NOW()),
('KASSERINE', 'KAS', NOW()),
('SIDI BOUZID', 'SBZ', NOW()),
('GABES', 'GAB', NOW()),
('MEDENINE', 'MED', NOW()),
('TATAOUINE', 'TAT', NOW()),
('GAFSA', 'GAF', NOW()),
('TOZEUR', 'TOZ', NOW()),
('KEBILI', 'KEB', NOW());

-- CIM-10
INSERT INTO cim10 (code, itemname, parentcode, level, category, addedat) VALUES
('J00', 'Rhino-pharyngite aigue', 'J', 3, 'Respiratoire', NOW()),
('J06', 'Infections aigues voies respiratoires', 'J', 3, 'Respiratoire', NOW()),
('J20', 'Bronchite aigue', 'J', 3, 'Respiratoire', NOW()),
('I10', 'Hypertension essentielle', 'I', 3, 'Cardiovasculaire', NOW()),
('E11', 'Diabete sucre type 2', 'E', 3, 'Endocrinien', NOW()),
('K21', 'Reflux gastro-oesophagien', 'K', 3, 'Digestif', NOW()),
('M54', 'Dorsalgie', 'M', 3, 'Musculosquelettique', NOW()),
('R50', 'Fievre origine inconnue', 'R', 3, 'Symptomes', NOW()),
('R51', 'Cephalee', 'R', 3, 'Symptomes', NOW()),
('F41', 'Autres troubles anxieux', 'F', 3, 'Mental', NOW()),
('L20', 'Dermatite atopique', 'L', 3, 'Dermatologique', NOW()),
('N39', 'Affections systeme urinaire', 'N', 3, 'Urogenital', NOW());

SET FOREIGN_KEY_CHECKS = 1;

SELECT 'Donnees demo inserees!' AS Message;
SELECT 
    (SELECT COUNT(*) FROM family) AS Familles,
    (SELECT COUNT(*) FROM dci) AS DCI,
    (SELECT COUNT(*) FROM labos) AS Labos,
    (SELECT COUNT(*) FROM formes) AS Formes,
    (SELECT COUNT(*) FROM voie) AS Voies,
    (SELECT COUNT(*) FROM medic) AS Medicaments,
    (SELECT COUNT(*) FROM interact) AS Interactions,
    (SELECT COUNT(*) FROM stock) AS Stock;
