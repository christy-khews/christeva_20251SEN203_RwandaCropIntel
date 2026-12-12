
SET SERVEROUTPUT ON;

CREATE OR REPLACE PROCEDURE GENERATE_FERTILIZER_SOURCE_REPORT
IS
BEGIN
    DBMS_OUTPUT.PUT_LINE('RWANDA FERTILIZER SOURCE REPORT');
    DBMS_OUTPUT.PUT_LINE('--------------------------------');

    FOR R IN (
        SELECT
            S.SOURCE_NAME,
            I.FERTILIZER_TYPE,
            COUNT(*) AS OBSERVATIONS,
            COUNT(DISTINCT O.DISTRICT_ID) AS DISTRICTS,
            COUNT(DISTINCT O.SEASON_ID) AS SEASONS
        FROM FERTILIZER_OBSERVATION O
        JOIN FERTILIZER_SOURCE S
            ON S.SOURCE_ID = O.SOURCE_ID
        JOIN FERTILIZER_INDICATOR I
            ON I.INDICATOR_ID = O.INDICATOR_ID
        GROUP BY
            S.SOURCE_NAME,
            I.FERTILIZER_TYPE
        ORDER BY
            I.FERTILIZER_TYPE,
            S.SOURCE_NAME
    )
    LOOP
        DBMS_OUTPUT.PUT_LINE(
            R.SOURCE_NAME || ' | ' ||
            R.FERTILIZER_TYPE ||
            ' | Observations: ' || R.OBSERVATIONS ||
            ' | Districts: ' || R.DISTRICTS ||
            ' | Seasons: ' || R.SEASONS
        );
    END LOOP;
END;
/

-- Execute the report
BEGIN
    GENERATE_FERTILIZER_SOURCE_REPORT;
END;
/
