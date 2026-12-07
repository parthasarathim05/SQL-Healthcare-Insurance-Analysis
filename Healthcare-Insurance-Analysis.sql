create database HealthInsurance;
use HealthInsurance;


CREATE TABLE Plans (
    PlanID VARCHAR(10) PRIMARY KEY,
    PlanType VARCHAR(50) NOT NULL,
    MonthlyPremium INT NOT NULL,
    CoverageAmount INT NOT NULL
);

INSERT INTO Plans (PlanID, PlanType, MonthlyPremium, CoverageAmount) VALUES
('PLN1', 'Silver', 1200, 300000),
('PLN2', 'Gold', 2500, 500000),
('PLN3', 'Platinum', 4500, 1000000),
('PLN4', 'Basic', 800, 150000),
('PLN5', 'Family Floater', 3800, 800000);


CREATE TABLE Policyholders (
    PolicyID VARCHAR(10) PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Age INT NOT NULL,
    Gender CHAR(1) NOT NULL CHECK (Gender IN ('M', 'F', 'O')),
    PlanID VARCHAR(10),
    City VARCHAR(50) NOT NULL,
    FOREIGN KEY (PlanID) REFERENCES Plans(PlanID)
);

INSERT INTO Policyholders (PolicyID, Name, Age, Gender, PlanID, City) VALUES
('PL01', 'Arun Kumar', 25, 'M', 'PLN1', 'Chennai'),
('PL02', 'Priya Devi', 32, 'F', 'PLN2', 'Madurai'),
('PL03', 'Karthik Raj', 28, 'M', 'PLN3', 'Coimbatore'),
('PL04', 'Divya Sri', 35, 'F', 'PLN4', 'Trichy'),
('PL05', 'Suresh Babu', 42, 'M', 'PLN5', 'Salem'),
('PL06', 'Meena Devi', 29, 'F', 'PLN1', 'Tirunelveli'),
('PL07', 'Vijay Kumar', 38, 'M', 'PLN2', 'Chennai'),
('PL08', 'Anitha Raj', 31, 'F', 'PLN3', 'Madurai'),
('PL09', 'Ramesh Kumar', 45, 'M', 'PLN4', 'Coimbatore'),
('PL10', 'Lakshmi Devi', 36, 'F', 'PLN5', 'Trichy'),
('PL11', 'Manoj Kumar', 27, 'M', 'PLN1', 'Salem'),
('PL12', 'Kavitha Sri', 30, 'F', 'PLN2', 'Tirunelveli'),
('PL13', 'Dinesh Raj', 39, 'M', 'PLN3', 'Chennai'),
('PL14', 'Deepa Devi', 26, 'F', 'PLN4', 'Madurai'),
('PL15', 'Mohan Babu', 48, 'M', 'PLN5', 'Coimbatore'),
('PL16', 'Revathi Kumar', 34, 'F', 'PLN1', 'Trichy'),
('PL17', 'Senthil Raj', 41, 'M', 'PLN2', 'Salem'),
('PL18', 'Pavithra Devi', 24, 'F', 'PLN3', 'Tirunelveli'),
('PL19', 'Gokul Kumar', 33, 'M', 'PLN4', 'Chennai'),
('PL20', 'Nandhini Sri', 29, 'F', 'PLN5', 'Madurai'),
('PL21', 'Aravind Raj', 37, 'M', 'PLN1', 'Coimbatore'),
('PL22', 'Swathi Devi', 28, 'F', 'PLN2', 'Trichy'),
('PL23', 'Prakash Kumar', 44, 'M', 'PLN3', 'Salem'),
('PL24', 'Keerthana Raj', 25, 'F', 'PLN4', 'Tirunelveli'),
('PL25', 'Balaji Kumar', 40, 'M', 'PLN5', 'Chennai'),
('PL26', 'Harini Devi', 31, 'F', 'PLN1', 'Madurai'),
('PL27', 'Saravanan Raj', 46, 'M', 'PLN2', 'Coimbatore'),
('PL28', 'Aishwarya Sri', 27, 'F', 'PLN3', 'Trichy'),
('PL29', 'Muthukumar', 35, 'M', 'PLN4', 'Salem'),
('PL30', 'Janani Devi', 23, 'F', 'PLN5', 'Tirunelveli'),
('PL31', 'Ashok Kumar', 43, 'M', 'PLN1', 'Chennai'),
('PL32', 'Sharmila Devi', 38, 'F', 'PLN2', 'Madurai'),
('PL33', 'Rajesh Babu', 32, 'M', 'PLN3', 'Coimbatore'),
('PL34', 'Preethi Sri', 29, 'F', 'PLN4', 'Trichy'),
('PL35', 'Ganesh Kumar', 47, 'M', 'PLN5', 'Salem'),
('PL36', 'Ramya Devi', 33, 'F', 'PLN1', 'Tirunelveli'),
('PL37', 'Dhanush Raj', 26, 'M', 'PLN2', 'Chennai'),
('PL38', 'Sangeetha Devi', 41, 'F', 'PLN3', 'Madurai'),
('PL39', 'Vignesh Kumar', 36, 'M', 'PLN4', 'Coimbatore'),
('PL40', 'Mahalakshmi Sri', 30, 'F', 'PLN5', 'Trichy'),
('PL41', 'Surya Raj', 28, 'M', 'PLN1', 'Salem'),
('PL42', 'Pooja Devi', 34, 'F', 'PLN2', 'Tirunelveli'),
('PL43', 'Naveen Kumar', 39, 'M', 'PLN3', 'Chennai'),
('PL44', 'Sowmya Sri', 25, 'F', 'PLN4', 'Madurai'),
('PL45', 'Murugan Babu', 50, 'M', 'PLN5', 'Coimbatore'),
('PL46', 'Rithika Devi', 27, 'F', 'PLN1', 'Trichy'),
('PL47', 'Praveen Raj', 31, 'M', 'PLN2', 'Salem'),
('PL48', 'Bhavani Sri', 37, 'F', 'PLN3', 'Tirunelveli'),
('PL49', 'Kishore Kumar', 29, 'M', 'PLN4', 'Chennai'),
('PL50', 'Shalini Devi', 43, 'F', 'PLN5', 'Madurai'),
('PL51', 'Raghav Kumar', 35, 'M', 'PLN1', 'Coimbatore'),
('PL52', 'Nithya Sri', 26, 'F', 'PLN2', 'Trichy'),
('PL53', 'Lokesh Raj', 42, 'M', 'PLN3', 'Salem'),
('PL54', 'Gayathri Devi', 30, 'F', 'PLN4', 'Tirunelveli'),
('PL55', 'Bharath Kumar', 38, 'M', 'PLN5', 'Chennai'),
('PL56', 'Sindhu Sri', 28, 'F', 'PLN1', 'Madurai'),
('PL57', 'Kannan Raj', 45, 'M', 'PLN2', 'Coimbatore'),
('PL58', 'Uma Devi', 33, 'F', 'PLN3', 'Trichy'),
('PL59', 'Suraj Kumar', 27, 'M', 'PLN4', 'Salem'),
('PL60', 'Revathi Sri', 40, 'F', 'PLN5', 'Tirunelveli'),
('PL61', 'Rohit Kumar', 24, 'M', 'PLN1', 'Chennai'),
('PL62', 'Aarthi Devi', 36, 'F', 'PLN2', 'Madurai'),
('PL63', 'Sathish Raj', 41, 'M', 'PLN3', 'Coimbatore'),
('PL64', 'Mounika Sri', 29, 'F', 'PLN4', 'Trichy'),
('PL65', 'Kumar Babu', 48, 'M', 'PLN5', 'Salem'),
('PL66', 'Dharani Devi', 32, 'F', 'PLN1', 'Tirunelveli'),
('PL67', 'Ajay Kumar', 26, 'M', 'PLN2', 'Chennai'),
('PL68', 'Monisha Raj', 35, 'F', 'PLN3', 'Madurai'),
('PL69', 'Vasanth Kumar', 44, 'M', 'PLN4', 'Coimbatore'),
('PL70', 'Roshini Sri', 28, 'F', 'PLN5', 'Trichy'),
('PL71', 'Antony Raj', 39, 'M', 'PLN1', 'Salem'),
('PL72', 'Padmini Devi', 31, 'F', 'PLN2', 'Tirunelveli'),
('PL73', 'Sanjay Kumar', 27, 'M', 'PLN3', 'Chennai'),
('PL74', 'Abinaya Sri', 34, 'F', 'PLN4', 'Madurai'),
('PL75', 'Elango Babu', 46, 'M', 'PLN5', 'Coimbatore'),
('PL76', 'Kowsalya Devi', 25, 'F', 'PLN1', 'Trichy'),
('PL77', 'Vimal Raj', 37, 'M', 'PLN2', 'Salem'),
('PL78', 'Dhivya Sri', 29, 'F', 'PLN3', 'Tirunelveli'),
('PL79', 'Arun Raj', 43, 'M', 'PLN4', 'Chennai'),
('PL80', 'Mithra Devi', 33, 'F', 'PLN5', 'Madurai'),
('PL81', 'Siva Kumar', 30, 'M', 'PLN1', 'Coimbatore'),
('PL82', 'Lavanya Sri', 27, 'F', 'PLN2', 'Trichy'),
('PL83', 'Manikandan Raj', 40, 'M', 'PLN3', 'Salem'),
('PL84', 'Renu Devi', 35, 'F', 'PLN4', 'Tirunelveli'),
('PL85', 'Naren Kumar', 42, 'M', 'PLN5', 'Chennai'),
('PL86', 'Abirami Sri', 24, 'F', 'PLN1', 'Madurai'),
('PL87', 'Karthick Babu', 36, 'M', 'PLN2', 'Coimbatore'),
('PL88', 'Yamuna Devi', 31, 'F', 'PLN3', 'Trichy'),
('PL89', 'Saran Kumar', 28, 'M', 'PLN4', 'Salem'),
('PL90', 'Indhu Sri', 39, 'F', 'PLN5', 'Tirunelveli'),
('PL91', 'Vivek Raj', 34, 'M', 'PLN1', 'Chennai'),
('PL92', 'Ranjani Devi', 26, 'F', 'PLN2', 'Madurai'),
('PL93', 'Sathya Kumar', 45, 'M', 'PLN3', 'Coimbatore'),
('PL94', 'Dharshini Sri', 30, 'F', 'PLN4', 'Trichy'),
('PL95', 'Magesh Babu', 38, 'M', 'PLN5', 'Salem'),
('PL96', 'Anjali Devi', 29, 'F', 'PLN1', 'Tirunelveli'),
('PL97', 'Raja Kumar', 41, 'M', 'PLN2', 'Chennai'),
('PL98', 'Malar Sri', 33, 'F', 'PLN3', 'Madurai'),
('PL99', 'Gowtham Raj', 27, 'M', 'PLN4', 'Coimbatore'),
('PL100', 'Hema Devi', 36, 'F', 'PLN5', 'Trichy');


CREATE TABLE Hospitals (
    HospitalID VARCHAR(10) PRIMARY KEY,
    HospitalName VARCHAR(100) NOT NULL,
    City VARCHAR(50) NOT NULL,
    NetworkType VARCHAR(20) NOT NULL CHECK (NetworkType IN ('In-Network', 'Out-Network'))
);

INSERT INTO Hospitals (HospitalID, HospitalName, City, NetworkType) VALUES
('H01', 'Apollo Hospitals', 'Chennai', 'In-Network'),
('H02', 'KG Hospital', 'Coimbatore', 'In-Network'),
('H03', 'Meenakshi Mission', 'Madurai', 'Out-Network'),
('H04', 'Sri Ramachandra', 'Chennai', 'In-Network'),
('H05', 'Kauvery Hospital', 'Trichy', 'In-Network');


CREATE TABLE Agents (
    AgentID VARCHAR(10) PRIMARY KEY,
    AgentName VARCHAR(100) NOT NULL,
    Region VARCHAR(50) NOT NULL,
    ContactNumber VARCHAR(15) NOT NULL UNIQUE
);

INSERT INTO Agents (AgentID, AgentName, Region, ContactNumber) VALUES
('AG01', 'Senthil Kumar', 'South', '9840011122'),
('AG02', 'Revathi P', 'West', '9820033445'),
('AG03', 'Manikandan S', 'South', '9880055667'),
('AG04', 'Priyanka T', 'South', '9900077889'),
('AG05', 'Ashok D', 'Central', '9840088990');

CREATE TABLE Claims (
    ClaimID VARCHAR(10) PRIMARY KEY,
    PolicyID VARCHAR(10) NOT NULL,
    HospitalID VARCHAR(10) NOT NULL,
    AgentID VARCHAR(10) NOT NULL,
    ClaimDate DATE NOT NULL,
    Diagnosis VARCHAR(100) NOT NULL,
    ClaimAmount INT NOT NULL,
    Status VARCHAR(20) NOT NULL CHECK (Status IN ('Approved', 'Rejected', 'Pending')),
    FOREIGN KEY (PolicyID) REFERENCES Policyholders(PolicyID),
    FOREIGN KEY (HospitalID) REFERENCES Hospitals(HospitalID),
    FOREIGN KEY (AgentID) REFERENCES Agents(AgentID)
);

INSERT INTO Claims (ClaimID, PolicyID, HospitalID, AgentID, ClaimDate, Diagnosis, ClaimAmount, Status) VALUES
('C2001', 'PL01', 'H01', 'AG01', '2026-08-01', 'Cardiac', 120000, 'Approved'),
('C2002', 'PL02', 'H02', 'AG02', '2026-08-03', 'Fracture', 45000, 'Approved'),
('C2003', 'PL03', 'H04', 'AG03', '2026-08-05', 'Maternity', 80000, 'Approved'),
('C2004', 'PL04', 'H03', 'AG04', '2026-08-07', 'Diabetes', 25000, 'Rejected'),
('C2005', 'PL05', 'H05', 'AG05', '2026-08-10', 'Surgery', 150000, 'Approved'),
('C2006', 'PL06', 'H01', 'AG01', '2026-08-11', 'Cardiac', 135000, 'Approved'),
('C2007', 'PL07', 'H02', 'AG02', '2026-08-12', 'Fracture', 32000, 'Approved'),
('C2008', 'PL08', 'H03', 'AG03', '2026-08-14', 'Fever', 15000, 'Approved'),
('C2009', 'PL09', 'H04', 'AG04', '2026-08-15', 'Diabetes', 18000, 'Approved'),
('C2010', 'PL10', 'H05', 'AG05', '2026-08-16', 'Surgery', 95000, 'Rejected'),
('C2011', 'PL11', 'H01', 'AG01', '2026-08-17', 'Cardiac', 210000, 'Approved'),
('C2012', 'PL12', 'H02', 'AG02', '2026-08-18', 'Infection', 28000, 'Approved'),
('C2013', 'PL13', 'H03', 'AG03', '2026-08-19', 'Maternity', 75000, 'Approved'),
('C2014', 'PL14', 'H04', 'AG04', '2026-08-20', 'Fracture', 48000, 'Rejected'),
('C2015', 'PL15', 'H05', 'AG05', '2026-08-22', 'Surgery', 160000, 'Approved'),
('C2016', 'PL16', 'H01', 'AG01', '2026-08-23', 'Fever', 12000, 'Approved'),
('C2017', 'PL17', 'H02', 'AG02', '2026-08-24', 'Cardiac', 115000, 'Approved'),
('C2018', 'PL18', 'H03', 'AG03', '2026-08-25', 'Diabetes', 22000, 'Approved'),
('C2019', 'PL19', 'H04', 'AG04', '2026-08-26', 'Infection', 35000, 'Approved'),
('C2020', 'PL20', 'H05', 'AG05', '2026-08-27', 'Surgery', 140000, 'Rejected'),
('C2021', 'PL21', 'H01', 'AG01', '2026-08-28', 'Maternity', 85000, 'Approved'),
('C2022', 'PL22', 'H02', 'AG02', '2026-08-29', 'Fracture', 50000, 'Approved'),
('C2023', 'PL23', 'H03', 'AG03', '2026-08-30', 'Cardiac', 190000, 'Approved'),
('C2024', 'PL24', 'H04', 'AG04', '2026-09-01', 'Fever', 9000, 'Approved'),
('C2025', 'PL25', 'H05', 'AG05', '2026-09-02', 'Surgery', 125000, 'Approved'),
('C2026', 'PL26', 'H01', 'AG01', '2026-09-03', 'Diabetes', 26000, 'Approved'),
('C2027', 'PL27', 'H02', 'AG02', '2026-09-04', 'Infection', 41000, 'Rejected'),
('C2028', 'PL28', 'H03', 'AG03', '2026-09-05', 'Cardiac', 130000, 'Approved'),
('C2029', 'PL29', 'H04', 'AG04', '2026-09-06', 'Maternity', 90000, 'Approved'),
('C2030', 'PL30', 'H05', 'AG05', '2026-09-07', 'Surgery', 180000, 'Approved'),
('C2031', 'PL31', 'H01', 'AG01', '2026-09-08', 'Fracture', 43000, 'Approved'),
('C2032', 'PL32', 'H02', 'AG02', '2026-09-09', 'Fever', 14000, 'Approved'),
('C2033', 'PL33', 'H03', 'AG03', '2026-09-10', 'Diabetes', 21000, 'Rejected'),
('C2034', 'PL34', 'H04', 'AG04', '2026-09-11', 'Infection', 32000, 'Approved'),
('C2035', 'PL35', 'H05', 'AG05', '2026-09-12', 'Surgery', 110000, 'Approved'),
('C2036', 'PL36', 'H01', 'AG01', '2026-09-13', 'Cardiac', 145000, 'Approved'),
('C2037', 'PL37', 'H02', 'AG02', '2026-09-14', 'Maternity', 82000, 'Approved'),
('C2038', 'PL38', 'H03', 'AG03', '2026-09-15', 'Fracture', 55000, 'Approved'),
('C2039', 'PL39', 'H04', 'AG04', '2026-09-16', 'Fever', 11000, 'Approved'),
('C2040', 'PL40', 'H05', 'AG05', '2026-09-17', 'Surgery', 200000, 'Rejected'),
('C2041', 'PL41', 'H01', 'AG01', '2026-09-18', 'Diabetes', 24000, 'Approved'),
('C2042', 'PL42', 'H02', 'AG02', '2026-09-19', 'Infection', 38000, 'Approved'),
('C2043', 'PL43', 'H03', 'AG03', '2026-09-20', 'Cardiac', 125000, 'Approved'),
('C2044', 'PL44', 'H04', 'AG04', '2026-09-21', 'Maternity', 78000, 'Rejected'),
('C2045', 'PL45', 'H05', 'AG05', '2026-09-22', 'Surgery', 135000, 'Approved'),
('C2046', 'PL46', 'H01', 'AG01', '2026-09-23', 'Fracture', 46000, 'Approved'),
('C2047', 'PL47', 'H02', 'AG02', '2026-09-24', 'Fever', 13000, 'Approved'),
('C2048', 'PL48', 'H03', 'AG03', '2026-09-25', 'Diabetes', 19000, 'Approved'),
('C2049', 'PL49', 'H04', 'AG04', '2026-09-26', 'Infection', 29000, 'Approved'),
('C2050', 'PL50', 'H05', 'AG05', '2026-09-27', 'Surgery', 170000, 'Rejected'),
('C2051', 'PL51', 'H01', 'AG01', '2026-09-28', 'Cardiac', 155000, 'Approved'),
('C2052', 'PL52', 'H02', 'AG02', '2026-09-29', 'Maternity', 88000, 'Approved'),
('C2053', 'PL53', 'H03', 'AG03', '2026-09-30', 'Fracture', 60000, 'Approved'),
('C2054', 'PL54', 'H04', 'AG04', '2026-10-01', 'Fever', 10000, 'Approved'),
('C2055', 'PL55', 'H05', 'AG05', '2026-10-02', 'Surgery', 145000, 'Approved'),
('C2056', 'PL56', 'H01', 'AG01', '2026-10-03', 'Diabetes', 23000, 'Rejected'),
('C2057', 'PL57', 'H02', 'AG02', '2026-10-04', 'Infection', 42000, 'Approved'),
('C2058', 'PL58', 'H03', 'AG03', '2026-10-05', 'Cardiac', 118000, 'Approved'),
('C2059', 'PL59', 'H04', 'AG04', '2026-10-06', 'Maternity', 84000, 'Approved'),
('C2060', 'PL60', 'H05', 'AG05', '2026-10-07', 'Surgery', 190000, 'Approved'),
('C2061', 'PL61', 'H01', 'AG01', '2026-10-08', 'Fracture', 52000, 'Rejected'),
('C2062', 'PL62', 'H02', 'AG02', '2026-10-09', 'Fever', 16000, 'Approved'),
('C2063', 'PL63', 'H03', 'AG03', '2026-10-10', 'Diabetes', 27000, 'Approved'),
('C2064', 'PL64', 'H04', 'AG04', '2026-10-11', 'Infection', 31000, 'Approved'),
('C2065', 'PL65', 'H05', 'AG05', '2026-10-12', 'Surgery', 150000, 'Approved'),
('C2066', 'PL66', 'H01', 'AG01', '2026-10-13', 'Cardiac', 165000, 'Approved'),
('C2067', 'PL67', 'H02', 'AG02', '2026-10-14', 'Maternity', 92000, 'Rejected'),
('C2068', 'PL68', 'H03', 'AG03', '2026-10-15', 'Fracture', 58000, 'Approved'),
('C2069', 'PL69', 'H04', 'AG04', '2026-10-16', 'Fever', 12500, 'Approved'),
('C2070', 'PL70', 'H05', 'AG05', '2026-10-17', 'Surgery', 130000, 'Approved'),
('C2071', 'PL71', 'H01', 'AG01', '2026-10-18', 'Diabetes', 20000, 'Approved'),
('C2072', 'PL72', 'H02', 'AG02', '2026-10-19', 'Infection', 36000, 'Approved'),
('C2073', 'PL73', 'H03', 'AG03', '2026-10-20', 'Cardiac', 142000, 'Rejected'),
('C2074', 'PL74', 'H04', 'AG04', '2026-10-21', 'Maternity', 86000, 'Approved'),
('C2075', 'PL75', 'H05', 'AG05', '2026-10-22', 'Surgery', 175000, 'Approved'),
('C2076', 'PL76', 'H01', 'AG01', '2026-10-23', 'Fracture', 49000, 'Approved'),
('C2077', 'PL77', 'H02', 'AG02', '2026-10-24', 'Fever', 14500, 'Approved'),
('C2078', 'PL78', 'H03', 'AG03', '2026-10-25', 'Diabetes', 28000, 'Approved'),
('C2079', 'PL79', 'H04', 'AG04', '2026-10-26', 'Infection', 39000, 'Rejected'),
('C2080', 'PL80', 'H05', 'AG05', '2026-10-27', 'Surgery', 165000, 'Approved'),
('C2081', 'PL81', 'H01', 'AG01', '2026-10-28', 'Cardiac', 128000, 'Approved'),
('C2082', 'PL82', 'H02', 'AG02', '2026-10-29', 'Maternity', 80000, 'Approved'),
('C2083', 'PL83', 'H03', 'AG03', '2026-10-30', 'Fracture', 47000, 'Approved'),
('C2084', 'PL84', 'H04', 'AG04', '2026-11-01', 'Fever', 11500, 'Approved'),
('C2085', 'PL85', 'H05', 'AG05', '2026-11-02', 'Surgery', 155000, 'Rejected'),
('C2086', 'PL86', 'H01', 'AG01', '2026-11-03', 'Diabetes', 22000, 'Approved'),
('C2087', 'PL87', 'H02', 'AG02', '2026-11-04', 'Infection', 34000, 'Approved'),
('C2088', 'PL88', 'H03', 'AG03', '2026-11-05', 'Cardiac', 139000, 'Approved'),
('C2089', 'PL89', 'H04', 'AG04', '2026-11-06', 'Maternity', 89000, 'Approved'),
('C2090', 'PL90', 'H05', 'AG05', '2026-11-07', 'Surgery', 185000, 'Rejected'),
('C2091', 'PL91', 'H01', 'AG01', '2026-11-08', 'Fracture', 51000, 'Approved'),
('C2092', 'PL92', 'H02', 'AG02', '2026-11-09', 'Fever', 15000, 'Approved'),
('C2093', 'PL93', 'H03', 'AG03', '2026-11-10', 'Diabetes', 25000, 'Approved'),
('C2094', 'PL94', 'H04', 'AG04', '2026-11-11', 'Infection', 37000, 'Approved'),
('C2095', 'PL95', 'H05', 'AG05', '2026-11-12', 'Surgery', 148000, 'Approved'),
('C2096', 'PL96', 'H01', 'AG01', '2026-11-13', 'Cardiac', 160000, 'Rejected'),
('C2097', 'PL97', 'H02', 'AG02', '2026-11-14', 'Maternity', 95000, 'Approved'),
('C2098', 'PL98', 'H03', 'AG03', '2026-11-15', 'Fracture', 53000, 'Approved'),
('C2099', 'PL99', 'H04', 'AG04', '2026-11-16', 'Fever', 13000, 'Approved'),
('C2100', 'PL100', 'H05', 'AG05', '2026-11-17', 'Surgery', 172000, 'Approved');


CREATE TABLE Payments (
    PaymentID VARCHAR(10) PRIMARY KEY,
    ClaimID VARCHAR(10) NOT NULL,
    PaymentDate DATE NULL, 
    ApprovedAmount INT NOT NULL,
    PaymentMode VARCHAR(30) NOT NULL CHECK (PaymentMode IN ('Bank Transfer', 'Cheque', 'NA')),
    FOREIGN KEY (ClaimID) REFERENCES Claims(ClaimID)
    );

INSERT INTO Payments (PaymentID, ClaimID, PaymentDate, ApprovedAmount, PaymentMode) VALUES
('PMT301', 'C2001', '2026-08-10', 100000, 'Bank Transfer'),
('PMT302', 'C2002', '2026-08-08', 45000, 'Bank Transfer'),
('PMT303', 'C2003', '2026-08-12', 60000, 'Cheque'),
('PMT304', 'C2004', NULL, 0, 'NA'), 
('PMT305', 'C2005', '2026-08-18', 130000, 'Bank Transfer'),
('PMT306', 'C2006', '2026-08-19', 110000, 'Bank Transfer'),
('PMT307', 'C2007', '2026-08-20', 32000, 'Cheque'),
('PMT308', 'C2008', '2026-08-22', 15000, 'Bank Transfer'),
('PMT309', 'C2009', '2026-08-23', 18000, 'Bank Transfer'),
('PMT310', 'C2010', NULL, 0, 'NA'), 
('PMT311', 'C2011', '2026-08-25', 190000, 'Bank Transfer'),
('PMT312', 'C2012', '2026-08-26', 28000, 'Cheque'),
('PMT313', 'C2013', '2026-08-27', 75000, 'Bank Transfer'),
('PMT314', 'C2014', NULL, 0, 'NA'), 
('PMT315', 'C2015', '2026-08-30', 140000, 'Bank Transfer'),
('PMT316', 'C2016', '2026-08-31', 12000, 'Cheque'),
('PMT317', 'C2017', '2026-09-01', 100000, 'Bank Transfer'),
('PMT318', 'C2018', '2026-09-02', 22000, 'Bank Transfer'),
('PMT319', 'C2019', '2026-09-03', 35000, 'Cheque'),
('PMT320', 'C2020', '2026-09-04', 120000, 'Bank Transfer'),
('PMT321', 'C2021', '2026-09-05', 85000, 'Bank Transfer'),
('PMT322', 'C2022', '2026-09-06', 50000, 'Bank Transfer'),
('PMT323', 'C2023', '2026-09-07', 170000, 'Cheque'),
('PMT324', 'C2024', '2026-09-09', 9000, 'Bank Transfer'),
('PMT325', 'C2025', '2026-09-10', 125000, 'Bank Transfer'),
('PMT326', 'C2026', '2026-09-11', 26000, 'Cheque'),
('PMT327', 'C2027', '2026-09-12', 38000, 'Bank Transfer'),
('PMT328', 'C2028', '2026-09-13', 115000, 'Bank Transfer'),
('PMT329', 'C2029', '2026-09-14', 90000, 'Bank Transfer'),
('PMT330', 'C2030', '2026-09-15', 160000, 'Cheque'),
('PMT331', 'C2031', '2026-09-16', 43000, 'Bank Transfer'),
('PMT332', 'C2032', '2026-09-17', 14000, 'Bank Transfer'),
('PMT333', 'C2033', '2026-09-18', 19000, 'Cheque'),
('PMT334', 'C2034', '2026-09-19', 32000, 'Cheque'),
('PMT335', 'C2035', '2026-09-20', 110000, 'Bank Transfer'),
('PMT336', 'C2036', '2026-09-21', 130000, 'Bank Transfer'),
('PMT337', 'C2037', '2026-09-22', 82000, 'Cheque'),
('PMT338', 'C2038', '2026-09-23', 55000, 'Bank Transfer'),
('PMT339', 'C2039', '2026-09-24', 110000, 'Bank Transfer'),
('PMT340', 'C2040', '2026-09-25', 180000, 'Bank Transfer'),
('PMT341', 'C2041', '2026-09-26', 24000, 'Cheque'),
('PMT342', 'C2042', '2026-09-27', 38000, 'Bank Transfer'),
('PMT343', 'C2043', '2026-09-28', 110000, 'Bank Transfer'),
('PMT344', 'C2044', '2026-09-29', 70000, 'Bank Transfer'),
('PMT345', 'C2045', '2026-10-01', 120000, 'Cheque'),
('PMT346', 'C2046', '2026-10-02', 46000, 'Bank Transfer'),
('PMT347', 'C2047', '2026-10-03', 13000, 'Bank Transfer'),
('PMT348', 'C2048', '2026-10-04', 19000, 'Cheque'),
('PMT349', 'C2049', '2026-10-05', 29000, 'Bank Transfer'),
('PMT350', 'C2050', '2026-10-06', 150000, 'Bank Transfer'),
('PMT351', 'C2051', '2026-10-07', 140000, 'Bank Transfer'),
('PMT352', 'C2052', '2026-10-08', 88000, 'Cheque'),
('PMT353', 'C2053', '2026-10-09', 60000, 'Bank Transfer'),
('PMT354', 'C2054', '2026-10-10', 10000, 'Bank Transfer'),
('PMT355', 'C2055', '2026-10-11', 135000, 'Cheque'),
('PMT356', 'C2056', '2026-10-12', 20000, 'Bank Transfer'),
('PMT357', 'C2057', '2026-10-13', 42000, 'Bank Transfer'),
('PMT358', 'C2058', '2026-10-14', 105000, 'Bank Transfer'),
('PMT359', 'C2059', '2026-10-15', 84000, 'Cheque'),
('PMT360', 'C2060', '2026-10-16', 170000, 'Bank Transfer'),
('PMT361', 'C2061', '2026-10-17', 48000, 'Bank Transfer'),
('PMT362', 'C2062', '2026-10-18', 16000, 'Bank Transfer'),
('PMT363', 'C2063', '2026-10-19', 27000, 'Cheque'),
('PMT364', 'C2064', '2026-10-20', 31000, 'Bank Transfer'),
('PMT365', 'C2065', '2026-10-21', 140000, 'Bank Transfer'),
('PMT366', 'C2066', '2026-10-22', 150000, 'Cheque'),
('PMT367', 'C2067', '2026-10-23', 85000, 'Bank Transfer'),
('PMT368', 'C2068', '2026-10-24', 58000, 'Bank Transfer'),
('PMT369', 'C2069', '2026-10-25', 12500, 'Bank Transfer'),
('PMT370', 'C2070', '2026-10-26', 120000, 'Cheque'),
('PMT371', 'C2071', '2026-10-27', 20000, 'Bank Transfer'),
('PMT372', 'C2072', '2026-10-28', 36000, 'Bank Transfer'),
('PMT373', 'C2073', '2026-10-29', 130000, 'Bank Transfer'),
('PMT374', 'C2074', '2026-10-30', 86000, 'Cheque'),
('PMT375', 'C2075', '2026-10-31', 160000, 'Bank Transfer'),
('PMT376', 'C2076', '2026-11-01', 49000, 'Bank Transfer'),
('PMT377', 'C2077', '2026-11-02', 14500, 'Cheque'),
('PMT378', 'C2078', '2026-11-03', 28000, 'Bank Transfer'),
('PMT379', 'C2079', '2026-11-04', 35000, 'Bank Transfer'),
('PMT380', 'C2080', '2026-11-05', 150000, 'Bank Transfer'),
('PMT381', 'C2081', '2026-11-06', 115000, 'Cheque'),
('PMT382', 'C2082', '2026-11-07', 80000, 'Bank Transfer'),
('PMT383', 'C2083', '2026-11-08', 47000, 'Bank Transfer'),
('PMT384', 'C2084', '2026-11-09', 11500, 'Cheque'),
('PMT385', 'C2085', '2026-11-10', 140000, 'Bank Transfer'),
('PMT386', 'C2086', '2026-11-11', 22000, 'Bank Transfer'),
('PMT387', 'C2087', '2026-11-12', 34000, 'Bank Transfer'),
('PMT388', 'C2088', '2026-11-13', 125000, 'Cheque'),
('PMT389', 'C2089', '2026-11-14', 89000, 'Bank Transfer'),
('PMT390', 'C2090', '2026-11-15', 165000, 'Bank Transfer'),
('PMT391', 'C2091', '2026-11-16', 51000, 'Bank Transfer'),
('PMT392', 'C2092', '2026-11-17', 15000, 'Cheque'),
('PMT393', 'C2093', '2026-11-18', 25000, 'Bank Transfer'),
('PMT394', 'C2094', '2026-11-19', 37000, 'Bank Transfer'),
('PMT395', 'C2095', '2026-11-20', 135000, 'Cheque'),
('PMT396', 'C2096', '2026-11-21', 150000, 'Bank Transfer'),
('PMT397', 'C2097', '2026-11-22', 95000, 'Bank Transfer'),
('PMT398', 'C2098', '2026-11-23', 53000, 'Bank Transfer'),
('PMT399', 'C2099', '2026-11-24', 13000, 'Cheque'),
('PMT400', 'C2100', '2026-11-25', 160000, 'Bank Transfer');


select * from policyholders;
select * from plans;
select * from hospitals;
select * from agents;
select * from claims;
select * from payments;




-- 1. Overall claim approval vs Rejected ratio

select * from claims;

Select Status,
       Count(*) as Claim_Count,
       Round(Count(*) * 100.0 / (Select Count(*) FROM Claims), 2) as Percentage
From Claims
Group by Status;


-- 2. Average claim amount vs Average approved amount
select * from claims;

select round(avg(claimamount),2) avg_ClaimAmount
from claims;

select avg(claimamount) avg_ClaimAmount
from claims;

select * from payments;

select round(avg(approvedamount),2) avg_ApprovedAmount
from payments;

select round(avg(c.claimAmount),2) as Avg_ClaimAmount, 
round(avg(p.ApprovedAmount),2) as Avg_ApprovedAmount
from claims c
join payments p
on c.claimid = p.claimid;

-- 3. PLAN WISE TOTAL PAYOUT

select * from plans;
select * from payments;
select * from claims;
select * from policyholders;

select pl.plantype,
sum(p.approvedamount) as total_payout
from policyholders ph
join plans pl
on ph.planid = pl.planid
join claims c
on ph.policyid = c.policyid
join payments p
on c.claimid = p.claimid
group by pl.plantype;


-- 4. find agent wise claim volume, only for agents with more than 1 claim.

select * from agents;
select * from claims;

select a.agentid, a.agentname, 
	   count(c.claimid) as ClaimVolume
from agents a
join claims c on a.agentid = c.agentid
group by a.agentid, a.agentname
having count(c.claimid) > 1
order by ClaimVolume;

-- 5.Find the average turn around time (claim date to payment date) per hospital.

select h.HospitalName, 
       round(avg(datediff(p.PaymentDate, c.ClaimDate)), 2) AS Avg_Turnaround_Days
from Claims c
join Payments p on c.ClaimID = p.ClaimID
join Hospitals h on c.HospitalID = h.HospitalID
where p.PaymentDate is not null
group by h.HospitalName;

-- 6.Find claims where the ClaimAmount exceeds the policyholder's plan CoverageAmount.			
select * from plans;
select * from policyholders; 
select * from claims;
select * from payments;

select c.ClaimID, c.ClaimAmount, pl.CoverageAmount
from claims c
join policyholders ph on c.policyid = ph.policyid
join plans pl on ph.planid = pl.planid
where c.ClaimAmount > pl.CoverageAmount;

-- 7. Find the hospital with the highest average claim amount.

select * from hospitals;
select * from claims;

select h.HospitalName, 
       round(avg(c.ClaimAmount),2) as avg_claim_Amount
 from Hospitals h
 join claims c
 on h.HospitalID = c.HospitalID
 group by h.HospitalName
 order by avg_claim_amount desc
 limit 1;
 
 
 -- 8. List agents who have never had a rejected claim.
 
 select * from claims;
 select * from agents;
 
 select a.AgentID, a.AgentName
 from agents a
 where AgentID not in ( 
    select AgentID 
    from claims 
    where status = 'Rejected'
  );

 
-- 9. Find claims where the approved amount is less than 70% of the claimed amount.

SELECT * FROM CLAIMS;
SELECT * FROM PAYMENTS;

select c.Claimid, c.ClaimAmount, p.ApprovedAmount
from claims c
join payments p
on c.ClaimID = p.ClaimID
where p.ApprovedAmount < c.ClaimAmount * 0.70;

-- 10. Find policyholder cities where the average claim amount exceeds the overall average.


select * from policyholders;
select * from claims;

select ph.City, avg(c.ClaimAmount) Avg_claims
from policyholders ph
join claims c
   on ph.PolicyID = c.PolicyID
group by ph.city
having avg(c.ClaimAmount) > (
   select avg(ClaimAmount) 
   from claims
);










