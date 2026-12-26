-- Creates the five tables and loads the dummy data. Run this first.

CREATE DATABASE IF NOT EXISTS collections_project;
USE collections_project;

-- Who works the accounts
CREATE TABLE agents (
  agent_id INT PRIMARY KEY,
  agent_name VARCHAR(50),
  team VARCHAR(20)
);

-- Who took the loan
CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  customer_name VARCHAR(50),
  city VARCHAR(30)
);

-- One row per loan, linked to a customer and an agent
CREATE TABLE loans (
  loan_id INT PRIMARY KEY,
  customer_id INT,
  agent_id INT,
  product VARCHAR(20),
  outstanding DECIMAL(10,2),
  dpd INT,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  FOREIGN KEY (agent_id) REFERENCES agents(agent_id)
);

-- One row per call; ptp_date is blank when there is no promise
CREATE TABLE call_logs (
  call_id INT PRIMARY KEY,
  loan_id INT,
  call_date DATE,
  outcome VARCHAR(20),
  ptp_date DATE,
  FOREIGN KEY (loan_id) REFERENCES loans(loan_id)
);

-- One row per payment; a loan can have several
CREATE TABLE payments (
  payment_id INT PRIMARY KEY,
  loan_id INT,
  payment_date DATE,
  amount DECIMAL(10,2),
  FOREIGN KEY (loan_id) REFERENCES loans(loan_id)
);

INSERT INTO agents VALUES
(1,'Agent A','Telecalling'),(2,'Agent B','Telecalling'),
(3,'Agent C','Field'),(4,'Agent D','Field');

INSERT INTO customers VALUES
(101,'Customer 1','Hyderabad'),(102,'Customer 2','Pune'),
(103,'Customer 3','Hyderabad'),(104,'Customer 4','Mumbai'),
(105,'Customer 5','Chennai'),(106,'Customer 6','Pune'),
(107,'Customer 7','Mumbai'),(108,'Customer 8','Hyderabad'),
(109,'Customer 9','Chennai'),(110,'Customer 10','Mumbai');

INSERT INTO loans VALUES
(1001,101,1,'PL',50000,5),(1002,102,1,'BNPL',8000,12),
(1003,103,2,'PL',75000,35),(1004,104,3,'Credit Card',42000,48),
(1005,105,3,'PL',90000,62),(1006,106,1,'BNPL',5000,8),
(1007,107,4,'Credit Card',65000,95),(1008,108,2,'BNPL',12000,27),
(1009,109,2,'PL',38000,33),(1010,110,4,'PL',110000,71);

INSERT INTO call_logs VALUES
(1,1001,'2026-11-02','PTP','2026-11-05'),
(2,1002,'2026-11-03','No Answer',NULL),
(3,1003,'2026-11-04','PTP','2026-11-08'),
(4,1004,'2026-11-05','PTP','2026-11-10'),
(5,1005,'2026-11-06','Refused',NULL),
(6,1006,'2026-11-07','PTP','2026-11-09'),
(7,1007,'2026-11-10','No Answer',NULL),
(8,1008,'2026-11-12','PTP','2026-11-15'),
(9,1009,'2026-12-01','PTP','2026-12-04'),
(10,1010,'2026-12-02','Refused',NULL),
(11,1002,'2026-12-03','PTP','2026-12-06'),
(12,1005,'2026-12-05','PTP','2026-12-10');

INSERT INTO payments VALUES
(1,1001,'2026-11-05',10000),(2,1004,'2026-11-14',7000),
(3,1006,'2026-11-09',5000),(4,1008,'2026-11-15',4000),
(5,1009,'2026-12-04',9500),(6,1002,'2026-12-06',3000),
(7,1005,'2026-12-18',15000),(8,1001,'2026-12-05',10000);
