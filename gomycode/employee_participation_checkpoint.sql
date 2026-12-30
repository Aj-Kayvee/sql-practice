-- Employee Participation Information System: database schema
-- Tables are created in this order because a foreign key can only
-- refer to a table that already exists.

-- 1. Department
CREATE TABLE Department (
    Num_S        INT,
    Label        VARCHAR(255) NOT NULL,
    Manager_Name VARCHAR(255),
    CONSTRAINT PK_Department PRIMARY KEY (Num_S)
);

-- 2. Employee: each employee works in exactly one department
CREATE TABLE Employee (
    Num_E            INT,
    Name             VARCHAR(255) NOT NULL,
    Position         VARCHAR(255),
    Salary           DECIMAL(10, 2),
    Department_Num_S INT NOT NULL,
    CONSTRAINT PK_Employee PRIMARY KEY (Num_E),
    CONSTRAINT FK_Employee_Department
        FOREIGN KEY (Department_Num_S) REFERENCES Department (Num_S),
    CONSTRAINT CHK_Employee_Salary CHECK (Salary >= 0)
);

-- 3. Project: each project belongs to exactly one department
CREATE TABLE Project (
    Num_P            INT,
    Title            VARCHAR(255) NOT NULL,
    Start_Date       DATE,
    End_Date         DATE,
    Department_Num_S INT NOT NULL,
    CONSTRAINT PK_Project PRIMARY KEY (Num_P),
    CONSTRAINT FK_Project_Department
        FOREIGN KEY (Department_Num_S) REFERENCES Department (Num_S),
    CONSTRAINT CHK_Project_Dates CHECK (End_Date >= Start_Date)
);

-- 4. Employee_Project: the role of each employee in each project
CREATE TABLE Employee_Project (
    Employee_Num_E INT,
    Project_Num_P  INT,
    Role           VARCHAR(255) NOT NULL,
    CONSTRAINT PK_Employee_Project PRIMARY KEY (Employee_Num_E, Project_Num_P),
    CONSTRAINT FK_EmployeeProject_Employee
        FOREIGN KEY (Employee_Num_E) REFERENCES Employee (Num_E),
    CONSTRAINT FK_EmployeeProject_Project
        FOREIGN KEY (Project_Num_P) REFERENCES Project (Num_P)
);
