-- Création du schéma barathon
CREATE SCHEMA IF NOT EXISTS barathon;
CREATE SCHEMA barathon;

-- Utilisation du schéma
SET search_path TO barathon;

-- =========================================
-- Table Quartier
-- =========================================
CREATE TABLE barathon.quartier (
    id_quartier SERIAL PRIMARY KEY,
    quartier VARCHAR(255) NOT NULL,
    commune VARCHAR(50) NOT NULL
);

-- =========================================
-- Table Bar
-- =========================================
CREATE TABLE barathon.bar (
    id_bar SERIAL PRIMARY KEY,
    nom VARCHAR(255) NOT NULL,
    adresse VARCHAR(255),
    id_quartier INT NOT NULL,

    FOREIGN KEY (id_quartier) REFERENCES barathon.quartier(id_quartier)
);

-- =========================================
-- Table Biere
-- =========================================
CREATE TABLE barathon.biere (
    id_biere SERIAL PRIMARY KEY,
    nom VARCHAR(255) NOT NULL,
    biere_type VARCHAR(50) NOT NULL,
    degre NUMERIC(4,1),
    categorie VARCHAR(50)
);

-- =========================================
-- Table Prix (Table d'association)
-- =========================================
CREATE TABLE barathon.prix (
    id_bar INT NOT NULL,
    id_biere INT NOT NULL,
    prix NUMERIC(5,2) NOT NULL CHECK (prix > 0),
    format VARCHAR(10) NOT NULL,

    PRIMARY KEY (id_bar, id_biere, format),

    FOREIGN KEY (id_bar) REFERENCES barathon.bar(id_bar),

    FOREIGN KEY (id_biere) REFERENCES barathon.biere(id_biere)
);