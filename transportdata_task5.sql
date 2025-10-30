CREATE TABLE Drivers (
    DriverID INT PRIMARY KEY,
    DriverName VARCHAR(100),
    LicenseNumber VARCHAR(20)
);



CREATE TABLE Vehicles (
    VehicleID INT PRIMARY KEY,
    VehicleModel VARCHAR(100),
    DriverID INT,
    FOREIGN KEY (DriverID) REFERENCES Drivers(DriverID)
);



INSERT INTO Drivers VALUES (1, 'Amit Sharma', 'MH123456');
INSERT INTO Drivers VALUES (2, 'Priya Mehta', 'MH654321');
INSERT INTO Drivers VALUES (3, 'Rahul Verma', 'MH789012');
INSERT INTO Drivers VALUES (4, 'Sneha Joshi', 'MH345678');
INSERT INTO Drivers VALUES (5, 'Vikram Desai', 'MH567890');
INSERT INTO Drivers VALUES (6, 'Hardik Pandya', 'MH567898');
INSERT INTO Drivers VALUES (7, 'Virat Kohli', 'MH567820');
INSERT INTO Drivers VALUES (8, 'Rohit Sharma', 'MH567500');
INSERT INTO Drivers VALUES (9, 'MS Dhoni', 'MH567820');
INSERT INTO Drivers VALUES (10, 'Kl Rahul', 'MH567800');
INSERT INTO Drivers VALUES (11, 'Jasprit Bumrah', 'MH567830');
INSERT INTO Drivers VALUES (12, 'Shreyash Iyer', 'MH567700');
INSERT INTO Drivers VALUES (13, 'Kuldeep Yadv', 'MH567899');
INSERT INTO Drivers VALUES (14, 'Yuvraj Singh', 'MH567888');
INSERT INTO Drivers VALUES (15, 'Salman Khan', 'MH567777');
INSERT INTO Drivers VALUES (16, 'Ajay Devgan', 'MH567822');
INSERT INTO Drivers VALUES (17, 'Shradha Kapoor', 'MH567855');
INSERT INTO Drivers VALUES (18, 'Deepika Padukone', 'MH587820');
INSERT INTO Drivers VALUES (19, 'Alia Bhatt', 'MH577890');
INSERT INTO Drivers VALUES (20, 'Imran Bhaiya', 'MH587890');



select * from Drivers



INSERT INTO Vehicles VALUES (201, 'Toyota Innova', 1);
INSERT INTO Vehicles VALUES (202, 'Hyundai i20', 2);
INSERT INTO Vehicles VALUES (203, 'Honda City', 3);
INSERT INTO Vehicles VALUES (204, 'Maruti Swift', 11);
INSERT INTO Vehicles VALUES (205, 'Kia Seltos', 4);
INSERT INTO Vehicles VALUES (206, 'Tata Nexon', 13);
INSERT INTO Vehicles VALUES (207, 'Ford EcoSport', 5);
INSERT INTO Vehicles VALUES (208, 'Mahindra XUV', 15);
INSERT INTO Vehicles VALUES (209, 'Skoda Rapid', 14);
INSERT INTO Vehicles VALUES (210, 'Volkswagen Polo ', 16);
INSERT INTO Vehicles VALUES (211, 'Hyundai i10 ', 18);
INSERT INTO Vehicles VALUES (212, 'Honda Amaze ', 20);
INSERT INTO Vehicles VALUES (213, 'Tata Hexa ', 19);
INSERT INTO Vehicles VALUES (214, 'Volkswagen Vitrus ', 6);
INSERT INTO Vehicles VALUES (215, 'Kia Carens ', 7);
INSERT INTO Vehicles VALUES (216, 'Hyundai Creta ', 9);
INSERT INTO Vehicles VALUES (217, 'Mahindra Scorpio ', 10);
INSERT INTO Vehicles VALUES (218, 'Tata Nano ', 8);
INSERT INTO Vehicles VALUES (219, 'Mahindra Bolero ', 12);
INSERT INTO Vehicles VALUES (220, 'Volkswagen Vento ', 17);

select * from Vehicles



-- Inner Join
SELECT Drivers.DriverName, Vehicles.VehicleModel
FROM Drivers
INNER JOIN Vehicles ON Drivers.DriverID = Vehicles.DriverID;


-- Left Join
SELECT Drivers.DriverName, Vehicles.VehicleModel
FROM Drivers
LEFT JOIN Vehicles ON Drivers.DriverID = Vehicles.DriverID;


-- Right Join
SELECT Drivers.DriverName, Vehicles.VehicleModel
FROM Drivers
RIGHT JOIN Vehicles ON Drivers.DriverID = Vehicles.DriverID;


-- Full Join
SELECT Drivers.DriverName, Vehicles.VehicleModel
FROM Drivers
FULL OUTER JOIN Vehicles ON Drivers.DriverID = Vehicles.DriverID;