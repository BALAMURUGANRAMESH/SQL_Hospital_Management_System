Create Database Hospital_Database;
Use Hospital_Database;

-- CREATING PATIENTS TABLE
CREATE TABLE Patients (
    PatientID INT PRIMARY KEY auto_increment,
    FullName VARCHAR(100) NOT NULL,
    Address VARCHAR(255) NOT NULL,
    DateOfBirth DATE NOT NULL,
    Insurance VARCHAR(50) NOT NULL,
    Username VARCHAR(50) UNIQUE NOT NULL,
    Password VARCHAR(255) NOT NULL,
    Email VARCHAR(100),
    Telephone VARCHAR(15),
    DateLeft DATE
);

-- CREATING DEPARTMENT TABLE
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY auto_increment,
    DepartmentName VARCHAR(100) NOT NULL
);

-- CREATING DOCTORS TABLE
CREATE TABLE Doctors (
    DoctorID INT PRIMARY KEY auto_increment,
    FullName VARCHAR(100) NOT NULL,
    DepartmentID INT NOT NULL,
    CONSTRAINT FK_Doctors_DepartmentID FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);


-- CREATING APPOINTMENT TABLE
CREATE TABLE Appointments (
    AppointmentID INT PRIMARY KEY auto_increment,
    PatientID INT NOT NULL,
    DoctorID INT NOT NULL,
    DepartmentID INT NOT NULL,
    AppointmentDate DATE NOT NULL,
    AppointmentTime TIME NOT NULL,
    Status VARCHAR(20) CHECK (Status IN ('Pending', 'Cancelled', 'Completed', 'Available')),
    CONSTRAINT FK_Appointments_PatientID FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    CONSTRAINT FK_Appointments_DoctorID FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID),
    CONSTRAINT FK_Appointments_DepartmentID FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

DELIMITER //

CREATE TRIGGER CHK_AppointmentDate_NotInPast
BEFORE INSERT ON Appointments
FOR EACH ROW
BEGIN
    IF NEW.AppointmentDate < CURRENT_DATE() THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'AppointmentDate cannot be in the past.';
    END IF;
END; //

DELIMITER ;

SELECT * FROM CHK_AppointmentDate_NotInPast;

-- CREATING MEDICAL RECORDS
CREATE TABLE MedicalRecords (
    MedicalRecordID INT PRIMARY KEY auto_increment,
    PatientID INT NOT NULL,
    AppointmentID INT NOT NULL,
    Diagnoses VARCHAR(255),
    Medicines VARCHAR(255),
    PrescribedDate DATE,
    Allergies VARCHAR(255),
    CONSTRAINT FK_MedicalRecords_PatientID FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    CONSTRAINT FK_MedicalRecords_AppointmentID FOREIGN KEY (AppointmentID) REFERENCES Appointments(AppointmentID)
);

-- 1. Inserting of values :
-- INSERTING VALUES INTO PATIENT TABLE
INSERT INTO Patients (FullName, Address, DateOfBirth, Insurance, Username, Password, Email, Telephone, DateLeft)
VALUES
('Anosike Tare', 'No 9 henry street', '2003-05-15', 'stable insurance ltd', 'Tare_anosike', 'Tare2003$', 'misstare@gmail.com', '08099761234', NULL), ('Oke Oghene', 'jakpa road street', '1990-08-22', 'relayed insurance company', 'okeoghene', 'enehgoeko', 'okeoghene@gmail.com', '09087654321', NULL), ('Jimi Owen', 'no 18 queen idia road', '1975-03-30', 'allied Insurance Company', 'jimowens', 'jimi123owens', NULL, '09111223383', NULL), ('Aminu Mustapha', '31 ugbowo road ', '1985-07-14', 'Insurance Arrays', 'Mustify', 'musty419#', 'mustify@gmail.com', '07099941989', NULL), ('Michael osue', 'no 6 aka avenue St', '2015-09-05', 'big rays insured', 'osuemicheal', 'osue222micheal', NUll, '08123234545', NULL), ('Sarah izokaiah', '44 new site estate', '2000-12-25', 'null', 'sarah_izokhai', 'sarah###', 'sarahizzy@gmail.com', '+234815556666', NULL), ('emenahor Nonye', 'no 25 crd road', '1988-11-11', 'aggy Insurance ', 'nonye emenahor', 'nons999', 'emenahornons@gmail.com', '07088289999', NULL), ('Usen Elohor' , 'No 1 obada close', '1997-12-05', 'stable insurance ltd', 'usen_elohor', 'elohor1997', 'elohorusen@gmail.com', '09129467234', NULL), ('Progress Erharbor', 'no 17 praise center jakpa road street', '1999-03-17', 'aggy insurance company', 'Progressusen', 'progress123', 'progressusen@gmail.com', '08067659329', NULL), ('Mudiaga Macs', 'no 18 ssq road', '1989-03-13', 'aggy Insurance Company', 'Mudiqt', 'mudimacs#', NULL, '07155523338', NULL), ('Shelter Omoregie', '31 ugbowo road ', '1985-07-14', 'Insurance Arrays', 'shelteromo', 'sheltey1985pink', 'shelteromoregie@gmail.com', '070229874439', NULL), ('Bona Elochukwu', 'no 22 old market St', '1999-05-03', 'big rays insured', 'bonaumeaku', 'elochukwu1', NUll, '090228966711', NULL), ('chukwuma Blessing', '44 car wash road', '2001-12-11', 'null', 'blessing_chuks', 'blesschukwuma000', 'chukwumablessing@gmail.com', '0912229756340', NULL);

-- INSERTING MORE VALUES INTO PATIENT TABLE
INSERT INTO Patients (FullName, Address, DateOfBirth, Insurance, Username, Password, Email, Telephone, DateLeft)
VALUES
('Akpevwe Onatere', 'Lagos, Nigeria', '1980-01-15', 'Aetna', 'john_doe', 'password123', 'john.doe@example.com', '08012345678', NULL), ('Sadoh Vera', 'Abuja, Nigeria', '1975-02-20', 'UnitedHealthcare', 'jane_smith', 'password123', 'jane.smith@example.com', '08023456789', NULL), ('Nnsodima Charity', 'Kano, Nigeria', '1970-03-25', 'Cigna', 'alice_johnson', 'password123', 'alice.johnson@example.com', '08034567890', NULL), ('Osas Osayi', 'Ibadan, Nigeria', '1965-04-30', 'BlueCross', 'robert_brown', 'password123', 'robert.brown@example.com', '08045678901', NULL), ('Isreal Akakari', 'Port Harcourt, Nigeria', '1978-05-15', 'Kaiser', 'emily_davis', 'password123', 'emily.davis@example.com', '08056789012', NULL), ('Michael Omaweru', 'Benin City, Nigeria', '1980-06-20', 'Humana', 'michael_miller', 'password123', 'michael.miller@example.com', '08067890123', NULL), ('Jessica Onatere', 'Jos, Nigeria', '1979-07-25', 'Aetna', 'jessica_wilson', 'password123', 'jessica.wilson@example.com', '08078901234', NULL), ('David Erharbor', 'Enugu, Nigeria', '1977-08-30', 'UnitedHealthcare', 'david_moore', 'password123', 'david.moore@example.com', '08089012345', NULL), ('Sarah Aroture', 'Calabar, Nigeria', '1982-09-05', 'Cigna', 'sarah_taylor', 'password123', 'sarah.taylor@example.com', '08090123456', NULL), ('Chris Anderson', 'Ilorin, Nigeria', '1973-10-10', 'BlueCross', 'chris_anderson', 'password123', 'chris.anderson@example.com', '08001234567', NULL), ('Patricia Oshobugie', 'Maiduguri, Nigeria', '1972-11-15', 'Kaiser', 'patricia_thomas', 'password123', 'patricia.thomas@example.com', '08012345670', NULL), ('Matthew Adjayi', 'Abeokuta, Nigeria', '1968-12-20', 'Humana', 'matthew_jackson', 'password123', 'matthew.jackson@example.com', '08023456781', NULL), ('Mrs Laura Avwerusuo', 'Uyo, Nigeria', '1971-01-25', 'Aetna', 'laura_white', 'password123', 'laura.white@example.com', '08034567892', NULL), ('James Harrison', 'Ogbomosho, Nigeria', '1983-02-28', 'UnitedHealthcare', 'james_harris', 'password123', 'james.harris@example.com', '08045678903', NULL), ('Linda Martins', 'Akure, Nigeria', '1980-03-05', 'Cigna', 'linda_martin', 'password123', 'linda.martin@example.com', '08056789014', NULL), ('Joshua Oghenekevwe', 'Kaduna, Nigeria', '1975-04-10', 'BlueCross', 'joshua_thompson', 'password123', 'joshua.thompson@example.com', '08067890125', NULL), ('Karen Oghenekevwe', 'Owerri, Nigeria', '1979-05-15', 'Kaiser', 'karen_robinson', 'password123', 'karen.robinson@example.com', '08078901236', NULL), ('Ryan Omaweru', 'Onitsha, Nigeria', '1976-06-20', 'Humana', 'ryan_walker', 'password123', 'ryan.walker@example.com', '08089012347', NULL), ('Betty Usen', 'Ife, Nigeria', '1980-07-25', 'Aetna', 'betty_hall', 'password123', 'betty.hall@example.com', '08090123458', NULL), ('Jason Adjayi', 'Warri, Nigeria', '1981-08-30', 'UnitedHealthcare', 'jason_young', 'password123', 'jason.young@example.com', '08001234569', NULL), ('Angela Erharbor', 'Ado Ekiti, Nigeria', '1978-09-05', 'Cigna', 'angela_king', 'password123', 'angela.king@example.com', '08012345670', NULL), ('Kevin Scott', 'Sokoto, Nigeria', '1969-10-10', 'BlueCross', 'kevin_wright', 'password123', 'kevin.wright@example.com', '08023456781', NULL), ('Nancy Scott', 'Zaria, Nigeria', '1977-11-15', 'Kaiser', 'nancy_scott', 'password123', 'nancy.scott@example.com', '08034567892', NULL); 

-- INSERTING VALUES INTO DEPARTMENT TABLE
INSERT INTO Departments (DepartmentName)
VALUES
('Cardiology'), ('Neurology'), ('Orthopedics'), ('Pediatrics'), ('Dermatology'), ('Gastroenterology'), ('Oncology'); 

-- INSERTING MORE VALUES INTO DEPARTMENT TABLE
INSERT INTO Departments (DepartmentName)
VALUES ('Cardiology'), ('Neurology'), ('Oncology'), ('Pediatrics'), ('Radiology'), ('Orthopedics'), ('Dermatology'), ('Gynecology'), ('Urology'), ('Ophthalmology'), ('Gastroenterology'), ('Hematology'), ('Endocrinology'), ('Pulmonology'), ('Nephrology'), ('Rheumatology'), ('Infectious Diseases'), ('Allergy and Immunology'), ('Anesthesiology'), ('Pathology'), ('Psychiatry'), ('Surgery'), ('Emergency Medicine');

INSERT INTO Departments (DepartmentName)
VALUES ('Emergency Medicine'), ('General Medicine'), ('Plastic Surgery'), ('Occupational Medicine'), ('Rehabilitation'), ('Sports Medicine');

-- INSERTING VALUES INTO DOCTORS TABLE
INSERT INTO Doctors (FullName, DepartmentID)
VALUES ('Dr. Bright Anukam', 1), ('Dr. Jeffery Olisa', 2), ('Dr. Osas Azeez', 3), ('Dr. Caroline Ugochi', 1), ('Dr. Adewunmi Olorundare', 2), ('Dr. Somto Kosi', 3), ('Dr. Jolomi Tejere', 1);


-- INSERTING MORE VALUES INTO DOCTORS TABLE
INSERT INTO Doctors(FullName,DepartmentID)
VALUES     ('Dr. Adeola Adetokunbo',24),    ('Dr. Chiamaka Akintola',5),    ('Dr. Babajide Bamidele',7),    ('Dr. Funmilayo Chukwuma',9),    ('Dr. Ifeanyi Durojaiye',11),    ('Dr. Kemi Eze',13),    ('Dr. Adebayo Fashola',15),    ('Dr. Nneka Ige',17),    ('Dr. Bolaji Idowu',19),    ('Dr. Yemi Jibola',21),    ('Dr. Emeka Kalu',23),    ('Dr. Sade Lawal',25),    ('Dr. Chinedu Madu',27),    ('Dr. Oluwatoyin Nwachukwu',29),    ('Dr. Folake Okafor',31),    ('Dr. Bisi Oladipo',33),    ('Dr. Tunde Omisore',35),    ('Dr. Yetunde Onyekachi',4),    ('Dr. Ngozi Opara',6),    ('Dr. Abiodun Osagie',8),    ('Dr. Niyi Peters',10),    ('Dr. Chisom Richards',12),    ('Dr. Kayode Sanni',14),    ('Dr. Chinelo Taiwo',16),    ('Dr. Solomon Uche',17),    ('Dr. Abimbola Udo',18),    ('Dr. Kehinde Williams',19),    ('Dr. Temidayo Yusuf',20),    ('Dr. Obinna Zubair',22);


-- INSERTING VALUES INTO APPOINTMENT TABLES
INSERT INTO Appointments (PatientID, DoctorID, DepartmentID, AppointmentDate, AppointmentTime, Status) 
VALUES  (1, 16, 1, '2026-06-11', '08:50', 'Pending'), (2, 17, 2, '2026-06-08', '14:30', 'Completed'), (3, 18, 3, '2026-06-15', '11:20', 'Cancelled'), (4, 19, 1, '2026-06-24', '02:00', 'Pending'), (5, 20, 2, '2026-06-10', '13:00', 'Completed'), (6, 21, 3, '2026-06-29', '17:40', 'Cancelled'), (7, 22, 1, '2026-06-23', '21:00', 'Pending');


-- INSERTING MORE VALUES INTO APPOINTMENT TABLE
INSERT INTO Appointments (PatientID, DoctorID, DepartmentID, AppointmentDate, AppointmentTime, Status) VALUES 
(8, 1, 1, '2026-06-15', '09:00', 'Pending'),(9, 2, 2, '2026-06-17', '10:00', 'Completed'),(10, 3, 3, '2026-06-20', '11:00', 'Cancelled'),(11, 4, 1, '2026-06-21', '09:00', 'Pending'),(12, 5, 2, '2026-06-30', '10:00', 'Completed'),(13, 6, 3, '2026-06-29', '11:00', 'Cancelled'),(14, 7, 1, '2026-08-25', '09:00', 'Pending'),(15, 8, 2, '2026-08-19', '10:00', 'Completed'),(16, 9, 3, '2026-08-07', '11:00', 'Cancelled'),(17, 10, 1, '2026-09-18', '09:00', 'Pending'),(18, 11, 2, '2026-08-22', '10:00', 'Completed'),(19, 12, 3, '2026-07-24', '11:00', 'Cancelled'),(20, 13, 1, '2026-07-27', '09:00', 'Pending'),(21, 14, 2, '2026-07-15', '10:00', 'Completed'),(22, 15, 3, '2026-07-12', '11:00', 'Cancelled'),(23, 23, 1, '2026-07-19', '09:00', 'Pending'),(24, 24, 2, '2026-07-28', '10:00', 'Completed'),(25, 25, 3, '2026-09-15', '11:00', 'Cancelled'),(26, 26, 1, '2026-09-11', '09:00', 'Pending'),(27, 27, 2, '2026-09-14', '10:00', 'Completed'),(28, 28, 3, '2026-07-17', '11:00', 'Cancelled'),(29, 29, 1, '2026-07-20', '09:00', 'Pending'),(30, 30, 2, '2026-07-19', '10:00', 'Completed'),(31, 31, 3, '2026-09-10', '11:00', 'Cancelled'),(32, 32, 1, '2026-08-30', '09:00', 'Pending'),(33, 33, 2, '2026-07-22', '10:00', 'Completed'),(34, 34, 3, '2026-07-01', '11:00', 'Cancelled'),(35, 35, 1, '2026-09-01', '09:00', 'Pending'),(36, 36, 2, '2026-08-13', '10:00', 'Completed');


/*-- INSERTING VALUES INTO MEDICAL RECORDS

INSERT INTO MedicalRecords
(PatientID, AppointmentID, Diagnoses, Medicines, PrescribedDate, Allergies)
VALUES
(1, 1, 'Flu', 'Emzolyn', '2024-06-11', 'None'),
(2, 2, 'Headache', 'Panadol', '2024-06-09', 'Penicillin'),
(3, 3, 'None', 'None', '2024-06-15', 'None'),
(4, 4, 'Diabetes', 'Metformin', '2024-06-24', 'None'),
(5, 5, 'Asthma', 'Cromolyn', '2024-06-10', 'None'),
(6, 6, 'None', 'None', '2024-06-29', 'None'),
(7, 7, 'Allergy', 'Loratadine', '2024-06-23', 'Pollen');

(8, 37, 'Fever', 'Paracetamol', '2024-06-15', 'None'),
(9, 38, 'Cough', 'Cough Syrup', '2024-06-16', 'None'),
(10, 39, 'Headache', 'Aspirin', '2024-06-17', 'None'),
(11, 40, 'Sore throat', 'Antibiotics', '2024-06-18', 'None'),
(12, 41, 'Back pain', 'Painkillers', '2024-06-19', 'None'),
(13, 42, 'Allergy', 'Antihistamines', '2024-06-20', 'Pollen'),
(14, 43, 'Stomach ache', 'Antacids', '2024-06-21', 'None'),
(15, 44, 'Sprained ankle', 'Rest and Ice', '2024-06-22', 'None'),
(16, 45, 'High blood pressure', 'Beta-blockers', '2024-06-23', 'None'),
(17, 46, 'Diabetes', 'Insulin', '2024-06-24', 'Sugar'),
(18, 47, 'Influenza', 'Tamiflu', '2024-06-25', 'None'),
(19, 48, 'Migraine', 'Sumatriptan', '2024-06-26', 'None'),
(20, 49, 'Sinusitis', 'Decongestants', '2024-06-27', 'Pollen'),
(21, 50, 'Acid reflux', 'Protonix', '2024-06-28', 'None'),
(22, 51, 'Arthritis', 'NSAIDs', '2024-06-29', 'None'),
(23, 52, 'Asthma', 'Albuterol', '2024-06-30', 'Dust'),
(24, 53, 'Eczema', 'Topical steroids', '2024-07-01', 'None'),
(25, 54, 'Hypertension', 'ACE inhibitors', '2024-07-02', 'None'),
(26, 55, 'Gastroenteritis', 'Rehydration solution', '2024-07-03', 'None'),
(27, 56, 'Depression', 'SSRIs', '2024-07-04', 'None'),
(28, 57, 'Anemia', 'Iron supplements', '2024-07-05', 'None'),
(29, 58, 'Obesity', 'Orlistat', '2024-07-06', 'None'),
(30, 59, 'Insomnia', 'Melatonin', '2024-07-07', 'None'),
(31, 60, 'Bronchitis', 'Antibiotics', '2024-07-08', 'None'),
(32, 61, 'Kidney stones', 'Pain management', '2024-07-09', 'None'),
(33, 62, 'Conjunctivitis', 'Antibiotic eye drops', '2024-07-10', 'None'),
(34, 63, 'Urinary tract infection', 'Antibiotics', '2024-07-11', 'None'),
(35, 64, 'Psoriasis', 'Topical treatments', '2024-07-12', 'None'),
(36, 65, 'Rheumatoid arthritis', 'DMARDs', '2024-07-13', 'None')*/

-- INSERTING VALUES INTO MEDICAL RECORDS
INSERT INTO MedicalRecords 
(PatientID, AppointmentID, Diagnoses, Medicines, PrescribedDate, Allergies) 
VALUES
(1, 1, 'Flu', 'Emzolyn', '2024-06-11', 'None'), (2, 2, 'Headache', 'Panadol', '2024-06-09', 'Penicillin'), (3, 3, 'None', 'None', '2024-06-15', 'None'), (4, 4, 'Diabetes', 'Metformin', '2024-06-24', 'None'), (5, 5, 'Asthma', 'Cromolyn', '2024-06-10', 'None'), (6, 6, 'None', 'None', '2024-06-29', 'None'), (7, 7, 'Allergy', 'Loratadine', '2024-06-23', 'Pollen'), (8, 8, 'Fever', 'Paracetamol', '2024-06-15', 'None'), (9, 9, 'Cough', 'Cough Syrup', '2024-06-16', 'None'), (10, 10, 'Headache', 'Aspirin', '2024-06-17', 'None'), (11, 11, 'Sore throat', 'Antibiotics', '2024-06-18', 'None'), (12, 12, 'Back pain', 'Painkillers', '2024-06-19', 'None'), (13, 13, 'Allergy', 'Antihistamines', '2024-06-20', 'Pollen'), (14, 14, 'Stomach ache', 'Antacids', '2024-06-21', 'None'), (15, 15, 'Sprained ankle', 'Rest and Ice', '2024-06-22', 'None'), (16, 16, 'High blood pressure', 'Beta-blockers', '2024-06-23', 'None'), (17, 17, 'Diabetes', 'Insulin', '2024-06-24', 'Sugar'), (18, 18, 'Influenza', 'Tamiflu', '2024-06-25', 'None'), (19, 19, 'Migraine', 'Sumatriptan', '2024-06-26', 'None'), (20, 20, 'Sinusitis', 'Decongestants', '2024-06-27', 'Pollen'), (21, 21, 'Acid reflux', 'Protonix', '2024-06-28', 'None'), (22, 22, 'Arthritis', 'NSAIDs', '2024-06-29', 'None'), (23, 23, 'Asthma', 'Albuterol', '2024-06-30', 'Dust'), (24, 24, 'Eczema', 'Topical steroids', '2024-07-01', 'None'), (25, 25, 'Hypertension', 'ACE inhibitors', '2024-07-02', 'None'), (26, 26, 'Gastroenteritis', 'Rehydration solution', '2024-07-03', 'None'), (27, 27, 'Depression', 'SSRIs', '2024-07-04', 'None'), (28, 28, 'Anemia', 'Iron supplements', '2024-07-05', 'None'), (29, 29, 'Obesity', 'Orlistat', '2024-07-06', 'None'), (30, 30, 'Insomnia', 'Melatonin', '2024-07-07', 'None'), (31, 31, 'Bronchitis', 'Antibiotics', '2024-07-08', 'None'), (32, 32, 'Kidney stones', 'Pain management', '2024-07-09', 'None'), (33, 33, 'Conjunctivitis', 'Antibiotic eye drops', '2024-07-10', 'None'), (34, 34, 'Urinary tract infection', 'Antibiotics', '2024-07-11', 'None'), (35, 35, 'Psoriasis', 'Topical treatments', '2024-07-12', 'None'), (36, 36, 'Rheumatoid arthritis', 'DMARDs', '2024-07-13', 'None');

-- 2. List all the patients with older than 40 and have Cancer in diagnosis.

	-- ALTER TABLE MEDICAL RECORDS
UPDATE MedicalRecords SET Diagnoses = 'Cancer' WHERE PatientID = 11;

UPDATE MedicalRecords SET Diagnoses = 'Cancer' WHERE PatientID = 21;

UPDATE MedicalRecords SET Diagnoses = 'Cancer' WHERE PatientID = 33;

Select * From Patients P join medicalrecords mr on P.PatientID=mr.PatientID where timestampdiff(year,p.DateOfBirth, current_date()) > 40 and mr.Diagnoses = 'Cancer';

-- 3. The hospital also requires stored procedures or user-defined functions to do the following things:
-- Search the database of the hospital for matching character strings by name of medicine. Results should be sorted with most recent medicine prescribed date first.
DELIMITER //
CREATE PROCEDURE Search_For_Medicine(  In  Medicine VARCHAR(100))

BEGIN
    SELECT *
    FROM MedicalRecords
    WHERE Medicines like CONCAT('%', Medicine , '%')
    ORDER BY PrescribedDate DESC;
END //
DELIMITER ;

 Call Search_For_Medicine('Antibiotics');
 
 -- Return a full list of diagnosis and allergies for a specific patient who has an appointment today (i.e., the system date when the query is run)
Update Appointments Set AppointmentDate = Current_date where AppointmentID = 1;

DELIMITER // 
CREATE PROCEDURE Get_Patient_Diagnosis_and_Allergies ( In PatientID INT)
 
BEGIN
    DECLARE Today DATE;
	Set Today = current_date();
    SELECT A.PatientID,MR.Diagnoses, MR.Allergies
    FROM MedicalRecords MR
    JOIN Appointments A
    ON MR.AppointmentID = A.AppointmentID
    WHERE A.PatientID = PatientID
      AND DATE( A.AppointmentDate) = Today;
END //
DELIMITER ;
Call Get_Patient_Diagnosis_and_Allergies ('1');

/* DELIMITER // 
CREATE PROCEDURE Get_Patient_Diagnosis_and_Allergies1 ( In PatientID INT)
 BEGIN
    SELECT MR.Diagnoses, MR.Allergies
    FROM MedicalRecords MR
    JOIN Appointments A
    ON MR.AppointmentID = A.AppointmentID
    WHERE A.PatientID = PatientID;
END //
DELIMITER ;

Call Get_Patient_Diagnosis_and_Allergies1 ('1');*/

-- Update the details for an existing doctor
DELIMITER //
CREATE PROCEDURE Update_Doctor_Details (in p_DoctorID INT, in p_FullName VARCHAR(100), in p_DepartmentID INT)

BEGIN
    UPDATE Doctors
    SET FullName = p_FullName,
        DepartmentID = p_DepartmentID
    WHERE DoctorID = p_DoctorID;
END //
DELIMITER ;

Call Update_Doctor_Details('16', 'Dr. Bolaji Idowu', '30');

--  Delete the appointment who status is already completed.
DELIMITER //
CREATE PROCEDURE DELETE_APPOINTMENT()

BEGIN
DELETE FROM MedicalRecords 
WHERE AppointmentID IN (SELECT AppointmentID FROM Appointments WHERE Status = 'Completed');

DELETE FROM Appointments
WHERE Status = 'completed';
END //
DELIMITER ;

Call DELETE_APPOINTMENT();

-- 4. The hospitals wants to view the appointment date and time, showing all previous and current appointments for all doctors, and including details of the department (the doctor is associated with), doctor’s specialty and any associate review/feedback given for a doctor. You should create a view containing all the required information.

-- CREATING A NEW COLUMN CALLED SPECIALITY IN DOCTORS TABLE
ALTER TABLE DOCTORS
ADD Speciality VARCHAR(175);

UPDATE DOCTORS 
SET Speciality = CASE

WHEN FullName = 'Dr. Bright Anukam' THEN 'Cardiologist'
WHEN FullName = 'Dr. Jeffery Olisa' THEN 'Neurologist'
WHEN FullName = 'Dr. Osas Azeez' THEN 'Orthopedic Surgeon'
WHEN FullName ='Dr. Caroline Ugochi' THEN 'Cardiologist'
WHEN FullName ='Dr. Adewunmi Olorundare' THEN 'Neurologist'
WHEN FullName ='Dr. Somto Kosi' THEN 'Orthopedic Surgeon'
WHEN FullName ='Dr. Jolomi Tejere' THEN 'Cardiologist'
WHEN FullName ='Dr. Adeola Adetokunbo' THEN 'Infectious Disease Specialist'
WHEN FullName ='Dr. Chiamaka Akintola' THEN 'Dermatologist'
WHEN FullName ='Dr. Babajide Bamidele' THEN 'Oncologist'
WHEN FullName ='Dr. Funmilayo Chukwuma'THEN 'Neurologist'
WHEN FullName ='Dr. Ifeanyi Durojaiye' THEN 'Pediatrician'
WHEN FullName ='Dr. Kemi Eze'THEN 'Orthopedic Surgeon'
WHEN FullName ='Dr. Adebayo Fashola' THEN 'Gynecologist'
WHEN FullName ='Dr. Nneka Ige' THEN 'Ophthalmologist'
WHEN FullName ='Dr. Bolaji Idowu' THEN 'Emergency Medicine Specialist'
WHEN FullName ='Dr. Yemi Jibola' THEN 'Pulmonologist'
WHEN FullName ='Dr. Emeka Kalu' THEN 'Rheumatologist'
WHEN FullName ='Dr. Sade Lawal' THEN 'Allergy and Immunology Specialists'
WHEN FullName ='Dr. Chinedu Madu' THEN 'Pathologist'
WHEN FullName ='Dr. Oluwatoyin Nwachukwu' THEN 'General Surgeon'
WHEN FullName ='Dr. Folake Okafor' THEN 'Emergency Medicine Specialist'
WHEN FullName ='Dr. Bisi Oladipo' THEN 'Plastic Surgeon'
WHEN FullName ='Dr. Tunde Omisore' THEN 'Physiatrist'
WHEN FullName ='Dr. Yetunde Onyekachi' THEN 'Pediatrician'
WHEN FullName ='Dr. Ngozi Opara' THEN 'Gastroenterologist'
WHEN FullName ='Dr. Abiodun Osagie' THEN 'Cardiologist'
WHEN FullName ='Dr. Niyi Peters' THEN 'Oncologist'
WHEN FullName ='Dr. Chisom Richards'THEN 'Radiologist'
WHEN FullName ='Dr. Kayode Sanni' THEN 'Dermatologist'
WHEN FullName ='Dr. Chinelo Taiwo'THEN 'Urologist'
WHEN FullName ='Dr. Solomon Uche' THEN 'Ophthalmologist'
WHEN FullName ='Dr. Abimbola Udo' THEN 'Gastroenterologist'
WHEN FullName ='Dr. Kehinde Williams'THEN 'Hematologist'
WHEN FullName ='Dr. Temidayo Yusuf'THEN 'Endocrinologist'
WHEN FullName ='Dr. Obinna Zubair'THEN 'Nephrologist'
END;


CREATE VIEW Hospital_Appointments
AS
SELECT
    A.AppointmentID,
    A.AppointmentDate,
    A.AppointmentTime,
    -- A.Feedback,
    D.FullName,
    D.DepartmentID,
    DE.DepartmentName
FROM
    Appointments A
   JOIN Doctors D ON A.DoctorID = D.DoctorID
   JOIN Departments DE ON D.DepartmentID = DE.DepartmentID;
   
Select * From Hospital_Appointments;

-- 5. Create a trigger so that the current state of an appointment can be changed to available when it is cancelled.

CREATE TABLE AppointmentLog (
    LogID INT PRIMARY KEY AUTO_INCREMENT,
    AppointmentID INT,
    StatusChangedFrom VARCHAR(20),
    ModifiedAt DATETIME,
    ModifiedBy VARCHAR(100)
);


DELIMITER //
CREATE TRIGGER after_appointment_status_update
AFTER UPDATE ON Appointments
FOR EACH ROW
BEGIN
    -- This condition ensures we only log if the STATUS specifically was changed
    IF OLD.Status <> NEW.Status THEN
        INSERT INTO AppointmentLog (AppointmentID, StatusChangedFrom, ModifiedAt, ModifiedBy)
        VALUES (NEW.AppointmentID, OLD.Status, NOW(), USER());
    END IF;
END;
//
DELIMITER ;

UPDATE Appointments SET Status = 'Available' WHERE Status = 'Cancelled'; 
SELECT * FROM AppointmentLog;

-- 6. Write a select query which allows the hospital to identify the number of pending appointments with the specialty of doctors as ‘Cardiologist’.

SELECT D.Speciality, COUNT(*) AS Completed_Appointments
FROM Appointments A
JOIN Doctors D ON A.DoctorID = D.DoctorID
WHERE D.Speciality = 'Cardiologist'
AND A.Status = 'Pending';