# ProgettoBasi
/*1) procedure che elimina un gioco*/
CREATE OR REPLACE PROCEDURE PROCEDURE_ELIMINA_UN_GIOCO(Cod_a_Barrein VARCHAR2) 
IS 
gioco_non_trovato exception; 
Cod_a_Barre GIOCO.Cod_a_Barre%type; 
elimina_gioco GIOCO.Nome_Gioco%type; 
non_ha_eliminato_gioco exception; 
BEGIN 
SELECT Cod_a_Barre INTO Cod_a_Barre FROM GIOCO WHERE Cod_a_Barre=Cod_a_Barrein; 
if(Cod_a_Barre=0) 
THEN 
raise gioco_non_trovato; 
ELSE --allora il codice conto è inserito è corretto 
DBMS_OUTPUT.PUT_LINE('IL codice conto esiste'); 
END IF; 
SELECT Nome_Gioco into elimina_gioco from GIOCO WHERE Nome_Gioco='' AND rownum=1; 
if(elimina_gioco<>'') 
THEN 
RAISE non_ha_eliminato_gioco; 
ELSE 
DBMS_OUTPUT.PUT_LINE('gioco e andato'); 
DELETE FROM Gioco WHERE Nome_Gioco='NO'; 
END IF; 
EXCEPTION 
WHEN gioco_non_trovato THEN 
raise_application_error(-20022,'il conto non esiste'); 
WHEN non_ha_eliminato_gioco THEN 
raise_application_error(-20023,'non ha eliminato il prestito'); 
END; 
/

/*2) procedure che elimina una fornitura*/
CREATE OR REPLACE PROCEDURE PROCEDURE_ELIMINA_UNA_FORNITURA(ID_Forniturain NUMBER) 
IS 
fornitura_non_trovato exception; 
ID_Fornitura Fornitura.ID_Fornitura%type; 
elimina_fornitura Fornitura.Data_Acquisto_Fornitura%type; 
non_ha_eliminato_fornitura exception; 
BEGIN 
SELECT ID_Fornitura INTO ID_Fornitura FROM Fornitura WHERE ID_Fornitura=ID_Forniturain; 
if(ID_Fornitura=0) 
THEN 
raise fornitura_non_trovato; 
ELSE --allora il codice conto è inserito è corretto 
DBMS_OUTPUT.PUT_LINE('IL codice conto esiste'); 
END IF; 
SELECT Data_Acquisto_Fornitura into elimina_fornitura from Fornitura WHERE Data_Acquisto_Fornitura='' AND rownum=1; 
if(elimina_fornitura<>'') 
THEN 
RAISE non_ha_eliminato_fornitura; 
ELSE 
DBMS_OUTPUT.PUT_LINE('gioco e andato'); 
DELETE FROM FORNITURA WHERE Data_Acquisto_Fornitura='NO'; 
END IF; 
EXCEPTION 
WHEN fornitura_non_trovato THEN 
raise_application_error(-20022,'il conto non esiste'); 
WHEN non_ha_eliminato_fornitura THEN 
raise_application_error(-20023,'non ha eliminato il prestito'); 
END; 
/

/*3)procedure che rileva le spedizioni eseguite*/
CREATE OR REPLACE PROCEDURE Spedizione_eseguita(
Tracking NUMBER,
OraPar DATE,
OraArr DATE)
/*Note_ Corsa.Note%TYPE)*/
IS
BEGIN
IF (OraPar IS NULL OR OraArr IS NULL) /*AND (Note_ IS NULL)*/ THEN
DBMS_OUTPUT.PUT_LINE('-------------------------------------------------');
DBMS_OUTPUT.PUT_LINE('--- OPERAZIONE NON EFFETTUABILE --- ');
DBMS_OUTPUT.PUT_LINE('-------------------------------------------------');
END IF;
UPDATE Spedizione SET Data_Partenza = OraPar,
Data_Arrivo = OraArr
/*Note=Note_*/
WHERE Tracking = Num_Tracking;
DBMS_OUTPUT.PUT_LINE('--------------------------------------------');
DBMS_OUTPUT.PUT_LINE('------ SPEDIZIONE ESEGUITA CON SUCCESSO ----');
DBMS_OUTPUT.PUT_LINE('--------------------------------------------');
COMMIT;
EXCEPTION
WHEN NO_DATA_FOUND THEN RAISE_APPLICATION_ERROR(-20010,' I valori inseriti
non risultano nel database');
-- ROLLBACK IMPLICITO
END;
/

-- Procedura di inserimento dei dati del cliente 

create or replace procedure insertCliente (
    p_Email_Cliente in Cliente.Email_Cliente%TYPE,
    p_Nome_Cliente  in Cliente.Nome_Cliente%TYPE,
    p_Cognome_Cliente  in Cliente.Cognome_Cliente%TYPE,
    p_Cellulare_Cliente in Cliente.Cellulare_Cliente%TYPE,
    p_Città_Cliente in Cliente.Città_Cliente%TYPE,
    p_Via_Cliente in Cliente.Via_Cliente%TYPE,
    p_N_Civico_Cliente  in Cliente.N_Civico_Cliente%TYPE,
    p_Cap_Cliente in Cliente.Cap_Cliente%TYPE,
    p_Pagamento_Cliente in Cliente.Pagamento_Cliente%TYPE,
    p_Num_Carta in Cliente.Num_Carta%TYPE,
    p_CVV_Carta in Cliente.CVV_Carta%TYPE,
    p_Intestatario_Carta in Cliente.Intestatario_Carta%TYPE,
    p_Scadenza_Carta in Cliente.Scadenza_Carta%TYPE
)
is

BEGIN
    
      INSERT INTO Cliente (Email_Cliente, 
                           Nome_Cliente, 
                           Cognome_Cliente, 
                           Cellulare_Cliente, 
                           Città_Cliente,
                           Via_Cliente,
                           N_Civico_Cliente,
                           Cap_Cliente,
                           Pagamento_Cliente,
                           Num_Carta,
                           CVV_Carta,
                           Intestatario_Carta,
                           Scadenza_Carta
                           )
                           
      VALUES (p_Email_Cliente, 
              p_Nome_Cliente, 
              p_Cognome_Cliente, 
              p_Cellulare_Cliente, 
              p_Città_Cliente,
              p_Via_Cliente,
              p_N_Civico_Cliente,
              p_Cap_Cliente,
              p_Pagamento_Cliente,
              p_Num_Carta,
              p_CVV_Carta,
              p_Intestatario_Carta,
              p_Scadenza_Carta
              );
    
      COMMIT;
    
    END;
/

-- Procedura di inserimento dei dati del dipendente
create or replace procedure insertDipendenti (
    p_ID_Dipendente in Dipendenti.ID_Dipendente%TYPE,
    p_Nome_Dip  in Dipendenti.Nome_Dip%TYPE,
    p_Cognome_Dip  in Dipendenti.Cognome_Dip%TYPE,
    p_Città_Dip in Dipendenti.Città_Dip%TYPE,
    p_Via_Dip in Dipendenti.Via_Dip%TYPE,
    p_Cap_Dip in Dipendenti.Cap_Dip%TYPE,
    p_Paga_oraria_dip  in Dipendenti.Paga_oraria_dip%TYPE,
    p_Data_Assunzione_dip in Dipendenti.Data_Assunzione_dip%TYPE,
)
is

BEGIN
    
      INSERT INTO Dipendenti (ID_Dipendente, 
                           Nome_Dip, 
                           Cognome_Dip, 
                           Città_Dip, 
                           Via_Dip,
                           Cap_Dip,
                           Paga_oraria_dip,
                           Data_Assunzione_dip 
                           )
                           
      VALUES (p_ID_Dipendente, 
              p_Nome_Dip, 
              p_Cognome_Dip, 
              p_Città_Dip, 
              p_Via_Dip,
              p_Cap_Dip,
              p_Paga_oraria_dip,
              p_Data_Assunzione_dip
              );
    
      COMMIT;
    
    END;
/


-- Procedura di inserimento dei dati del Fornitore

create or replace procedure insertFornitore(
    p_P_IVA_Fornitore in Fornitore.P_IVA_Fornitore%TYPE,
    p_Fattura_Fornitore in Fornitore.Fattura_Fornitore%TYPE,
    p_Nome_Fornitore   in Fornitore.Nome_Fornitore %TYPE,
    p_Città_Fornitore in Fornitore.Città_Fornitore%TYPE,
    p_Via_Fornitore  in Fornitore.Via_Fornitore %TYPE,
    p_Cap_Fornitore  in Fornitore.Cap_Fornitore%TYPE
)
is

BEGIN
    
      INSERT INTO Fornitore(P_IVA_Fornitore, 
                           Fattura_Fornitore, 
                           Nome_Fornitore, 
                           Città_Fornitore, 
                           Via_Fornitore,
                           Cap_Fornitore
                           )
                           
      VALUES (p_P_IVA_Fornitore, 
              p_Fattura_Fornitore, 
              p_Nome_Fornitore, 
              p_Città_Fornitore, 
              p_Via_Fornitore,
              p_Cap_Fornitore
              );
    
      COMMIT;
    
    END;
/

-- Procedura per inserimento Fornitura

create or replace procedure insertFornitura(
    p_ID_Fornitura in Fornitura.ID_Fornitura%TYPE,
    p_P_IVA_Fornitore in Fornitura.P_IVA_Fornitore%TYPE,
    p_Prezzo_Fornitura in Fornitura.Prezzo_Fornitura%TYPE,
    p_Data_Acquisto_Fornitura in Fornitura.Data_Acquisto_Fornitura%TYPE,
    p_Spedizione_Fornitura in Fornitura.Spedizione_Fornitura%TYPE
)
is

BEGIN
    
      INSERT INTO Fornitura(ID_Fornitura, 
                           P_IVA_Fornitore, 
                           Prezzo_Fornitura, 
                           Data_Acquisto_Fornitura, 
                           Spedizione_Fornitura
                           )
                           
      VALUES (p_ID_Fornitura, 
              p_P_IVA_Fornitore, 
              p_Prezzo_Fornitura, 
              p_Data_Acquisto_Fornitura, 
              p_Spedizione_Fornitura
              );
    
      COMMIT;
    
    END;
/

-- Procedura per inserimento Casa produttrice
create or replace procedure insertCasa_Produttrice (
    p_P_IVA_C_P in Casa_Produttrice.P_IVA_C_P%TYPE,
    p_Nome_C_P  in Casa_Produttrice.Nome_C_P%TYPE,
    p_Stato_C_P  in Casa_Produttrice.Stato_C_P%TYPE,
    p_Citta_C_P in Casa_Produttrice.Citta_C_P%TYPE,
    p_Via_C_P  in Casa_Produttrice.Via_C_P %TYPE,
    p_Cap_C_P in Casa_Produttrice.Cap_C_P%TYPE,
    p_Email_C_P in Casa_Produttrice.Email_C_P%TYPE,
    p_Telefono_C_P in Casa_Produttrice.Telefono_C_P%TYPE,
)
is

BEGIN
    
      INSERT INTO Casa_Produttrice (P_IVA_C_P, 
                           Nome_C_P, 
                           Stato_C_P, 
                           Citta_C_P, 
                           Via_C_P,
                           Cap_C_P,
                           Email_C_P,
                           Telefono_C_P
                           )
                           
      VALUES (p_P_IVA_C_P, 
              p_Nome_C_P, 
              p_Stato_C_P, 
              p_Citta_C_P, 
              p_Via_C_P,
              p_Cap_C_P,
              p_Email_C_P,
              p_Telefono_C_P
              );
    
      COMMIT;
    
    END;
/

-- Procedura per inserimento Gioco
create or replace procedure insertGioco (
    p_Genere in Gioco.Genere%TYPE,
    p_Piattaforma  in Gioco.Piattaforma%TYPE,
    p_Nome_Gioco  in Gioco.Nome_Gioco%TYPE,
    p_Prezzo in Gioco.Prezzo%TYPE,
    p_Quantità_Gioco  in Gioco.Quantità_Gioco %TYPE,
    p_Cod_a_Barre in Gioco.Cod_a_Barre%TYPE,
    p_Data_Rilascio  in Gioco.Data_Rilascio%TYPE,
    p_Pegi in Gioco.Pegi%TYPE,
)
is

BEGIN
    
      INSERT INTO Gioco (Genere,  
                           Piattaforma, 
			   Nome_Gioco
                           Prezzo, 
                           Quantità_Gioco,
                           Cod_a_Barre,
                           Data_Rilascio,
                           Pegi
                           )
                           
      VALUES (p_Genere, 
              Piattaforma, 
              p_Nome_Gioco, 
              p_Prezzo, 
              p_Quantità_Gioco,
              p_Cod_a_Barre,
              p_Data_Rilascio,
              p_Pegi
              );
    
      COMMIT;
    
    END;
/
