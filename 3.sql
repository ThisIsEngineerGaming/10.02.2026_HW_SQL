DELIMITER $$

CREATE PROCEDURE check_palindrome(IN input_text TEXT)
BEGIN
    DECLARE reversed_text TEXT;
    DECLARE result VARCHAR(50);

    SET reversed_text = REVERSE(input_text);

    IF input_text = reversed_text THEN
        SET result = 'This is a palindrome';
    ELSE
        SET result = 'This is NOT a palindrome';
    END IF;

    SELECT result;
END$$

DELIMITER ;
