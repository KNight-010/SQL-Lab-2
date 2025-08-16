DELIMITER $$

CREATE PROCEDURE ListAllSubscribers()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE subName VARCHAR(100);

    -- Cursor to select all subscriber names
    DECLARE cur CURSOR FOR 
        SELECT SubscriberName FROM Subscribers;

    -- Handler for when cursor reaches the end
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO subName;
        IF done THEN
            LEAVE read_loop;
        END IF;

        -- Print subscriber name
        SELECT subName AS SubscriberName;
    END LOOP;

    CLOSE cur;
END$$

DELIMITER ;
