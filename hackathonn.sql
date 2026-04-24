CREATE DATABASE passengers_management;
USE passengers_management;

CREATE TABLE passengers (
	passenger_id VARCHAR(5) primary key NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL unique,
    phone VARCHAR(15) NOT NULL UNIQUE
);

CREATE TABLE airlines(
	airline_id VARCHAR(5) primary key NOT NULL,
    airline_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE flights(
	flight_id VARCHAR(5) primary key not null,
    route_name VARCHAR(100) NOT NULL UNIQUE,
    airline_id VARCHAR(5) NOT NULL,
    ticket_price DECIMAL(10, 2) NOT NULL,
    available_seats INT NOT NULL,
    foreign key (airline_id) references airlines(airline_id)
);

CREATE TABLE bookings(
	booking_id INT primary key NOT NULL auto_increment,
    passenger_id VARCHAR(5) NOT NULL,
    flight_id VARCHAR(5) NOT NULL,
    statuss VARCHAR(20) NOT NULL,
    booking_date DATE NOT NULL,
    foreign key (passenger_id) references passengers(passenger_id),
    foreign key (flight_id) references flights(flight_id)
);

-- select
SELECT * FROM passengers;
SELECT * FROM airlines;
SELECT * FROM flights;
SELECT * FROM bookings;

INSERT INTO passengers(passenger_id,full_name,email,phone)
VALUES ('P01', 'Trần Văn Bình', 'binh.tv@gmail.com', '0981111111'),
		('P02', 'Lê Thị Hoa', 'hoa.lt@gmail.com', '0982222222'),
        ('P03', 'Nguyễn Trọng Tuấn', 'tuan.nt@gmail.com', '0983333333'),
        ('P04', 'Hoàng Minh Châu', 'chau.hm@gmail.com', '0984444444'),
        ('P05', 'Đinh Kiều Oanh', 'oanh.dk@gmail.com', '0985555555');

INSERT INTO airlines(airline_id,airline_name)
VALUES ('A01', 'Vietnam Airlines'),
		('A02', 'VietJet Air'),
        ('A03', 'Bamboo Airways'),
        ('A04', 'Pacific Airlines');
        
INSERT INTO flights(flight_id,route_name,airline_id,ticket_price,available_seats)
VALUES ('F01', 'HN-HCM', 'A01', '2500000.00', '50'),
		('F02', 'HN-DN', 'A01', '1500000.00', '30'),
        ('F03', 'HCM-DN', 'A02', '1200000.00', '40'),
        ('F04', 'HN-PQ', 'A03', '3000000.00', '20'),
         ('F05', 'HCM-DL', 'A04', '1000000.00', '15');
	
INSERT INTO bookings(booking_id,passenger_id,flight_id,statuss,booking_date)
VALUES ('1', 'P01', 'F01', 'Booked', '2025-10-01'),
		('2', 'P02', 'F03', 'Boarded', '2025-10-02'),
        ('3', 'P01', 'F02', 'Boarded', '2025-10-03'),
        ('4', 'P04', 'F05', 'Cancelled', '2025-10-04'),
         ('5', 'P05', 'F01', 'Booked', '2025-10-05');

UPDATE flights
SET available_seats = available_seats + 10
WHERE flight_id = 'F04';

UPDATE flights
SET ticket_price = ticket_price * 1.05
WHERE flight_id = 'F04';

UPDATE passengers
SET phone = '0999999999'
WHERE passenger_id = 'P03';

DELETE FROM bookings
WHERE statuss = 'Cancelled'
AND booking_date < '2025-10-03';

SELECT flight_id,route_name,ticket_price
FROM flights
WHERE ticket_price = '1200000.00 < ticket_price < 2500000.00'
AND available_seats > 0;

SELECT full_name,email
FROM passengers
WHERE full_name LIKE 'Trần%';

SELECT booking_id, passenger_id, booking_date
FROM bookings
ORDER BY booking_date DESC;

SELECT *
FROM flights
order by ticket_price DESC
LIMIT 3;

SELECT route_name,available_seats
FROM flights
limit 2 offset 2;









