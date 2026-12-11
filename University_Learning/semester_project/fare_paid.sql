
SELECT SUM(fare_amount) AS total_collected_fare
FROM `Transport_Bookings`
WHERE payment_status = 'Paid' AND booking_status = 'Confirmend';