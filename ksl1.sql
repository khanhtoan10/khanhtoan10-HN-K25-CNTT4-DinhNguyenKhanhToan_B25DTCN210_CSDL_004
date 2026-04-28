CREATE DATABASE BusManagement;
USE BusManagement;

CREATE TABLE Routes (
    route_id VARCHAR(5) PRIMARY KEY,
    route_name VARCHAR(100) NOT NULL,
    start_point VARCHAR(100) NOT NULL,
    end_point VARCHAR(100) NOT NULL,
    distance DECIMAL(5,2) NOT NULL,
    base_fare DECIMAL(10,2) NOT NULL
);

CREATE TABLE Passengers (
    passenger_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE,
    card_type VARCHAR(50) NOT NULL,
    balance DECIMAL(10,2) NOT NULL,
    join_date DATE NOT NULL
);

ALTER TABLE Passengers ADD COLUMN gender VARCHAR(10);


CREATE TABLE Buses (
    bus_id VARCHAR(5) PRIMARY KEY,
    plate_number VARCHAR(15) NOT NULL UNIQUE,
    route_id VARCHAR(5) NOT NULL,
    capacity INT NOT NULL,
    battery_level INT NOT NULL,
    CONSTRAINT fk_bus_route FOREIGN KEY (route_id) REFERENCES Routes(route_id),
    CONSTRAINT chk_battery CHECK (battery_level BETWEEN 0 AND 100)
);

CREATE TABLE Tickets (
    ticket_id INT AUTO_INCREMENT PRIMARY KEY,
    passenger_id VARCHAR(5) NOT NULL,
    bus_id VARCHAR(5) NOT NULL,
    tap_time DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Success',
    CONSTRAINT fk_ticket_passenger FOREIGN KEY (passenger_id) REFERENCES Passengers(passenger_id),
    CONSTRAINT fk_ticket_bus FOREIGN KEY (bus_id) REFERENCES Buses(bus_id),
    CONSTRAINT uc_p_b UNIQUE (passenger_id, bus_id, tap_time)
);

INSERT INTO Passengers (passenger_id, full_name, phone, card_type, balance, join_date) VALUES
('P01', 'Nguyễn Văn Hùng', '0911222333', 'Student', 50000, '2025-01-01'),
('P02', 'Lê Thị Mai', '0988777666', 'Elder', 100000, '2025-02-10'),
('P03', 'Trần Hoàng Long', '0905444333', 'Normal', 20000, '2025-03-05'),
('P04', 'Phạm Thu Thảo', '0977111222', 'Student', 30000, '2025-04-15');

INSERT INTO Routes VALUES
('R01', 'Tuyến E01', 'Bến xe Mỹ Đình', 'Công viên Thống Nhất', 15.5, 7000),
('R02', 'Tuyến E02', 'Hào Nam', 'Khu đô thị Ocean Park', 22.0, 9000),
('R03', 'Tuyến E03', 'Sân bay Nội Bài', 'Cầu Giấy', 30.0, 15000);

INSERT INTO Buses VALUES
('B01', '29E-001.01', 'R01', 45, 85),
('B02', '29E-002.15', 'R02', 50, 40),
('B03', '29E-003.09', 'R01', 45, 15);

INSERT INTO Tickets (passenger_id, bus_id, tap_time, status) VALUES
('P01', 'B01', '2025-11-10 07:15:00', 'Success'),
('P02', 'B02', '2025-11-10 08:30:00', 'Success'),
('P03', 'B01', '2025-11-11 17:45:00', 'Failed'),
('P01', 'B03', '2025-11-12 06:00:00', 'Success');

-- Câu 4:
UPDATE Routes SET base_fare = base_fare * 1.10 WHERE route_id = 'R02';

-- Câu 5:
UPDATE Passengers SET card_type = 'Premium' WHERE passenger_id = 'P03';

-- Câu 6:
DELETE FROM Tickets WHERE status = 'Failed';

-- Phần 2:
-- Câu 10:
SELECT * FROM Routes WHERE distance > 20;

-- Câu 11:
SELECT full_name, phone FROM Passengers WHERE card_type = 'Student';

-- Câu 12:
SELECT bus_id, plate_number, battery_level FROM Buses ORDER BY battery_level DESC;

-- Câu 13:
SELECT * FROM Tickets ORDER BY tap_time DESC LIMIT 3;

-- Câu 14:
SELECT route_name, base_fare FROM Routes LIMIT 1, 2;

-- Câu 15:
UPDATE Routes SET base_fare = base_fare * 0.5 WHERE start_point = 'Hào Nam';

-- Câu 16:
UPDATE Routes SET start_point = UPPER(start_point), end_point = UPPER(end_point);

-- Câu 17:
DELETE FROM Tickets WHERE bus_id IN (SELECT bus_id FROM Buses WHERE battery_level = 0);
DELETE FROM Buses WHERE battery_level = 0;

