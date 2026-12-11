PRAGMA foreign_keys = ON;

-- Table Station
CREATE TABLE station (
    id_station INTEGER PRIMARY KEY,
    nom_station TEXT NOT NULL,
    quartier TEXT NOT NULL,
    latitude REAL NOT NULL,
    longitude REAL NOT NULL,
    nb_bornes INTEGER NOT NULL,
    date_mise_service DATE NOT NULL
);

-- Table Vélo
CREATE TABLE velo (
    id_velo INTEGER PRIMARY KEY,
    numero_serie TEXT UNIQUE NOT NULL,
    type_velo TEXT NOT NULL,
    date_mise_service DATE NOT NULL
);

-- Table Abonné
CREATE TABLE abonne (
    id_abonne INTEGER PRIMARY KEY,
    nom TEXT NOT NULL,
    prenom TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    annee_naissance INTEGER,
    code_postal TEXT,
    type_abonnement TEXT CHECK(type_abonnement IN ('annuel', 'mensuel', 'ticket_jour')) NOT NULL,
    date_inscription DATE NOT NULL
);

-- Table Technicien
CREATE TABLE technicien (
    id_technicien INTEGER PRIMARY KEY,
    nom TEXT NOT NULL,
    prenom TEXT NOT NULL,
    specialite TEXT CHECK(specialite IN ('mecanique', 'electrique', 'polyvalent')) NOT NULL
);

-- Table Location (un trajet)
CREATE TABLE location (
    id_location INTEGER PRIMARY KEY,
    id_abonne INTEGER NOT NULL,
    id_velo INTEGER NOT NULL,
    id_station_depart INTEGER NOT NULL,
    id_station_arrivee INTEGER,
    date_heure_depart DATETIME NOT NULL,
    date_heure_arrivee DATETIME,
    distance_m INTEGER,
    FOREIGN KEY (id_abonne) REFERENCES abonne(id_abonne),
    FOREIGN KEY (id_velo) REFERENCES velo(id_velo),
    FOREIGN KEY (id_station_depart) REFERENCES station(id_station),
    FOREIGN KEY (id_station_arrivee) REFERENCES station(id_station)
);

-- Table Intervention technique
CREATE TABLE intervention (
    id_intervention INTEGER PRIMARY KEY,
    id_velo INTEGER NOT NULL,
    id_station INTEGER,
    id_technicien INTEGER NOT NULL,
    type_intervention TEXT NOT NULL,
    date_ouverture DATE NOT NULL,
    date_cloture DATE,
    cout_eur REAL NOT NULL,
    FOREIGN KEY (id_velo) REFERENCES velo(id_velo),
    FOREIGN KEY (id_station) REFERENCES station(id_station),
    FOREIGN KEY (id_technicien) REFERENCES technicien(id_technicien)
);
