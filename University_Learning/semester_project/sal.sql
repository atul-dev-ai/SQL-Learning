-- Active: 1787999216968@@127.0.0.1@3306

UPDATE `Drivers`
SET salary = salary + 500
WHERE driver_id = 102;

SELECT *
FROM `Drivers`
WHERE driver_id = 102;

UPDATE `Drivers`
SET salary = salary + 200 
WHERE driver_id = 103;

SELECT *
FROM `Drivers`
WHERE driver_id = 103;
