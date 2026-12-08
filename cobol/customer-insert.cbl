       >>SOURCE FORMAT FREE
IDENTIFICATION DIVISION.
PROGRAM-ID. CUSTINS.

DATA DIVISION.
WORKING-STORAGE SECTION.
    EXEC SQL INCLUDE SQLCA END-EXEC.

01 WS-CUSTOMER-ID       PIC X(10) VALUE "0000123456".
01 WS-FIRST-NAME        PIC X(40) VALUE "Avery".
01 WS-LAST-NAME         PIC X(60) VALUE "Morgan".
01 WS-BIRTH-DATE        PIC X(10) VALUE "1994-06-18".
01 WS-BIRTH-DATE-IND    PIC S9(4) COMP VALUE 0.
01 WS-EMAIL             PIC X(254) VALUE "avery@example.com".
01 WS-EMAIL-IND         PIC S9(4) COMP VALUE 0.
01 WS-STATUS            PIC X VALUE "A".

PROCEDURE DIVISION.
MAIN.
    *> Demo values are pre-mapped from the API request into these host variables.
    EXEC SQL
        INSERT INTO APP.CUSTOMER
            (CUSTOMER_ID,
             FIRST_NAME,
             LAST_NAME,
             BIRTH_DATE,
             EMAIL_ADDRESS,
             STATUS,
             CREATED_TIMESTAMP,
             UPDATED_TIMESTAMP)
        VALUES
            (:WS-CUSTOMER-ID,
             :WS-FIRST-NAME,
             :WS-LAST-NAME,
             :WS-BIRTH-DATE :WS-BIRTH-DATE-IND,
             :WS-EMAIL :WS-EMAIL-IND,
             :WS-STATUS,
             CURRENT TIMESTAMP,
             CURRENT TIMESTAMP)
    END-EXEC

    IF SQLCODE = 0
        EXEC SQL
            COMMIT
        END-EXEC

        IF SQLCODE = 0
            DISPLAY "Customer inserted successfully."
        ELSE
            DISPLAY "COMMIT failed. SQLCODE=" SQLCODE
            EXEC SQL
                ROLLBACK
            END-EXEC
            MOVE 8 TO RETURN-CODE
        END-IF
    ELSE
        DISPLAY "INSERT failed. SQLCODE=" SQLCODE
        EXEC SQL
            ROLLBACK
        END-EXEC
        MOVE 8 TO RETURN-CODE
    END-IF

    GOBACK.