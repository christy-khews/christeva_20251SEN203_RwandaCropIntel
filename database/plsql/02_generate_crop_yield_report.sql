
SET SERVEROUTPUT ON;

CREATE OR REPLACE PROCEDURE GENERATE_CROP_YIELD_REPORT
IS
BEGIN
    DBMS_OUTPUT.PUT_LINE('RWANDA CROP YIELD REPORT');
    DBMS_OUTPUT.PUT_LINE('-----------------------');

    FOR R IN (
        SELECT
            D.DISTRICT_NAME,
            C.CROP_NAME,
            S.SEASON_NAME,
            P.PRODUCTION_MT,
            A.CULTIVATED_AREA_HA,
            CALCULATE_CROP_YIELD(
                P.DISTRICT_ID,
                P.CROP_ID,
                P.SEASON_ID
            ) AS YIELD_MT_PER_HA
        FROM CROP_PRODUCTION_OBSERVATION P
        LEFT JOIN CULTIVATED_AREA_OBSERVATION A
            ON A.DISTRICT_ID = P.DISTRICT_ID
           AND A.CROP_ID = P.CROP_ID
           AND A.SEASON_ID = P.SEASON_ID
        JOIN DISTRICT D
            ON D.DISTRICT_ID = P.DISTRICT_ID
        JOIN CROP C
            ON C.CROP_ID = P.CROP_ID
        JOIN SEASON S
            ON S.SEASON_ID = P.SEASON_ID
        ORDER BY D.DISTRICT_NAME, C.CROP_NAME
    )
    LOOP
        DBMS_OUTPUT.PUT_LINE(
            R.DISTRICT_NAME || ' | ' ||
            R.CROP_NAME || ' | ' ||
            NVL(
                TO_CHAR(R.YIELD_MT_PER_HA),
                'Not available'
            )
        );
    END LOOP;
END;
/

-- Execute the report
BEGIN
    GENERATE_CROP_YIELD_REPORT;
END;
/
