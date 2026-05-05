
-- Tạo bảng Khoa
CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);


CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100)
);


CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10, 2),
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID),
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID)
);


INSERT INTO Departments VALUES (1, N'Nội'), (2, N'Ngoại');

INSERT INTO Patients VALUES 
(1, N'Nguyễn Văn A'), 
(2, N'Trần Thị B'), 
(3, N'Lê Văn C');

INSERT INTO Invoices VALUES 
(101, 1, 1, 500.00), 
(102, 2, 1, 300.00), 
(103, 3, 2, 1000.00);



CREATE VIEW Department_Revenue_View AS
SELECT 
    d.Dept_Name AS `Tên Khoa`,
    COUNT(DISTINCT i.Patient_ID) AS `Tổng số bệnh nhân`,
    SUM(i.Amount) AS `Tổng doanh thu`
FROM Departments d
LEFT JOIN Invoices i ON d.Dept_ID = i.Dept_ID
GROUP BY d.Dept_Name;


SELECT * FROM Department_Revenue_View;

