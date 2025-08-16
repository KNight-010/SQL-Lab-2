DELIMITER //

 CREATE PROCEDURE SendWatchTimeReport()
 BEGIN
 
 DECLARE done INT DEFAULT FALSE;
 DECLARE sub_id INT;

 DECLARE cur CURSOR FOR 
     SELECT SubscriberID FROM Subscribers;

 DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
 OPEN cur;
 
 read_loop: LOOP
 FETCH cur INTO sub_id;
 IF done THEN
 LEAVE read_loop;
 END IF;
 
    IF (SELECT sum(WatchTime) FROM WatchHistory WHERE SubscriberID = sub_id) > 0 THEN
       CALL GetWatchHistoryBySubscriber(sub_id);
    END IF;

 -- Call the nested procedure
 END LOOP;
 
 CLOSE cur;
 END //

 DELIMITER ;

 -- Call the procedure
 CALL SendWatchTimeReport();