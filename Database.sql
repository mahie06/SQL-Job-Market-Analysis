CREATE DATABASE JobMarketDB;
USE JobMarketDB;

CREATE TABLE Jobs (
    JobID INT PRIMARY KEY,
    Company VARCHAR(100),
    JobTitle VARCHAR(100),
    Location VARCHAR(100),
    WorkMode VARCHAR(20),
    ExperienceLevel VARCHAR(50),
    Salary INT,
    Skills VARCHAR(255)
);
