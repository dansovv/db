-- Задание 1
CREATE TABLE Publishers (
    publisher_id INT PRIMARY KEY,
    publisher_name VARCHAR(100),
    publisher_address VARCHAR(200)
);

CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    book_title VARCHAR(150),
    publisher_id INT,
    FOREIGN KEY (publisher_id) REFERENCES Publishers(publisher_id)
);

-- Задание 2
CREATE TABLE Cars (
    car_model VARCHAR(100) PRIMARY KEY,
    manufacturer VARCHAR(100)
);

CREATE TABLE Race_Results (
    race_id INT,
    driver_name VARCHAR(100),
    car_model VARCHAR(100),
    finish_position INT,
    PRIMARY KEY (race_id, driver_name),
    FOREIGN KEY (car_model) REFERENCES Cars(car_model)
);

-- Задание 3
CREATE TABLE Event_Types (
    event_type VARCHAR(100) PRIMARY KEY,
    room_name VARCHAR(100)
);

CREATE TABLE Bookings (
    booking_time TIMESTAMP,
    event_name VARCHAR(100),
    event_type VARCHAR(100),
    PRIMARY KEY (booking_time, event_name),
    FOREIGN KEY (event_type) REFERENCES Event_Types(event_type),
    UNIQUE (booking_time, event_type)
);
