DELIMITER $$

CREATE PROCEDURE greet_by_time()
BEGIN
    DECLARE current_hour INT;
    DECLARE result VARCHAR(50);

    SET current_hour = HOUR(NOW());

    IF current_hour >= 5 AND current_hour < 12 THEN
        SET result = 'Good morning!';
    ELSEIF current_hour >= 12 AND current_hour < 18 THEN
        SET result = 'Good afternoon!';
    ELSEIF current_hour >= 18 AND current_hour < 23 THEN
        SET result = 'Good evening!';
    ELSE
        SET result = 'Good night!';
    END IF;

    SELECT result;
END$$

DELIMITER ;
