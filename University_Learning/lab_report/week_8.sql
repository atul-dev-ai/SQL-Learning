-- Active: 1787999216968@@127.0.0.1@3306@diu_transport_db

SELECT tb.student_id, s.student_name
FROM `Students` AS s
INNER JOIN `Transport_Bookings` AS tb ON s.student_id = tb.student_id;

SELECT s.student_id, s.student_name
FROM `Students` AS s
LEFT JOIN `Transport_Bookings` AS tb ON s.student_id = tb.student_id
WHERE tb.student_id IS NOT NULL;

SELECT *
FROM `Students` AS s
LEFT JOIN `Transport_Bookings` AS tb ON s.student_id = tb.student_id
WHERE tb.student_id IS NOT NULL;

SELECT *
FROM `Transport_Bookings` AS tb
RIGHT JOIN `Students` AS s ON s.student_id = tb.student_id
WHERE tb.travel_date IS NOT NULL;

SELECT *
FROM `Routes` NATURAL JOIN `Buses`;

SELECT route_id, route_name
FROM `Routes` NATURAL JOIN `Buses`;

SELECT COUNT(*)
FROM `Buses` CROSS JOIN `Routes`;

SELECT Buses.bus_id, `Routes`.route_name
FROM `Buses` CROSS JOIN `Routes`;

SELECT Buses.bus_id, `Routes`.route_id
FROM `Buses` CROSS JOIN `Routes`
LIMIT 8;