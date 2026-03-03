CREATE TABLE Fornitore
(
  P_IVA_Fornitore NUMBER NOT NULL,
  Fattura_Fornitore NUMBER NOT NULL,
  Nome_Fornitore VARCHAR(50) NOT NULL,
  Città_Fornitore VARCHAR(30) NOT NULL,
  Via_Fornitore VARCHAR(50) NOT NULL,
  Cap_Fornitore NUMBER NOT NULL,
  PRIMARY KEY (P_IVA_Fornitore)
);

CREATE TABLE Fornitura
(
  
  ID_Fornitura NUMBER NOT NULL,
  P_IVA_Fornitore NUMBER,
  Prezzo_Fornitura FLOAT NOT NULL,
  Data_Acquisto_Fornitura DATE,
  Spedizione_Fornitura DATE,
  FOREIGN KEY (P_IVA_Fornitore) REFERENCES Fornitore(P_IVA_Fornitore),
  PRIMARY KEY (ID_Fornitura)
);

CREATE TABLE Casa_Produttrice
(
  P_IVA_C_P NUMBER NOT NULL,
  Nome_C_P VARCHAR(50) NOT NULL,
  Stato_C_P VARCHAR(50) NOT NULL,
  Citta_C_P VARCHAR(50) NOT NULL,
  Via_C_P VARCHAR(50) NOT NULL,
  Cap_C_P NUMBER NOT NULL,
  Email_C_P VARCHAR(50) NOT NULL,
  Telefono_C_P NUMBER NOT NULL,
  PRIMARY KEY (P_IVA_C_P)
);

CREATE TABLE Cliente
(
  Email_Cliente VARCHAR(50) NOT NULL,
  Nome_Cliente VARCHAR(50) NOT NULL,
  Cognome_Cliente VARCHAR(50) NOT NULL,
  Cellulare_Cliente NUMBER NOT NULL,
  Città_Cliente VARCHAR(50) NOT NULL,
  Via_Cliente VARCHAR(50) NOT NULL,
  N_Civico_Cliente NUMBER NOT NULL,
  Cap_Cliente NUMBER NOT NULL,
  Pagamento_Cliente VARCHAR(20) NOT NULL,
  Num_Carta NUMBER NOT NULL,
  CVV_Carta NUMBER NOT NULL,
  Intestatario_Carta VARCHAR(50),
  Scadenza_Carta DATE,
  PRIMARY KEY (Email_Cliente)
);

CREATE TABLE Dipendenti
(
  ID_Dipendente NUMBER NOT NULL,
  Nome_Dip VARCHAR(50) NOT NULL,
  Cognome_Dip VARCHAR(50) NOT NULL,
  Città_Dip VARCHAR(50) NOT NULL,
  Via_Dip VARCHAR(50) NOT NULL,
  Cap_Dip NUMBER NOT NULL,
  Paga_oraria_dip FLOAT NOT NULL,
  Data_Assunzione_dip DATE,
  PRIMARY KEY (ID_Dipendente)
);



CREATE TABLE Assistenza
(
  Codice_Assistenza NUMBER NOT NULL,
  ID_Dipendente NUMBER,
  Stato_Assistenza VARCHAR(50) NOT NULL,
  Tipo_Assistenza VARCHAR(50) NOT NULL,
  Email_Cliente_Assistenza VARCHAR(50),
  Data_Assistenza DATE,
  FOREIGN KEY (Email_Cliente_Assistenza) REFERENCES Cliente (Email_Cliente),
  FOREIGN KEY (ID_Dipendente) REFERENCES Dipendenti (ID_Dipendente),
  PRIMARY KEY (Codice_Assistenza)
);

CREATE TABLE Gioco
(
  Genere VARCHAR(50) NOT NULL,
  Piattaforma VARCHAR(50) NOT NULL,
  Nome_Gioco VARCHAR(50) NOT NULL UNIQUE,
  Prezzo FLOAT NOT NULL,
  Quantità_Gioco NUMBER NOT NULL,
  Cod_a_Barre NUMBER NOT NULL,
  Data_Rilascio DATE,
  Pegi NUMBER NOT NULL,
  ID_Fornitura NUMBER,
  P_IVA_C_P NUMBER,
  FOREIGN KEY (ID_Fornitura) REFERENCES Fornitura(ID_Fornitura),
  FOREIGN KEY (P_IVA_C_P) REFERENCES Casa_Produttrice(P_IVA_C_P),
  PRIMARY KEY (Cod_a_Barre)
);

CREATE TABLE Carrello
(
  ID_Carrello NUMBER NOT NULL,
  Data_Acquisto_Carrello DATE,
  Quantità_Prodotto_Carrello NUMBER NOT NULL,
  Prezzo_Prodotto_Carrello FLOAT NOT NULL,
  Email_Cliente VARCHAR(30),
  FOREIGN KEY (Email_Cliente) REFERENCES Cliente (Email_Cliente),
  PRIMARY KEY (ID_Carrello)
);

CREATE TABLE Viene_aggiunto
(
Cod_a_Barre NUMBER,
ID_Carrello NUMBER,
FOREIGN KEY (Cod_a_Barre) REFERENCES Gioco(Cod_a_Barre),
FOREIGN KEY (ID_Carrello) REFERENCES Carrello (ID_Carrello),
PRIMARY KEY (Cod_a_Barre,ID_carrello)
);

CREATE TABLE Ordine
(
  Numero_Ordine NUMBER NOT NULL,
  Fattura_Ordine NUMBER NOT NULL,
  ID_Carrello NUMBER,
  FOREIGN KEY (ID_Carrello) REFERENCES Carrello (ID_Carrello),
  PRIMARY KEY (Numero_Ordine)

);

CREATE TABLE Corriere
(
  P_IVA_Corriere NUMBER NOT NULL,
  Nome_Corriere VARCHAR(30) NOT NULL,
  Telefono_Corriere NUMBER NOT NULL UNIQUE,
  Email_Corriere VARCHAR(30) NOT NULL UNIQUE,
  PRIMARY KEY (P_IVA_Corriere)
);

CREATE TABLE Spedizione
(
  Num_Tracking NUMBER NOT NULL,
  P_IVA_Corriere NUMBER,
  Numero_Ordine NUMBER,
  Data_Partenza DATE NOT NULL,
  Data_Arrivo DATE NOT NULL,
  FOREIGN KEY (Numero_Ordine) REFERENCES Ordine (Numero_Ordine),
  FOREIGN KEY (P_IVA_Corriere) REFERENCES Corriere (P_IVA_Corriere),
  PRIMARY KEY (Num_Tracking)
);
