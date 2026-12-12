-- Active: 1787999216968@@127.0.0.1@3306@diu_transport_db

SELECT tb.student_id, s.student_name
FROM `Students` AS s
INNER JOIN Transport_Bookings AS tb ON s.student_id = tb.student_id;