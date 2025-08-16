DELIMITER $$

CREATE PROCEDURE AddSubscriberIfNotExists(IN subName VARCHAR(100))
BEGIN
    DECLARE subCount INT;
    DECLARE newID INT;

    -- Check if subscriber already exists by name
    SELECT COUNT(*) INTO subCount
    FROM Subscribers
    WHERE SubscriberName = subName;

    -- If not exists, insert new subscriber
    IF subCount = 0 THEN
        -- Generate next SubscriberID
        SELECT COALESCE(MAX(SubscriberID), 0) + 1 
        INTO newID 
        FROM Subscribers;

        INSERT INTO Subscribers (SubscriberID, SubscriberName, SubscriptionDate)
        VALUES (newID, subName, CURDATE());
    END IF;   -- ✅ Missing in your version

END$$

DELIMITER ;

