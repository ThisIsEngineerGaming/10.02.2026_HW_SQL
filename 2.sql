DELIMITER $$

CREATE PROCEDURE factorials_0_25()
BEGIN
    DECLARE i INT DEFAULT 0;
    DECLARE j INT;
    DECLARE fact DECIMAL(65,0);

    WHILE i <= 25 DO
        SET fact = 1;
        SET j = 1;

        WHILE j <= i DO
            SET fact = fact * j;
            SET j = j + 1;
        END WHILE;

        SELECT i AS number, fact AS factorial;

        SET i = i + 1;
    END WHILE;
END$$

DELIMITER ;
