-- ==========================================
-- TABLE: Name
-- ==========================================
CREATE TABLE Name (
    name_ID INT AUTO_INCREMENT PRIMARY KEY,
    name_first VARCHAR(50) NOT NULL,
    name_second VARCHAR(50) NULL,
    name_middle VARCHAR(50) NULL,
    name_last VARCHAR(50) NOT NULL,
    name_suffix VARCHAR(10) NULL
);

-- ==========================================
-- TABLE: Account_Type
-- ==========================================
CREATE TABLE Account_Type (
    account_ID INT AUTO_INCREMENT PRIMARY KEY,
    account_name VARCHAR(50) NOT NULL
);

-- ==========================================
-- TABLE: Person 
-- ==========================================
CREATE TABLE Person (
    person_ID INT AUTO_INCREMENT PRIMARY KEY,
    person_username VARCHAR(50) UNIQUE NOT NULL,
    person_password VARCHAR(255) NOT NULL,
    account_ID INT NOT NULL,
    name_ID INT NOT NULL,

    FOREIGN KEY (account_ID) REFERENCES Account_Type(account_ID),
    FOREIGN KEY (name_ID) REFERENCES Name(name_ID)
);

-- ==========================================
-- TABLE: Time
-- ==========================================
CREATE TABLE Time (
    time_ID INT AUTO_INCREMENT PRIMARY KEY,
    time_start TIME NOT NULL,
    time_end TIME NOT NULL
);

-- ==========================================
-- TABLE: Day
-- ==========================================
CREATE TABLE Day (
    day_ID INT AUTO_INCREMENT PRIMARY KEY,
    day_name VARCHAR(15) NOT NULL
);

-- ==========================================
-- TABLE: Subject
-- ==========================================
CREATE TABLE Subject (
    subject_ID INT AUTO_INCREMENT PRIMARY KEY,
    subject_code VARCHAR(20) UNIQUE NOT NULL,
    subject_name VARCHAR(100) NOT NULL
);

-- ==========================================
-- TABLE: Section
-- ==========================================
CREATE TABLE Section (
    section_ID INT AUTO_INCREMENT PRIMARY KEY,
    section_name VARCHAR(50) NOT NULL,
    section_year INT NOT NULL
);

-- ==========================================
-- TABLE: Schedule
-- ==========================================
CREATE TABLE Schedule (
    schedule_ID INT AUTO_INCREMENT PRIMARY KEY,
    day_ID INT NOT NULL,
    subject_ID INT NOT NULL,
    section_ID INT NOT NULL,
    teacher_ID INT NOT NULL,
    time_ID INT NOT NULL,

    FOREIGN KEY (day_ID) REFERENCES Day(day_ID),
    FOREIGN KEY (subject_ID) REFERENCES Subject(subject_ID),
    FOREIGN KEY (section_ID) REFERENCES Section(section_ID),
    FOREIGN KEY (teacher_ID) REFERENCES Person(person_ID),
    FOREIGN KEY (time_ID) REFERENCES Time(time_ID)
);



-- ==========================================
-- TABLE: Student_Schedule 
-- ==========================================
CREATE TABLE Student_Schedule (
    ss_ID INT AUTO_INCREMENT PRIMARY KEY,
    student_ID INT NOT NULL,
    schedule_ID INT NOT NULL,

    UNIQUE (student_ID, schedule_ID),

    FOREIGN KEY (student_ID) REFERENCES Person(person_ID),
    FOREIGN KEY (schedule_ID) REFERENCES Schedule(schedule_ID)
);

CREATE TABLE Schedule_Import (
    import_ID INT AUTO_INCREMENT PRIMARY KEY,
    day_name VARCHAR(15),
    time_start TIME,
    time_end TIME,
    subject_code VARCHAR(20),
    section_name VARCHAR(50),
    teacher_last VARCHAR(50)
);


ALTER TABLE Subject ADD UNIQUE (subject_code);
ALTER TABLE Section ADD UNIQUE (section_name);
ALTER TABLE Time ADD UNIQUE (time_start, time_end);
ALTER TABLE Schedule ADD UNIQUE (day_ID, subject_ID, section_ID, teacher_ID, time_ID);
