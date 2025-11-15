/*
================================================================
 SQL Schema Script for research_lab_db
================================================================
*/

CREATE TABLE IF NOT EXISTS Labs (
    lab_id INTEGER PRIMARY KEY AUTOINCREMENT,
    lab_name TEXT NOT NULL UNIQUE,
    location TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS Researchers (
    researcher_id INTEGER PRIMARY KEY AUTOINCREMENT,
    r_name TEXT NOT NULL,
    field TEXT NOT NULL,
    lab_id INTEGER,
    FOREIGN KEY (lab_id) REFERENCES Labs(lab_id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS Projects (
    project_id INTEGER PRIMARY KEY AUTOINCREMENT,
    project_title TEXT NOT NULL UNIQUE,
    lead_researcher_id INTEGER NOT NULL,
    budget_taka REAL NOT NULL CHECK(budget_taka >= 0),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    FOREIGN KEY (lead_researcher_id) REFERENCES Researchers(researcher_id) ON DELETE RESTRICT,
    CHECK(end_date IS NULL OR end_date > start_date)
);

CREATE TABLE IF NOT EXISTS Publications (
    pub_id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    journal TEXT NOT NULL,
    publication_date DATE NOT NULL
);

-- Junction table for Many-to-Many relationship between Projects and Researchers
CREATE TABLE IF NOT EXISTS ProjectMembers (
    project_id INTEGER NOT NULL,
    researcher_id INTEGER NOT NULL,
    PRIMARY KEY (project_id, researcher_id),
    FOREIGN KEY (project_id) REFERENCES Projects(project_id) ON DELETE CASCADE,
    FOREIGN KEY (researcher_id) REFERENCES Researchers(researcher_id) ON DELETE CASCADE
);

-- Junction table for Many-to-Many relationship between Publications and Researchers
CREATE TABLE IF NOT EXISTS PublicationAuthors (
    pub_id INTEGER NOT NULL,
    researcher_id INTEGER NOT NULL,
    PRIMARY KEY (pub_id, researcher_id),
    FOREIGN KEY (pub_id) REFERENCES Publications(pub_id) ON DELETE CASCADE,
    FOREIGN KEY (researcher_id) REFERENCES Researchers(researcher_id) ON DELETE CASCADE
);

-- Optional: Indexes for faster lookups
CREATE INDEX IF NOT EXISTS idx_researcher_field ON Researchers(field);
CREATE INDEX IF NOT EXISTS idx_researcher_lab ON Researchers(lab_id);
CREATE INDEX IF NOT EXISTS idx_project_lead ON Projects(lead_researcher_id);
CREATE INDEX IF NOT EXISTS idx_pub_journal ON Publications(journal);
CREATE INDEX IF NOT EXISTS idx_pub_date ON Publications(publication_date);


-- Sample Data for research_lab_db

-- Insert Labs (2)
INSERT INTO Labs (lab_name, location) 
VALUES ('AI Lab', 'RUET');
INSERT INTO Labs (lab_name, location) 
VALUES ('Bioinformatics Lab', 'Dhaka University');

-- Insert Researchers (5)
-- Dr. Amin (AI, AI Lab)
INSERT INTO Researchers (r_name, field, lab_id) 
VALUES ('Dr. Amin', 'AI', 1);
-- Dr. Salma (AI, AI Lab)
INSERT INTO Researchers (r_name, field, lab_id) 
VALUES ('Dr. Salma', 'AI', 1);
-- Dr. Rahim (Bioinformatics, Bio Lab)
INSERT INTO Researchers (r_name, field, lab_id) 
VALUES ('Dr. Rahim', 'Bioinformatics', 2);
-- Mr. Kamal (Data Science, AI Lab)
INSERT INTO Researchers (r_name, field, lab_id) 
VALUES ('Mr. Kamal', 'Data Science', 1);
-- Ms. Faria (NLP, Bio Lab)
INSERT INTO Researchers (r_name, field, lab_id) 
VALUES ('Ms. Faria', 'NLP', 2);

-- Insert Projects (3)
-- Project 1 led by Dr. Amin (1)
INSERT INTO Projects (project_title, lead_researcher_id, budget_taka) 
VALUES ('Bangla NLP', 1, 500000);
-- Project 2 led by Dr. Rahim (3)
INSERT INTO Projects (project_title, lead_researcher_id, budget_taka) 
VALUES ('Gene Sequencing', 3, 1200000);
-- Project 3 led by Dr. Salma (2)
INSERT INTO Projects (project_title, lead_researcher_id, budget_taka) 
VALUES ('AI in Healthcare', 2, 800000);

-- Insert Publications (3)
INSERT INTO Publications (title, journal, publication_date) 
VALUES ('A new model for Bangla NLP', 'IEEE', '2024-05-10');
INSERT INTO Publications (title, journal, publication_date) 
VALUES ('Genomic Data Analysis', 'Nature', '2024-08-15');
INSERT INTO Publications (title, journal, publication_date) 
VALUES ('AI Chatbot for Health', 'IEEE', '2025-01-20');

-- Insert ProjectMembers (2)
-- Dr. Salma (2) joins Bangla NLP (1)
INSERT INTO ProjectMembers (project_id, researcher_id) 
VALUES (1, 2);
-- Mr. Kamal (4) joins AI in Healthcare (3)
INSERT INTO ProjectMembers (project_id, researcher_id) 
VALUES (3, 4);

-- Insert PublicationAuthors (2)
-- Dr. Amin (1) authored Paper 1
INSERT INTO PublicationAuthors (pub_id, researcher_id) 
VALUES (1, 1);
-- Dr. Rahim (3) authored Paper 2
INSERT INTO PublicationAuthors (pub_id, researcher_id) 
VALUES (2, 3);
