create Database Hospikoo
Use Hospikoo


--Roles
CREATE TABLE Roles
(
    RoleId INT IDENTITY(1,1) PRIMARY KEY,
    RoleName NVARCHAR(50) NOT NULL UNIQUE,
    Description NVARCHAR(200),
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME DEFAULT GETDATE()
);


--Users
CREATE TABLE Users
(
    UserId INT IDENTITY(1,1) PRIMARY KEY,

    RoleId INT NOT NULL,

    FirstName NVARCHAR(100),
    LastName NVARCHAR(100),

    Email NVARCHAR(150) UNIQUE,

    MobileNumber NVARCHAR(20) UNIQUE,

    PasswordHash NVARCHAR(MAX),

    ProfileImage NVARCHAR(500),

    IsVerified BIT DEFAULT 0,

    IsActive BIT DEFAULT 1,

    CreatedDate DATETIME DEFAULT GETDATE(),

    ModifiedDate DATETIME,

    FOREIGN KEY(RoleId)
    REFERENCES Roles(RoleId)
);

--Countries
CREATE TABLE Countries
(
    CountryId INT IDENTITY PRIMARY KEY,
    CountryName NVARCHAR(100),
    CountryCode NVARCHAR(10)
);

--States
CREATE TABLE States
(
    StateId INT IDENTITY PRIMARY KEY,

    CountryId INT,

    StateName NVARCHAR(100),

    FOREIGN KEY(CountryId)
    REFERENCES Countries(CountryId)
);

--Cities
CREATE TABLE Cities
(
    CityId INT IDENTITY PRIMARY KEY,

    StateId INT,

    CityName NVARCHAR(100),

    FOREIGN KEY(StateId)
    REFERENCES States(StateId)
);

--Areas
CREATE TABLE Areas
(
    AreaId INT IDENTITY PRIMARY KEY,

    CityId INT,

    AreaName NVARCHAR(100),

    Pincode NVARCHAR(10),

    FOREIGN KEY(CityId)
    REFERENCES Cities(CityId)
);

--Hospitals
CREATE TABLE Hospitals
(
    HospitalId INT IDENTITY PRIMARY KEY,

    HospitalName NVARCHAR(200),

    RegistrationNumber NVARCHAR(100),

    AreaId INT,

    Address NVARCHAR(500),

    ContactNumber NVARCHAR(20),

    EmergencyNumber NVARCHAR(20),

    Email NVARCHAR(150),

    Website NVARCHAR(300),

    Latitude DECIMAL(10,7),

    Longitude DECIMAL(10,7),

    Description NVARCHAR(MAX),

    IsActive BIT DEFAULT 1,

    CreatedDate DATETIME DEFAULT GETDATE(),

    FOREIGN KEY(AreaId)
    REFERENCES Areas(AreaId)
);


--Departments
CREATE TABLE Departments
(
    DepartmentId INT IDENTITY PRIMARY KEY,

    DepartmentName NVARCHAR(100),

    Description NVARCHAR(300)
);

--Doctors
CREATE TABLE Doctors
(
    DoctorId INT IDENTITY PRIMARY KEY,

    UserId INT,

    HospitalId INT,

    DepartmentId INT,

    Qualification NVARCHAR(200),

    ExperienceYears INT,

    ConsultationFee DECIMAL(10,2),

    LicenseNumber NVARCHAR(100),

    Biography NVARCHAR(MAX),

    IsActive BIT DEFAULT 1,

    FOREIGN KEY(UserId)
    REFERENCES Users(UserId),

    FOREIGN KEY(HospitalId)
    REFERENCES Hospitals(HospitalId),

    FOREIGN KEY(DepartmentId)
    REFERENCES Departments(DepartmentId)
);


--Insurance Providers
CREATE TABLE InsuranceProviders
(
    InsuranceProviderId INT IDENTITY PRIMARY KEY,

    ProviderName NVARCHAR(200),

    ProviderCode NVARCHAR(50),

    CustomerCare NVARCHAR(20),

    Email NVARCHAR(150),

    Website NVARCHAR(300),

    LogoUrl NVARCHAR(500),

    IsActive BIT DEFAULT 1
);

--HospitalInsuranceMapping
CREATE TABLE HospitalInsuranceMapping
(
    MappingId INT IDENTITY PRIMARY KEY,

    HospitalId INT,

    InsuranceProviderId INT,

    EffectiveDate DATE,

    IsActive BIT DEFAULT 1,

    FOREIGN KEY(HospitalId)
    REFERENCES Hospitals(HospitalId),

    FOREIGN KEY(InsuranceProviderId)
    REFERENCES InsuranceProviders(InsuranceProviderId),

    CONSTRAINT UQ_HospitalInsurance
    UNIQUE(HospitalId, InsuranceProviderId)
);

--DoctorSchedules
CREATE TABLE DoctorSchedules
(
    ScheduleId INT IDENTITY PRIMARY KEY,

    DoctorId INT,

    DayOfWeek TINYINT,

    StartTime TIME,

    EndTime TIME,

    SlotDuration INT,

    FOREIGN KEY(DoctorId)
    REFERENCES Doctors(DoctorId)
);

--AppointmentStatus
CREATE TABLE AppointmentStatus
(
    StatusId INT PRIMARY KEY,

    StatusName NVARCHAR(50)
);

--INSERT INTO AppointmentStatus VALUES
--(1,'Pending'),
--(2,'Confirmed'),
--(3,'Cancelled'),
--(4,'Completed'),
--(5,'Rejected');

--Appointments
CREATE TABLE Appointments
(
    AppointmentId INT IDENTITY PRIMARY KEY,

    PatientId INT,

    DoctorId INT,

    HospitalId INT,

    StatusId INT,

    AppointmentDate DATE,

    AppointmentTime TIME,

    Remarks NVARCHAR(500),

    CreatedDate DATETIME DEFAULT GETDATE(),

    FOREIGN KEY(PatientId)
    REFERENCES Users(UserId),

    FOREIGN KEY(DoctorId)
    REFERENCES Doctors(DoctorId),

    FOREIGN KEY(HospitalId)
    REFERENCES Hospitals(HospitalId),

    FOREIGN KEY(StatusId)
    REFERENCES AppointmentStatus(StatusId)
);

--PatientInsurance
CREATE TABLE PatientInsurance
(
    PatientInsuranceId INT IDENTITY PRIMARY KEY,

    PatientId INT,

    InsuranceProviderId INT,

    PolicyNumber NVARCHAR(100),

    ValidFrom DATE,

    ValidTo DATE,

    FOREIGN KEY(PatientId)
    REFERENCES Users(UserId),

    FOREIGN KEY(InsuranceProviderId)
    REFERENCES InsuranceProviders(InsuranceProviderId)
);

--PatientMedicalRecords
CREATE TABLE PatientMedicalRecords
(
    RecordId INT IDENTITY PRIMARY KEY,

    PatientId INT,

    DoctorId INT,

    Diagnosis NVARCHAR(MAX),

    Prescription NVARCHAR(MAX),

    Notes NVARCHAR(MAX),

    CreatedDate DATETIME DEFAULT GETDATE(),

    FOREIGN KEY(PatientId)
    REFERENCES Users(UserId),

    FOREIGN KEY(DoctorId)
    REFERENCES Doctors(DoctorId)
);

--Messages
CREATE TABLE [Messages]
(
    MessageId INT IDENTITY PRIMARY KEY,

    SenderId INT,

    ReceiverId INT,

    MessageText NVARCHAR(MAX),

    SentDate DATETIME DEFAULT GETDATE(),

    IsRead BIT DEFAULT 0,

    FOREIGN KEY(SenderId)
    REFERENCES Users(UserId),

    FOREIGN KEY(ReceiverId)
    REFERENCES Users(UserId)
);

--Notifications
CREATE TABLE Notifications
(
    NotificationId INT IDENTITY PRIMARY KEY,

    UserId INT,

    Title NVARCHAR(200),

    Message NVARCHAR(MAX),

    IsRead BIT DEFAULT 0,

    CreatedDate DATETIME DEFAULT GETDATE(),

    FOREIGN KEY(UserId)
    REFERENCES Users(UserId)
);

--Reviews
CREATE TABLE Reviews
(
    ReviewId INT IDENTITY PRIMARY KEY,

    HospitalId INT,

    PatientId INT,

    Rating INT CHECK(Rating BETWEEN 1 AND 5),

    ReviewText NVARCHAR(MAX),

    CreatedDate DATETIME DEFAULT GETDATE(),

    FOREIGN KEY(HospitalId)
    REFERENCES Hospitals(HospitalId),

    FOREIGN KEY(PatientId)
    REFERENCES Users(UserId)
);

--Audit Logs
CREATE TABLE AuditLogs
(
    AuditId INT IDENTITY PRIMARY KEY,

    UserId INT,

    Action NVARCHAR(200),

    TableName NVARCHAR(100),

    RecordId INT,

    ActionDate DATETIME DEFAULT GETDATE(),

    FOREIGN KEY(UserId)
    REFERENCES Users(UserId)
);

--Indexes
CREATE INDEX IX_Hospital_Name
ON Hospitals(HospitalName);

CREATE INDEX IX_Insurance_Name
ON InsuranceProviders(ProviderName);

CREATE INDEX IX_Doctor_Hospital
ON Doctors(HospitalId);

CREATE INDEX IX_Appointments_Date
ON Appointments(AppointmentDate);

CREATE INDEX IX_HospitalInsurance
ON HospitalInsuranceMapping(HospitalId, InsuranceProviderId);

CREATE INDEX IX_User_Email
ON Users(Email);

CREATE INDEX IX_User_Mobile
ON Users(MobileNumber);

