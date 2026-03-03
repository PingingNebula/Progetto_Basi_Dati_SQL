--QUERY 1
SELECT COUNT(*) FROM INTERVENTO 
JOIN EFFETTUA ON INTERVENTO.ID=EFFETTUA.ID_INT 
WHERE INTERVENTO.ID=(SELECT ID FROM INTERVENTO WHERE FLOOR(SYSDATE-DATA_E_ORA)/30<=2) 
AND CF_MED=(SELECT P1.CF FROM PERSONA P1 JOIN MEDICO ON P1.CF=MEDICO.CF 
				WHERE P1.NOME IN (SELECT P2.NOME FROM PERSONA P2 JOIN INFERMIERE ON P2.CF=INFERMIERE.CF));
				
--QUERY 2				
--Visualizzare le date di ricovero di tutti i pazienti che non hanno subito alcun intervento

--METODO 1
SELECT PAZIENTE.DATA_RIC FROM PAZIENTE 
JOIN INTERVENTO ON PAZIENTE.DATA_RIC=INTERVENTO.DATA_RIC
WHERE NOT EXISTS (SELECT INTERVENTO.CF_PAZ FROM INTERVENTO);

--METODO 2
SELECT PAZIENTE.DATA_RIC FROM PAZIENTE
WHERE PAZIENTE.CF NOT IN (SELECT PAZIENTE.CF FROM PAZIENTE JOIN INTERVENTO ON INTERVENTO.CF_PAZ=PAZIENTE.CF);

--QUERY 3
--Visualizzare le specializzazioni di tutti i medici che hanno effettuato interventi di tipo ‘CHIRURGIA GENERALE’ oppure di tipo ‘CHIRURGIA PLASTICA’
SELECT MEDICO.SPECIALIZZAZIONE FROM MEDICO WHERE MEDICO.CF IN (SELECT MEDICO.CF FROM MEDICO
                                                                JOIN EFFETTUA ON MEDICO.CF=EFFETTUA.CF_MED
                                                                        JOIN INTERVENTO ON INTERVENTO.ID=EFFETTUA.ID_INT
                                                                                                WHERE INTERVENTO.TIPO='CHIRURGIA GENERALE' OR INTERVENTO.TIPO='CHIRURGIA PLASTICA');
	
--QUERY 4
 --Visualizzare il CF e la data di nascita di tutti i pazienti che hanno subito sia interventi di tipo ‘LASER’ che interventi di tipo ‘CHIRURGIA GENERALE’
SELECT PERSONA.CF, PERSONA.DATA_NASCITA FROM PERSONA WHERE PERSONA.CF IN (SELECT PAZIENTE.CF FROM PAZIENTE
                                                                                JOIN PERSONA ON PERSONA.CF=PAZIENTE.CF
                                                                                    JOIN INTERVENTO ON PAZIENTE.CF=INTERVENTO.CF_PAZ
                                                                                            WHERE INTERVENTO.TIPO ='LASER' AND INTERVENTO.TIPO='CHIRURGIA GENERALE');
--NON FUZIONA!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
																							
 --Visualizzare il CF e la data di nascita di tutti i pazienti che hanno subito sia interventi di tipo ‘LASER’ che interventi di tipo ‘CHIRURGIA GENERALE’
SELECT PERSONA.CF, PERSONA.DATA_NASCITA FROM PERSONA 
        WHERE PERSONA.CF IN (SELECT PAZIENTE.CF FROM PAZIENTE 
                                JOIN PERSONA ON PAZIENTE.CF=PERSONA.CF 
                                   JOIN INTERVENTO ON PAZIENTE.CF=INTERVENTO.CF_PAZ WHERE INTERVENTO.TIPO='LASER')
                                                     AND PERSONA.CF IN (SELECT PAZIENTE.CF FROM PAZIENTE 
                                                                        JOIN PERSONA ON PAZIENTE.CF=PERSONA.CF 
                                                                            JOIN INTERVENTO ON PAZIENTE.CF=INTERVENTO.CF_PAZ WHERE INTERVENTO.TIPO='CHIRURGIA GENERALE');	
--FUNZIONA!!!!!!!!!!!!!!!!!!!!!!!!

--QUERY 5
--Visualizzare il CF, il nome e la data di nascita di tutti i pazienti che sono stati operati dal medico con CF 'AAA0000000000014'
--METODO 1
SELECT PERSONA.CF,PERSONA.NOME,PERSONA.DATA_NASCITA 
    FROM PERSONA
        JOIN PAZIENTE ON PERSONA.CF=PAZIENTE.CF 
            WHERE PAZIENTE.CF IN (SELECT PAZIENTE.CF FROM PAZIENTE 
                                    JOIN INTERVENTO ON PAZIENTE.CF=INTERVENTO.CF_PAZ 
                                        JOIN EFFETTUA ON INTERVENTO.ID=EFFETTUA.ID_INT 
                                                 WHERE EFFETTUA.CF_MED='AAA0000000000014');
--METODO 2
SELECT PERSONA.CF, PERSONA.NOME, PERSONA.DATA_NASCITA 
    FROM PERSONA 
        WHERE PERSONA.CF IN
            (SELECT PERSONA.CF FROM PERSONA
                JOIN PAZIENTE ON PERSONA.CF=PAZIENTE.CF
                        WHERE PAZIENTE.CF IN ( SELECT PAZIENTE.CF FROM PAZIENTE
                            JOIN INTERVENTO ON PAZIENTE.CF = INTERVENTO.CF_PAZ
                                WHERE INTERVENTO.ID IN ( SELECT INTERVENTO.ID FROM INTERVENTO
                                        JOIN EFFETTUA ON INTERVENTO.ID=EFFETTUA.ID_INT
                                                WHERE EFFETTUA.CF_MED = 'AAA0000000000014')));
												
--QUERY 6
--Visualizzare i nomi e i cognomi dei medici che non hanno effettuato interventi nell'ultima settimana (si considera l'ora di sistema come riferimento)
--METODO 3
SELECT DISTINCT PERSONA.NOME, PERSONA.COGNOME FROM PERSONA JOIN MEDICO ON PERSONA.CF IN (SELECT MEDICO.CF FROM MEDICO 
                                                                                JOIN EFFETTUA ON EFFETTUA.CF_MED=MEDICO.CF
                                                                                    JOIN INTERVENTO ON INTERVENTO.ID=EFFETTUA.ID_INT 
                                                                                        WHERE FLOOR(SYSDATE-DATA_E_ORA)<=7);
--METODO 2
SELECT DISTINCT PERSONA.NOME, PERSONA.COGNOME FROM PERSONA 
        JOIN MEDICO ON PERSONA.CF=MEDICO.CF 
            JOIN EFFETTUA ON MEDICO.CF=EFFETTUA.CF_MED 
                JOIN INTERVENTO ON EFFETTUA.ID_INT=INTERVENTO.ID 
                    WHERE FLOOR(SYSDATE-DATA_E_ORA)<=7;
					
--QUERY 7
--visualizzare i nomi e i cognomi degli infermieri che hanno assistito almeno due interventi nell'ultima settimana (si considera l'ora di sistema come riferimento)
SELECT DISTINCT PERSONA.NOME, PERSONA.COGNOME FROM PERSONA JOIN INFERMIERE ON PERSONA.CF IN (SELECT INFERMIERE.CF FROM INFERMIERE
                                                                                            JOIN ASSISTE ON ASSISTE.CF_INF=INFERMIERE.CF
                                                                                                JOIN INTERVENTO ON INTERVENTO.ID=ASSISTE.ID_INT 
                                                                                                         WHERE FLOOR(SYSDATE-DATA_E_ORA)<=7);

--QUERY 8
--visualizzare la data di nascita e il sesso di tutte le persone che hanno subito un intervento di durata superiore alle 2 ore nell'ultima settimana (si considera l'ora di sistema come riferimento)
--METODO 1
SELECT PERSONA.DATA_NASCITA, PERSONA.SESSO FROM PERSONA WHERE PERSONA.CF IN (SELECT PAZIENTE.CF FROM PAZIENTE
                                                                                JOIN INTERVENTO ON PAZIENTE.CF=INTERVENTO.CF_PAZ
                                                                                    WHERE INTERVENTO.DURATA>2 AND FLOOR(SYSDATE-DATA_E_ORA)<=7);
--METODO 2
SELECT DISTINCT PERSONA.DATA_NASCITA, PERSONA.SESSO FROM PERSONA JOIN PAZIENTE ON PERSONA.CF=PAZIENTE.CF
JOIN INTERVENTO ON PAZIENTE.CF= CF_PAZ
WHERE INTERVENTO.DURATA > 2 AND FLOOR(SYSDATE-DATA_E_ORA)<4459;

--QUERY 9
--per ogni sala operatoria, visualizzare la data di ricovero dell'ultima persona che si è operata in quella sala e il numero complessivo di interventi in essa effettuati
SELECT COUNT(*),SALA_OP, MAX(INTERVENTO.DATA_RIC) AS ULTIMO_RIC FROM INTERVENTO 
JOIN PAZIENTE ON INTERVENTO.CF_PAZ=PAZIENTE.CF
GROUP BY SALA_OP;

--QUERY 10
-- visualizzare per ogni infermiere il suo nome, la sua data di assunzione e il numero delle tipologie di intervento 
--(si contano solo le tipologie distinte) a cui ha assistito

SELECT COUNT (*), INTERVENTO.TIPO, NOME, DATA_ASS FROM PERSONA JOIN INFERMIERE ON PERSONA.CF=INFERMIERE.CF 
                            JOIN ASSISTE ON INFERMIERE.CF=ASSISTE.CF_INF 
                                        JOIN INTERVENTO ON ASSISTE.ID_INT=INTERVENTO.ID
                                                GROUP BY PERSONA.NOME, INFERMIERE.DATA_ASS,INTERVENTO.TIPO

--QUERY 11
--visualizzare per ogni medico il suo nome, la sua specializzazione e il numero di sale operatorie diverse in cui ha operato
                             
SELECT DISTINCT COUNT (DISTINCT INTERVENTO.SALA_OP )AS SALE, NOME, SPECIALIZZAZIONE FROM PERSONA 
                    JOIN MEDICO ON PERSONA.CF = MEDICO.CF 
                         JOIN EFFETTUA ON MEDICO.CF=CF_MED 
                             JOIN INTERVENTO ON INTERVENTO.ID=EFFETTUA.ID_INT                             
                                    GROUP BY PERSONA.NOME, MEDICO.SPECIALIZZAZIONE

--QUERY 12
--visualizzare per ogni coppia medico/infermiere il numero di volte in cui hanno partecipato allo stesso intervento
SELECT COUNT (*), CF_MED, CF_INF FROM EFFETTUA JOIN ASSISTE ON EFFETTUA.ID_INT=ASSISTE.ID_INT GROUP BY CF_MED,CF_INF

--QUERY 13

--visualizzare per il paziente con CF 'AAA0000000000016' nome di tutti i medici che lo hanno operato
--e il numero di volte che ciascuno di essi ha partecipato ad una sua operazione

SELECT COUNT(*) ,NOME FROM PERSONA JOIN MEDICO ON PERSONA.CF=MEDICO.CF 
    JOIN EFFETTUA ON MEDICO.CF=CF_MED 
        JOIN INTERVENTO ON ID_INT=INTERVENTO.ID WHERE CF_PAZ= 'AAA0000000000016'
        GROUP BY PERSONA.NOME
        

--QUERY 14
--visualizzare per ogni tipo di intervento gli anni di esperienza medi dei medici che vi partecipano

SELECT AVG(ANNI_ESP), INTERVENTO.TIPO FROM INTERVENTO JOIN EFFETTUA ON INTERVENTO.ID=ID_INT JOIN MEDICO ON CF_MED=MEDICO.CF GROUP BY INTERVENTO.TIPO

--QUERY 15 
--visualizzare la data di nascita di tutti i pazienti operati più di una volta in uno stesso ricovero

SELECT COUNT(*), DATA_NASCITA FROM PERSONA JOIN PAZIENTE ON PERSONA.CF=PAZIENTE.CF JOIN INTERVENTO ON PAZIENTE.DATA_RIC=INTERVENTO.DATA_RIC GROUP BY DATA_NASCITA HAVING COUNT(*)>1



--QUERY DEL TRIGGER
SELECT COUNT(INTERVENTO.TIPO) INTO CONTA1 FROM INTERVENTO 
JOIN EFFETTUA ON :NEW.ID_INT=INTERVENTO.ID WHERE EFFETTUA.CF_MED=:NEW.CF_MED
GROUP BY INTERVENTO.TIPO;

--TRIGGER 4B

--In una sala operatoria non si possono effettuare più di 3 interventi nello stesso giorno. La
--durata degli interventi per i pazienti di età superiore a 80 anni non può essere superiore a 2 ore. In
--una data sala operatoria in uno stesso giorno si effettuano soltanto interventi dello stesso tipo.
--Eccezioni: room_availability_saturated, invalid_lasting, invalid_type.

CREATE OR REPLACE TRIGGER PRO
BEFORE INSERT 
ON INTERVENTO
FOR EACH ROW
DECLARE
C1 NUMBER(2);
ETA NUMBER(3);
TT INTERVENTO.TIPO%TYPE;
BEGIN
SELECT COUNT(*) INTO C1 FROM INTERVENTO WHERE :NEW.SALA_OP=INTERVENTO.SALA_OP AND TO_DATE(:NEW.DATA_E_ORA ,'DD-MON-YY')=TO_DATE(DATA_E_ORA ,'DD-MON-YY');
            IF C1>3 THEN
            RAISE_APPLICATION_ERROR(-20002, 'PROVA');
            END IF;
            
SELECT FLOOR((SYSDATE-DATA_NASCITA)/365) INTO ETA FROM PERSONA WHERE CF=:NEW.CF_PAZ;
            IF :NEW.DURATA>2 AND ETA>80 THEN
                RAISE_APPLICATION_ERROR(-20003, 'PROVA2');
            END IF;
SELECT MAX(TIPO) INTO TT FROM INTERVENTO WHERE DATA_E_ORA=:NEW.DATA_E_ORA AND SALA_OP=:NEW.SALA_OP;
        IF TT<>:NEW.TIPO THEN
            RAISE_APPLICATION_ERROR(-20004, 'PROVA3');
        END IF;
END;



--QUERY 10
-- Per ogni utente, trovare il suo login, il suo nome e il numero di aste non concluse con una vendita
--in cui ha partecipato

SELECT  UTENTE.LOGIN, UTENTE.NOME, COUNT(ID_ASTA) FROM UTENTE 
JOIN RILANCIATA ON RILANCIATA.LOGIN=UTENTE.LOGIN 
WHERE RILANCIATA.ID_ASTA NOT IN (SELECT ID_ASTA FROM VENDITA)
GROUP BY UTENTE.NOME,UTENTE.LOGIN;



--TRIGGER DB ASTA 1
-- La durata di un'asta non può essere inferiore a tre giorni. In un mese un oggetto non può essere
--messo all'asta più di tre volte. Il rilancio minimo dev'essere almeno il 10% del prezzo base.
--Eccezioni: rilancio minimo troppo basso, asta troppo breve, oggetto troppe volte in vendita
CREATE OR REPLACE TRIGGER GESU
BEFORE INSERT ON ASTA
FOR EACH ROW
DECLARE
ASTA_TROPPO_BREVE EXCEPTION;
C1 NUMBER(2);
OGGETTO_TROPPE_VOLTE_IN_VENDITA EXCEPTION;
MINN NUMBER(5);
RILANCIO_MINIMO_TROPPO_BASSO EXCEPTION;  

BEGIN
    IF TO_DATE(:NEW.DATA_FINE ) - TO_DATE (:NEW.DATA_INIZIO) < 3 THEN
        RAISE ASTA_TROPPO_BREVE;
    END IF;
    
SELECT COUNT(*) INTO C1 
FROM ASTA 
WHERE :NEW.CODICE_OGGETTO=CODICE_OGGETTO AND TO_CHAR(DATA_INIZIO,'mm-YYYY')=TO_CHAR(:NEW.DATA_INIZIO,'mm-YYYY');

     IF C1>3 THEN
        RAISE OGGETTO_TROPPE_VOLTE_IN_VENDITA;
    END IF;
    
MINN:=(:NEW.PREZZO_BASE*10)/100;
    IF :NEW.RILANCIO_MIN<MINN THEN
        RAISE RILANCIO_MINIMO_TROPPO_BASSO;
    END IF;
    
EXCEPTION
    WHEN ASTA_TROPPO_BREVE THEN
        RAISE_APPLICATION_ERROR(-20001, 'ASTA TROPPO BREVE');
        
    WHEN OGGETTO_TROPPE_VOLTE_IN_VENDITA THEN
        RAISE_APPLICATION_ERROR(-20002, 'OGGETTO TROPPE VOLTE IN VENDITA');
    
    WHEN RILANCIO_MINIMO_TROPPO_BASSO THEN
        RAISE_APPLICATION_ERROR(-20003, 'RILANCIO MINIMO TROPPO BASSO');    
END;

--TRIGGER ASTA 2
--Un oggetto non può essere rimesso all'asta se è stato già venduto oppure se non è passata più di
--una settimana dall'ultima volta che è stato messo all’asta rimanendo invenduto. Gli oggetti di
--provenienza 'LOUVRE' non possono andare all'asta.
--Eccezioni: oggetto già venduto, periodo trascorso dall’ultima asta troppo breve, oggetto non valido
CREATE OR REPLACE TRIGGER DIO
BEFORE INSERT ON ASTA
FOR EACH ROW
DECLARE
CONTUNO NUMBER(1);
OGGETTO_GIA_VENDUTO EXCEPTION;
CONTASTA NUMBER(1);
TROPPO_BREVE EXCEPTION;
COD OGGETTO.CODICE_OGGETTO%TYPE;
OGGETTO_NON_VALIDO EXCEPTION;
BEGIN
SELECT COUNT(*) INTO CONTUNO
FROM (VENDITA V JOIN ASTA A ON A.ID_ASTA=V.ID_ASTA) JOIN OGGETTO O ON O.CODICE_OGGETTO=A.CODICE_OGGETTO
WHERE A.CODICE_OGGETTO=:NEW.CODICE_OGGETTO;

        IF CONTUNO=1 THEN
            RAISE OGGETTO_GIA_VENDUTO;
        END IF;
        
SELECT COUNT(*) INTO CONTASTA FROM ASTA  WHERE :NEW.CODICE_OGGETTO=CODICE_OGGETTO
AND DATA_FINE>:NEW.DATA_INIZIO-7;

        IF CONTASTA>=1 THEN
            RAISE TROPPO_BREVE;
        END IF;
        
SELECT OGGETTO.PROVENIENZA INTO COD FROM OGGETTO WHERE OGGETTO.CODICE_OGGETTO=:NEW.CODICE_OGGETTO;
        IF COD = 'LOUVRE' THEN
            RAISE OGGETTO_NON_VALIDO;
        END IF;




--Nella sala 1 tutti gli interventi sono di tipo ‘LASER’ mentre nella sala 2 sono di tipo
--‘CHIRURGIA GENERALE’. I pazienti operati nella sala 1 devono essere ricoverati da almeno una
--settimana al momento dell'intervento, mentre nella sala 2 almeno da dieci giorni. Se un paziente ha
--più di 60 anni, allora i tempi di ricovero suindicati aumentano di 5 giorni.
--Eccezioni: wrong_type, reg_early_op, elderly_early_op.

CREATE OR REPLACE TRIGGER TRIGGEROSPEDALE
BEFORE INSERT ON INTERVENTO
FOR EACH ROW
DECLARE
--wrong_type EXCEPTION;

--SALA1  INTERVENTO.SALA_OP %TYPE :='SALA UNO' ; 
--TIPO1  INTERVENTO.TIPO %TYPE :='LASER' ;

--SALA2  INTERVENTO.SALA_OP %TYPE :='SALA DUE' ; 
--TIPO2  INTERVENTO.TIPO %TYPE :='CHIRURGIA GENERALE' ;

BEGIN



IF :NEW.SALA_OP LIKE 'SALA UNO' AND  :NEW.TIPO NOT LIKE 'LASER' THEN

RAISE_APPLICATION_ERROR(-20005,'si è verificato un problema');


ELSIF  :NEW.SALA_OP LIKE 'SALA DUE' AND :NEW.TIPO NOT LIKE 'CHIRURGIA GENERALE' THEN

RAISE_APPLICATION_ERROR(-20009,'si è verificato un problema');

END IF;

--EXCEPTION
--WHEN wrong_type THEN

--RAISE_APPLICATION_ERROR(-20009,'si è verificato un problema');

END;
 
TRIGGER
--Visualizzare il CF, il nome e la data di nascita di tutti i medici che hanno subito almeno un intervento

SELECT  DISTINCT PERSONA.CF, NOME, DATA_NASCITA FROM PERSONA JOIN MEDICO ON PERSONA.CF=MEDICO.CF JOIN PAZIENTE ON MEDICO.CF=PAZIENTE.CF JOIN INTERVENTO ON PAZIENTE.CF=CF_PAZ


create or replace trigger triggerato6
before insert or update on assiste
for each row

declare

ultimasala intervento.sala_op%type;
nuovasala intervento.sala_op%type;

begin


select INTERVENTO.SALA_OP  INTO ultimasala
from intervento WHERE INTERVENTO.ID= (SELECT MAX(INTERVENTO.ID) FROM INTERVENTO join assiste on INTERVENTO.ID = ASSISTE.ID_INT 
where assiste.cf_inf=:new.cf_inf);


select intervento.sala_op into nuovasala
from INTERVENTO
where intervento.id=:new.ID_INT;

if(ultimasala = nuovasala) then
    raise_application_error(-20009,'errore sala');
end if;
end;




