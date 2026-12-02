CREATE TABLE COOPERATIVE(
    id_cooperative INT PRIMARY KEY ,
    nom_cooperative VARCHAR(150),
    num_agrement VARCHAR(10)

);



/*propriétaire*/
    CREATE TABLE PROPRIETAIRE (
        id_proprietaire INT PRIMARY KEY,
        nom_proprietaire VARCHAR(100),
        prenom_proprietaire VARCHAR(150),
        telephone_proprietaire VARCHAR(10),
        id_cooperative INT NOT NULL,
        FOREIGN KEY (id_cooperative)
        REFERENCES COOPERATIVE(id_cooperative)
    );



    /*Véhicule*/
    CREATE TABLE VEHICULE(
        id_vehicule INT PRIMARY KEY,
        modele VARCHAR(50),
        marque VARCHAR(50),
        annee_mise_circulation DATE NOT NULL, 
        nb_places INT NOT NULL,
        id_proprietaire INT NOT NULL,
        id_cooperative INT NOT NULL,
        FOREIGN KEY (id_cooperative)
        REFERENCES COOPERATIVE(id_cooperative),
        FOREIGN KEY(id_proprietaire)
        REFERENCES PROPRIETAIRE(id_proprietaire)
    );


    /*Personnel*/
    CREATE TABLE PERSONNEL(
        id_personnel INT PRIMARY KEY,
        nom_personnel VARCHAR(100),
        prenom_personnel VARCHAR (150),
        telephone_personnel VARCHAR(10),
        date_embauche DATE NOT NULL,
        num_permis VARCHAR(10)
    );


    /*Ligne*/
    CREATE TABLE LIGNE (
        id_ligne INT PRIMARY KEY,
        ville_depart VARCHAR(50),
        ville_arrivee VARCHAR(150),
        distance DECIMAL(10.3),
        tarif DECIMAL (10.1)
    );

    /*Arrêt*/
    CREATE TABLE ARRET(
        id_arret INT PRIMARY KEY,
        nom_arret VARCHAR(100)
    );

    /*Départ*/
    CREATE TABLE DEPART (
        id_depart INT PRIMARY KEY,
        date_depart DATE NOT NULL,
        heure_depart TIME NOT NULL,
        id_vehicule INT NOT NULL, 
        FOREIGN KEY (id_vehicule)
        REFERENCES VEHICULE(id_vehicule)
    );


    /*Passager*/
CREATE TABLE PASSAGER(
    id_passager INT PRIMARY KEY,
    nom_passager VARCHAR(100),
    prenom_passager VARCHAR(150),
    telephone_passager VARCHAR(10)
);


/*Réservation*/
CREATE TABLE RESERVATION(
    id_reservation INT PRIMARY KEY,
    date_reservation DATE NOT NULL,
    num_siege INT NOT NULL,
    ville_descente VARCHAR(50),
    id_passager INT NOT NULL,
    FOREIGN KEY(id_passager)
    REFERENCES PASSAGER(id_passager)
);


/*Bagage*/
CREATE TABLE BAGAGE(
    id_bagage INT PRIMARY KEY,
    num_etiquette VARCHAR(10),
    poids DECIMAL(18.5),
    id_reservation INT NOT NULL,
    FOREIGN KEY(id_reservation)
    REFERENCES RESERVATION(id_reservation)
);


/*Paiement*/
CREATE TABLE PAIEMENT(
    id_paiement INT PRIMARY KEY,
    date_paiement DATE NOT NULL, 
    montant DECIMAL(15.4),
    mode_paiement VARCHAR(50),
    id_reservation INT NOT NULL, 
    FOREIGN KEY(id_reservation)
    REFERENCES RESERVATION(id_reservation)
);

/*Engager*/
CREATE TABLE ENGAGER(
    id_cooperative INT NOT NULL,
    id_personnel INT NOT NULL, 
    PRIMARY KEY(id_cooperative, id_personnel)
    FOREIGN KEY(id_cooperative)
    REFERENCES COOPERATIVE(id_cooperative)
    FOREIGN KEY(id_personnel)
    REFERENCES PERSONNEL(id_personnel)
);

/*Assurer*/
CREATE TABLE ASSURER(
    id_personnel INT NOT NULL,
    id_ligne INT NOT NULL, 
    PRIMARY KEY(id_personnel, id_ligne)
    FOREIGN KEY(id_personnel)
    REFERENCES PERSONNEL(id_personnel)
    FOREIGN KEY(id_ligne)
    REFERENCES LIGNE(id_ligne)
);

/*Passer par*/
CREATE TABLE PASSER PAR(
    id_ligne INT NOT NULL,
    id_arret INT NOT NULL,
    PRIMARY KEY(id_ligne, id_arret)
    FOREIGN KEY (id_ligne)
    REFERENCES LIGNE(id_ligne)
    FOREIGN KEY(id_arret)
    REFERENCES ARRET(id_arret)
);

/*Proposer*/
CREATE TABLE PROPOSER(
    id_cooperative INT NOT NULL,
    id_ligne INT NOT NULL, 
PRIMARY KEY(id_cooperative, id_ligne)
FOREIGN KEY(id_cooperative)
REFERENCES COOPERATIVE (id_cooperative)
FOREIGN KEY(id_ligne)
REFERENCES LIGNE(id_ligne)
);



