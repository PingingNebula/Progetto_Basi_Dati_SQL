/* FILE PER TEST su LIVE SQL */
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
  Creazione_Ordine NUMBER(1),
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
  Data_Partenza DATE NULL,
  Data_Arrivo DATE NULL,
  FOREIGN KEY (Numero_Ordine) REFERENCES Ordine (Numero_Ordine),
  FOREIGN KEY (P_IVA_Corriere) REFERENCES Corriere (P_IVA_Corriere),
  PRIMARY KEY (Num_Tracking)
);

insert into Fornitore (P_IVA_Fornitore, Nome_Fornitore, Fattura_Fornitore, Città_Fornitore, Via_Fornitore, Cap_Fornitore) values ('1195346794', 'Walsh LLC', '5523676772', 'Altamura', 'di Alemagna', 89090);
insert into Fornitore (P_IVA_Fornitore, Nome_Fornitore, Fattura_Fornitore, Città_Fornitore, Via_Fornitore, Cap_Fornitore) values ('0122210573', 'Hane, O''Conner and Kirlin', '1050366883', 'RAGUSA', 'dell''Abetone e del Brennero', 83785);
insert into Fornitore (P_IVA_Fornitore, Nome_Fornitore, Fattura_Fornitore, Città_Fornitore, Via_Fornitore, Cap_Fornitore) values ('5345215596', 'Marks, Barton and Ankunding', '1710789069', 'VICENZA', 'Pistoiese', 5317);
insert into Fornitore (P_IVA_Fornitore, Nome_Fornitore, Fattura_Fornitore, Città_Fornitore, Via_Fornitore, Cap_Fornitore) values ('0054265509', 'Lakin, Witting and Emard', '4460062550', 'Cinisello Balsamo', 'Venafrana', 96727);
insert into Fornitore (P_IVA_Fornitore, Nome_Fornitore, Fattura_Fornitore, Città_Fornitore, Via_Fornitore, Cap_Fornitore) values ('1083063499', 'Mills, Doyle and Kiehn', '3500799310', 'MASSA', 'delle Calabrie', 49562);
insert into Fornitore (P_IVA_Fornitore, Nome_Fornitore, Fattura_Fornitore, Città_Fornitore, Via_Fornitore, Cap_Fornitore) values ('2844748309', 'Kub-Quitzon', '9548506076', 'VENEZIA', 'del Porto di Ancona', 38916);

insert into Fornitura (ID_Fornitura, Prezzo_Fornitura, Data_Acquisto_Fornitura, Spedizione_Fornitura) values (1, '42.96', DATE '2022-05-25', DATE '2022-05-29');
insert into Fornitura (ID_Fornitura, Prezzo_Fornitura, Data_Acquisto_Fornitura, Spedizione_Fornitura) values (2, '80.25', DATE '2022-06-21', DATE '2022-06-28');
insert into Fornitura (ID_Fornitura, Prezzo_Fornitura, Data_Acquisto_Fornitura, Spedizione_Fornitura) values (3, '78.96', DATE '2022-05-18', DATE '2022-05-30');
insert into Fornitura (ID_Fornitura, Prezzo_Fornitura, Data_Acquisto_Fornitura, Spedizione_Fornitura) values (4, '51.21', DATE '2022-03-10', DATE '2022-03-25');
insert into Fornitura (ID_Fornitura, Prezzo_Fornitura, Data_Acquisto_Fornitura, Spedizione_Fornitura) values (5,  '83.03', DATE '2022-03-29', DATE '2022-04-04');
insert into Fornitura (ID_Fornitura, Prezzo_Fornitura, Data_Acquisto_Fornitura, Spedizione_Fornitura) values (6,  '85.50', DATE '2022-02-23', DATE '2022-03-15');
insert into Fornitura (ID_Fornitura, Prezzo_Fornitura, Data_Acquisto_Fornitura, Spedizione_Fornitura) values (7, '68.15', DATE '2022-05-02', DATE '2022-05-22');
insert into Fornitura (ID_Fornitura, Prezzo_Fornitura, Data_Acquisto_Fornitura, Spedizione_Fornitura) values (8, '43.02', DATE '2022-01-26', DATE '2022-02-18');
insert into Fornitura (ID_Fornitura, Prezzo_Fornitura, Data_Acquisto_Fornitura, Spedizione_Fornitura) values (9, '67.60', DATE '2022-10-20', DATE '2022-10-29');

insert into Casa_Produttrice (P_IVA_C_P, Nome_C_P, Stato_C_P, Citta_C_P, Via_C_P,  Cap_C_P, Email_C_P, Telefono_C_P) values ('2398414574', 'Orn-Kozey', 'Italy', 'BOLZANO', 'della Pusteria', 1438, 'ffills0@tmall.com', '4919990173');
insert into Casa_Produttrice (P_IVA_C_P, Nome_C_P, Stato_C_P, Citta_C_P, Via_C_P,  Cap_C_P, Email_C_P, Telefono_C_P) values ('9605776391', 'Kub, Harvey and Ward', 'Italy', 'GROSSETO', 'di Val Monastero', 94030, 'avondra1@scientificamerican.com', '7751710890');
insert into Casa_Produttrice (P_IVA_C_P, Nome_C_P, Stato_C_P, Citta_C_P, Via_C_P,  Cap_C_P, Email_C_P, Telefono_C_P) values ('4905174589', 'Barton-Heaney', 'Italy', 'TARANTO', 'Variante di Volturara', 6012, 'aingarfield2@pen.io', '8727734414');
insert into Casa_Produttrice (P_IVA_C_P, Nome_C_P, Stato_C_P, Citta_C_P, Via_C_P,  Cap_C_P, Email_C_P, Telefono_C_P) values ('8010701815', 'Kunde, Dare and Ziemann', 'Italy', 'Olbia', 'dei Due Principati', 37622, 'umion3@stumbleupon.com', '5041611731');
insert into Casa_Produttrice (P_IVA_C_P, Nome_C_P, Stato_C_P, Citta_C_P, Via_C_P,  Cap_C_P, Email_C_P, Telefono_C_P) values ('8141577158', 'Berge Group', 'Italy', 'VITERBO', 'dell''Appennino Abruzzese', 84484, 'arosoni4@mapquest.com', '5655723724');
insert into Casa_Produttrice (P_IVA_C_P, Nome_C_P, Stato_C_P, Citta_C_P, Via_C_P,  Cap_C_P, Email_C_P, Telefono_C_P) values ('0013402803', 'Breitenberg Inc', 'Italy', 'CREMONA', 'Adriatica', 53430, 'wpatriskson5@techcrunch.com', '8981662592');
insert into Casa_Produttrice (P_IVA_C_P, Nome_C_P, Stato_C_P, Citta_C_P, Via_C_P,  Cap_C_P, Email_C_P, Telefono_C_P) values ('5497024351', 'Nienow-Rowe', 'Italy', 'ALESSANDRIA', 'Vestina', 92666, 'abourget6@blogger.com', '2787457603');
insert into Casa_Produttrice (P_IVA_C_P, Nome_C_P, Stato_C_P, Citta_C_P, Via_C_P,  Cap_C_P, Email_C_P, Telefono_C_P) values ('7790319388', 'Graham LLC', 'Italy', 'LIVORNO', 'delle Puglie', 54866, 'mmaccook7@rakuten.co.jp', '4403174782');
insert into Casa_Produttrice (P_IVA_C_P, Nome_C_P, Stato_C_P, Citta_C_P, Via_C_P,  Cap_C_P, Email_C_P, Telefono_C_P) values ('6669501668', 'Crooks-Gorczany', 'Italy', 'ANCONA', 'del Porto di Ancona', 22914, 'ggrahame8@msu.edu', '9517086327');
insert into Casa_Produttrice (P_IVA_C_P, Nome_C_P, Stato_C_P, Citta_C_P, Via_C_P,  Cap_C_P, Email_C_P, Telefono_C_P) values ('2168572461', 'Willms-Prosacco', 'Italy', 'PADOVA', 'Via Emilia', 84224, 'lroches9@mapy.cz', '6856760015');
insert into Casa_Produttrice (P_IVA_C_P, Nome_C_P, Stato_C_P, Citta_C_P, Via_C_P,  Cap_C_P, Email_C_P, Telefono_C_P) values ('3487438321', 'Gibson, Aufderhar and Kreiger', 'Italy', 'Vittoria', 'di Terracina', 74975, 'fvonderdelli@theatlantic.com', '7987051779');

insert into Cliente (Email_Cliente, Nome_Cliente, Cognome_Cliente, Cellulare_Cliente, Città_Cliente, Via_Cliente, N_Civico_Cliente, CAP_Cliente, Pagamento_Cliente, Num_Carta, CVV_Carta, Intestatario_Carta, Scadenza_Carta) values ('hlazar0@goo.ne.jp', 'Hubie', 'Lazar', '9907763608', 'RAVENNA', 'del Passo di Resia', 140, 48655, 'Mastercard', '5351297911276380', 525, 'Hubie Lazar', DATE '2021-03-01');
insert into Cliente (Email_Cliente, Nome_Cliente, Cognome_Cliente, Cellulare_Cliente, Città_Cliente, Via_Cliente, N_Civico_Cliente, CAP_Cliente, Pagamento_Cliente, Num_Carta, CVV_Carta, Intestatario_Carta, Scadenza_Carta) values ('tgirhard1@howstuffworks.com', 'Twila', 'Girhard', '5239223536', 'SASSARI', 'già della Val Trebbia e del Caffaro', 155, 72011, 'Postepay', '5007666204691414', 743, 'Twila Girhard', DATE '2021-12-11');
insert into Cliente (Email_Cliente, Nome_Cliente, Cognome_Cliente, Cellulare_Cliente, Città_Cliente, Via_Cliente, N_Civico_Cliente, CAP_Cliente, Pagamento_Cliente, Num_Carta, CVV_Carta, Intestatario_Carta, Scadenza_Carta) values ('jmcfayden2@amazon.co.jp', 'Jeanette', 'McFayden', '8368050846', 'CREMONA', 'Variante Tito-Brienza', 282, 97211, 'Maestro', '5007667925300517', 787, 'Jeanette McFayden', DATE'2021-11-29');
insert into Cliente (Email_Cliente, Nome_Cliente, Cognome_Cliente, Cellulare_Cliente, Città_Cliente, Via_Cliente, N_Civico_Cliente, CAP_Cliente, Pagamento_Cliente, Num_Carta, CVV_Carta, Intestatario_Carta, Scadenza_Carta) values ('gloughton3@tumblr.com', 'Gusty', 'Loughton', '7811571459', 'Castellammare di Stabia', 'di Ischitella Lido', 157, 70068, 'Mastercard', '5010128162364158', 416, 'Gusty Loughton', DATE'2021-10-14');
insert into Cliente (Email_Cliente, Nome_Cliente, Cognome_Cliente, Cellulare_Cliente, Città_Cliente, Via_Cliente, N_Civico_Cliente, CAP_Cliente, Pagamento_Cliente, Num_Carta, CVV_Carta, Intestatario_Carta, Scadenza_Carta) values ('cbocken4@umn.edu', 'Chrisse', 'Bocken', '6034315773', 'MILANO', 'Variante di Argenta', 164, 99288, 'Visa', '5108757115101409', 747, 'Chrisse Bocken', DATE'2021-04-03');
insert into Cliente (Email_Cliente, Nome_Cliente, Cognome_Cliente, Cellulare_Cliente, Città_Cliente, Via_Cliente, N_Civico_Cliente, CAP_Cliente, Pagamento_Cliente, Num_Carta, CVV_Carta, Intestatario_Carta, Scadenza_Carta) values ('jdechelle5@foxnews.com', 'Judy', 'Dechelle', '6667275075', 'PIACENZA', 'di Teramo', 68, 59662, 'Visa', '5100136861077733', 780, 'Judy Dechelle', DATE'2021-04-07');
insert into Cliente (Email_Cliente, Nome_Cliente, Cognome_Cliente, Cellulare_Cliente, Città_Cliente, Via_Cliente, N_Civico_Cliente, CAP_Cliente, Pagamento_Cliente, Num_Carta, CVV_Carta, Intestatario_Carta, Scadenza_Carta) values ('hclearley6@shinystat.com', 'Hoyt', 'Clearley', '9155453446', 'LA SPEZIA', 'Orvietana', 84, 76217, 'Visa', '5209050679112741', 607, 'Hoyt Clearley', DATE'2022-02-01');
insert into Cliente (Email_Cliente, Nome_Cliente, Cognome_Cliente, Cellulare_Cliente, Città_Cliente, Via_Cliente, N_Civico_Cliente, CAP_Cliente, Pagamento_Cliente, Num_Carta, CVV_Carta, Intestatario_Carta, Scadenza_Carta) values ('pjankiewicz7@blogs.com', 'Peggi', 'Jankiewicz', '9589900809', 'Imola', 'Adriatica', 198, 16611, 'Postepay', '5002350636241289', 973, 'Peggi Jankiewicz', DATE'2021-12-05');
insert into Cliente (Email_Cliente, Nome_Cliente, Cognome_Cliente, Cellulare_Cliente, Città_Cliente, Via_Cliente, N_Civico_Cliente, CAP_Cliente, Pagamento_Cliente, Num_Carta, CVV_Carta, Intestatario_Carta, Scadenza_Carta) values ('jmagog8@wsj.com', 'Jaime', 'Magog', '8278980749', 'NAPOLI', 'Venafrana', 133, 26840, 'Mastercard', '5593182827997071', 475, 'Jaime Magog', DATE'2021-11-15');
insert into Cliente (Email_Cliente, Nome_Cliente, Cognome_Cliente, Cellulare_Cliente, Città_Cliente, Via_Cliente, N_Civico_Cliente, CAP_Cliente, Pagamento_Cliente, Num_Carta, CVV_Carta, Intestatario_Carta, Scadenza_Carta) values ('aberens9@cam.ac.uk', 'Adelbert', 'Berens', '9055579983', 'VITERBO', 'Falcionina', 276, 60875, 'Postepay', '5369733154141410', 730, 'Adelbert Berens', DATE'2022-05-30');


insert into Dipendenti (ID_Dipendente, Nome_Dip, Cognome_Dip, Città_Dip, Via_Dip, Cap_Dip, Paga_Oraria_dip, Data_Assunzione_dip) values (1, 'Marilyn', 'Faulks', 'Gela', 'Vestina', '80129', '8.77', DATE '2021-04-25');
insert into Dipendenti (ID_Dipendente, Nome_Dip, Cognome_Dip, Città_Dip, Via_Dip, Cap_Dip, Paga_Oraria_dip, Data_Assunzione_dip) values (2, 'Amalita', 'Ivanshintsev', 'PERUGIA', 'delle Dolomiti', '80126', '7.82', DATE '2019-10-26');
insert into Dipendenti (ID_Dipendente, Nome_Dip, Cognome_Dip, Città_Dip, Via_Dip, Cap_Dip, Paga_Oraria_dip, Data_Assunzione_dip) values (3, 'Alphonse', 'Hanwell', 'REGGIO EMILIA', 'della funivia del Gran Sasso e di Campo Imperatore', '80012', '7.77', DATE '2020-03-08');
insert into Dipendenti (ID_Dipendente, Nome_Dip, Cognome_Dip, Città_Dip, Via_Dip, Cap_Dip, Paga_Oraria_dip, Data_Assunzione_dip) values (4, 'Alessandra', 'Turfitt', 'AREZZO', 'Via Emilia', '80126', '6.47', DATE '2022-08-20');
insert into Dipendenti (ID_Dipendente, Nome_Dip, Cognome_Dip, Città_Dip, Via_Dip, Cap_Dip, Paga_Oraria_dip, Data_Assunzione_dip) values (5, 'Irwin', 'Connell', 'PISA', 'Variante di Pieve di Teco', '80012', '11.93', DATE '2020-04-11');
insert into Dipendenti (ID_Dipendente, Nome_Dip, Cognome_Dip, Città_Dip, Via_Dip, Cap_Dip, Paga_Oraria_dip, Data_Assunzione_dip) values (6, 'Ralf', 'McCroft', 'GROSSETO', 'delle Puglie', '80010', '12.78', DATE '2019-08-23');
insert into Dipendenti (ID_Dipendente, Nome_Dip, Cognome_Dip, Città_Dip, Via_Dip, Cap_Dip, Paga_Oraria_dip, Data_Assunzione_dip) values (7, 'Mariana', 'Coite', 'Pozzuoli', 'Appulo-Lucana', '80128', '6.52', DATE '2020-01-12');
insert into Dipendenti (ID_Dipendente, Nome_Dip, Cognome_Dip, Città_Dip, Via_Dip, Cap_Dip, Paga_Oraria_dip, Data_Assunzione_dip) values (8, 'Eilis', 'Banner', 'CREMONA', 'dell''Abetone e del Brennero', '80129', '11.51', DATE '2019-05-16');
insert into Dipendenti (ID_Dipendente, Nome_Dip, Cognome_Dip, Città_Dip, Via_Dip, Cap_Dip, Paga_Oraria_dip, Data_Assunzione_dip) values (9, 'Celestyna', 'Gonnelly', 'CASERTA', 'Variante di Cisterna di Latina', '80129', '11.87', DATE '2018-09-24');
insert into Dipendenti (ID_Dipendente, Nome_Dip, Cognome_Dip, Città_Dip, Via_Dip, Cap_Dip, Paga_Oraria_dip, Data_Assunzione_dip) values (10, 'Gibbie', 'Braunter', 'VARESE', 'di Porto Badino', '80128', '13.43', DATE '2021-07-02');

insert into Assistenza  (Codice_Assistenza, Stato_Assistenza, Tipo_Assistenza, Data_Assistenza) values ('5817821788', 'Open', 'password dimenticata', DATE'2022-04-28');
insert into Assistenza  (Codice_Assistenza, Stato_Assistenza, Tipo_Assistenza, Data_Assistenza) values ('7906202937', 'Open', 'ordine annullato', DATE '2022-08-17');
insert into Assistenza  (Codice_Assistenza, Stato_Assistenza, Tipo_Assistenza, Data_Assistenza) values ('0699925258', 'Closed', 'ordine annullato', DATE'2021-12-27');
insert into Assistenza  (Codice_Assistenza, Stato_Assistenza, Tipo_Assistenza, Data_Assistenza) values ('4922943676', 'Open', 'ordine annullato', DATE'2021-11-01');
insert into Assistenza  (Codice_Assistenza, Stato_Assistenza, Tipo_Assistenza, Data_Assistenza) values ('0764900943', 'Open', 'password dimenticata', DATE'2022-03-15');
insert into Assistenza  (Codice_Assistenza, Stato_Assistenza, Tipo_Assistenza, Data_Assistenza) values ('0527753041', 'Open', 'Ordine smarrito', DATE'2021-05-24');
insert into Assistenza  (Codice_Assistenza, Stato_Assistenza, Tipo_Assistenza, Data_Assistenza) values ('7363629145', 'Closed', 'password dimenticata', DATE '2022-01-21');
insert into Assistenza  (Codice_Assistenza, Stato_Assistenza, Tipo_Assistenza, Data_Assistenza) values ('6272774117', 'Open', 'ordine annullato', DATE'2022-06-11');
insert into Assistenza  (Codice_Assistenza, Stato_Assistenza, Tipo_Assistenza, Data_Assistenza) values ('6408498124', 'Closed', 'password dimenticata', DATE'2021-12-21');
insert into Assistenza  (Codice_Assistenza, Stato_Assistenza, Tipo_Assistenza, Data_Assistenza) values ('9707876379', 'Open', 'Ordine smarrito', DATE '2022-04-27');

insert into Gioco (Cod_a_Barre, Nome_Gioco, Genere, Piattaforma, Data_Rilascio, Pegi, Prezzo, Quantità_Gioco) values ('9537669505', 'Horizon Forbidden West', 'Azione', 'PS4/PS5', DATE '2022-01-12', 16, '32.27', 18);
insert into Gioco (Cod_a_Barre, Nome_Gioco, Genere, Piattaforma, Data_Rilascio, Pegi, Prezzo, Quantità_Gioco) values ('3409380590', 'The Quarry', 'Horror', 'PS4/PS5/XBOX', DATE '2022-06-16', 18, '42.47', 15);
insert into Gioco (Cod_a_Barre, Nome_Gioco, Genere, Piattaforma, Data_Rilascio, Pegi, Prezzo, Quantità_Gioco) values ('0329640593', 'Elden Ring', 'Avventura', 'PS4/PS5/XBOX', DATE '2022-06-25', 18, '51.00', 13);
insert into Gioco (Cod_a_Barre, Nome_Gioco, Genere, Piattaforma, Data_Rilascio, Pegi, Prezzo, Quantità_Gioco) values ('6111897659', 'Gran Turismo 7', 'Sportivo', 'PS4/PS5', DATE '2022-03-15', 7, '55.38', 17);
insert into Gioco (Cod_a_Barre, Nome_Gioco, Genere, Piattaforma, Data_Rilascio, Pegi, Prezzo, Quantità_Gioco) values ('5942219397', 'Halo Infinite', 'Sparatutto', 'XBOX', DATE '2021-09-12', 16, '51.02', 6);
insert into Gioco (Cod_a_Barre, Nome_Gioco, Genere, Piattaforma, Data_Rilascio, Pegi, Prezzo, Quantità_Gioco) values ('8204743793', 'Splatoon 2', 'Azione', 'SWITCH', DATE '2020-08-20', 3, '43.78', 28);
insert into Gioco (Cod_a_Barre, Nome_Gioco, Genere, Piattaforma, Data_Rilascio, Pegi, Prezzo, Quantità_Gioco) values ('9699339675', 'The Legend of Zelda: Breath of the Wild', 'Avventura', 'SWITCH', DATE '2017-03-16', 12, '52.05', 11);


insert into Carrello (ID_Carrello, Quantità_Prodotto_Carrello, Prezzo_Prodotto_Carrello, Data_Acquisto_Carrello) values ('4609705893', 14, '31.56',  DATE '2022-07-26');
insert into Carrello (ID_Carrello, Quantità_Prodotto_Carrello, Prezzo_Prodotto_Carrello, Data_Acquisto_Carrello) values ('4111369510', 23, '296.88', DATE '2022-07-12');
insert into Carrello (ID_Carrello, Quantità_Prodotto_Carrello, Prezzo_Prodotto_Carrello, Data_Acquisto_Carrello) values ('7692822115', 11, '231.60', DATE  '2022-07-09');
insert into Carrello (ID_Carrello, Quantità_Prodotto_Carrello, Prezzo_Prodotto_Carrello, Data_Acquisto_Carrello) values ('4681518549', 5, '195.32',  DATE '2022-07-24');
insert into Carrello (ID_Carrello, Quantità_Prodotto_Carrello, Prezzo_Prodotto_Carrello, Data_Acquisto_Carrello) values ('4126003428', 20, '136.15', DATE '2022-07-10');
insert into Carrello (ID_Carrello, Quantità_Prodotto_Carrello, Prezzo_Prodotto_Carrello, Data_Acquisto_Carrello) values ('7951924520', 16, '68.20', DATE '2022-07-16');
insert into Carrello (ID_Carrello, Quantità_Prodotto_Carrello, Prezzo_Prodotto_Carrello, Data_Acquisto_Carrello) values ('7694364149', 29, '298.39', DATE '2022-07-06');
insert into Carrello (ID_Carrello, Quantità_Prodotto_Carrello, Prezzo_Prodotto_Carrello, Data_Acquisto_Carrello) values ('0889190186', 3, '128.08', DATE '2022-07-04');
insert into Carrello (ID_Carrello, Quantità_Prodotto_Carrello, Prezzo_Prodotto_Carrello, Data_Acquisto_Carrello) values ('1673304281', 25, '261.53', DATE '2022-07-20');
insert into Carrello (ID_Carrello, Quantità_Prodotto_Carrello, Prezzo_Prodotto_Carrello, Data_Acquisto_Carrello) values ('5343425585', 21, '70.59', DATE '2022-07-24');


insert into Ordine (Numero_Ordine, Fattura_Ordine) values ('001', 323);
insert into Ordine (Numero_Ordine, Fattura_Ordine) values ('002', 483);
insert into Ordine (Numero_Ordine, Fattura_Ordine) values ('003', 135);
insert into Ordine (Numero_Ordine, Fattura_Ordine) values ('004', 164);
insert into Ordine (Numero_Ordine, Fattura_Ordine) values ('005', 469);
insert into Ordine (Numero_Ordine, Fattura_Ordine) values ('006', 578);
insert into Ordine (Numero_Ordine, Fattura_Ordine) values ('007', 917);
insert into Ordine (Numero_Ordine, Fattura_Ordine) values ('008', 321);


insert into Corriere (P_IVA_Corriere, Nome_Corriere, Telefono_Corriere, Email_Corriere) values ('7443542054', 'Alfonso', '6146137616', 'shadlee0@boston.com');
insert into Corriere (P_IVA_Corriere, Nome_Corriere, Telefono_Corriere, Email_Corriere) values ('4512464263', 'Giuseppe', '4279585451', 'owhitford1@stanford.edu');
insert into Corriere (P_IVA_Corriere, Nome_Corriere, Telefono_Corriere, Email_Corriere) values ('8100000913', 'Mario', '1199316711', 'jdainter2@icq.com');
insert into Corriere (P_IVA_Corriere, Nome_Corriere, Telefono_Corriere, Email_Corriere) values ('2134561815', 'Cristiano', '2326008564', 'slamonby3@nps.gov');
insert into Corriere (P_IVA_Corriere, Nome_Corriere, Telefono_Corriere, Email_Corriere) values ('6496577536', 'Carlo', '4121285417', 'crainford4@icio.us');
insert into Corriere (P_IVA_Corriere, Nome_Corriere, Telefono_Corriere, Email_Corriere) values ('1725476061', 'Francesco', '7366830989', 'jpothergill5@hubpages.com');
insert into Corriere (P_IVA_Corriere, Nome_Corriere, Telefono_Corriere, Email_Corriere) values ('7870773409', 'Ciro', '9335120693', 'dpaylor6@xinhuanet.com');
insert into Corriere (P_IVA_Corriere, Nome_Corriere, Telefono_Corriere, Email_Corriere) values ('1276074328', 'Andrea', '5079556012', 'crocco7@themeforest.net');
insert into Corriere (P_IVA_Corriere, Nome_Corriere, Telefono_Corriere, Email_Corriere) values ('6429870944', 'Cristiano', '9609208520', 'gkensley8@plala.or.jp');
insert into Corriere (P_IVA_Corriere, Nome_Corriere, Telefono_Corriere, Email_Corriere) values ('7953873702', 'Giuseppe', '2685641198', 'drickardes9@biglobe.ne.jp');


insert into Spedizione (Num_Tracking, Data_Partenza,Data_Arrivo) values ('0109188187', DATE '2022-07-12', DATE '2022-08-28');
insert into Spedizione (Num_Tracking, Data_Partenza,Data_Arrivo) values ('1915108527', DATE '2022-06-29', DATE '2022-08-24');
insert into Spedizione (Num_Tracking, Data_Partenza,Data_Arrivo) values ('8660789385', DATE '2022-06-15', DATE '2022-08-30');
insert into Spedizione (Num_Tracking, Data_Partenza,Data_Arrivo) values ('8085801221', DATE '2022-06-08', DATE '2022-08-01');
insert into Spedizione (Num_Tracking, Data_Partenza,Data_Arrivo) values ('2447904916', DATE '2022-06-30', DATE '2022-08-06');
