CREATE DATABASE Membertrackerpro;

USE Membertrackerpro;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    password VARCHAR(100) NOT NULL
);

INSERT INTO users (username, password) VALUES ('membertracker', 'password123');

CREATE TABLE member (
   member_id INT PRIMARY KEY,
    name VARCHAR(100),
    mobile_no VARCHAR(15),
    email VARCHAR(100),
    gender VARCHAR(10),
    father_name VARCHAR(100),
    address VARCHAR(100),
    cnic_no VARCHAR(20),
    age INT,
     gym_time VARCHAR(50),
    amount DECIMAL(10, 2));

CREATE TABLE payment (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    payment_day INT,
    payment_month ENUM(
        'January','February','March','April','May','June',
        'July','August','September','October','November','December'
    ),
    payment_year INT,
    FOREIGN KEY (member_id) REFERENCES member(member_id),
    CONSTRAINT unique_member_month UNIQUE (member_id, payment_month, payment_year)
);

CREATE TABLE equipment (
    equipment_id VARCHAR(50) PRIMARY KEY,
    equipment_name VARCHAR(100),
    purchase_date DATE,
   equip_condition VARCHAR(50),
    repair_date DATE
);

