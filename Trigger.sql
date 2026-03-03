--1)trigger che impedisce all'utente di aggiornare l'email immettendo quella precedente
CREATE OR REPLACE TRIGGER TRIGGER_EMAIL
BEFORE UPDATE of Email_Cliente on CLIENTE
FOR EACH ROW
DECLARE
email_ridondante exception;
BEGIN
IF :old.Email_Cliente = :new.Email_Cliente THEN
raise email_ridondante;
END IF;
EXCEPTION
WHEN email_ridondante THEN
raise_application_error (-20001,'l email inserita è uguale a quella vecchia');
END;
/

--2) trigger dove aumentano il prezzo del gioco
CREATE OR REPLACE TRIGGER AUMENTO_PREZZO
BEFORE UPDATE OF PREZZO ON GIOCO
FOR EACH ROW
DECLARE
INVALID_PREZZO EXCEPTION;
FLAG BOOLEAN:=FALSE;
BEGIN
IF :new.PREZZO<:old.PREZZO*1.1 THEN
    FLAG:=TRUE;
END IF;
IF NOT FLAG THEN
RAISE INVALID_PREZZO;
END IF;
EXCEPTION
WHEN INVALID_PREZZO THEN
RAISE_APPLICATION_ERROR(-20008, 'IMPOSSIBILE INSERIRE UN PREZZO MAGGIORE DEL 10% RISPETTO AL VECCHIO');
END;
/

--3)Trigger che limita a 1 richiesta di supporto effettuabile in 1 giorno
CREATE OR REPLACE TRIGGER TRIGGER_MAX_SUPPORTO
BEFORE INSERT ON ASSISTENZA
FOR EACH ROW
DECLARE
cont_cliente number(2,0);
troppe_richieste exception;
ultima_assistenza DATE;
BEGIN
SELECT max(Data_Assistenza) into ultima_assistenza FROM Assistenza
WHERE Email_Cliente_Assistenza = :new.Email_Cliente_Assistenza; -- Check ultima assistenza 
IF (TRUNC(CAST(SYSTIMESTAMP AS DATE)) - (ultima_assistenza))*24 <= 24  THEN
raise troppe_richieste;
END IF;
EXCEPTION
WHEN troppe_richieste THEN
raise_application_error(-20002,'Il cliente ha effettuato troppe richieste di supporto');
END;
/
/

--4) creazione trigger dove i dipendenti guadagnano  tra 11 E 20 EURO ALL ORA
CREATE OR REPLACE TRIGGER  paga_oraria
BEFORE INSERT or update  ON DIPENDENTI
FOR EACH ROW
DECLARE 
INVALID_PAGA EXCEPTION;
BEGIN
IF :NEW.PAGA_oraria_dip < 11 OR :NEW.PAGA_oraria_dip > 20 THEN 
RAISE INVALID_PAGA;
END IF;
EXCEPTION
WHEN INVALID_PAGA THEN
RAISE_APPLICATION_ERROR (-20007,'PAGA ORARIA NON VALIDA');
END;
/

--5) trigger che controlla la spedizione se e partita
CREATE OR REPLACE TRIGGER CHECK_Spedizione
BEFORE INSERT ON SPEDIZIONE
FOR EACH ROW
DECLARE
ERROR_SPED        EXCEPTION;
BEGIN 
IF :NEW.DATA_PARTENZA > TRUNC(CAST(SYSTIMESTAMP AS DATE))
THEN
RAISE ERROR_SPED;
END IF;
EXCEPTION 
WHEN ERROR_SPED 
THEN
RAISE_APPLICATION_ERROR (-20005, 'Spedizione non ancora inviata');
END;
/

--5) trigger che controlla se abbiamo la massima quantità di un prodotto
CREATE OR REPLACE TRIGGER MAX_quantita
BEFORE INSERT ON GIOCO
FOR EACH ROW
DECLARE
Quantità_Gioco number(2,0);
troppa_quantita exception;
BEGIN
SELECT count(*) into Quantità_Gioco FROM GIOCO;
IF Quantità_Gioco>=50 THEN
raise troppa_quantita;
END IF;
EXCEPTION
WHEN troppa_quantita THEN
raise_application_error(-20006,'Troppa quantita per merce');
END;
/
