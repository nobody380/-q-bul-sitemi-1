

CREATE TABLE users (
id SERIAL PRIMARY KEY,
name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL,
password VARCHAR(255) NOT NULL,
role VARCHAR(20),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);



CREATE TABLE candidates (
id SERIAL PRIMARY KEY,
fullname VARCHAR(100) NOT NULL,
email VARCHAR(100),
phone VARCHAR(20),
birthdate DATE,
city VARCHAR(50),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);



CREATE TABLE jobs (
id SERIAL PRIMARY KEY,
title VARCHAR(100) NOT NULL,
description TEXT,
location VARCHAR(100),
salary INTEGER,
created_by INTEGER,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (created_by) REFERENCES users(id)
);

-- CV TABLE

CREATE TABLE cvs (
id SERIAL PRIMARY KEY,
candidate_id INTEGER,
cv_file TEXT,
uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (candidate_id) REFERENCES candidates(id)
);



CREATE TABLE applications (
id SERIAL PRIMARY KEY,
candidate_id INTEGER,
job_id INTEGER,
status VARCHAR(50),
applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (candidate_id) REFERENCES candidates(id),
FOREIGN KEY (job_id) REFERENCES jobs(id)
);


CREATE TABLE interviews (
id SERIAL PRIMARY KEY,
application_id INTEGER,
interview_date DATE,
interviewer VARCHAR(100),
result VARCHAR(50),
FOREIGN KEY (application_id) REFERENCES applications(id)
);

-- TEST DATA

INSERT INTO users (name,email,password,role)
VALUES
('Admin','admin@mail.com','123456','admin'),
('HR Manager','hr@mail.com','123456','hr');

INSERT INTO candidates (fullname,email,phone,city)
VALUES
('Ali Aliyev','ali@mail.com','0501111111','Baku'),
('Veli Veliyev','veli@mail.com','0502222222','Sumqayit');

INSERT INTO jobs (title,description,location,salary,created_by)
VALUES
('Frontend Developer','HTML CSS JavaScript bilen','Baku',1500,1),
('Backend Developer','NodeJS ve SQL bilen','Baku',1800,1);

INSERT INTO applications (candidate_id,job_id,status)
VALUES
(1,1,'pending'),
(2,2,'pending');

INSERT INTO interviews (application_id,interview_date,interviewer,result)
VALUES
(1,'2026-04-01','HR Manager','waiting');
