
SELECT d.driver_name,
        b.bus_number
FROM `Drivers` d 
INNER JOIN `Buses` b ON d.driver_id = b.driver_id;
