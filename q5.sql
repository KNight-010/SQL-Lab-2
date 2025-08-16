DELIMITER $$

CREATE PROCEDURE ShowAllSubscribersWatchHistory()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE sub_id INT;

    -- Cursor for all subscribers
    DECLARE cur CURSOR FOR 
        SELECT SubscriberID FROM Subscribers;

    -- Handler for end of cursor
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO sub_id;
        IF done THEN
            LEAVE read_loop;
        END IF;

        -- Call the existing procedure for each subscriber
        CALL GetWatchHistoryBySubscriber(sub_id);

    END LOOP;

    CLOSE cur;
END$$

DELIMITER ;

