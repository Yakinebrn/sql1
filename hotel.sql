-- ===========================
-- 1️⃣ CREATION DES TABLES
-- ===========================

-- Table HOTEL
CREATE TABLE HOTEL (
    HotelID NUMBER PRIMARY KEY,
    Nom VARCHAR2(50) NOT NULL,
    Adresse VARCHAR2(100),
    Ville VARCHAR2(50)
);

-- Table CHAMBRE
CREATE TABLE CHAMBRE (
    ChambreID NUMBER PRIMARY KEY,
    Numero VARCHAR2(10) NOT NULL,
    Type VARCHAR2(20),
    Prix NUMBER(10,2),
    HotelID NUMBER,
    CONSTRAINT fk_hotel FOREIGN KEY (HotelID) REFERENCES HOTEL(HotelID)
);

-- Table CLIENT
CREATE TABLE CLIENT (
    ClientID NUMBER PRIMARY KEY,
    Nom VARCHAR2(50) NOT NULL,
    Prenom VARCHAR2(50),
    Email VARCHAR2(100) UNIQUE,
    Tel VARCHAR2(20)
);

-- Table RESERVATION
CREATE TABLE RESERVATION (
    ReservationID NUMBER PRIMARY KEY,
    ClientID NUMBER,
    ChambreID NUMBER,
    DateDebut DATE,
    DateFin DATE,
    CONSTRAINT fk_client FOREIGN KEY (ClientID) REFERENCES CLIENT(ClientID),
    CONSTRAINT fk_chambre FOREIGN KEY (ChambreID) REFERENCES CHAMBRE(ChambreID)
);

-- Table PRODUCT (pour exercice colonnes additionnelles)
CREATE TABLE PRODUCT (
    ProductID NUMBER PRIMARY KEY,
    ProductName VARCHAR2(50) NOT NULL,
    Price NUMBER(10,2) NOT NULL
);

-- Table ORDERS (pour exercice colonnes additionnelles)
CREATE TABLE ORDERS (
    OrderID NUMBER PRIMARY KEY,
    CustomerID NUMBER,
    TotalAmount NUMBER(10,2)
);

-- ===========================
-- 2️⃣ AJOUTER COLONNES
-- ===========================

-- Ajouter Category à PRODUCT
ALTER TABLE PRODUCT
ADD Category VARCHAR2(20);

-- Ajouter OrderDate à ORDERS avec valeur par défaut SYSDATE
ALTER TABLE ORDERS
ADD OrderDate DATE DEFAULT SYSDATE;

-- ===========================
-- 3️⃣ INSERTION DE DONNEES EXEMPLE
-- ===========================

-- HOTEL
INSERT INTO HOTEL (HotelID, Nom, Adresse, Ville)
VALUES (1, 'Hôtel Paradis', '123 Rue du Soleil', 'Nice');

-- CHAMBRE
INSERT INTO CHAMBRE (ChambreID, Numero, Type, Prix, HotelID)
VALUES (1, '101', 'Single', 100, 1);

-- CLIENT
INSERT INTO CLIENT (ClientID, Nom, Prenom, Email, Tel)
VALUES (1, 'Dupont', 'Jean', 'jean.dupont@mail.com', '0601020304');

-- RESERVATION
INSERT INTO RESERVATION (ReservationID, ClientID, ChambreID, DateDebut, DateFin)
VALUES (1, 1, 1, TO_DATE('2025-12-01', 'YYYY-MM-DD'), TO_DATE('2025-12-05', 'YYYY-MM-DD'));

-- PRODUCT
INSERT INTO PRODUCT (ProductID, ProductName, Price, Category)
VALUES (1, 'Petit-déjeuner', 15, 'Restauration');

-- ORDERS
INSERT INTO ORDERS (OrderID, CustomerID, TotalAmount)
VALUES (1, 1, 15);

-- ===========================
-- 4️⃣ RELATIONS ET CONTRAINTES
-- ===========================

-- FK CHAMBRE → HOTEL déjà définie
-- FK RESERVATION → CLIENT et CHAMBRE déjà définies
