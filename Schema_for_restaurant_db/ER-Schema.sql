-- Author: Mile Stosic
-- Student ID: 20233349
-- Date: 2023-02-17
-- Description: This file contains the ER-Schema for the restaurant database.
DROP DATABASE IF EXISTS restaurantDB;
CREATE DATABASE restaurantDB;
-- Restaurant table
CREATE TABLE Restaurants(
    Restaurant_id INT AUTO_INCREMENT,
    Name VARCHAR(20) NOT NULL,
    Address VARCHAR(100),
    City VARCHAR(200),
    Street VARCHAR(200),
    Postal_code CHAR(6),
    URL VARCHAR(100) NOT NULL,
    PRIMARY KEY(Restaurant_id) -- Guarantees no restaurant has the same PK
); 
-- Employee table
CREATE TABLE Employee(
    Employee_id INT AUTO_INCREMENT,
    Restaurant_id INT,
    First_name VARCHAR(100),
    Last_name VARCHAR(100),
    Email VARCHAR(100),
    Credentials VARCHAR(200),
    Hourly_wage INT NOT NULL,
    Field VARCHAR(50),
    FOREIGN KEY(Restaurant_id) REFERENCES Restaurants(Restaurant_id) ON DELETE CASCADE,
    PRIMARY KEY(Employee_id)
);
-- Schedule table
CREATE TABLE Schedule(
    Schedule_id INT AUTO_INCREMENT, -- Employees should be able to have multiple schedules / shifts
    Employee_id INT NOT NULL,
    Restaurant_id INT NOT NULL,
    Start_time TIME,
    End_time TIME,
    Day VARCHAR(20) NOT NULL,
    PRIMARY KEY(Schedule_id),
    FOREIGN KEY(Employee_id) REFERENCES Employee(Employee_id) ON DELETE CASCADE,
    FOREIGN KEY(Restaurant_id) REFERENCES Restaurants(Restaurant_id) ON DELETE CASCADE
);
-- MenuItem table
CREATE TABLE MenuItem(
    Item_id INT AUTO_INCREMENT,
    Restaurant_id INT,
    Name VARCHAR(100) NOT NULL,
    Price DECIMAL(9, 2),
    PRIMARY KEY(Item_id),
    FOREIGN KEY(Restaurant_id) REFERENCES Restaurants(Restaurant_id) ON DELETE CASCADE
);
-- Customer table
CREATE TABLE Customer(
    Customer_id INT AUTO_INCREMENT,
    First_name VARCHAR(100),
    Last_name VARCHAR(100),
    Email VARCHAR(100) NOT NULL,
    Phone CHAR(10),
    Address VARCHAR(200),
    City VARCHAR(200),
    Street VARCHAR(200),
    Postal_code CHAR(6),
    PRIMARY KEY(Customer_id)
);
-- Orders table
CREATE TABLE Orders( 
    Order_id INT AUTO_INCREMENT,
    Customer_id INT NOT NULL,
    Tip DECIMAL(5, 2),
    Price DECIMAL(9, 2),
    Delivery_time TIME,
    Placement_time TIME,
    PRIMARY KEY(Order_id),
    FOREIGN KEY(Customer_id) REFERENCES Customer(Customer_id) ON DELETE CASCADE
);
-- Delivery table
CREATE TABLE Delivery(
    Order_id INT NOT NULL,
    Employee_id INT NOT NULL,
    PRIMARY KEY(Order_id),
    FOREIGN KEY(Order_id) REFERENCES Orders(Order_id) ON DELETE CASCADE,
    FOREIGN KEY(Employee_id) REFERENCES Employee(Employee_id) ON DELETE CASCADE
);
-- Accounts table
CREATE TABLE Accounts(
    Customer_id INT NOT NULL,
    Credit DECIMAL(9, 2),
    Payments VARCHAR(200) NOT NULL,
    Total DECIMAL(9, 2),
    Email VARCHAR(100) NOT NULL,
    Time_info DATE,
    PRIMARY KEY(Customer_id),
    FOREIGN KEY(Customer_id) REFERENCES Customer(Customer_id) ON DELETE CASCADE
);
-- Relationships table
CREATE TABLE Relationships(
    Employee_id INT NOT NULL,
    Customer_id INT NOT NULL,
    Information VARCHAR(100) NOT NULL,
    PRIMARY KEY(Employee_id, Customer_id),
    FOREIGN KEY(Employee_id) REFERENCES Employee(Employee_id) ON DELETE RESTRICT,
    FOREIGN KEY(Customer_id) REFERENCES Customer(Customer_id) ON DELETE RESTRICT
);
-- Insertion values for the appropiate tables
INSERT INTO Restaurants VALUES
    (1, 'BurgerKing','1234','Kingston','Main', 'K7L6T4','www.burgerking.com'),
    (2, 'McDonalds','5135','Kingston','Front', 'K7L6T6','www.mcdonalds.com'),
    (3, 'Wendys','152','Kingston','Queen', 'K7L3T8','www.wendys.com'),
    (4, 'TimHortons','62','Kingston','West', 'K7L9T1','www.timhortons.com'),
    (5, 'Subway','1858','Kingston','Park', 'K7L5T6','www.subway.com'),
    (6, 'PizzaPizza','848','Kingston','Old', 'K7L4T1','www.pizzapizza.com');
    
INSERT INTO Employee VALUES 
	(1, 1,'Chris','Evans','Chris.Evans@gmail.com', 'Certified Foodservice Professional', 24, "Server"),
    (2, 2,'Bob','Ross','Bob.Ross@gmail.com', 'Master Certified Food Executive', 21, "Delivery"),
    (3, 3,'Jake','Paul','Jake.Paul@gmail.com', 'Certified Foodservice Professional', 26, "Server"),
    (4, 4,'Jake','Scott','Jake.Scott@gmail.com', 'Certified Chef de Cuisine', 20, "Server"),
    (5, 5,'Evan','Peters','Evan.Peters@gmail.com', 'Master Certified Food Executive', 27, "Delivery"),
    (6, 6,'Oscar','Isaac','Oscar.Issac@gmail.com', NULL, 28, "Chef"),
    (7, 1,'Euan','Ross','Euan.Ross@gmail.com', NULL, 20, "Server"),
    (8, 2,'Henry','Paul','Henry.Paul@gmail.com', 'Master Certified Food Executive', 20, "Delivery"),
    (9, 3,'Oscar','Scott','Oscar.Scott@gmail.com', 'Certified Foodservice Professional', 21, "Server"),
    (10, 4,'Jake','Peters','Jake.Peters@gmail.com', 'Certified Chef de Cuisine', 21, "Delivery"),
    (11, 5,'Evan','Isaac','Evan.Issac@gmail.com', 'Certified Executive Chef', 25, "Chef"),
    (12, 6,'Bob','Evans','Bob.Evans@gmail.com', 'Master Certified Food Executive', 20, "Delivery"),
    (13, 1,'Chris','Ross','Chris.Ross@gmail.com', 'Master Certified Food Executive', 22, "Server"),
    (14, 2,'Bob','Paul','Bob.Paul@gmail.com', NULL, 20, "Server"),
    (15, 3,'Jake','Fuop','Jake.Fuop@gmail.com', 'Certified Foodservice Professional', 29, "Delivery"),
    (16, 4,'Evan','StGermain','Evan.StGermain@gmail.com', 'Certified Executive Chef', 25, "Server"),
    (17, 5,'Oscar','Wilson','Oscar.Wilson@gmail.com', 'Certified Foodservice Professional', 23, "Chef"),
    (18, 6,'Euan','Brydie','euan.Brydie@gmail.com', NULL, 20, "Chef"),
    (19, 1,'Kieran','dupuis','Kieran.dupuis@gmail.com', NULL, 20, "Delivery"),
    (20, 2,'Nick','Chong','Nick.Chong@gmail.com', 'Certified Chef de Cuisine', 20, "Server"),
    (21, 3,'Brendan','Kyle','Brendan.Kyle@gmail.com', 'Certified Executive Chef', 20, "Delivery"),
    (22, 4,'Fahad','Khan','Fahad.Khan@gmail.com', 'Master Certified Food Executive', 23, "Server"),
    (23, 5,'Jacky','Chan','Jacky.Chan@gmail.com', 'Certified Chef de Cuisine', 20, "Delivery"),
    (24, 6,'Owen','Wilson','Owen.Wilson@gmail.com', 'Master Certified Food Executive', 25, "Chef");
INSERT INTO Schedule VALUES
    (1, 1, 4, '4:00:00', '2:00:00', 'Monday'),
    (2, 7, 4, '4:00:00', '2:00:00', 'Tuesday'),
    (3, 4, 2, '4:00:00', '2:00:00', 'Wednesday'),
    (4, 10, 1, '4:00:00', '2:00:00', 'Thursday'),
    (5, 20, 2, '4:00:00', '2:00:00', 'Friday'),
    (6, 11, 6, '4:00:00', '2:00:00', 'Saturday');
INSERT INTO MenuItem VALUES
    (1, 1, 'Burger', '5.00'),
    (2, 2, 'Fries', '3.00'),
    (3, 3, 'Drink', '2.00'),
    (4, 4,'Pizza', '10.00'),
    (5, 5, 'Salad', '5.00'),
    (6, 6,'Sandwich', '7.00');
INSERT INTO Customer VALUES
    (1, 'Paul','Judson','Paul.Judson@gmail.com','3188554218','1645 ','Kingston','Main', 'K7L1C2'),
    (2, 'Lucas','Gagnon','Lucas.Gagnon@gmail.com','7149961196','28','Kingston','Princess', 'K7L0T4'),
    (3, 'Fadeel','Khan','Fadeel.Khan@gmail.com','6182516321','3346 ','Kingston','Ross', 'K7L4V4'),
    (4, 'Lucy','Harris','Lucy.Harris@gmail.com','8158773812','3147 ','Kingston','Princess', 'K7M7H6'),
    (5, 'Cory','Guerin','Cory.Guerin@gmail.com','8457785297','457','Kingston','Frontenac', 'K7L4V4'),
    (6, 'Barra','Macneil','Barra.Macneil@gmail.com','3525276834','3','Kingston','King', 'B0P1R0');
INSERT INTO Orders VALUES
    (1, 1,'10.45','50.00','5:15:30','4:45:00'),
    (2, 3,'5.67','18.00','4:20:00','2:20:00'),
    (3, 5,'9.98','21.56','4:10:00','3:10:00'),
    (4, 2,'11.56','23.45','4:50:00','3:50:00'),
    (5, 4,'5.00','17.98','4:30:00','3:30:00'),
    (6, 6,'15.00','70.67','4:15:00','3:15:00');
INSERT INTO Relationships VALUES
    (1, 2,'My bestFriend'),
    (2, 4,'My sisters Boyfriend'),
    (3, 6,'Consistent Server'),
    (4, 1,'First Server to serve me'),
    (5, 2,'Friend of a Friend'),
    (6, 4,'Cousins sister');
INSERT INTO Accounts VALUES
    (3, '50.00', 'Visa', '50.00', 'Paul.Judson@gmail.com','2018-01-02'),
    (6, '18.00','Mastercard','18.00','Lucas.Gagnon@gmail.com','2018-01-04'),
    (1, '21.56', 'Visa', '21.56', 'Fadeel.Khan@gmail.com','2018-01-07'),
    (2, '17.98', 'Visa', '17.98', 'Lucy.Harris@gmail.com','2018-01-09'),
    (4, '70.67','Mastercard','70.67','Cory.Guerin@gmail.com','2018-01-10'),
    (5, '21.00', 'Visa', '21.00', 'Barra.Macneil@gmail.com','2018-01-13');