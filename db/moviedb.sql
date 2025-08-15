DROP DATABASE IF EXISTS moviedb;
CREATE DATABASE moviedb;
USE moviedb;

CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone_number VARCHAR(15) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE movies (
    movie_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    duration_minutes INT,
    language VARCHAR(50),
    genre VARCHAR(50),
    release_date DATE
);

CREATE TABLE theaters (
    theater_id INT PRIMARY KEY AUTO_INCREMENT,
    theater_name VARCHAR(150) NOT NULL,
    location VARCHAR(255) NOT NULL
);

CREATE TABLE shows (
    show_id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id INT,
    theater_id INT,
    show_time DATETIME NOT NULL,
    ticket_price DECIMAL(10,2),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id),
    FOREIGN KEY (theater_id) REFERENCES theaters(theater_id)
);

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    show_id INT,
    booking_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2),
    status VARCHAR(20) DEFAULT 'CONFIRMED',
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (show_id) REFERENCES shows(show_id)
);

CREATE TABLE seats (
    seat_id INT PRIMARY KEY AUTO_INCREMENT,
    show_id INT,
    seat_number VARCHAR(10),
    is_booked TINYINT(1) DEFAULT 0,
    FOREIGN KEY (show_id) REFERENCES shows(show_id)
);

CREATE TABLE booking_seats (
    booking_seat_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT,
    seat_id INT,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (seat_id) REFERENCES seats(seat_id)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT,
    amount DECIMAL(10,2),
    payment_status VARCHAR(20) DEFAULT 'SUCCESS',
    payment_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
);

-- Insert into users
INSERT INTO users (first_name, last_name, email, password, phone_number) VALUES
('Amit', 'Sharma', 'amit.sharma@example.com', 'pass123', '9876543210'),
('Priya', 'Verma', 'priya.verma@example.com', 'pass456', '9876543211'),
('Rahul', 'Singh', 'rahul.singh@example.com', 'pass789', '9876543212');

-- Insert into movies
INSERT INTO movies (title, description, duration_minutes, language, genre, release_date) VALUES
('Pathaan', 'An action-packed spy thriller.', 146, 'Hindi', 'Action', '2023-01-25'),
('RRR', 'Historical action drama.', 182, 'Telugu', 'Drama', '2022-03-24'),
('Avengers: Endgame', 'Superheroes unite to save the world.', 181, 'English', 'Superhero', '2019-04-26');

-- Insert into theaters
INSERT INTO theaters (theater_name, location) VALUES
('PVR Cinemas', 'Mumbai'),
('INOX', 'Delhi'),
('Cinepolis', 'Bangalore');

-- Insert into shows
INSERT INTO shows (movie_id, theater_id, show_time, ticket_price) VALUES
(1, 1, '2025-08-15 18:00:00', 250.00),
(2, 2, '2025-08-16 15:30:00', 300.00),
(3, 3, '2025-08-17 20:00:00', 350.00);

-- Insert into bookings
INSERT INTO bookings (user_id, show_id, total_amount, status) VALUES
(1, 1, 500.00, 'CONFIRMED'),
(2, 2, 300.00, 'CONFIRMED'),
(3, 3, 700.00, 'PENDING');

-- Insert into seats (1 for booked, 0 for available)
INSERT INTO seats (show_id, seat_number, is_booked) VALUES
(1, 'A1', 1),
(1, 'A2', 1),
(1, 'A3', 0),
(2, 'B1', 1),
(2, 'B2', 0),
(3, 'C1', 1),
(3, 'C2', 1);

-- Insert into booking_seats
INSERT INTO booking_seats (booking_id, seat_id) VALUES
(1, 1),
(1, 2),
(2, 4),
(3, 6),
(3, 7);

-- Insert into payments
INSERT INTO payments (booking_id, amount, payment_status) VALUES
(1, 500.00, 'SUCCESS'),
(2, 300.00, 'SUCCESS'),
(3, 700.00, 'PENDING');
