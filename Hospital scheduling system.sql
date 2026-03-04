create database Hospital;
use Hospital;
create table Patients(PatientID int primary key auto_increment, PatientName varchar(100),DOB date,Gender char,Contact varchar(15),City varchar(50));
create table Departments(DeptID int primary key auto_increment, DeptName varchar(100));
create table Doctors(DoctorID int primary key auto_increment, DoctorName varchar(100),Speciality varchar(100),Contact varchar(15),Foreign key(DeptID) references Departments(DeptID));
create table Appointments(Appointment_ID int primary key auto_increment,PatientID int,DoctorID int,foreign key(PatientID) references Patients(PatientID),foreign key(DoctorID) references Doctors(DoctorID),ADate date,ATime Time,AStatus varchar(25));
create table Schedules(ScheduleID int primary key auto_increment,DoctorID int,foreign key(DoctorID) references Doctors(DoctorID),SDate varchar(20),StartTime Time,EndTime Time);
create table Rooms(RoomID int primary key auto_increment,BedID int,Type varchar(50),Availability Boolean,Assigned_PatientID int,Foreign key(Assigned_PatientID) references Patients(PatientID));
create table Staffs(StaffID int primary key auto_increment,StaffName varchar(100),SRole varchar(50),contact varchar(15),DeptID int,Foreign key(Deptid) references Departments(DeptID));
create table Billing(BillID int primary key auto_increment,PatientID int,Foreign key(PatientID) references Patients(PatientID),Amount decimal,PaymentStatus varchar(20));
create table Insurance(InsuranceID int primary key auto_increment,PatientID int,Foreign key(PatientID) references Patients(PatientID),Provider varchar(50),PolicyNumber varchar(50));
create table MedicalRecords(RecordID int primary key auto_increment,PatientID int,DoctorID int,Foreign key(PatientID) references Patients(PatientID),Foreign key(DoctorID) references Doctors(DoctorID),Diagnosis Text);

-- inserting values to Patient Table-- 
INSERT INTO Patients (PatientID, PatientName, DOB, Gender, Contact, City) VALUES
(1, 'Arun Kumar', '1985-03-12', 'M', '9876543210', 'Chennai'),
(2, 'Priya Sharma', '1990-07-25', 'F', '9876543211', 'Coimbatore'),
(3, 'Ravi Patel', '1978-11-05', 'M', '9876543212', 'Madurai'),
(4, 'Sneha Reddy', '1988-02-14', 'F', '9876543213', 'Salem'),
(5, 'Karthik Iyer', '1995-09-30', 'M', '9876543214', 'Tiruchirappalli'),
(6, 'Meena Nair', '1972-06-18', 'F', '9876543215', 'Tirunelveli'),
(7, 'Vikram Singh', '1983-12-01', 'M', '9876543216', 'Erode'),
(8, 'Anjali Gupta', '1992-04-22', 'F', '9876543217', 'Vellore'),
(9, 'Suresh Das', '1969-08-09', 'M', '9876543218', 'Thoothukudi'),
(10, 'Lakshmi Menon', '1987-01-15', 'F', '9876543219', 'Dindigul'),
(11, 'Rahul Verma', '1993-05-11', 'M', '9876543220', 'Kanchipuram'),
(12, 'Divya Joshi', '1981-10-27', 'F', '9876543221', 'Nagapattinam'),
(13, 'Manoj Kumar', '1975-03-19', 'M', '9876543222', 'Cuddalore'),
(14, 'Shalini Rao', '1996-12-08', 'F', '9876543223', 'Karur'),
(15, 'Ajay Mehta', '1984-07-02', 'M', '9876543224', 'Namakkal'),
(16, 'Neha Kapoor', '1991-09-17', 'F', '9876543225', 'Ariyalur'),
(17, 'Santosh Yadav', '1979-11-29', 'M', '9876543226', 'Perambalur'),
(18, 'Pooja Singh', '1986-02-21', 'F', '9876543227', 'Krishnagiri'),
(19, 'Rajesh Kumar', '1970-04-10', 'M', '9876543228', 'Dharmapuri'),
(20, 'Kavita Jain', '1989-08-13', 'F', '9876543229', 'Sivaganga'),
(21, 'Arvind Mishra', '1982-05-06', 'M', '9876543230', 'Virudhunagar'),
(22, 'Ritu Malhotra', '1994-03-28', 'F', '9876543231', 'Ramanathapuram'),
(23, 'Deepak Sharma', '1977-07-19', 'M', '9876543232', 'Pudukkottai'),
(24, 'Sunita Agarwal', '1985-01-23', 'F', '9876543233', 'Nilgiris'),
(25, 'Naveen Kumar', '1992-09-11', 'M', '9876543234', 'Thanjavur'),
(26, 'Geeta Rani', '1974-12-30', 'F', '9876543235', 'Tiruvarur'),
(27, 'Ashok Das', '1980-06-15', 'M', '9876543236', 'Villupuram'),
(28, 'Swati Gupta', '1997-02-05', 'F', '9876543237', 'Kallakurichi'),
(29, 'Harish Kumar', '1968-10-20', 'M', '9876543238', 'Ranipet'),
(30, 'Meera Nair', '1983-03-09', 'F', '9876543239', 'Tenkasi'),
(31, 'Vinod Singh', '1976-07-27', 'M', '9876543240', 'Mayiladuthurai'),
(32, 'Anita Sharma', '1990-11-14', 'F', '9876543241', 'Nagapattinam'),
(33, 'Ramesh Patel', '1988-01-01', 'M', '9876543242', 'Chennai'),
(34, 'Seema Verma', '1973-05-18', 'F', '9876543243', 'Coimbatore'),
(35, 'Gopal Yadav', '1981-09-22', 'M', '9876543244', 'Madurai'),
(36, 'Neelam Joshi', '1995-04-07', 'F', '9876543245', 'Salem'),
(37, 'Mahesh Kumar', '1978-08-29', 'M', '9876543246', 'Tiruchirappalli'),
(38, 'Shweta Kapoor', '1986-12-16', 'F', '9876543247', 'Tirunelveli'),
(39, 'Sanjay Mehta', '1971-02-02', 'M', '9876543248', 'Erode'),
(40, 'Radhika Rao', '1989-06-25', 'F', '9876543249', 'Vellore'),
(41, 'Anil Kumar', '1982-09-13', 'M', '9876543250', 'Thoothukudi'),
(42, 'Poonam Singh', '1993-01-19', 'F', '9876543251', 'Dindigul'),
(43, 'Suraj Sharma', '1975-07-03', 'M', '9876543252', 'Kanchipuram'),
(44, 'Kiran Malhotra', '1991-11-27', 'F', '9876543253', 'Nagapattinam'),
(45, 'Mukesh Yadav', '1984-05-15', 'M', '9876543254', 'Cuddalore'),
(46, 'Rekha Agarwal', '1979-09-09', 'F', '9876543255', 'Karur'),
(47, 'Sandeep Kumar', '1996-02-28', 'M', '9876543256', 'Namakkal'),
(48, 'Alka Rani', '1972-06-12', 'F', '9876543257', 'Ariyalur'),
(49, 'Rajiv Das', '1980-12-04', 'M', '9876543258', 'Perambalur'),
(50, 'Smita Gupta', '1987-03-21', 'F', '9876543259', 'Krishnagiri'),
(51, 'Hari Kumar', '1969-08-08', 'M', '9876543260', 'Dharmapuri'),
(52, 'Lalitha Menon', '1985-01-30', 'F', '9876543261', 'Sivaganga'),
(53, 'Arvind Rao', '1977-04-14', 'M', '9876543262', 'Virudhunagar'),
(54, 'Sonia Kapoor', '1988-09-03', 'F', '9876543263', 'Ramanathapuram'),
(55, 'Prakash Mehta', '1971-12-29', 'M', '9876543264', 'Pudukkottai'),
(56, 'Nisha Sharma', '1992-07-07', 'F', '9876543265', 'Nilgiris'),
(57, 'Rohit Singh', '1980-05-20', 'M', '9876543266', 'Thanjavur'),
(58, 'Anju Verma', '1985-11-11', 'F', '9876543267', 'Tiruvarur'),
(59, 'Satish Kumar', '1974-08-16', 'M', '9876543268', 'Villupuram'),
(60, 'Pallavi Joshi', '1990-02-02', 'F', '9876543269', 'Kallakurichi');

Select * from patients;

-- Inserting values to  Department Table-- 
INSERT INTO Departments (DeptName)
VALUES
('Cardiology'),
('Neurology'),
('Orthopedics'),
('Pediatrics'),
('Oncology'),
('Dermatology'),
('Emergency'),
('Radiology'),
('Psychiatry'),
('General Surgery'),
('Urology'),
('Gastroenterology'),
('Endocrinology'),
('Nephrology'),
('ENT');
select * from departments;

-- Inserting values to doctors table--
INSERT INTO Doctors (DoctorName, Speciality, Contact, DeptID)
VALUES
('Dr. Arjun Mehta', 'Cardiologist', '9876543210', 1),
('Dr. Priya Nair', 'Neurologist', '9876543211', 2),
('Dr. Ramesh Kumar', 'Orthopedic Surgeon', '9876543212', 3),
('Dr. Sneha Iyer', 'Pediatrician', '9876543213', 4),
('Dr. Kavita Sharma', 'Oncologist', '9876543214', 5),
('Dr. Anil Gupta', 'Dermatologist', '9876543215', 6),
('Dr. Suresh Rao', 'Emergency Medicine', '9876543216', 7),
('Dr. Meena Joshi', 'Radiologist', '9876543217', 8),
('Dr. Vivek Menon', 'Psychiatrist', '9876543218', 9),
('Dr. Neha Kapoor', 'General Surgeon', '9876543219', 10),
('Dr. Ajay Verma', 'Urologist', '9876543220', 11),
('Dr. Shalini Desai', 'Gastroenterologist', '9876543221', 12);

select * from doctors;

-- inserting values to Appointment Table--  
INSERT INTO Appointments (PatientID, DoctorID, ADate, ATime, AStatus)
VALUES
(1, 1, '2026-03-01', '09:00:00', 'Scheduled'),
(2, 3, '2026-03-01', '10:30:00', 'Scheduled'),
(3, 2, '2026-03-01', '11:00:00', 'Completed'),
(4, 4, '2026-03-02', '09:15:00', 'Scheduled'),
(5, 5, '2026-03-02', '10:00:00', 'Cancelled'),
(6, 6, '2026-03-02', '11:45:00', 'Scheduled'),
(7, 7, '2026-03-03', '09:30:00', 'Completed'),
(8, 8, '2026-03-03', '10:15:00', 'Scheduled'),
(9, 9, '2026-03-03', '11:00:00', 'Scheduled'),
(10, 10, '2026-03-04', '09:00:00', 'Completed'),
(11, 11, '2026-03-04', '10:30:00', 'Scheduled'),
(12, 12, '2026-03-04', '11:15:00', 'Scheduled'),
(1, 2, '2026-03-05', '09:45:00', 'Scheduled'),
(2, 4, '2026-03-05', '10:30:00', 'Completed'),
(3, 6, '2026-03-05', '11:00:00', 'Scheduled'),
(4, 8, '2026-03-06', '09:00:00', 'Scheduled'),
(5, 10, '2026-03-06', '10:15:00', 'Cancelled'),
(6, 12, '2026-03-06', '11:30:00', 'Scheduled'),
(7, 1, '2026-03-07', '09:00:00', 'Scheduled'),
(8, 3, '2026-03-07', '10:00:00', 'Completed'),
(9, 5, '2026-03-07', '11:00:00', 'Scheduled'),
(10, 7, '2026-03-08', '09:30:00', 'Scheduled'),
(11, 9, '2026-03-08', '10:30:00', 'Completed'),
(12, 11, '2026-03-08', '11:15:00', 'Scheduled'),
(1, 12, '2026-03-09', '09:00:00', 'Scheduled'),
(2, 1, '2026-03-09', '10:00:00', 'Scheduled'),
(3, 3, '2026-03-09', '11:00:00', 'Completed'),
(4, 5, '2026-03-10', '09:15:00', 'Scheduled'),
(5, 7, '2026-03-10', '10:30:00', 'Scheduled'),
(6, 9, '2026-03-10', '11:45:00', 'Cancelled'),
(7, 11, '2026-03-11', '09:00:00', 'Scheduled'),
(8, 2, '2026-03-11', '10:15:00', 'Scheduled'),
(9, 4, '2026-03-11', '11:00:00', 'Completed'),
(10, 6, '2026-03-12', '09:30:00', 'Scheduled'),
(11, 8, '2026-03-12', '10:30:00', 'Scheduled');

select * from appointments;

-- inserting values to schedule table--  
INSERT INTO Schedules (DoctorID, SDate, StartTime, EndTime)
VALUES
(1, '2026-03-01', '09:00:00', '12:00:00'),
(2, '2026-03-01', '10:00:00', '13:00:00'),
(3, '2026-03-01', '14:00:00', '17:00:00'),
(4, '2026-03-02', '09:00:00', '12:00:00'),
(5, '2026-03-02', '13:00:00', '16:00:00'),
(6, '2026-03-02', '09:30:00', '11:30:00'),
(7, '2026-03-03', '10:00:00', '13:00:00'),
(8, '2026-03-03', '14:00:00', '17:00:00'),
(9, '2026-03-03', '09:00:00', '12:00:00'),
(10, '2026-03-04', '11:00:00', '14:00:00'),
(11, '2026-03-04', '09:00:00', '12:00:00'),
(12, '2026-03-04', '13:00:00', '16:00:00'),
(1, '2026-03-05', '09:00:00', '11:00:00'),
(2, '2026-03-05', '12:00:00', '15:00:00'),
(3, '2026-03-05', '09:30:00', '12:30:00'),
(4, '2026-03-06', '10:00:00', '13:00:00'),
(5, '2026-03-06', '14:00:00', '17:00:00'),
(6, '2026-03-06', '09:00:00', '12:00:00'),
(7, '2026-03-07', '11:00:00', '14:00:00'),
(8, '2026-03-07', '09:00:00', '12:00:00');

select * from schedules;

-- Inserting values to room table -- 
INSERT INTO Rooms (BedID, Type, Availability, Assigned_PatientID)
VALUES
(101, 'General Ward', FALSE, 1),
(102, 'General Ward', FALSE, 2),
(103, 'General Ward', FALSE, null),
(104, 'General Ward', FALSE, 4),
(105, 'General Ward', TRUE, 3),         
(201, 'Semi-Private', FALSE, 5),
(202, 'Semi-Private', FALSE, 6),
(203, 'Semi-Private', FALSE, 7),
(204, 'Semi-Private', FALSE, 8),
(205, 'Semi-Private', TRUE, NULL),        
(301, 'Private', FALSE, 9),
(302, 'Private', FALSE, 10),
(303, 'Private', FALSE, 11),
(304, 'Private', FALSE, 12),
(305, 'Private', TRUE, 11),              
(401, 'ICU', FALSE, 1),
(402, 'ICU', FALSE, 2),
(403, 'ICU', FALSE, 3),
(404, 'ICU', FALSE, 4),
(405, 'ICU', TRUE, 8),                  
(501, 'Maternity', FALSE, 5),
(502, 'Maternity', FALSE, 6),
(503, 'Maternity', FALSE, 7),
(504, 'Maternity', FALSE, null),
(505, 'Maternity', FALSE, 9),
(601, 'Pediatric', FALSE, 10),
(602, 'Pediatric', FALSE, 11),
(603, 'Pediatric', FALSE, 12),
(604, 'Pediatric', FALSE, 1),
(605, 'Pediatric', FALSE, 2),
(701, 'Surgical Ward', FALSE, 3),
(702, 'Surgical Ward', FALSE, 4),
(703, 'Surgical Ward', FALSE, 5),
(704, 'Surgical Ward', FALSE, 6),
(705, 'Surgical Ward', TRUE, 12);   
select * from rooms;

-- inserting values to Staffs table -- 

INSERT INTO Staffs (StaffName, SRole, Contact, DeptID)
VALUES
('Anita Rao', 'Nurse', '9000000001', 1),
('Vikram Singh', 'Technician', '9000000002', 2),
('Meera Iyer', 'Receptionist', '9000000003', 3),
('Ravi Kumar', 'Pharmacist', '9000000004', 4),
('Sonal Patel', 'Lab Assistant', '9000000005', 5),
('Arjun Das', 'Ward Boy', '9000000006', 6),
('Priya Sharma', 'Nurse', '9000000007', 7),
('Karan Mehta', 'Technician', '9000000008', 8),
('Neha Verma', 'Receptionist', '9000000009', 9),
('Suresh Reddy', 'Pharmacist', '9000000010', 10),
('Divya Nair', 'Lab Assistant', '9000000011', 11),
('Ajay Gupta', 'Ward Boy', '9000000012', 12),
('Sneha Kapoor', 'Nurse', '9000000013', 1),
('Rahul Joshi', 'Technician', '9000000014', 2),
('Pooja Desai', 'Receptionist', '9000000015', 3),
('Manoj Pillai', 'Pharmacist', '9000000016', 4),
('Shalini Rao', 'Lab Assistant', '9000000017', 5),
('Deepak Sharma', 'Ward Boy', '9000000018', 6),
('Kavita Menon', 'Nurse', '9000000019', 7),
('Amit Bhatia', 'Technician', '9000000020', 8),
('Rohini Das', 'Receptionist', '9000000021', 9),
('Nikhil Jain', 'Pharmacist', '9000000022', 10),
('Geeta Rani', 'Lab Assistant', '9000000023', 11),
('Santosh Kumar', 'Ward Boy', '9000000024', 12),
('Lakshmi Iyer', 'Nurse', '9000000025', 1),
('Ashok Varma', 'Technician', '9000000026', 2),
('Megha Sinha', 'Receptionist', '9000000027', 3),
('Ramesh Yadav', 'Pharmacist', '9000000028', 4),
('Anjali Menon', 'Lab Assistant', '9000000029', 5),
('Vivek Rao', 'Ward Boy', '9000000030', 6),
('Sita Sharma', 'Nurse', '9000000031', 7),
('Harish Patel', 'Technician', '9000000032', 8),
('Nisha Kapoor', 'Receptionist', '9000000033', 9),
('Rajesh Nair', 'Pharmacist', '9000000034', 10),
('Komal Gupta', 'Lab Assistant', '9000000035', 11),
('Arvind Joshi', 'Ward Boy', '9000000036', 12),
('Pallavi Desai', 'Nurse', '9000000037', 1),
('Sanjay Mehta', 'Technician', '9000000038', 2),
('Rekha Rani', 'Receptionist', '9000000039', 3),
('Mohit Sharma', 'Pharmacist', '9000000040', 4),
('Chitra Rao', 'Lab Assistant', '9000000041', 5),
('Ganesh Kumar', 'Ward Boy', '9000000042', 6),
('Alka Singh', 'Nurse', '9000000043', 7),
('Prakash Verma', 'Technician', '9000000044', 8),
('Jyoti Nair', 'Receptionist', '9000000045', 9);

select * from staffs;

ALTER TABLE Billing MODIFY Amount DECIMAL(10,4);

--  inserting values to Billing table -- 
INSERT INTO Billing (PatientID, Amount, PaymentStatus)
VALUES
(1, 1500.00, 'Paid'),
(2, 2300.50, 'Pending'),
(3, 1200.00, 'Paid'),
(4, 4500.75, 'Cancelled'),
(5, 800.00, 'Paid'),
(6, 3200.00, 'Pending'),
(7, 2100.25, 'Paid'),
(8, 5000.00, 'Pending'),
(9, 2750.00, 'Paid'),
(10, 1800.00, 'Cancelled'),
(11, 600.00, 'Paid'),
(12, 3500.00, 'Pending'),
(1, 4200.00, 'Paid'),
(2, 900.00, 'Paid'),
(3, 2500.00, 'Pending'),
(4, 3100.00, 'Paid'),
(5, 700.00, 'Cancelled'),
(6, 1500.00, 'Paid'),
(7, 2800.00, 'Pending'),
(8, 3600.00, 'Paid'),
(9, 1100.00, 'Paid'),
(10, 4900.00, 'Pending'),
(11, 2200.00, 'Cancelled'),
(12, 3300.00, 'Paid'),
(1, 1400.00, 'Paid'),
(2, 2700.00, 'Pending'),
(3, 3800.00, 'Paid'),
(4, 1600.00, 'Cancelled'),
(5, 2400.00, 'Paid'),
(6, 4100.00, 'Pending'),
(7, 1250.00, 'Paid'),
(8, 2950.00, 'Paid'),
(9, 3700.00, 'Pending'),
(10, 850.00, 'Cancelled'),
(11, 2600.00, 'Paid'),
(12, 4300.00, 'Pending'),
(1, 1750.00, 'Paid'),
(2, 5200.00, 'Paid'),
(3, 3100.00, 'Pending'),
(4, 1950.00, 'Cancelled'),
(5, 3400.00, 'Paid'),
(6, 1200.00, 'Paid'),
(7, 2800.00, 'Pending'),
(8, 4500.00, 'Paid'),
(9, 900.00, 'Cancelled'),
(10, 2300.00, 'Paid'),
(11, 3700.00, 'Pending'),
(12, 1500.00, 'Paid'),
(1, 2600.00, 'Pending'),
(2, 4100.00, 'Paid'),
(3, 1350.00, 'Cancelled');

select * from billing;

-- inserting values to insurance table --  
INSERT INTO Insurance (PatientID, Provider, PolicyNumber)
VALUES
(1, 'LIC Health', 'LIC1001'),
(2, 'Star Health', 'STAR2001'),
(3, 'ICICI Lombard', 'ICICI3001'),
(4, 'HDFC Ergo', 'HDFC4001'),
(5, 'Max Bupa', 'MAX5001'),
(6, 'Religare Health', 'REL6001'),
(7, 'Apollo Munich', 'APOL7001'),
(8, 'United India', 'UI8001'),
(9, 'Oriental Insurance', 'ORI9001'),
(10, 'New India Assurance', 'NIA10001'),
(11, 'SBI General', 'SBI11001'),
(12, 'Bajaj Allianz', 'BAJAJ12001'),
(1, 'LIC Health', 'LIC1002'),
(2, 'Star Health', 'STAR2002'),
(3, 'ICICI Lombard', 'ICICI3002'),
(4, 'HDFC Ergo', 'HDFC4002'),
(5, 'Max Bupa', 'MAX5002'),
(6, 'Religare Health', 'REL6002'),
(7, 'Apollo Munich', 'APOL7002'),
(8, 'United India', 'UI8002'),
(9, 'Oriental Insurance', 'ORI9002'),
(10, 'New India Assurance', 'NIA10002'),
(11, 'SBI General', 'SBI11002'),
(12, 'Bajaj Allianz', 'BAJAJ12002'),
(1, 'LIC Health', 'LIC1003'),
(2, 'Star Health', 'STAR2003'),
(3, 'ICICI Lombard', 'ICICI3003'),
(4, 'HDFC Ergo', 'HDFC4003'),
(5, 'Max Bupa', 'MAX5003'),
(6, 'Religare Health', 'REL6003'),
(7, 'Apollo Munich', 'APOL7003'),
(8, 'United India', 'UI8003'),
(9, 'Oriental Insurance', 'ORI9003'),
(10, 'New India Assurance', 'NIA10003'),
(11, 'SBI General', 'SBI11003'),
(12, 'Bajaj Allianz', 'BAJAJ12003'),
(1, 'LIC Health', 'LIC1004'),
(2, 'Star Health', 'STAR2004'),
(3, 'ICICI Lombard', 'ICICI3004'),
(4, 'HDFC Ergo', 'HDFC4004'),
(5, 'Max Bupa', 'MAX5004'),
(6, 'Religare Health', 'REL6004'),
(7, 'Apollo Munich', 'APOL7004'),
(8, 'United India', 'UI8004'),
(9, 'Oriental Insurance', 'ORI9004'),
(10, 'New India Assurance', 'NIA10004'),
(11, 'SBI General', 'SBI11004'),
(12, 'Bajaj Allianz', 'BAJAJ12004');

select * from Insurance;

 -- inserting values to medical record table --
INSERT INTO MedicalRecords (PatientID, DoctorID, Diagnosis)
VALUES
(1, 1, 'Hypertension, prescribed lifestyle changes and medication'),
(2, 2, 'Migraine headaches, advised MRI and medication'),
(3, 3, 'Fractured ankle, cast applied'),
(4, 4, 'Seasonal flu, prescribed rest and antivirals'),
(5, 5, 'Breast cancer stage II, chemotherapy initiated'),
(6, 6, 'Skin allergy, topical ointment prescribed'),
(7, 7, 'Minor head injury, CT scan normal'),
(8, 8, 'Chest X-ray shows mild pneumonia'),
(9, 9, 'Depression, started counseling and SSRIs'),
(10, 10, 'Appendicitis, surgery performed'),
(11, 11, 'Kidney stones, lithotripsy scheduled'),
(12, 12, 'Gastritis, advised dietary changes'),
(1, 2, 'Epilepsy, medication adjusted'),
(2, 4, 'Asthma, inhaler prescribed'),
(3, 6, 'Psoriasis, long-term treatment plan'),
(4, 8, 'Ultrasound shows gallstones'),
(5, 10, 'Hernia, surgery planned'),
(6, 12, 'Irritable bowel syndrome, lifestyle management'),
(7, 1, 'Coronary artery disease, angioplasty done'),
(8, 3, 'Knee arthritis, physiotherapy advised'),
(9, 5, 'Leukemia, chemotherapy ongoing'),
(10, 7, 'Severe trauma, admitted to ICU'),
(11, 9, 'Anxiety disorder, therapy sessions scheduled'),
(12, 11, 'Urinary tract infection, antibiotics prescribed'),
(1, 12, 'Acid reflux, medication prescribed'),
(2, 1, 'Heart murmur, echocardiogram done'),
(3, 3, 'Shoulder dislocation, reduced and immobilized'),
(4, 5, 'Ovarian cyst, surgery scheduled'),
(5, 7, 'Burn injuries, wound care ongoing'),
(6, 9, 'Insomnia, sleep hygiene counseling'),
(7, 11, 'Prostate enlargement, medication started'),
(8, 2, 'Stroke, rehabilitation initiated'),
(9, 4, 'Bronchitis, antibiotics prescribed'),
(10, 6, 'Eczema, topical steroids prescribed'),
(11, 8, 'CT scan shows sinusitis'),
(12, 10, 'Gallbladder removal surgery performed'),
(1, 11, 'Kidney infection, IV antibiotics given'),
(2, 12, 'Peptic ulcer, proton pump inhibitors prescribed'),
(3, 1, 'Arrhythmia, pacemaker implanted'),
(4, 2, 'Parkinson’s disease, medication started'),
(5, 3, 'Hip fracture, surgery performed'),
(6, 4, 'Childhood asthma, inhaler prescribed'),
(7, 5, 'Lung cancer, radiation therapy ongoing'),
(8, 6, 'Dermatitis, antihistamines prescribed'),
(9, 7, 'Car accident injuries, multiple fractures treated'),
(10, 8, 'MRI shows brain tumor, biopsy scheduled'),
(11, 9, 'Bipolar disorder, mood stabilizers prescribed'),
(12, 10, 'Appendectomy recovery, follow-up scheduled');

select * from medicalrecords;

-- 1. Retrieve All Patients From Chennai-- 
Select * From Patients Where City = 'Chennai';

-- 2. Find Patients Born Before 1980-- 
Select Patientname, Dob From Patients Where Dob < '1980-01-01';

-- 3. Show Female Patients In Coimbatore-- 
Select Patientname From Patients Where Gender = 'F' And City = 'Coimbatore';

-- 4. List All Doctors Specializing In Cardiology-- 
Select Doctorname From Doctors Where Speciality = 'Cardiologist';

-- 5. Display All Appointments Scheduled For Today-- 
Select * From Appointments Where Adate = Curdate();

-- 6. Find Appointments With Status Cancelled-- 
Select * From Appointments Where Astatus = 'Cancelled';

-- 7. Show All Available Rooms-- 
Select * From Rooms Where Availability = True;

-- 8. List Staff Names And Roles For Department Id = 3-- 
Select Staffname, Srole From Staffs Where Deptid = 3;

-- 9. Display The Maximum Billing Amount-- 
Select Max(Amount) As Highestbill From Billing;

-- 10. Count Patients In Each City-- 
Select City, Count(*) As Patientcount From Patients Group By City;

-- 11. Show Patient Names With Their Doctor Names And Appointment Dates-- 
Select P.Patientname, D.Doctorname, A.Adate, A.Atime
From Appointments as A
Join Patients as P On A.Patientid = P.Patientid
Join Doctors as D On A.Doctorid = D.Doctorid;

-- 12. List Doctors With Their Department Names-- 
Select D.Doctorname, Dept.Deptname
From Doctors D
Join Departments Dept On D.Deptid = Dept.Deptid;

-- 13. Find Patients Who Don’t Have Any Appointments-- 
Select P.Patientname
From Patients P
Left Join Appointments A On P.Patientid = A.Patientid
Where A.Appointment_Id Is Null;

-- 14. Count Appointments Per Doctor-- 
Select Doctorid, Count(*) As Appointmentcount
From Appointments Group By Doctorid;

-- 15. Show Doctors Scheduled On 2026-03-01-- 
Select D.Doctorname, S.Sdate, S.Starttime, S.Endtime
From Schedules S
Join Doctors D On S.Doctorid = D.Doctorid
Where S.Sdate = '2026-03-01';

-- 16. Find Patients With Bills Greater Than Average-- 
Select P.Patientname, B.Amount
From Billing B
Join Patients P On B.Patientid = P.Patientid
Where B.Amount > (Select Avg(Amount) From Billing);

-- 17. Show Patient Names With Their Insurance Provider-- 
Select P.Patientname, I.Provider
From Patients P
Join Insurance I On P.Patientid = I.Patientid;

-- 18. List Patients Admitted In Icu Rooms-- 
Select P.Patientname, R.Type
From Rooms R
Join Patients P On R.Assigned_Patientid = P.Patientid
Where R.Type = 'ICU';

-- 19. Find Total Revenue From Paid Bills-- 
Select Sum(Amount) As Totalrevenue From Billing Where Paymentstatus = 'Paid';

-- 20. Show Latest Diagnosis For Patient Id = 7-- 
Select Diagnosis From Medicalrecords Where Patientid = 7 Order By Recordid Desc Limit 1;

-- 1. List Patients With Their Assigned Doctor, Department, And Appointment Status (Join /Across Patients, Doctors, Departments, Appointments)--  
Select P.Patientname,
       D.Doctorname,
       Dep.Deptname,
       A.Astatus
From Patients P
Join Appointments A On P.Patientid = A.Patientid
Join Doctors D On A.Doctorid = D.Doctorid
Join Departments Dep On D.Deptid = Dep.Deptid;

-- 22. Show Appointments Along With Billing Status For Each Patient (Join Appointments + Billing)--  
Select P.Patientname,
       A.Appointment_Id,
       B.Amount,
       B.Paymentstatus
From Appointments A
Join Patients P On A.Patientid = P.Patientid
Join Billing B On P.Patientid = B.Patientid;


-- 23. Find Patients Who Have Both Insurance And Medical Records (Exists Or Intersect)--  
Select P.Patientid, P.Patientname
From Patients P
Where Exists (Select 1 From Insurance I Where I.Patientid = P.Patientid)
And Exists (Select 1 From Medicalrecords M Where M.Patientid = P.Patientid);

 
-- 24. Show Doctors With Their Schedules And Assigned Patients (Join Doctors + Schedules + Patients)--  
Select D.Doctorname,
       S.Sdate,
       S.Starttime,
       S.Endtime,
       P.Patientname
From Doctors D
Join Schedules S On D.Doctorid = S.Doctorid
Join Appointments A On D.Doctorid = A.Doctorid
Join Patients P On A.Patientid = P.Patientid;

-- 25. Find Patients Admitted In Rooms And Their Billing Amounts (Join Rooms + Billing)-- 
Select P.Patientname,
       R.Roomid,
       B.Amount
From Rooms R
Join Patients P On R.Assigned_Patientid = P.Patientid
Join Billing B On P.Patientid = B.Patientid;

-- 26. Retrieve Patients Whose Billing Amount Is Greater Than The Average Of Their City (Correlated Subquery)--  
Select P.Patientname, B.Amount, P.City
From Patients P
Join Billing B On P.Patientid = B.Patientid
Where B.Amount >
      (Select Avg(B2.Amount)
       From Patients P2
       Join Billing B2 On P2.Patientid = B2.Patientid
       Where P2.City = P.City);
       
-- 27. Rank Patients By Their Billing Amount (Rank() Over (Order By Amount Desc))--  
Select P.Patientname, B.Amount,
       Rank() Over (Order By B.Amount Desc) As Billingrank
From Patients P
Join Billing B On P.Patientid = B.Patientid;

-- 28. Show Cumulative Billing Amount Per Patient (Sum(Amount) Over (Partition By Patientid Order By Billid))-- 
Select Patientid, Billid, Amount,
       Sum(Amount) Over (Partition By Patientid Order By Billid)
       As Cumulativeamount
From Billing;

-- 29. Find The Top 3 Highest Bills (Row_Number() Over + Where <= 3).-- 
Select * From (
    Select Billid, Patientid, Amount,
           Row_Number() Over (Order By Amount Desc) As Rn
    From Billing
) T
Where Rn <= 3;

-- 30. Update All Pending Bills To 'Paid' Where Amount < 2000 (Update) -- 
Select *
From Billing
Where PaymentStatus = 'Pending'
And Amount < 2000;

SET SQL_SAFE_UPDATES = 0;

-- 31. Delete Patients Who Have No Appointments And No Insurance (Delete With Subquery). 
Delete p
From Patients p
Left Join Appointments a On p.PatientId = a.PatientId
Left Join Insurance i On p.PatientId = i.PatientId
WHERE a.PatientId Is Null
and i.PatientId Is Null;

-- 32. Rollback A Transaction That Deletes All Billing Records (Rollback)./-- 
Start Transaction;
Delete From Billing;
Rollback;

-- 33. Commit A Transaction That Updates Room Availability After Assigning Patients (Commit).--  
Start Transaction;
Update Rooms
Set Availability = 'Occupied'
Where Roomid = 5;
Commit;

-- 34. Show Doctors Who Treated Patients With 'Asthma' (Join Doctors + Medicalrecords Where Diagnosis Like '%Asthma%').--  
Select Distinct D.Doctorname
From Doctors D
Join Appointments A On D.Doctorid = A.Doctorid
Join Medicalrecords M On A.Patientid = M.Patientid
Where M.Diagnosis Like '%Asthma%';

-- 35. Find Staff Working In Departments That Have More Than 10 Doctors (Join + Group By + Having). -- 
Select S.Staffname, D.Deptname
From Staffs S
Join Departments D On S.Deptid = D.Deptid
Where S.Deptid In
(
    Select Deptid
    From Doctors
    Group By Deptid
    Having Count(*) > 10
);

-- 36. Show Patients Who Have More Than 2 Appointments (Count + Having).--  
Select Patientid, Count(*) As Totalappointments
From Appointments
Group By Patientid
Having Count(*) > 2;

-- 37. Calculate Average Billing Per Department Using Joins And Window Functions. -- 
Select Dep.Deptname,
       Avg(B.Amount) As Avgbilling
From Departments Dep
Join Doctors D On Dep.Deptid = D.Deptid
Join Medicalrecords M On D.Doctorid = M.Doctorid
Join Billing B On M.Patientid = B.Patientid
Group By Dep.Deptname;

-- 38. Show Doctors With The Earliest Schedule (Min(Starttime) Over (Partition By Doctorid)).--  
Select Doctorid,
       Min(Starttime) Over (Partition By Doctorid) As Earlieststart
From Schedules;

-- 39. Find Patients Who Are Assigned To Rooms But Don’t Have Insurance (Left Join Where Insuranceid Is Null).--  
Select P.Patientname
From Rooms R
Join Patients P On R.Assigned_Patientid = P.Patientid
Left Join Insurance I On P.Patientid = I.Patientid
Where I.Insuranceid Is Null;

-- 40. Show The Difference In Days Between Appointment Date And Today (Datediff). -- 
Select Appointment_Id,
       Datediff(Curdate(), Adate) As Daysdifference
From Appointments;

-- 41. Display Patient Names In Uppercase (Upper(Patientname)). -- 
Select Upper(Patientname) As Uppername
From Patients;

-- 42. Extract The Year From Patient Dob (Year(Dob)). -- 
Select Patientname,
       Year(Dob) As Birthyear
From Patients;

-- 43. Find The Length Of Patient Names (Length(Patientname)). -- 
Select Patientname,
       Length(Patientname) As Namelength
From Patients;

-- 44.Round Billing Amounts To The Nearest Integer (Round(Amount)). -- 
Select Billid,
       Round(Amount) As Roundedamount
From Billing;

-- 45.Find Doctors Who Have More Than 3 Schedules (Subquery With Count). -- 
Select *
From Doctors
Where DoctorId In (
    Select DoctorId
    From Schedules
    Group by DoctorId
    Having COUNT(*) > 3
);




