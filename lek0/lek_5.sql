# lek5
CREATE DATABASE Hospital;
USE Hospital;
-- جدول بیماران
CREATE TABLE Patients (
    PatientID INT PRIMARY KEY,
    Name VARCHAR(50),
    DateOfBirth DATE,
    Address VARCHAR(100)
);

-- جدول دکترها
CREATE TABLE Doctors (
    DoctorID INT PRIMARY KEY,
    Name VARCHAR(50),
    Specialty VARCHAR(50)
);

-- جدول قرار ملاقات‌ها
CREATE TABLE Appointments (
    AppointmentID INT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    AppointmentDate DATE,
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID)
);


-- بیماران
INSERT INTO Patients VALUES
(1, 'Ali', '1990-01-10', 'Tehran'),
(2, 'Sara', '1985-06-15', 'Malmö'),
(3, 'Reza', '2000-12-20', 'Stockholm');

-- دکترها
INSERT INTO Doctors VALUES
(1, 'Dr. Smith', 'Cardiology'),
(2, 'Dr. Johnson', 'Neurology'),
(3, 'Dr. Anders', 'Pediatrics');

-- قرار ملاقات‌ها
INSERT INTO Appointments VALUES
(101, 1, 1, '2025-11-20'),
(102, 2, 2, '2025-11-21'),
(103, 3, 3, '2025-11-22'),
(104, 1, 3, '2025-11-25'); -- Ali یک ملاقات دیگر

SELECT a.AppointmentID, p.Name AS PatientName, d.Name AS DoctorName, a.AppointmentDate
FROM Appointments a
INNER JOIN Patients p ON a.PatientID = p.PatientID
INNER JOIN Doctors d ON a.DoctorID = d.DoctorID;

SELECT p.Name AS PatientName, a.AppointmentID, a.AppointmentDate
FROM Patients p
LEFT JOIN Appointments a ON p.PatientID = a.PatientID;

SELECT p.Name AS PatientName, a.AppointmentID, a.AppointmentDate
FROM Patients p
RIGHT JOIN Appointments a ON p.PatientID = a.PatientID;


SELECT p.Name AS PatientName, a.AppointmentID, a.AppointmentDate
FROM Patients p
LEFT JOIN Appointments a ON p.PatientID = a.PatientID
UNION
SELECT p.Name AS PatientName, a.AppointmentID, a.AppointmentDate
FROM Patients p
RIGHT JOIN Appointments a ON p.PatientID = a.PatientID;

SELECT *
FROM Appointments
WHERE PatientID = (SELECT PatientID FROM Patients WHERE Name = 'Ali');

SELECT a.AppointmentID, 
       (SELECT Name FROM Doctors WHERE DoctorID = a.DoctorID) AS DoctorName,
       a.AppointmentDate
FROM Appointments a;




