
CREATE TABLE Routes (
    route_id INT PRIMARY KEY,
    route_name VARCHAR(100) NOT NULL,
    start_point VARCHAR(100) NOT NULL,
    end_point VARCHAR(100) NOT NULL,
    distance_kn DECIMAL(5, 2) NOT NULL,
    base_fare DECIMAL(8, 2) NOT NULL
);

CREATE TABLE Drivers (
    driver_id INT PRIMARY KEY,
    driver_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL UNIQUE,
    license_no VARCHAR(50) UNIQUE NOT NULL,
    experience_years INT NOT NULL,
    salary DECIMAL(10, 2) NOT NULL
);

CREATE TABLE Buses (
    bus_id INT PRIMARY KEY,
    bus_number VARCHAR(30) UNIQUE NOT NULL,
    route_id INT NOT NULL,
    driver_id INT NOT NULL,
    capacity INT NOT NULL,
    bus_type VARCHAR(30) NOT NULL,
    status VARCHAR(30) NOT NULL,
    FOREIGN KEY (route_id) REFERENCES Routes(route_id) ON DELETE RESTRICT,
    FOREIGN KEY (driver_id) REFERENCES Drivers(driver_id) ON DELETE RESTRICT
);

CREATE TABLE Students (
    student_id VARCHAR(20) PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    semester VARCHAR(20) NOT NULL,
    city VARCHAR(50) NOT NULL,
    phone VARCHAR(20) NOT NULL
);

CREATE TABLE Transport_Bookings (
    booking_id INT PRIMARY KEY,
    student_id VARCHAR(20) NOT NULL,
    bus_id INT NOT NULL,
    travel_date DATE NOT NULL,
    seat_no VARCHAR(10) NOT NULL,
    fare_amount DECIMAL(8, 2) NOT NULL,
    booking_status VARCHAR(30) NOT NULL,
    payment_status VARCHAR(30) NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Students(student_id) ON DELETE RESTRICT,
    FOREIGN KEY (bus_id) REFERENCES Buses(bus_id) ON DELETE RESTRICT,
    CONSTRAINT unique_seat_booking UNIQUE (bus_id, travel_date, seat_no)
);

