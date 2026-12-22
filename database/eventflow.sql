CREATE DATABASE IF NOT EXISTS eventflow;
USE eventflow;

-- 1. USERS TABLE (Member 01 & Member 06)
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('user', 'admin') DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. EVENTS TABLE (Member 02, 03 & 05)
CREATE TABLE events (
    event_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    category VARCHAR(50) NOT NULL,
    venue VARCHAR(150) NOT NULL,
    event_date DATE NOT NULL,
    event_time TIME NOT NULL,
    banner_image VARCHAR(255) DEFAULT 'default-event.jpg',
    status ENUM('active', 'cancelled', 'completed') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. TICKET TYPES TABLE (Member 03 & 05)
CREATE TABLE ticket_types (
    type_id INT AUTO_INCREMENT PRIMARY KEY,
    event_id INT NOT NULL,
    tier_name VARCHAR(50) NOT NULL, -- e.g., General, VIP, Student
    price DECIMAL(10, 2) NOT NULL,
    total_quantity INT NOT NULL,
    available_quantity INT NOT NULL,
    FOREIGN KEY (event_id) REFERENCES events(event_id) ON DELETE CASCADE
);

-- 4. BOOKINGS / RESERVATIONS TABLE (Member 03, 04 & 06)
CREATE TABLE bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    booking_code VARCHAR(20) NOT NULL UNIQUE, -- Used for QR Code (e.g., EVT-1001)
    user_id INT NOT NULL,
    event_id INT NOT NULL,
    type_id INT NOT NULL,
    quantity INT NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    status ENUM('confirmed', 'cancelled') DEFAULT 'confirmed',
    booked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (event_id) REFERENCES events(event_id) ON DELETE CASCADE,
    FOREIGN KEY (type_id) REFERENCES ticket_types(type_id) ON DELETE CASCADE
);

-- ==========================================================
-- SAMPLE DATA (So your dashboards & charts work immediately)
-- Default password for all sample users below is: 123456
-- ==========================================================

INSERT INTO users (full_name, email, phone, password, role) VALUES
('Admin Lead', 'admin@eventflow.lk', '0771234567', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin'),
('Kasun Perera', 'kasun@gmail.com', '0712345678', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'user'),
('Nethmi Silva', 'nethmi@gmail.com', '0763456789', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'user'),
('Dinuka Fernando', 'dinuka@gmail.com', '0754567890', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'user');

INSERT INTO events (title, description, category, venue, event_date, event_time, banner_image, status) VALUES
('Colombo Acoustic Night 2027', 'An unforgettable evening of live acoustic music under the stars featuring top local artists.', 'Concert', 'Viharamahadevi Open Air Theatre, Colombo', '2027-02-14', '18:30:00', 'concert.jpg', 'active'),
('Future Tech & AI Summit', 'Hands-on workshops and keynote talks on web development, cloud computing, and AI.', 'Workshop', 'BMICH, Colombo 07', '2027-03-05', '09:00:00', 'tech.jpg', 'active'),
('Southern Street Food & Music Fest', 'Explore over 40 food stalls alongside live DJ performances by the beach.', 'Festival', 'Galle Face Green, Colombo', '2027-03-20', '16:00:00', 'foodfest.jpg', 'active');

INSERT INTO ticket_types (event_id, tier_name, price, total_quantity, available_quantity) VALUES
(1, 'General Pass', 2500.00, 200, 196),
(1, 'VIP Front Row', 6000.00, 50, 48),
(2, 'Student Pass', 1500.00, 150, 147),
(2, 'Professional Pass', 4000.00, 100, 99),
(3, 'Entry Ticket', 1000.00, 500, 495);

INSERT INTO bookings (booking_code, user_id, event_id, type_id, quantity, total_amount, status, booked_at) VALUES
('EVT-202601', 2, 1, 1, 2, 5000.00, 'confirmed', '2026-11-10 14:20:00'),
('EVT-202602', 3, 1, 2, 2, 12000.00, 'confirmed', '2026-11-18 09:45:00'),
('EVT-202603', 4, 2, 3, 3, 4500.00, 'confirmed', '2026-12-02 16:10:00'),
('EVT-202604', 2, 2, 4, 1, 4000.00, 'cancelled', '2026-12-08 11:30:00'),
('EVT-202605', 3, 3, 5, 5, 5000.00, 'confirmed', '2026-12-19 19:05:00');
