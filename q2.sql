DELIMITER $$

CREATE PROCEDURE GetWatchHistoryBySubscriber(IN sub_id INT)
BEGIN
    SELECT 
        sh.Title AS ShowTitle,
	wh.WatchTime
    FROM WatchHistory wh
    INNER JOIN Shows sh ON wh.ShowID = sh.ShowID
    INNER JOIN Subscribers s ON wh.SubscriberID = s.SubscriberID
    WHERE wh.SubscriberID = sub_id;
END$$

DELIMITER ;