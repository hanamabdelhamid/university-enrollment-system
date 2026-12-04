
CREATE OR REPLACE TRIGGER trg_enrollments_log
AFTER INSERT OR UPDATE
ON ENROLLMENTS
FOR EACH ROW

BEGIN

    IF INSERTING THEN

        INSERT INTO ENROLLMENTS_LOG
        (LogID, EnrollID, ActionType, ActionTime)
        VALUES
        (enrollments_log_seq.NEXTVAL,
         :NEW.EnrollID,
         'INSERT',
         SYSTIMESTAMP);

    ELSIF UPDATING THEN

        INSERT INTO ENROLLMENTS_LOG
        (LogID, EnrollID, ActionType, ActionTime)
        VALUES
        (enrollments_log_seq.NEXTVAL,
         :NEW.EnrollID,
         'UPDATE',
         SYSTIMESTAMP);

    END IF;

END;
/
