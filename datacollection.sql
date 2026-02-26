DROP DATABASE IF EXISTS skill_gap_system;
CREATE DATABASE skill_gap_system;
USE skill_gap_system;

-- 1. USER ROLES (Unique constraint to prevent "Multiple Trainers")
CREATE TABLE user_types (
    user_type_id INT PRIMARY KEY AUTO_INCREMENT,
    user_type_name VARCHAR(50) UNIQUE,
    category VARCHAR(50)
);
INSERT INTO user_types (user_type_name, category) VALUES
('Student','Education'), ('Fresher','Job Seeker'), ('IT Employee','Professional'), ('Teaching Staff','Education'), ('Trainer','Academic');

-- 2. DOMAINS
CREATE TABLE domains (
    domain_id INT PRIMARY KEY AUTO_INCREMENT,
    domain_name VARCHAR(100) UNIQUE
);
INSERT INTO domains (domain_name) VALUES 
('AI Engineer'), ('Data Scientist'), ('Machine Learning Engineer'), ('Data Analyst'), ('Big Data Engineer');

-- 3. SUB-DOMAINS (Tools & Specialties)
CREATE TABLE relevant_subdomains (
    sub_id INT PRIMARY KEY AUTO_INCREMENT,
    domain_id INT,
    subdomain_name VARCHAR(100),
    FOREIGN KEY (domain_id) REFERENCES domains(domain_id)
);
INSERT INTO relevant_subdomains (domain_id, subdomain_name) VALUES 
(1,'Deep Learning'), (1,'NLP'), (1,'Computer Vision'), (1,'MLOps'),
(2,'Statistical Modeling'), (2,'Data Visualization'), (5,'Hadoop'), (5,'Spark Streaming');

-- 4. QUESTIONS (Your Specific Set)
CREATE TABLE questions (
    question_id INT PRIMARY KEY AUTO_INCREMENT,
    domain_id INT,
    question_text TEXT,
    question_type ENUM('MCQ','NUMERIC','BOOLEAN'),
    correct_answer VARCHAR(100),
    FOREIGN KEY (domain_id) REFERENCES domains(domain_id)
);
INSERT INTO questions (domain_id, question_text, question_type, correct_answer) VALUES
(1,'Primary purpose of automatic differentiation?','MCQ','B'),
(1,'Technique converting text into numerical representations?','MCQ','B'),
(1,'If 90 correct out of 120 total samples, what is accuracy?','NUMERIC','75'),
(5,'Hadoop component for distributed storage?','MCQ','B'),
(5,'HDFS: 256 MB file, 128 MB block. How many blocks?','NUMERIC','2');

-- 5. COURSES
CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    domain_id INT,
    user_type_id INT,
    course_name VARCHAR(200),
    skills_covered TEXT, -- TOOLS/SOFTWARE STORED HERE
    platform VARCHAR(100),
    FOREIGN KEY (domain_id) REFERENCES domains(domain_id),
    FOREIGN KEY (user_type_id) REFERENCES user_types(user_type_id)
);
INSERT INTO courses (domain_id, user_type_id, course_name, skills_covered, platform) VALUES
(1, 1, 'Deep Learning Specialization', 'TensorFlow, PyTorch, Neural Networks', 'Coursera'),
(5, 2, 'Big Data Engineer Program', 'Hadoop, Spark, Kafka', 'IBM');

-- 6. CAREER OUTCOMES (Salary/Location)
CREATE TABLE career_outcomes (
    outcome_id INT PRIMARY KEY AUTO_INCREMENT,
    domain_id INT,
    user_type_id INT,
    job_role VARCHAR(100),
    salary_range VARCHAR(50),
    hiring_locations VARCHAR(200),
    FOREIGN KEY (domain_id) REFERENCES domains(domain_id),
    FOREIGN KEY (user_type_id) REFERENCES user_types(user_type_id)
);
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations) VALUES
(1, 1, 'Junior AI Engineer', '₹4–8 LPA', 'Bengaluru, Hyderabad'),
(5, 2, 'Big Data Engineer', '₹7–16 LPA', 'Pune, Bengaluru');
-- 1. DATABASE REFRESH
DROP DATABASE IF EXISTS skill_gap_system;
CREATE DATABASE skill_gap_system;
USE skill_gap_system;

-- 2. USER ROLES
CREATE TABLE user_types (
    user_type_id INT PRIMARY KEY AUTO_INCREMENT,
    user_type_name VARCHAR(50) UNIQUE
);
INSERT INTO user_types (user_type_name) VALUES 
('Student'), ('Fresher'), ('IT Employee'), ('Trainer');

-- 3. THE 10 DOMAINS
CREATE TABLE domains (
    domain_id INT PRIMARY KEY AUTO_INCREMENT,
    domain_name VARCHAR(100) UNIQUE
);
INSERT INTO domains (domain_name) VALUES 
('AI Engineer'), ('Data Scientist'), ('Machine Learning Engineer'), ('Data Analyst'), ('Big Data Engineer'),
('NLP Engineer'), ('Computer Vision Engineer'), ('MLOps Engineer'), ('Data Engineer'), ('Full Stack Developer');

-- 4. RELEVANT SUB-DOMAINS (For Similarity Logic)
CREATE TABLE relevant_subdomains (
    sub_id INT PRIMARY KEY AUTO_INCREMENT,
    domain_id INT,
    subdomain_name VARCHAR(100),
    FOREIGN KEY (domain_id) REFERENCES domains(domain_id)
);
INSERT INTO relevant_subdomains (domain_id, subdomain_name) VALUES 
(1,'Deep Learning'), (1,'NLP'), (1,'Computer Vision'), (1,'Generative AI'),
(2,'Statistics'), (2,'Machine Learning'), (2,'Data Visualization'), (2,'Predictive Modeling'),
(3,'Model Deployment'), (3,'Scikit-Learn'), (3,'Algorithm Optimization'),
(4,'Business Intelligence'), (4,'SQL Reporting'), (4,'Excel Analytics'),
(5,'Hadoop'), (5,'Spark'), (5,'Kafka Streaming'),
(6,'Transformers'), (6,'Speech-to-Text'), (6,'BERT/GPT'),
(7,'Image Processing'), (7,'Object Detection'), (7,'OpenCV'),
(8,'Docker'), (8,'Kubernetes'), (8,'CI/CD Pipelines'), (8,'MLflow'),
(9,'ETL Pipelines'), (9,'Data Warehousing'), (9,'Airflow'),
(10,'React'), (10,'Node.js'), (10,'Database Management'), (10,'REST APIs');

-- 5. 50 QUIZ QUESTIONS (5 Per Domain)
CREATE TABLE questions (
    question_id INT PRIMARY KEY AUTO_INCREMENT,
    domain_id INT,
    question_text TEXT,
    question_type ENUM('MCQ','NUMERIC','BOOLEAN'),
    correct_answer VARCHAR(100),
    FOREIGN KEY (domain_id) REFERENCES domains(domain_id)
);

-- Domain 1: AI Engineer
INSERT INTO questions (domain_id, question_text, question_type, correct_answer) VALUES
(1,'Primary purpose of automatic differentiation in PyTorch?','MCQ','B'),
(1,'Technique used to convert text into numerical representations?','MCQ','B'),
(1,'90 correct out of 120 samples. What is the accuracy %?','NUMERIC','75'),
(1,'Output size: 3x3 filter on 32x32 image, stride 1, no padding?','NUMERIC','30x30'),
(1,'Can you build end-to-end AI solutions using Python?','BOOLEAN','Yes');

-- Domain 2: Data Scientist
INSERT INTO questions (domain_id, question_text, question_type, correct_answer) VALUES
(2,'Metric primarily used to decide to reject the null hypothesis?','MCQ','C'),
(2,'Pandas function to replace missing values with column mean?','MCQ','B'),
(2,'Mean 50, Std Dev 5, Value 60. What is the Z-score?','NUMERIC','2'),
(2,'80 TP, 10 FP, 10 FN. What is the precision?','NUMERIC','0.89'),
(2,'Confident in building ML models and using NumPy/Pandas?','BOOLEAN','Yes');

-- Domain 3: ML Engineer
INSERT INTO questions (domain_id, question_text, question_type, correct_answer) VALUES
(3,'Why is scaling important for SVM or Logistic Regression?','MCQ','C'),
(3,'Primary purpose of MLflow in an ML workflow?','MCQ','B'),
(3,'Actual=[3,5,7], Predicted=[2,5,8]. Calculate MSE.','NUMERIC','0.67'),
(3,'10 input neurons, 5 output neurons. Total parameters with bias?','NUMERIC','55'),
(3,'Have you built, versioned, and deployed a model in production?','BOOLEAN','Yes');

-- Domain 4: Data Analyst
INSERT INTO questions (domain_id, question_text, question_type, correct_answer) VALUES
(4,'SQL query to remove duplicate records while keeping unique?','MCQ','B'),
(4,'Interactive feature in Power BI where filtering one updates all?','MCQ','D'),
(4,'Result of =AVERAGE(10, 20, 30, 40)?','NUMERIC','25'),
(4,'150 records have revenue out of 200 total. Valid data %?','NUMERIC','75'),
(4,'Have you cleaned datasets and built Power BI/Tableau dashboards?','BOOLEAN','Yes');

-- Domain 5: Big Data Engineer
INSERT INTO questions (domain_id, question_text, question_type, correct_answer) VALUES
(5,'Hadoop component for managing distributed storage?','MCQ','B'),
(5,'In Spark Streaming/Kafka, what is Kafka responsible for?','MCQ','B'),
(5,'256MB file, 128MB block size in HDFS. How many blocks?','NUMERIC','2'),
(5,'1TB data across 10 nodes equally. How much GB per node?','NUMERIC','102.4'),
(5,'Have you built distributed pipelines using Hadoop and Spark?','BOOLEAN','Yes');

-- Domain 6: NLP Engineer
INSERT INTO questions (domain_id, question_text, question_type, correct_answer) VALUES
(6,'Technique to reduce words to base/root form while preserving meaning?','MCQ','A'),
(6,'Purpose of "attention mechanism" in BERT?','MCQ','B'),
(6,'12 attention heads, each producing 64-dim output. Total dim?','NUMERIC','768'),
(6,'120 words, 20 stopwords removed. How many remain?','NUMERIC','100'),
(6,'Have you built speech-to-text or chatbot applications?','BOOLEAN','Yes');

-- Domain 7: Computer Vision Engineer
INSERT INTO questions (domain_id, question_text, question_type, correct_answer) VALUES
(7,'OpenCV function to convert color image to grayscale?','MCQ','D'),
(7,'What makes YOLO different from traditional object detection?','MCQ','B'),
(7,'256x256 RGB image. Total pixel values (all 3 channels)?','NUMERIC','196608'),
(7,'YOLO model image divided into 13x13 grid. Total cells?','NUMERIC','169'),
(7,'Have you trained object detection models using YOLO or OpenCV?','BOOLEAN','Yes');

-- Domain 8: MLOps Engineer
INSERT INTO questions (domain_id, question_text, question_type, correct_answer) VALUES
(8,'Primary advantage of using Docker in ML deployment?','MCQ','B'),
(8,'Kubernetes responsibility in ML CI/CD?','MCQ','C'),
(8,'3 replicas handling 200 req/sec each. Total capacity?','NUMERIC','600'),
(8,'5 model versions, 2 are Prod/Staging. How many in other stages?','NUMERIC','3'),
(8,'Have you containerized ML models and managed lifecycle via MLflow?','BOOLEAN','Yes');

-- Domain 9: Data Engineer
INSERT INTO questions (domain_id, question_text, question_type, correct_answer) VALUES
(9,'Layer responsible for transforming raw data into structured format?','MCQ','C'),
(9,'In Apache Airflow, what is a DAG primarily used for?','MCQ','D'),
(9,'10,000 records extracted, 1,500 removed in ETL. Records loaded?','NUMERIC','8500'),
(9,'500 total rows, 125 rows return for "South" region. Percentage?','NUMERIC','25'),
(9,'Have you automated ETL pipelines using Spark and Airflow?','BOOLEAN','Yes');

-- Domain 10: Full Stack Developer
INSERT INTO questions (domain_id, question_text, question_type, correct_answer) VALUES
(10,'Primary purpose of React useState hook?','MCQ','B'),
(10,'Middleware purpose in Node.js or Django?','MCQ','C'),
(10,'250 records total, 25 records per page. Total pages?','NUMERIC','10'),
(10,'120 requests: 90 successful, 30 return 404. Success %?','NUMERIC','75'),
(10,'Have you built integrated apps using React and Node/Django?','BOOLEAN','Yes');

-- 6. COURSES (Categorized by User Type)
CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    domain_id INT,
    user_type_id INT,
    course_name VARCHAR(200),
    skills_covered TEXT,
    platform VARCHAR(100),
    FOREIGN KEY (domain_id) REFERENCES domains(domain_id),
    FOREIGN KEY (user_type_id) REFERENCES user_types(user_type_id)
);

INSERT INTO courses (domain_id, user_type_id, course_name, skills_covered, platform) VALUES
-- AI Engineer
(1, 1, 'Deep Learning Specialization', 'Neural Networks, TensorFlow', 'Coursera'),
(1, 2, 'Applied AI with Python', 'ML Models, NLP', 'Coursera'),
(1, 3, 'Advanced AI Engineering', 'MLOps, Deployment', 'IBM'),
-- Data Scientist
(2, 1, 'Data Science Prof Certificate', 'Python, SQL, Pandas', 'IBM'),
(2, 2, 'Applied Data Science with Python', 'Statistics, ML', 'Coursera'),
-- Web Dev
(10, 1, 'Full Stack Web Dev', 'HTML, CSS, JS, React', 'Udemy'),
(10, 2, 'Advanced Node.js', 'APIs, Microservices', 'Coursera');

-- 7. CAREER OUTCOMES (Salary & Market Data)
CREATE TABLE career_outcomes (
    outcome_id INT PRIMARY KEY AUTO_INCREMENT,
    domain_id INT,
    user_type_id INT,
    job_role VARCHAR(100),
    salary_range VARCHAR(50),
    hiring_locations VARCHAR(200),
    FOREIGN KEY (domain_id) REFERENCES domains(domain_id),
    FOREIGN KEY (user_type_id) REFERENCES user_types(user_type_id)
);

INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations) VALUES
(1, 1, 'Junior AI Engineer', '₹4–8 LPA', 'Bengaluru, Hyderabad'),
(1, 2, 'AI Engineer', '₹6–12 LPA', 'Bengaluru, Hyderabad, Chennai'),
(2, 2, 'Data Scientist', '₹6–15 LPA', 'Pune, Bengaluru, Chennai'),
(10, 2, 'Full Stack Developer', '₹5–12 LPA', 'Bengaluru, Hyderabad, Pune'),
(8, 3, 'Senior MLOps Engineer', '₹20–40 LPA', 'Bengaluru, Pune');

-- 8. GENERAL CHAT
CREATE TABLE chatbot_training (
    id INT AUTO_INCREMENT PRIMARY KEY,
    question TEXT NOT NULL,
    answer TEXT NOT NULL
);
INSERT INTO chatbot_training (question, answer) VALUES 
('Hello', 'Hi! I am your Skill Gap Assistant. Please select your role to start.'),
('Help', 'Select your current role, then your current domain. I will test you and suggest a roadmap!');
-- 1. DATABASE REFRESH
DROP DATABASE IF EXISTS skill_gap_system;
CREATE DATABASE skill_gap_system;
USE skill_gap_system;

-- 2. USER TYPES
CREATE TABLE user_types (
    user_type_id INT PRIMARY KEY AUTO_INCREMENT,
    user_type_name VARCHAR(50) UNIQUE
);
INSERT INTO user_types (user_type_name) VALUES 
('Student'), ('Fresher'), ('IT Employee'), ('Trainer');

-- 3. DOMAINS
CREATE TABLE domains (
    domain_id INT PRIMARY KEY AUTO_INCREMENT,
    domain_name VARCHAR(100) UNIQUE
);
INSERT INTO domains (domain_name) VALUES 
('AI Engineer'), ('Data Scientist'), ('Machine Learning Engineer'), ('Data Analyst'), ('Big Data Engineer'),
('NLP Engineer'), ('Computer Vision Engineer'), ('Full Stack Developer'), ('Front-End Developer'), ('Back-End Developer');

-- 4. SUB-DOMAINS (Programming Languages & Tools)
CREATE TABLE relevant_subdomains (
    sub_id INT PRIMARY KEY AUTO_INCREMENT,
    domain_id INT,
    subdomain_name VARCHAR(100),
    FOREIGN KEY (domain_id) REFERENCES domains(domain_id)
);

-- AI Engineer Skills
INSERT INTO relevant_subdomains (domain_id, subdomain_name) VALUES 
(1,'Python'), (1,'TensorFlow'), (1,'PyTorch'), (1,'Deep Learning'), (1,'NLP'), (1,'Computer Vision');
-- Data Scientist Skills
INSERT INTO relevant_subdomains (domain_id, subdomain_name) VALUES 
(2,'Python'), (2,'R'), (2,'Statistics'), (2,'Pandas'), (2,'SQL'), (2,'Visualization');
-- NLP Engineer Skills
INSERT INTO relevant_subdomains (domain_id, subdomain_name) VALUES 
(6,'Transformers'), (6,'BERT'), (6,'NLP'), (6,'Deep Learning'), (6,'Python');
-- Computer Vision Skills
INSERT INTO relevant_subdomains (domain_id, subdomain_name) VALUES 
(7,'OpenCV'), (7,'CNN'), (7,'Image Processing'), (7,'Python');
-- Full Stack Skills
INSERT INTO relevant_subdomains (domain_id, subdomain_name) VALUES 
(8,'React'), (8,'Node.js'), (8,'Database'), (8,'APIs'), (8,'JavaScript');

-- 5. COURSES (The Full List from your data)
CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    domain_id INT,
    user_type_id INT,
    course_name VARCHAR(200),
    skills_covered TEXT,
    platform VARCHAR(100),
    FOREIGN KEY (domain_id) REFERENCES domains(domain_id),
    FOREIGN KEY (user_type_id) REFERENCES user_types(user_type_id)
);

-- AI Engineer Courses
INSERT INTO courses (domain_id, user_type_id, course_name, skills_covered, platform) VALUES
(1, 1, 'Deep Learning Specialization', 'Python, Neural Networks, TensorFlow', 'Coursera'),
(1, 1, 'AI For Everyone', 'AI basics, AI workflow', 'Coursera'),
(1, 1, 'Python for AI', 'Python programming', 'Udemy'),
(1, 2, 'TensorFlow Developer Certificate', 'TensorFlow, Deep Learning', 'Google'),
(1, 2, 'Applied AI with Python', 'ML models, NLP', 'Coursera'),
(1, 3, 'Advanced AI Engineering', 'Model deployment, MLOps', 'IBM');

-- Data Scientist Courses
INSERT INTO courses (domain_id, user_type_id, course_name, skills_covered, platform) VALUES
(2, 1, 'Data Science Professional Certificate', 'Python, Data Analysis', 'IBM'),
(2, 1, 'Python for Data Science', 'Python, Pandas', 'Coursera'),
(2, 2, 'Applied Data Science with Python', 'ML models', 'Coursera'),
(2, 2, 'Data Analyst Nanodegree', 'Python, Data Cleaning', 'Udacity'),
(2, 3, 'Advanced Data Science Certification', 'Predictive analytics', 'IBM');

-- Big Data Courses
INSERT INTO courses (domain_id, user_type_id, course_name, skills_covered, platform) VALUES
(5, 1, 'Big Data Fundamentals', 'Hadoop basics', 'Coursera'),
(5, 1, 'Hadoop Developer Course', 'Hadoop', 'Udemy'),
(5, 2, 'Big Data Engineer Program', 'Hadoop, Spark', 'IBM'),
(5, 2, 'Data Engineering Nanodegree', 'Data pipeline', 'Udacity'),
(5, 3, 'Advanced Big Data Analytics', 'Distributed systems', 'IBM');

-- 6. CAREER OUTCOMES (Salary & Hiring Locations)
CREATE TABLE career_outcomes (
    outcome_id INT PRIMARY KEY AUTO_INCREMENT,
    domain_id INT,
    user_type_id INT,
    job_role VARCHAR(100),
    salary_range VARCHAR(50),
    hiring_locations VARCHAR(200),
    FOREIGN KEY (domain_id) REFERENCES domains(domain_id),
    FOREIGN KEY (user_type_id) REFERENCES user_types(user_type_id)
);

-- Career Outcomes for all domains (Summary from your dataset)
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations) VALUES
(1, 1, 'Junior AI Engineer', '₹4–8 LPA', 'Bengaluru, Hyderabad'),
(1, 2, 'AI Engineer', '₹6–12 LPA', 'Bengaluru, Hyderabad, Chennai'),
(2, 1, 'Junior Data Scientist', '₹4–7 LPA', 'Bengaluru, Hyderabad'),
(2, 2, 'Data Scientist', '₹6–15 LPA', 'Bengaluru, Pune, Chennai'),
(5, 2, 'Big Data Engineer', '₹7–16 LPA', 'Bengaluru, Pune'),
(6, 2, 'NLP Engineer', '₹8–18 LPA', 'Bengaluru, Chennai'),
(7, 2, 'Computer Vision Engineer', '₹8–16 LPA', 'Bengaluru, Chennai'),
(8, 2, 'Full Stack Developer', '₹5–12 LPA', 'Bengaluru, Hyderabad, Pune'),
(9, 2, 'Front-End Developer', '₹4–10 LPA', 'Bengaluru, Hyderabad'),
(10, 2, 'Back-End Developer', '₹5–12 LPA', 'Bengaluru, Hyderabad');

-- 7. QUESTIONS (To ensure the quiz works)
CREATE TABLE questions (
    question_id INT PRIMARY KEY AUTO_INCREMENT,
    domain_id INT,
    question_text TEXT,
    question_type ENUM('MCQ','NUMERIC','BOOLEAN'),
    correct_answer VARCHAR(100),
    FOREIGN KEY (domain_id) REFERENCES domains(domain_id)
);
INSERT INTO questions (domain_id, question_text, question_type, correct_answer) VALUES
(1, 'Purpose of automatic differentiation in PyTorch?', 'MCQ', 'B'),
(2, 'Which metric decides to reject the null hypothesis?', 'MCQ', 'C'),
(5, 'Hadoop component for distributed storage?', 'MCQ', 'B'),
(10, 'Node.js middleware purpose?', 'MCQ', 'B');
USE skill_gap_system;

-- 1. ADD NEW DOMAINS
INSERT IGNORE INTO domains (domain_id, domain_name) VALUES 
(6, 'NLP Engineer'), 
(7, 'Computer Vision Engineer'), 
(8, 'Full Stack Developer'), 
(9, 'Front-End Developer'), 
(10, 'Back-End Developer');

-- 2. ADD RELEVANT SKILLS (For the "Tools" section of the roadmap)
INSERT INTO relevant_subdomains (domain_id, subdomain_name) VALUES 
(6,'BERT'), (6,'Transformers'), (6,'PyTorch'), (6,'NLP'),
(7,'OpenCV'), (7,'CNN'), (7,'Image Processing'),
(8,'React'), (8,'Node.js'), (8,'APIs'), (8,'Full Stack'),
(9,'Angular'), (9,'UI/UX'), (9,'JavaScript'),
(10,'Java Spring Boot'), (10,'System Design'), (10,'Cloud Architecture');

-- 3. ADD COURSES FOR NLP ENGINEER (Domain 6)
INSERT INTO courses (domain_id, user_type_id, course_name, platform, skills_covered) VALUES
(6, 1, 'Natural Language Processing Specialization', 'Coursera', 'NLP, Deep Learning'),
(6, 1, 'Hugging Face NLP Course', 'Hugging Face', 'Transformers, BERT'),
(6, 2, 'NLP with Deep Learning', 'Stanford University', 'Deep Learning, NLP'),
(6, 3, 'Advanced NLP Specialization', 'Coursera', 'BERT, Transformers'),
(6, 4, 'NLP Research Course', 'Stanford University', 'Research, AI Models');

-- 4. ADD COURSES FOR COMPUTER VISION (Domain 7)
INSERT INTO courses (domain_id, user_type_id, course_name, platform, skills_covered) VALUES
(7, 1, 'Deep Learning for Computer Vision', 'Coursera', 'CNN, Python'),
(7, 2, 'Computer Vision Nanodegree', 'Udacity', 'OpenCV, PyTorch'),
(7, 3, 'Production Vision Systems', 'Coursera', 'Deployment, CNN'),
(7, 4, 'Computer Vision Research', 'Stanford University', 'Advanced Vision Models');

-- 5. ADD COURSES FOR FULL STACK (Domain 8)
INSERT INTO courses (domain_id, user_type_id, course_name, platform, skills_covered) VALUES
(8, 1, 'Full Stack Web Development Specialization', 'Coursera', 'HTML, CSS, JS, React'),
(8, 2, 'MERN Stack Course', 'Udemy', 'MongoDB, Express, React, Node'),
(8, 3, 'Microservices Architecture', 'Udemy', 'System Design, APIs'),
(8, 4, 'Software Architecture Program', 'Coursera', 'Design Patterns, Scale');

-- 6. ADD CAREER OUTCOMES (Salary & Location for new domains)
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations) VALUES
(6, 2, 'NLP Engineer', '₹8–18 LPA', 'Bengaluru, Chennai'),
(7, 2, 'Computer Vision Engineer', '₹8–16 LPA', 'Bengaluru, Hyderabad'),
(8, 2, 'Full Stack Developer', '₹5–12 LPA', 'Bengaluru, Pune'),
(9, 2, 'Front-End Developer', '₹4–10 LPA', 'Hyderabad, Bengaluru'),
(10, 2, 'Back-End Developer', '₹5–12 LPA', 'Bengaluru, Pune');
USE skill_gap_system;

-- Clear old questions to avoid duplicates and re-insert correctly
TRUNCATE TABLE questions;

-- 1. AI Engineer (ID: 1)
INSERT INTO questions (domain_id, question_text, question_type, correct_answer) VALUES
(1,'In deep learning frameworks, what is the primary purpose of automatic differentiation?','MCQ','B'),
(1,'In NLP, which technique converts text into numerical representations?','MCQ','B'),
(1,'If 90 samples are correct out of 120 total, what is the accuracy %?','NUMERIC','75'),
(1,'A 3x3 filter on 32x32 image with stride 1 results in what output size?','NUMERIC','30x30'),
(1,'Are you comfortable building AI solutions using Python (TensorFlow/PyTorch)?','BOOLEAN','Yes');

-- 2. Data Scientist (ID: 2)
INSERT INTO questions (domain_id, question_text, question_type, correct_answer) VALUES
(2,'Which metric is primarily used to reject the null hypothesis?','MCQ','C'),
(2,'In Pandas, which function replaces missing values with the column mean?','MCQ','B'),
(2,'Mean 50, Std Dev 5, Value 60. What is the Z-score?','NUMERIC','2'),
(2,'80 TP, 10 FP, 10 FN. What is the precision?','NUMERIC','0.89'),
(2,'Confident in building ML models and using NumPy/Pandas?','BOOLEAN','Yes');

-- 3. Machine Learning Engineer (ID: 3)
INSERT INTO questions (domain_id, question_text, question_type, correct_answer) VALUES
(3,'Why is scaling important for SVM or Logistic Regression?','MCQ','C'),
(3,'Purpose of MLflow in an ML workflow?','MCQ','B'),
(3,'Actual=[3,5,7], Predicted=[2,5,8]. Calculate MSE.','NUMERIC','0.67'),
(3,'10 input, 5 output neurons. Total parameters with bias?','NUMERIC','55'),
(3,'Have you versioned and deployed a model in production?','BOOLEAN','Yes');

-- 4. Data Analyst (ID: 4)
INSERT INTO questions (domain_id, question_text, question_type, correct_answer) VALUES
(4,'SQL query to remove duplicate records while keeping unique?','MCQ','B'),
(4,'Interactive feature where filtering one chart updates all visuals?','MCQ','D'),
(4,'Result of =AVERAGE(10, 20, 30, 40)?','NUMERIC','25'),
(4,'150 records have revenue out of 200 total. Valid data %?','NUMERIC','75'),
(4,'Have you built Power BI or Tableau dashboards?','BOOLEAN','Yes');

-- 5. Big Data Engineer (ID: 5)
INSERT INTO questions (domain_id, question_text, question_type, correct_answer) VALUES
(5,'Hadoop component for managing distributed storage?','MCQ','B'),
(5,'What is Kafka primarily responsible for in a pipeline?','MCQ','B'),
(5,'256MB file, 128MB block size in HDFS. How many blocks?','NUMERIC','2'),
(5,'1TB data across 10 nodes equally. How much GB per node?','NUMERIC','102.4'),
(5,'Have you built distributed pipelines using Hadoop and Spark?','BOOLEAN','Yes');

-- 6. NLP Engineer (ID: 6)
INSERT INTO questions (domain_id, question_text, question_type, correct_answer) VALUES
(6,'Technique to reduce words to base form while preserving meaning?','MCQ','A'),
(6,'Purpose of attention mechanism in Transformers?','MCQ','B'),
(6,'12 attention heads, 64-dim output each. Total concatenated dim?','NUMERIC','768'),
(6,'120 words, 20 stopwords removed. How many remain?','NUMERIC','100'),
(6,'Have you built speech-to-text or chatbot applications?','BOOLEAN','Yes');

-- 7. Computer Vision Engineer (ID: 7)
INSERT INTO questions (domain_id, question_text, question_type, correct_answer) VALUES
(7,'OpenCV function to convert color image to grayscale?','MCQ','D'),
(7,'What makes YOLO different from traditional detection methods?','MCQ','B'),
(7,'256x256 RGB image. Total pixel values (3 channels)?','NUMERIC','196608'),
(7,'YOLO image divided into 13x13 grid. Total cells?','NUMERIC','169'),
(7,'Have you trained object detection models using YOLO or OpenCV?','BOOLEAN','Yes');

-- 8. Full Stack Developer (ID: 8)
INSERT INTO questions (domain_id, question_text, question_type, correct_answer) VALUES
(8,'Primary purpose of React useState hook?','MCQ','B'),
(8,'Middleware purpose in Node.js or Django?','MCQ','C'),
(8,'250 records, 25 per page. Total pages required?','NUMERIC','10'),
(8,'120 requests: 90 successful, 30 return 404. Success %?','NUMERIC','75'),
(8,'Have you integrated a React frontend with a backend?','BOOLEAN','Yes');

-- 9. Front-End Developer (ID: 9)
INSERT INTO questions (domain_id, question_text, question_type, correct_answer) VALUES
(9,'CSS property used to change the text color of an element?','MCQ','A'),
(9,'JavaScript function used to select an element by its ID?','MCQ','B'),
(9,'If a webpage takes 4 seconds to load and you optimize it by 50%, what is the new load time?','NUMERIC','2'),
(9,'A flexbox container has 3 items. If total width is 300px, how wide is each item?','NUMERIC','100'),
(9,'Are you comfortable using React or Angular for UI development?','BOOLEAN','Yes');

-- 10. Back-End Developer (ID: 10)
INSERT INTO questions (domain_id, question_text, question_type, correct_answer) VALUES
(10,'Which HTTP method is used to update an existing resource?','MCQ','B'),
(10,'What does a 404 HTTP status code mean?','MCQ','C'),
(10,'If a database query takes 500ms and you optimize it to be 5x faster, what is the new time?','NUMERIC','100'),
(10,'A server handles 1000 requests. 10% fail. How many succeeded?','NUMERIC','900'),
(10,'Have you designed REST APIs and managed SQL databases?','BOOLEAN','Yes');
USE skill_gap_system;

-- ---------------------------------------------------------
-- 1. COURSES TABLE (10 Domains x 4 User Types)
-- ---------------------------------------------------------
TRUNCATE TABLE courses;

-- AI Engineer (Domain 1)
INSERT INTO courses (domain_id, user_type_id, course_name, platform, skills_covered) VALUES
(1, 1, 'Deep Learning Specialization', 'Coursera', 'Python, Neural Networks, TensorFlow'),
(1, 2, 'TensorFlow Developer Certificate', 'Google', 'TensorFlow, Deep Learning'),
(1, 3, 'Advanced AI Engineering', 'IBM', 'Model deployment, MLOps'),
(1, 4, 'AI Research Program', 'Stanford', 'Transformers, BERT, Research');

-- Data Scientist (Domain 2)
INSERT INTO courses (domain_id, user_type_id, course_name, platform, skills_covered) VALUES
(2, 1, 'Data Science Professional Certificate', 'IBM', 'Python, Data Analysis, SQL'),
(2, 2, 'Applied Data Science with Python', 'Coursera', 'ML models, Pandas, Scikit-learn'),
(2, 3, 'Advanced Data Science Certification', 'IBM', 'Predictive analytics, Statistics'),
(2, 4, 'Data Science for Research', 'Harvard', 'Statistical modeling, R');

-- Machine Learning Engineer (Domain 3)
INSERT INTO courses (domain_id, user_type_id, course_name, platform, skills_covered) VALUES
(3, 1, 'Machine Learning Course', 'Coursera', 'ML algorithms, Math'),
(3, 2, 'Applied Machine Learning', 'Coursera', 'ML workflow, Model Building'),
(3, 3, 'MLOps Certification', 'Google', 'Deployment, pipelines, Cloud'),
(3, 4, 'ML Research Certification', 'Stanford', 'ML research, Advanced Algorithms');

-- Data Analyst (Domain 4)
INSERT INTO courses (domain_id, user_type_id, course_name, platform, skills_covered) VALUES
(4, 1, 'Data Analytics Professional Certificate', 'Google', 'Excel, SQL, Tableau'),
(4, 2, 'Data Analyst Nanodegree', 'Udacity', 'Python, Data Cleaning'),
(4, 3, 'Advanced Data Analytics', 'IBM', 'Predictive analysis, BI Tools'),
(4, 4, 'Data Analytics Teaching Program', 'IBM', 'Curriculum design, Statistics');

-- Big Data Engineer (Domain 5)
INSERT INTO courses (domain_id, user_type_id, course_name, platform, skills_covered) VALUES
(5, 1, 'Big Data Fundamentals', 'Coursera', 'Hadoop basics, HDFS'),
(5, 2, 'Big Data Engineer Program', 'IBM', 'Hadoop, Spark, Kafka'),
(5, 3, 'Advanced Big Data Analytics', 'IBM', 'Distributed systems, Scala'),
(5, 4, 'Big Data Research', 'Stanford', 'Distributed computing, Architecture');

-- NLP Engineer (Domain 6)
INSERT INTO courses (domain_id, user_type_id, course_name, platform, skills_covered) VALUES
(6, 1, 'Natural Language Processing Specialization', 'Coursera', 'Python, NLP, Transformers'),
(6, 2, 'NLP with Deep Learning', 'Stanford', 'BERT, PyTorch, Deep Learning'),
(6, 3, 'Advanced NLP Specialization', 'Coursera', 'Transformer Models, GPT'),
(6, 4, 'NLP Research Course', 'Stanford', 'NLP Research, Transformers');

-- Computer Vision Engineer (Domain 7)
INSERT INTO courses (domain_id, user_type_id, course_name, platform, skills_covered) VALUES
(7, 1, 'Deep Learning for Computer Vision', 'Coursera', 'CNN, OpenCV, Python'),
(7, 2, 'Computer Vision Nanodegree', 'Udacity', 'Visual Recognition, CNN'),
(7, 3, 'Advanced Computer Vision', 'Coursera', 'Object Detection, YOLO'),
(7, 4, 'Computer Vision Research', 'Stanford', 'Vision AI Models');

-- Full Stack Developer (Domain 8)
INSERT INTO courses (domain_id, user_type_id, course_name, platform, skills_covered) VALUES
(8, 1, 'Full Stack Web Development Specialization', 'Coursera', 'HTML, CSS, JS, React'),
(8, 2, 'MERN Stack Course', 'Udemy', 'MongoDB, Express, React, Node'),
(8, 3, 'Advanced Full Stack Development', 'Coursera', 'Microservices, APIs'),
(8, 4, 'Software Architecture Program', 'Coursera', 'System Design, Full Stack Research');

-- Front-End Developer (Domain 9)
INSERT INTO courses (domain_id, user_type_id, course_name, platform, skills_covered) VALUES
(9, 1, 'Responsive Web Design', 'freeCodeCamp', 'HTML, CSS, UI Design'),
(9, 2, 'React Developer Course', 'Udemy', 'React, JavaScript, Redux'),
(9, 3, 'Advanced Front-End Engineering', 'Coursera', 'UI/UX Design, Performance'),
(9, 4, 'UI Research Methods', 'edX', 'Human Computer Interaction');

-- Back-End Developer (Domain 10)
INSERT INTO courses (domain_id, user_type_id, course_name, platform, skills_covered) VALUES
(10, 1, 'Back-End Developer Prof Certificate', 'Meta', 'Python, Django, SQL'),
(10, 2, 'Java Spring Boot Course', 'Udemy', 'Java, Spring, REST APIs'),
(10, 3, 'Advanced Backend Engineering', 'Coursera', 'Cloud Backend, Microservices'),
(10, 4, 'Advanced Distributed Systems', 'edX', 'Software Architecture, Cloud');


-- ---------------------------------------------------------
-- 2. CAREER OUTCOMES TABLE (For Future Trend Report)
-- ---------------------------------------------------------
TRUNCATE TABLE career_outcomes;

INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations) VALUES
-- AI Engineer
(1, 1, 'Junior AI Engineer / AI Intern', '₹4–8 LPA', 'Bengaluru, Hyderabad'),
(1, 2, 'AI Engineer', '₹6–12 LPA', 'Bengaluru, Hyderabad, Chennai'),
(1, 3, 'Senior AI Engineer', '₹15–30 LPA', 'Bengaluru, Pune'),
-- Data Scientist
(2, 2, 'Data Scientist', '₹6–15 LPA', 'Bengaluru, Pune, Chennai'),
-- ML Engineer
(3, 2, 'Machine Learning Engineer', '₹8–18 LPA', 'Bengaluru, Chennai'),
-- Data Analyst
(4, 2, 'Data Analyst', '₹4–10 LPA', 'Bengaluru, Hyderabad, Pune'),
-- Big Data
(5, 2, 'Big Data Engineer', '₹7–16 LPA', 'Bengaluru, Pune'),
-- NLP
(6, 2, 'NLP Engineer', '₹8–18 LPA', 'Bengaluru, Chennai'),
-- CV
(7, 2, 'Computer Vision Engineer', '₹8–16 LPA', 'Bengaluru, Chennai'),
-- Full Stack
(8, 2, 'Full Stack Developer', '₹5–12 LPA', 'Bengaluru, Hyderabad, Pune'),
-- Front End
(9, 2, 'Front-End Developer', '₹4–10 LPA', 'Bengaluru, Hyderabad'),
-- Back End
(10, 3, 'Senior Back-End Developer', '₹15–30 LPA', 'Bengaluru, Pune');
USE skill_gap_system;

-- Clear old outcomes to prevent gaps
TRUNCATE TABLE career_outcomes;

-- AI Engineer (Domain 1)
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations) VALUES
(1, 1, 'Junior AI Engineer / Intern', '₹4–8 LPA', 'Bengaluru, Hyderabad'),
(1, 2, 'AI Engineer', '₹6–12 LPA', 'Bengaluru, Hyderabad, Chennai'),
(1, 3, 'Senior AI Engineer / Specialist', '₹15–30 LPA', 'Bengaluru, Pune'),
(1, 4, 'AI Consultant / Professor', '₹20–50+ LPA', 'Bengaluru, Hyderabad');

-- Data Scientist (Domain 2)
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations) VALUES
(2, 1, 'Data Science Intern', '₹4–7 LPA', 'Bengaluru, Hyderabad'),
(2, 2, 'Data Scientist', '₹6–15 LPA', 'Bengaluru, Pune, Chennai'),
(2, 3, 'Senior Data Scientist', '₹18–35 LPA', 'Bengaluru, Hyderabad'),
(2, 4, 'Data Science Consultant / Researcher', '₹25–50+ LPA', 'Bengaluru, Pune');

-- Machine Learning Engineer (Domain 3)
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations) VALUES
(3, 1, 'ML Intern', '₹5–8 LPA', 'Bengaluru, Hyderabad'),
(3, 2, 'Machine Learning Engineer', '₹8–18 LPA', 'Bengaluru, Chennai'),
(3, 3, 'Senior ML Engineer / Architect', '₹20–40 LPA', 'Bengaluru, Pune'),
(3, 4, 'ML Researcher / AI Architect', '₹25–55+ LPA', 'Bengaluru');

-- Data Analyst (Domain 4)
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations) VALUES
(4, 1, 'Data Analyst Intern', '₹3–6 LPA', 'Chennai, Bengaluru'),
(4, 2, 'Data Analyst', '₹4–10 LPA', 'Bengaluru, Hyderabad, Pune'),
(4, 3, 'Senior Data Analyst / BI Analyst', '₹12–20 LPA', 'Bengaluru, Chennai'),
(4, 4, 'Analytics Consultant / Trainer', '₹15–30+ LPA', 'Bengaluru');

-- Big Data Engineer (Domain 5)
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations) VALUES
(5, 1, 'Big Data Intern', '₹5–7 LPA', 'Bengaluru, Hyderabad'),
(5, 2, 'Big Data Engineer', '₹7–16 LPA', 'Bengaluru, Pune'),
(5, 3, 'Senior Big Data Engineer', '₹18–35 LPA', 'Bengaluru, Hyderabad'),
(5, 4, 'Big Data Consultant / Architect', '₹25–50+ LPA', 'Bengaluru');

-- Computer Vision Engineer (Domain 7)
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations) VALUES
(7, 1, 'Computer Vision Intern', '₹5–8 LPA', 'Bengaluru, Hyderabad'),
(7, 2, 'Computer Vision Engineer', '₹8–16 LPA', 'Bengaluru, Chennai'),
(7, 3, 'Senior CV Engineer', '₹18–35 LPA', 'Bengaluru, Pune'),
(7, 4, 'Vision AI Researcher', '₹25–50+ LPA', 'Bengaluru');

-- Full Stack Developer (Domain 8)
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations) VALUES
(8, 1, 'Full Stack Intern', '₹3–6 LPA', 'Chennai, Bengaluru'),
(8, 2, 'Full Stack Developer', '₹5–12 LPA', 'Bengaluru, Hyderabad, Pune'),
(8, 3, 'Senior Full Stack Developer', '₹15–30 LPA', 'Bengaluru'),
(8, 4, 'Software Architect / Trainer', '₹20–45+ LPA', 'Bengaluru');
USE skill_gap_system;

-- 1. Clear existing courses to prevent duplicates
TRUNCATE TABLE courses;

-- ---------------------------------------------------------
-- DOMAIN 1: AI Engineer
-- ---------------------------------------------------------
INSERT INTO courses (domain_id, user_type_id, course_name, platform, skills_covered) VALUES
(1, 1, 'Deep Learning Specialization', 'Coursera', 'Python, Neural Networks, TensorFlow'),
(1, 1, 'AI For Everyone', 'Coursera', 'AI basics, AI workflow'),
(1, 1, 'Python for AI', 'Udemy', 'Python programming'),
(1, 1, 'Machine Learning Crash Course', 'Google', 'ML concepts, TensorFlow'),
(1, 1, 'Introduction to Artificial Intelligence', 'edX', 'AI concepts'),
(1, 2, 'TensorFlow Developer Certificate', 'Google', 'TensorFlow, Deep Learning'),
(1, 2, 'Applied AI with Python', 'Coursera', 'ML models, NLP'),
(1, 2, 'Deep Learning A-Z', 'Udemy', 'ANN, CNN, RNN'),
(1, 2, 'AI Engineering Professional Certificate', 'IBM', 'AI engineering workflow'),
(1, 2, 'NLP Specialization', 'Coursera', 'NLP, Python'),
(1, 3, 'Advanced AI Engineering', 'IBM', 'Model deployment, MLOps'),
(1, 3, 'Machine Learning Engineering for Production', 'Coursera', 'MLOps, pipelines'),
(1, 3, 'Computer Vision Nanodegree', 'Udacity', 'OpenCV, CNN'),
(1, 3, 'Advanced Deep Learning', 'edX', 'GPU training, optimization'),
(1, 3, 'Reinforcement Learning Specialization', 'Coursera', 'RL algorithms'),
(1, 4, 'AI Research Program', 'Stanford University', 'Advanced AI models'),
(1, 4, 'Advanced NLP', 'Coursera', 'Transformers, BERT'),
(1, 4, 'Deep Learning for Research', 'edX', 'Research methods'),
(1, 4, 'AI Teaching Certification', 'IBM', 'AI curriculum design'),
(1, 4, 'Advanced ML Specialization', 'Coursera', 'ML research models');

-- ---------------------------------------------------------
-- DOMAIN 2: Data Scientist
-- ---------------------------------------------------------
INSERT INTO courses (domain_id, user_type_id, course_name, platform, skills_covered) VALUES
(2, 1, 'Data Science Professional Certificate', 'IBM', 'Python, Data Analysis'),
(2, 1, 'Python for Data Science', 'Coursera', 'Python, Pandas'),
(2, 1, 'Statistics for Data Science', 'edX', 'Probability, Statistics'),
(2, 1, 'Data Visualization', 'Udemy', 'Tableau, Charts'),
(2, 1, 'SQL for Data Science', 'Coursera', 'SQL queries'),
(2, 2, 'Applied Data Science with Python', 'Coursera', 'ML models'),
(2, 2, 'Data Analyst Nanodegree', 'Udacity', 'Python, Data Cleaning'),
(2, 2, 'Machine Learning with Python', 'IBM', 'ML algorithms'),
(2, 2, 'Tableau Certification', 'Tableau', 'Visualization'),
(2, 2, 'R Programming', 'Coursera', 'R language'),
(2, 3, 'Advanced Data Science Certification', 'IBM', 'Predictive analytics'),
(2, 3, 'Big Data Analytics', 'edX', 'Hadoop, Spark'),
(2, 3, 'Machine Learning Specialization', 'Coursera', 'ML pipeline'),
(2, 3, 'Business Analytics', 'Coursera', 'Decision models'),
(2, 3, 'Data Engineering Basics', 'Udacity', 'Data pipeline'),
(2, 4, 'Data Science for Research', 'Harvard University', 'Statistical modeling'),
(2, 4, 'Advanced Statistical Learning', 'Stanford University', 'Advanced ML'),
(2, 4, 'Deep Learning Research', 'Coursera', 'Neural networks'),
(2, 4, 'Data Science Teaching Methods', 'IBM', 'Curriculum design'),
(2, 4, 'AI for Data Science', 'edX', 'AI models');

-- ---------------------------------------------------------
-- DOMAIN 3: Machine Learning Engineer
-- ---------------------------------------------------------
INSERT INTO courses (domain_id, user_type_id, course_name, platform, skills_covered) VALUES
(3, 1, 'Machine Learning Course', 'Coursera', 'ML algorithms'),
(3, 1, 'Python Machine Learning', 'Udemy', 'Python, Scikit-learn'),
(3, 1, 'Intro to ML', 'Udacity', 'ML basics'),
(3, 1, 'TensorFlow Basics', 'Google', 'TensorFlow'),
(3, 1, 'ML Foundations', 'edX', 'ML concepts'),
(3, 2, 'Applied Machine Learning', 'Coursera', 'ML workflow'),
(3, 2, 'TensorFlow Developer Program', 'Google', 'Model building'),
(3, 2, 'ML Engineer Nanodegree', 'Udacity', 'Model deployment'),
(3, 2, 'Python for ML', 'Udemy', 'Python'),
(3, 2, 'ML with Python', 'IBM', 'ML models'),
(3, 3, 'MLOps Certification', 'Google', 'Deployment, pipelines'),
(3, 3, 'Production ML Systems', 'Coursera', 'ML systems'),
(3, 3, 'Advanced ML', 'edX', 'Model optimization'),
(3, 3, 'Kubernetes for ML', 'Udemy', 'Model deployment'),
(3, 3, 'Cloud ML Engineering', 'Amazon', 'AWS ML tools'),
(3, 4, 'ML Research Certification', 'Stanford University', 'ML research'),
(3, 4, 'Deep Learning Specialization', 'Coursera', 'Deep learning'),
(3, 4, 'Advanced ML Systems', 'edX', 'ML architecture'),
(3, 4, 'AI Teaching Program', 'IBM', 'Teaching ML'),
(3, 4, 'Reinforcement Learning', 'Coursera', 'RL models');

-- ---------------------------------------------------------
-- DOMAIN 4: Data Analyst
-- ---------------------------------------------------------
INSERT INTO courses (domain_id, user_type_id, course_name, platform, skills_covered) VALUES
(4, 1, 'Data Analytics Professional Certificate', 'Google', 'Excel, SQL'),
(4, 1, 'Excel for Data Analysis', 'Udemy', 'Excel'),
(4, 1, 'SQL Basics', 'Coursera', 'SQL'),
(4, 1, 'Power BI Course', 'Microsoft', 'Power BI'),
(4, 1, 'Tableau Beginner', 'Tableau', 'Visualization'),
(4, 2, 'Data Analyst Nanodegree', 'Udacity', 'Data cleaning'),
(4, 2, 'Python for Data Analysis', 'Coursera', 'Python'),
(4, 2, 'Business Analytics', 'Coursera', 'Data insights'),
(4, 2, 'Power BI Certification', 'Microsoft', 'BI tools'),
(4, 2, 'Excel Advanced', 'Udemy', 'Excel'),
(4, 3, 'Advanced Data Analytics', 'IBM', 'Predictive analysis'),
(4, 3, 'SQL Advanced', 'Coursera', 'Database analysis'),
(4, 3, 'Business Intelligence', 'edX', 'BI systems'),
(4, 3, 'Data Visualization Expert', 'Coursera', 'Tableau'),
(4, 3, 'Python Analytics', 'Udemy', 'Data modeling'),
(4, 4, 'Data Analytics Teaching Program', 'IBM', 'Teaching analytics'),
(4, 4, 'Advanced BI Tools', 'edX', 'BI systems'),
(4, 4, 'Statistical Analysis', 'Coursera', 'Statistics'),
(4, 4, 'Data Science Research', 'Harvard University', 'Research'),
(4, 4, 'Visualization Research', 'Coursera', 'Visualization');

-- ---------------------------------------------------------
-- DOMAIN 5: Big Data Engineer
-- ---------------------------------------------------------
INSERT INTO courses (domain_id, user_type_id, course_name, platform, skills_covered) VALUES
(5, 1, 'Big Data Fundamentals', 'Coursera', 'Hadoop basics'),
(5, 1, 'Hadoop Developer Course', 'Udemy', 'Hadoop'),
(5, 1, 'Spark Basics', 'edX', 'Apache Spark'),
(5, 1, 'SQL for Big Data', 'Coursera', 'SQL'),
(5, 1, 'Cloud Basics', 'Amazon', 'Cloud computing'),
(5, 2, 'Big Data Engineer Program', 'IBM', 'Hadoop, Spark'),
(5, 2, 'Data Engineering Nanodegree', 'Udacity', 'Data pipeline'),
(5, 2, 'Apache Kafka Course', 'Udemy', 'Kafka streaming'),
(5, 2, 'AWS Big Data Certification', 'Amazon', 'AWS tools'),
(5, 2, 'Spark Developer', 'edX', 'Spark'),
(5, 3, 'Advanced Big Data Analytics', 'IBM', 'Distributed systems'),
(5, 3, 'Cloud Data Engineering', 'Google', 'Cloud pipeline'),
(5, 3, 'Hadoop Advanced', 'Coursera', 'Hadoop cluster'),
(5, 3, 'Data Streaming Systems', 'Udemy', 'Kafka'),
(5, 3, 'Data Lake Architecture', 'edX', 'Data storage'),
(5, 4, 'Big Data Research', 'Stanford University', 'Distributed computing'),
(5, 4, 'Advanced Cloud Computing', 'Coursera', 'Cloud architecture'),
(5, 4, 'Data Engineering Teaching', 'IBM', 'Teaching methods'),
(5, 4, 'Large Scale Data Processing', 'edX', 'Big data systems'),
(5, 4, 'AI + Big Data', 'Coursera', 'AI integration');

-- ---------------------------------------------------------
-- DOMAIN 6: NLP Engineer
-- ---------------------------------------------------------
INSERT INTO courses (domain_id, user_type_id, course_name, platform, skills_covered) VALUES
(6, 1, 'Natural Language Processing Specialization', 'Coursera', 'Python, NLP, Transformers'),
(6, 1, 'Applied NLP with Python', 'edX', 'NLP foundations'),
(6, 1, 'Hugging Face NLP Course', 'Hugging Face', 'Transformers, BERT'),
(6, 1, 'Python for NLP', 'Udemy', 'Python'),
(6, 1, 'AI for Everyone', 'Coursera', 'AI workflow'),
(6, 2, 'NLP with Deep Learning', 'Stanford University', 'BERT, Deep Learning'),
(6, 2, 'Natural Language Processing Specialization', 'Coursera', 'NLP, Transformers'),
(6, 2, 'Deep Learning A-Z', 'Udemy', 'Deep Learning'),
(6, 2, 'Applied NLP Projects', 'Udemy', 'NLP implementation'),
(6, 2, 'NLP with Python', 'edX', 'Python'),
(6, 3, 'Advanced NLP Specialization', 'Coursera', 'BERT, Transformers'),
(6, 3, 'Transformer Models Course', 'Hugging Face', 'Attention Mechanism'),
(6, 3, 'Machine Learning Engineering for Production', 'Coursera', 'MLOps'),
(6, 3, 'Deep Learning Advanced', 'edX', 'Optimization'),
(6, 3, 'AI Engineering Professional Certificate', 'IBM', 'AI Pipeline'),
(6, 4, 'NLP Research Course', 'Stanford University', 'NLP Research'),
(6, 4, 'Deep Learning Research', 'edX', 'Deep Learning'),
(6, 4, 'Advanced NLP Models', 'Coursera', 'State of the art'),
(6, 4, 'AI Research Program', 'Stanford University', 'AI Research'),
(6, 4, 'AI Teaching Certification', 'IBM', 'Teaching AI');

-- ---------------------------------------------------------
-- DOMAIN 7: Computer Vision Engineer
-- ---------------------------------------------------------
INSERT INTO courses (domain_id, user_type_id, course_name, platform, skills_covered) VALUES
(7, 1, 'Deep Learning for Computer Vision', 'Coursera', 'CNN, OpenCV'),
(7, 1, 'OpenCV Python Course', 'Udemy', 'Image Processing'),
(7, 1, 'Convolutional Neural Networks', 'Coursera', 'CNN Architecture'),
(7, 1, 'Computer Vision Basics', 'edX', 'Foundations'),
(7, 1, 'Python for Computer Vision', 'Udemy', 'Python'),
(7, 2, 'Computer Vision Nanodegree', 'Udacity', 'YOLO, Detection'),
(7, 2, 'Visual Recognition Course', 'Stanford University', 'Object Detection'),
(7, 2, 'CNN Specialization', 'Coursera', 'CNN'),
(7, 2, 'Image Processing Projects', 'Udemy', 'OpenCV'),
(7, 2, 'Deep Learning A-Z', 'Udemy', 'Neural Networks'),
(7, 3, 'Advanced Computer Vision', 'Coursera', 'SOTA Models'),
(7, 3, 'Object Detection Systems', 'Udemy', 'YOLO'),
(7, 3, 'Deep Learning for Vision', 'edX', 'Optimization'),
(7, 3, 'AI Engineering Certification', 'IBM', 'AI Workflow'),
(7, 3, 'Production Vision Systems', 'Coursera', 'Deployment'),
(7, 4, 'Computer Vision Research', 'Stanford University', 'Vision Research'),
(7, 4, 'Deep Learning Research', 'edX', 'Advanced DL'),
(7, 4, 'Vision AI Advanced Models', 'Coursera', 'Architecture'),
(7, 4, 'AI Research Program', 'Stanford University', 'AI Research'),
(7, 4, 'AI Teaching Certification', 'IBM', 'Teaching Methods');

-- ---------------------------------------------------------
-- DOMAIN 8: Full Stack Developer
-- ---------------------------------------------------------
INSERT INTO courses (domain_id, user_type_id, course_name, platform, skills_covered) VALUES
(8, 1, 'Full Stack Web Development Specialization', 'Coursera', 'React, Node, Mongo'),
(8, 1, 'The Web Developer Bootcamp', 'Udemy', 'HTML, CSS, JS'),
(8, 1, 'Responsive Web Design', 'freeCodeCamp', 'CSS, Layouts'),
(8, 1, 'JavaScript Basics', 'Udemy', 'JS Foundations'),
(8, 1, 'HTML & CSS Course', 'freeCodeCamp', 'Web basics'),
(8, 2, 'MERN Stack Course', 'Udemy', 'MERN'),
(8, 2, 'Full Stack Developer Nanodegree', 'Udacity', 'Full Stack'),
(8, 2, 'CS50 Web Programming', 'Harvard University', 'Python, JS'),
(8, 2, 'React Developer Course', 'Udemy', 'React'),
(8, 2, 'Node.js Developer Course', 'Udemy', 'Node.js'),
(8, 3, 'Advanced Full Stack Development', 'Coursera', 'Microservices'),
(8, 3, 'Microservices Architecture', 'Udemy', 'Architecture'),
(8, 3, 'Cloud Web Development', 'Amazon', 'AWS'),
(8, 3, 'System Design for Developers', 'Coursera', 'System Design'),
(8, 3, 'DevOps for Developers', 'edX', 'CI/CD'),
(8, 4, 'Software Architecture Program', 'Coursera', 'Architecture'),
(8, 4, 'Advanced Web Systems', 'edX', 'Distributed Systems'),
(8, 4, 'Computer Science Teaching Methods', 'Harvard University', 'Teaching'),
(8, 4, 'Full Stack Research', 'Stanford University', 'Web Research'),
(8, 4, 'Software Engineering Certification', 'IBM', 'Management');

-- ---------------------------------------------------------
-- DOMAIN 9: Front-End Developer
-- ---------------------------------------------------------
INSERT INTO courses (domain_id, user_type_id, course_name, platform, skills_covered) VALUES
(9, 1, 'Responsive Web Design', 'freeCodeCamp', 'HTML, CSS'),
(9, 1, 'Front-End Web Developer Professional Certificate', 'Meta', 'React, JS'),
(9, 1, 'HTML CSS JavaScript Course', 'Udemy', 'Web basics'),
(9, 1, 'JavaScript Algorithms', 'freeCodeCamp', 'Logic'),
(9, 1, 'UI Design Basics', 'Coursera', 'UI/UX'),
(9, 2, 'React Developer Course', 'Udemy', 'React'),
(9, 2, 'Front-End Development Specialization', 'Coursera', 'Front-end'),
(9, 2, 'Angular Course', 'Udemy', 'Angular'),
(9, 2, 'Advanced JavaScript', 'Udemy', 'JS ES6+'),
(9, 2, 'Web Performance Optimization', 'Coursera', 'Speed'),
(9, 3, 'Advanced Front-End Engineering', 'Coursera', 'Architecture'),
(9, 3, 'UI/UX Design Professional Course', 'Coursera', 'UI/UX'),
(9, 3, 'Front-End Architecture', 'Udemy', 'Scaling'),
(9, 3, 'Progressive Web Apps', 'Udemy', 'PWA'),
(9, 3, 'Web Accessibility Certification', 'edX', 'ARIA'),
(9, 4, 'UI Research Methods', 'edX', 'HCI Research'),
(9, 4, 'Human Computer Interaction', 'Stanford University', 'HCI'),
(9, 4, 'Advanced UI Systems', 'Coursera', 'Complex UI'),
(9, 4, 'Web Teaching Certification', 'IBM', 'Teaching'),
(9, 4, 'Design Thinking', 'Coursera', 'User Centric');

-- ---------------------------------------------------------
-- DOMAIN 10: Back-End Developer
-- ---------------------------------------------------------
INSERT INTO courses (domain_id, user_type_id, course_name, platform, skills_covered) VALUES
(10, 1, 'Back-End Developer Professional Certificate', 'Meta', 'Python, Django'),
(10, 1, 'Python Django Course', 'Coursera', 'Django'),
(10, 1, 'Node.js Basics', 'Udemy', 'Node'),
(10, 1, 'SQL & Database Course', 'Coursera', 'SQL'),
(10, 1, 'API Development Basics', 'Udemy', 'REST'),
(10, 2, 'Java Spring Boot Course', 'Udemy', 'Spring Boot'),
(10, 2, 'Django for Web Development', 'Coursera', 'Django'),
(10, 2, 'REST API Development', 'Udemy', 'APIs'),
(10, 2, 'Node.js Developer Course', 'Udemy', 'Node.js'),
(10, 2, 'Backend System Design', 'Coursera', 'Design'),
(10, 3, 'Advanced Backend Engineering', 'Coursera', 'Scalability'),
(10, 3, 'Microservices Architecture', 'Udemy', 'Architecture'),
(10, 3, 'Cloud Backend Development', 'Amazon', 'AWS'),
(10, 3, 'Distributed Systems', 'edX', 'Distributed'),
(10, 3, 'DevOps Engineering', 'Coursera', 'CI/CD'),
(10, 4, 'Advanced Distributed Systems', 'edX', 'Research'),
(10, 4, 'Software Architecture', 'Coursera', 'Architecture'),
(10, 4, 'Cloud Systems Research', 'Stanford University', 'Cloud Research'),
(10, 4, 'Backend Teaching Certification', 'IBM', 'Teaching'),
(10, 4, 'Computer Science Research', 'Harvard University', 'Research');

USE skill_gap_system;

-- 1. Update table structure to support the new data fields
ALTER TABLE career_outcomes 
ADD COLUMN major_skill VARCHAR(100),
ADD COLUMN strong_skill VARCHAR(100);

-- 2. Clear old AI Engineer outcomes to prevent duplicates
DELETE FROM career_outcomes WHERE domain_id = 1;

-- ---------------------------------------------------------
-- 3. INSERT TOP 5 JOBS PER USER TYPE (AI ENGINEER - Domain 1)
-- ---------------------------------------------------------

-- STUDENT (User Type 1)
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(1, 1, 'AI Intern', '₹15,000–₹50,000/mo', 'Bengaluru, Hyderabad, Chennai', 'Python, AI basics', 'Machine Learning basics'),
(1, 1, 'Machine Learning Intern', '₹20,000–₹60,000/mo', 'Bengaluru, Pune', 'ML algorithms', 'Data modeling'),
(1, 1, 'Data Analyst Intern', '₹15,000–₹45,000/mo', 'Chennai, Mumbai', 'Data analysis', 'SQL, Python'),
(1, 1, 'AI Research Assistant', '₹3–6 LPA', 'Research labs, Bengaluru', 'AI concepts', 'Deep learning'),
(1, 1, 'Junior Python Developer', '₹3–5 LPA', 'Chennai, Hyderabad', 'Python programming', 'API development');

-- FRESHER (User Type 2)
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(1, 2, 'Junior AI Engineer', '₹4–8 LPA', 'Bengaluru, Hyderabad', 'Machine Learning', 'Model deployment'),
(1, 2, 'Machine Learning Engineer', '₹5–10 LPA', 'Bengaluru, Pune', 'ML algorithms', 'TensorFlow, PyTorch'),
(1, 2, 'Data Scientist (Junior)', '₹5–9 LPA', 'Delhi NCR, Bengaluru', 'Data analysis', 'Predictive modeling'),
(1, 2, 'NLP Engineer (Junior)', '₹6–10 LPA', 'Hyderabad, Bengaluru', 'NLP', 'Transformers'),
(1, 2, 'AI Developer', '₹4–9 LPA', 'Chennai, Mumbai', 'AI applications', 'Python, APIs');

-- IT EMPLOYEE (User Type 3)
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(1, 3, 'AI Engineer', '₹7–16+ LPA', 'Bengaluru, Hyderabad', 'AI system development', 'Deep learning'),
(1, 3, 'Senior ML Engineer', '₹12–25 LPA', 'Bengaluru, Pune', 'ML architecture', 'Model optimization'),
(1, 3, 'AI Solutions Architect', '₹20–40 LPA', 'Bengaluru, Mumbai', 'AI design', 'System architecture'),
(1, 3, 'Data Science Manager', '₹15–30 LPA', 'Delhi NCR, Bengaluru', 'Data strategy', 'Team leadership'),
(1, 3, 'AI Product Engineer', '₹10–22 LPA', 'Hyderabad, Chennai', 'AI product development', 'Deployment pipelines');

-- TRAINER (User Type 4)
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(1, 4, 'AI Trainer', '₹5–12 LPA', 'Training institutes, Bengaluru', 'AI teaching', 'ML frameworks'),
(1, 4, 'Machine Learning Instructor', '₹6–14 LPA', 'EdTech companies', 'ML theory', 'Practical implementation'),
(1, 4, 'AI Research Scientist', '₹8–20 LPA', 'Research labs, IITs', 'AI research', 'Deep learning models'),
(1, 4, 'Corporate AI Trainer', '₹10–25 LPA', 'IT companies, MNCs', 'Industry AI tools', 'Enterprise AI solutions'),
(1, 4, 'AI Curriculum Developer', '₹6–15 LPA', 'EdTech firms', 'Course design', 'AI concepts');

USE skill_gap_system;

-- 1. Ensure columns exist (if not already added)
-- ALTER TABLE career_outcomes ADD COLUMN major_skill VARCHAR(100);
-- ALTER TABLE career_outcomes ADD COLUMN strong_skill VARCHAR(100);

-- 2. Clear old data for domains 2-10 to prevent duplicates
DELETE FROM career_outcomes WHERE domain_id BETWEEN 2 AND 10;

-- ---------------------------------------------------------
-- DOMAIN 2: Data Scientist
-- ---------------------------------------------------------
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(2, 1, 'Data Science Intern', '₹3–6 LPA', 'Bangalore, Hyderabad', 'Python', 'Statistics'),
(2, 1, 'Junior Data Analyst', '₹4–7 LPA', 'Chennai, Mumbai', 'Data Analysis', 'Excel / SQL'),
(2, 1, 'Research Assistant (Data Science)', '₹4–8 LPA', 'Delhi, Bangalore', 'Data Processing', 'Machine Learning Basics'),
(2, 1, 'Business Intelligence Intern', '₹3–6 LPA', 'Pune, Hyderabad', 'Data Visualization', 'Power BI'),
(2, 1, 'ML Data Associate', '₹4–7 LPA', 'Bangalore, Chennai', 'ML Basics', 'Data Cleaning'),
(2, 2, 'Junior Data Scientist', '₹6–10 LPA', 'Bangalore, Hyderabad', 'Machine Learning', 'Predictive Modeling'),
(2, 2, 'Data Analyst', '₹4–8 LPA', 'Mumbai, Pune', 'SQL', 'Data Visualization'),
(2, 2, 'Business Intelligence Analyst', '₹5–9 LPA', 'Chennai, Bangalore', 'Data Mining', 'Power BI / Tableau'),
(2, 2, 'ML Associate', '₹5–9 LPA', 'Hyderabad, Pune', 'ML Algorithms', 'Python'),
(2, 2, 'Research Analyst', '₹4–7 LPA', 'Delhi, Chennai', 'Data Processing', 'Reporting'),
(2, 3, 'Data Scientist', '₹12–30 LPA', 'Bangalore, Hyderabad', 'Machine Learning', 'Deep Learning'),
(2, 3, 'Senior Data Analyst', '₹10–18 LPA', 'Mumbai, Pune', 'Data Analysis', 'SQL Optimization'),
(2, 3, 'Lead Data Scientist', '₹20–40 LPA', 'Bangalore, Chennai', 'AI Models', 'Leadership'),
(2, 3, 'Data Science Manager', '₹25–50 LPA', 'Hyderabad, Delhi', 'Data Strategy', 'Team Management'),
(2, 3, 'Data Consultant', '₹15–35 LPA', 'Bangalore, Mumbai', 'Analytics', 'Business Intelligence'),
(2, 4, 'Data Science Trainer', '₹6–15 LPA', 'Chennai, Bangalore', 'Data Science Concepts', 'Teaching'),
(2, 4, 'Machine Learning Instructor', '₹7–18 LPA', 'Hyderabad, Pune', 'ML Models', 'Practical Training'),
(2, 4, 'Data Analytics Trainer', '₹5–12 LPA', 'Bangalore, Delhi', 'Data Analysis', 'Visualization Tools'),
(2, 4, 'Python Data Trainer', '₹6–14 LPA', 'Chennai, Hyderabad', 'Python', 'ML Applications'),
(2, 4, 'Data Science Curriculum Developer', '₹8–20 LPA', 'Bangalore', 'Course Design', 'Content Development');
USE skill_gap_system;

-- Clear previous outcomes to ensure a clean import for all 10 domains
TRUNCATE TABLE career_outcomes;

-- ---------------------------------------------------------
-- DOMAIN 3: Machine Learning Engineer
-- ---------------------------------------------------------
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(3, 1, 'ML Intern', '₹3–6 LPA', 'Bangalore, Hyderabad', 'Python', 'ML Basics'),
(3, 1, 'AI/ML Trainee', '₹4–7 LPA', 'Chennai, Pune', 'ML Algorithms', 'Model Training'),
(3, 2, 'Junior ML Engineer', '₹6–12 LPA', 'Bangalore', 'ML Algorithms', 'Model Optimization'),
(3, 2, 'AI Developer', '₹6–12 LPA', 'Bangalore', 'Deep Learning', 'PyTorch'),
(3, 3, 'ML Engineer', '₹12–28 LPA', 'Bangalore', 'ML Systems', 'Deep Learning'),
(3, 3, 'Senior ML Engineer', '₹18–40 LPA', 'Hyderabad', 'Model Deployment', 'MLOps'),
(3, 4, 'ML Trainer', '₹6–15 LPA', 'Chennai', 'ML Concepts', 'Teaching'),
(3, 4, 'AI Instructor', '₹7–18 LPA', 'Hyderabad', 'ML Models', 'Practical Training');

-- ---------------------------------------------------------
-- DOMAIN 4: Data Analyst
-- ---------------------------------------------------------
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(4, 1, 'Data Analyst Intern', '₹3–6 LPA', 'Bangalore', 'Excel', 'Data Cleaning'),
(4, 1, 'BI Intern', '₹3–5 LPA', 'Mumbai', 'Visualization', 'Power BI'),
(4, 2, 'Data Analyst', '₹4–8 LPA', 'Bangalore', 'SQL', 'Visualization'),
(4, 2, 'BI Analyst', '₹5–9 LPA', 'Mumbai', 'Data Mining', 'Power BI'),
(4, 3, 'Senior Data Analyst', '₹10–18 LPA', 'Bangalore', 'Analytics', 'SQL'),
(4, 3, 'Analytics Manager', '₹20–35 LPA', 'Mumbai', 'Data Strategy', 'Leadership'),
(4, 4, 'Data Analytics Trainer', '₹5–12 LPA', 'Chennai', 'Analytics', 'Teaching'),
(4, 4, 'Excel Trainer', '₹4–10 LPA', 'Bangalore', 'Excel', 'Reporting');

-- ---------------------------------------------------------
-- DOMAIN 5: Big Data Engineer
-- ---------------------------------------------------------
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(5, 1, 'Big Data Intern', '₹3–6 LPA', 'Bangalore', 'Hadoop', 'Data Processing'),
(5, 1, 'Data Engineering Intern', '₹4–7 LPA', 'Hyderabad', 'Python', 'ETL'),
(5, 2, 'Junior Big Data Engineer', '₹6–12 LPA', 'Bangalore', 'Hadoop', 'Spark'),
(5, 2, 'Big Data Developer', '₹7–12 LPA', 'Chennai', 'Big Data Tools', 'Python'),
(5, 3, 'Big Data Engineer', '₹12–30 LPA', 'Bangalore', 'Hadoop', 'Distributed Systems'),
(5, 3, 'Data Architect', '₹25–50 LPA', 'Hyderabad', 'Data Systems', 'Design'),
(5, 4, 'Big Data Trainer', '₹6–15 LPA', 'Chennai', 'Hadoop', 'Teaching'),
(5, 4, 'Spark Trainer', '₹6–14 LPA', 'Pune', 'Apache Spark', 'Data Processing');

-- ---------------------------------------------------------
-- DOMAIN 6: NLP Engineer
-- ---------------------------------------------------------
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(6, 1, 'NLP Intern', '₹3–6 LPA', 'Bangalore, Hyderabad', 'Python', 'Text Processing'),
(6, 1, 'AI Chatbot Intern', '₹3–5 LPA', 'Chennai, Pune', 'NLP Basics', 'Dialog Flow'),
(6, 2, 'Junior NLP Engineer', '₹6–12 LPA', 'Bangalore', 'NLP', 'BERT'),
(6, 2, 'Chatbot Developer', '₹5–10 LPA', 'Chennai', 'NLP', 'Conversational AI'),
(6, 3, 'NLP Engineer', '₹12–28 LPA', 'Bangalore', 'NLP Systems', 'Transformers'),
(6, 3, 'AI Architect', '₹20–45 LPA', 'Mumbai', 'AI Design', 'Architecture'),
(6, 4, 'NLP Trainer', '₹6–15 LPA', 'Chennai', 'NLP', 'Teaching'),
(6, 4, 'NLP Curriculum Developer', '₹8–20 LPA', 'Bangalore', 'Course Design', 'Content');

-- ---------------------------------------------------------
-- DOMAIN 7: Computer Vision Engineer
-- ---------------------------------------------------------
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(7, 1, 'CV Intern', '₹3–6 LPA', 'Bangalore', 'OpenCV', 'Image Processing'),
(7, 1, 'AI Vision Trainee', '₹4–7 LPA', 'Hyderabad', 'Python', 'Deep Learning'),
(7, 2, 'Junior CV Engineer', '₹6–12 LPA', 'Bangalore', 'Computer Vision', 'CNN'),
(7, 2, 'AI Vision Developer', '₹6–12 LPA', 'Pune', 'Deep Learning', 'Vision Models'),
(7, 3, 'Computer Vision Engineer', '₹12–30 LPA', 'Bangalore', 'Vision Systems', 'CNN'),
(7, 3, 'Vision Architect', '₹20–45 LPA', 'Mumbai', 'Vision Design', 'AI Systems'),
(7, 4, 'Computer Vision Trainer', '₹6–15 LPA', 'Chennai', 'CV Concepts', 'Teaching'),
(7, 4, 'AI Vision Instructor', '₹6–16 LPA', 'Pune', 'AI Vision', 'Teaching');

-- ---------------------------------------------------------
-- DOMAIN 8: Full Stack Developer
-- ---------------------------------------------------------
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(8, 1, 'Web Development Intern', '₹3–6 LPA', 'Bangalore', 'HTML/CSS', 'JavaScript'),
(8, 1, 'Frontend Trainee', '₹3–5 LPA', 'Chennai', 'UI Design', 'React'),
(8, 2, 'Full Stack Developer', '₹5–12 LPA', 'Bangalore', 'JS', 'React'),
(8, 2, 'MERN Developer', '₹6–11 LPA', 'Hyderabad', 'MERN', 'APIs'),
(8, 3, 'Senior Full Stack Developer', '₹12–30 LPA', 'Bangalore', 'Full Stack', 'Architecture'),
(8, 3, 'Tech Lead', '₹20–40 LPA', 'Pune', 'Leadership', 'Architecture'),
(8, 4, 'Full Stack Trainer', '₹5–15 LPA', 'Chennai', 'Web Dev', 'Teaching'),
(8, 4, 'Web Instructor', '₹6–16 LPA', 'Pune', 'Web Apps', 'Teaching');

-- ---------------------------------------------------------
-- DOMAIN 9: Front-End Developer
-- ---------------------------------------------------------
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(9, 1, 'Frontend Intern', '₹3–6 LPA', 'Bangalore', 'HTML/CSS', 'JavaScript'),
(9, 1, 'Web Designer', '₹4–6 LPA', 'Pune', 'CSS', 'UX'),
(9, 2, 'Front-End Developer', '₹5–10 LPA', 'Bangalore', 'JS', 'React'),
(9, 2, 'UI Developer', '₹5–9 LPA', 'Chennai', 'UI', 'UX'),
(9, 3, 'Senior Front-End Developer', '₹12–28 LPA', 'Bangalore', 'Frontend', 'Architecture'),
(9, 3, 'UX Engineer', '₹10–25 LPA', 'Hyderabad', 'UX', 'UI'),
(9, 4, 'Frontend Trainer', '₹5–12 LPA', 'Chennai', 'HTML/CSS', 'Teaching'),
(9, 4, 'React Instructor', '₹6–14 LPA', 'Bangalore', 'React', 'Training');

-- ---------------------------------------------------------
-- RE-ADDING DOMAINS 1, 2, 10 FOR COMPLETENESS (To prevent gaps)
-- ---------------------------------------------------------
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(1, 2, 'AI Engineer', '₹6–12 LPA', 'Bangalore', 'ML', 'DL'),
(2, 2, 'Data Scientist', '₹6–15 LPA', 'Bangalore', 'Python', 'Stats'),
(10, 2, 'Backend Developer', '₹5–12 LPA', 'Bangalore', 'Node.js', 'SQL');
USE skill_gap_system;

-- Add the skill columns if they don't exist
ALTER TABLE career_outcomes 
ADD COLUMN IF NOT EXISTS major_skill VARCHAR(255),
ADD COLUMN IF NOT EXISTS strong_skill VARCHAR(255);
USE skill_gap_system;
TRUNCATE TABLE career_outcomes;

-- ---------------------------------------------------------
-- DOMAIN 1: AI Engineer
-- ---------------------------------------------------------
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(1, 1, 'AI Intern', '₹15k-50k/mo', 'Bangalore, Hyderabad', 'Python, AI basics', 'Machine Learning basics'),
(1, 1, 'Junior Python Developer', '₹3–5 LPA', 'Chennai, Hyderabad', 'Python programming', 'API development'),
(1, 2, 'Junior AI Engineer', '₹6–12 LPA', 'Bangalore, Hyderabad', 'Python', 'Machine Learning'),
(1, 2, 'ML Engineer Trainee', '₹5–10 LPA', 'Pune, Chennai', 'ML Algorithms', 'Model Training'),
(1, 3, 'AI Engineer', '₹12–25 LPA', 'Bangalore, Hyderabad', 'AI Models', 'Deep Learning'),
(1, 3, 'AI Solution Architect', '₹18–35 LPA', 'Bangalore, Mumbai', 'AI Systems', 'Architecture'),
(1, 4, 'AI Trainer', '₹6–15 LPA', 'Chennai, Bangalore', 'AI Concepts', 'Teaching'),
(1, 4, 'AI Curriculum Developer', '₹8–20 LPA', 'Delhi', 'AI Design', 'Content Development');

-- ---------------------------------------------------------
-- DOMAIN 2: Data Scientist
-- ---------------------------------------------------------
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(2, 1, 'Data Science Intern', '₹3–6 LPA', 'Bangalore, Hyderabad', 'Python', 'Statistics'),
(2, 1, 'ML Data Associate', '₹4–7 LPA', 'Bangalore, Chennai', 'ML Basics', 'Data Cleaning'),
(2, 2, 'Junior Data Scientist', '₹6–10 LPA', 'Bangalore, Hyderabad', 'Machine Learning', 'Predictive Modeling'),
(2, 2, 'Business Intelligence Analyst', '₹5–9 LPA', 'Chennai, Bangalore', 'Data Mining', 'Power BI / Tableau'),
(2, 3, 'Data Scientist', '₹12–30 LPA', 'Bangalore, Hyderabad', 'Machine Learning', 'Deep Learning'),
(2, 3, 'Lead Data Scientist', '₹20–40 LPA', 'Hyderabad', 'AI Models', 'Leadership'),
(2, 4, 'Data Science Trainer', '₹6–15 LPA', 'Chennai, Bangalore', 'Data Science Concepts', 'Teaching'),
(2, 4, 'Data Science Curriculum Developer', '₹8–20 LPA', 'Bangalore', 'Course Design', 'Content Development');

-- ---------------------------------------------------------
-- DOMAIN 3: Machine Learning Engineer
-- ---------------------------------------------------------
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(3, 1, 'ML Intern', '₹3–6 LPA', 'Bangalore, Hyderabad', 'Python', 'ML Basics'),
(3, 1, 'Research Assistant (ML)', '₹4–8 LPA', 'Delhi, Chennai', 'ML Models', 'Deep Learning'),
(3, 2, 'Junior ML Engineer', '₹6–12 LPA', 'Bangalore', 'ML Algorithms', 'Model Optimization'),
(3, 2, 'AI Developer', '₹6–12 LPA', 'Bangalore', 'Deep Learning', 'PyTorch'),
(3, 3, 'ML Engineer', '₹12–28 LPA', 'Bangalore', 'ML Systems', 'Deep Learning'),
(3, 3, 'Senior ML Engineer', '₹18–40 LPA', 'Hyderabad', 'Model Deployment', 'MLOps'),
(3, 4, 'ML Trainer', '₹6–15 LPA', 'Chennai', 'ML Concepts', 'Teaching'),
(3, 4, 'ML Curriculum Developer', '₹8–20 LPA', 'Bangalore', 'ML Design', 'Content Creation');

-- ---------------------------------------------------------
-- DOMAIN 4: Data Analyst
-- ---------------------------------------------------------
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(4, 1, 'Data Analyst Intern', '₹3–6 LPA', 'Bangalore', 'Excel', 'Data Cleaning'),
(4, 1, 'BI Intern', '₹3–5 LPA', 'Mumbai', 'Visualization', 'Power BI'),
(4, 2, 'Data Analyst', '₹4–8 LPA', 'Bangalore', 'SQL', 'Visualization'),
(4, 2, 'BI Analyst', '₹5–9 LPA', 'Mumbai', 'Data Mining', 'Power BI'),
(4, 3, 'Senior Data Analyst', '₹10–18 LPA', 'Bangalore', 'Analytics', 'SQL'),
(4, 3, 'Analytics Manager', '₹20–35 LPA', 'Mumbai', 'Data Strategy', 'Leadership'),
(4, 4, 'Data Analytics Trainer', '₹5–12 LPA', 'Chennai', 'Analytics', 'Teaching'),
(4, 4, 'Analytics Curriculum Developer', '₹8–20 LPA', 'Bangalore', 'Course Design', 'Content Development');

-- ---------------------------------------------------------
-- DOMAIN 5: Big Data Engineer
-- ---------------------------------------------------------
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(5, 1, 'Big Data Intern', '₹3–6 LPA', 'Bangalore', 'Hadoop', 'Data Processing'),
(5, 1, 'Spark Intern', '₹4–7 LPA', 'India', 'Apache Spark', 'Big Data Tools'),
(5, 2, 'Junior Big Data Engineer', '₹6–12 LPA', 'Bangalore', 'Hadoop', 'Spark'),
(5, 2, 'Cloud Data Engineer', '₹6–11 LPA', 'India', 'AWS', 'Data Storage'),
(5, 3, 'Big Data Engineer', '₹12–30 LPA', 'Bangalore', 'Hadoop', 'Distributed Systems'),
(5, 3, 'Data Engineering Manager', '₹30–60 LPA', 'India', 'Data Strategy', 'Leadership'),
(5, 4, 'Big Data Trainer', '₹6–15 LPA', 'India', 'Hadoop', 'Teaching'),
(5, 4, 'Big Data Curriculum Developer', '₹8–20 LPA', 'India', 'Course Design', 'Content Development');

-- ---------------------------------------------------------
-- DOMAIN 6: NLP Engineer
-- ---------------------------------------------------------
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(6, 1, 'NLP Intern', '₹3–6 LPA', 'Bangalore, Hyderabad', 'Python', 'Text Processing'),
(6, 1, 'Python NLP Developer', '₹5–9 LPA', 'Hyderabad', 'Python', 'Transformers'),
(6, 2, 'Junior NLP Engineer', '₹6–12 LPA', 'Bangalore', 'NLP', 'BERT'),
(6, 2, 'Chatbot Developer', '₹5–10 LPA', 'Chennai', 'NLP', 'Conversational AI'),
(6, 3, 'NLP Engineer', '₹12–28 LPA', 'Bangalore', 'NLP Systems', 'Transformers'),
(6, 3, 'Senior NLP Engineer', '₹18–40 LPA', 'Hyderabad', 'Deep Learning', 'NLP Models'),
(6, 4, 'NLP Trainer', '₹6–15 LPA', 'Chennai', 'NLP', 'Teaching'),
(6, 4, 'NLP Curriculum Developer', '₹8–20 LPA', 'Bangalore', 'Course Design', 'Content Development');

-- ---------------------------------------------------------
-- DOMAIN 7: Computer Vision Engineer
-- ---------------------------------------------------------
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(7, 1, 'CV Intern', '₹3–6 LPA', 'Bangalore', 'OpenCV', 'Image Processing'),
(7, 1, 'OpenCV Developer', '₹5–9 LPA', 'Pune', 'OpenCV', 'Object Detection'),
(7, 2, 'Junior CV Engineer', '₹6–12 LPA', 'Bangalore', 'Computer Vision', 'CNN'),
(7, 2, 'Vision Developer', '₹6–10 LPA', 'Hyderabad', 'Image Processing', 'DL'),
(7, 3, 'Computer Vision Engineer', '₹12–30 LPA', 'Bangalore', 'Vision Systems', 'CNN'),
(7, 3, 'Vision Architect', '₹20–45 LPA', 'Mumbai', 'Vision Design', 'AI Systems'),
(7, 4, 'Computer Vision Trainer', '₹6–15 LPA', 'Chennai', 'CV Concepts', 'Teaching'),
(7, 4, 'CV Curriculum Developer', '₹8–20 LPA', 'Bangalore', 'Course Design', 'Content Development');

-- ---------------------------------------------------------
-- DOMAIN 8: Full Stack Developer
-- ---------------------------------------------------------
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(8, 1, 'Web Development Intern', '₹3–6 LPA', 'Bangalore', 'HTML/CSS', 'JavaScript'),
(8, 1, 'Junior Web Developer', '₹5–8 LPA', 'Bangalore', 'Web Basics', 'Full Stack'),
(8, 2, 'Full Stack Developer', '₹5–12 LPA', 'Bangalore', 'JS', 'React'),
(8, 2, 'Node.js Developer', '₹5–10 LPA', 'Bangalore', 'Node.js', 'REST API'),
(8, 3, 'Senior Full Stack Developer', '₹12–30 LPA', 'Bangalore', 'Full Stack', 'Architecture'),
(8, 3, 'Tech Lead', '₹20–40 LPA', 'Pune', 'Leadership', 'Architecture'),
(8, 4, 'Full Stack Trainer', '₹5–15 LPA', 'Chennai', 'Web Dev', 'Teaching'),
(8, 4, 'Web Instructor', '₹6–16 LPA', 'Pune', 'Web Apps', 'Teaching');

-- ---------------------------------------------------------
-- DOMAIN 9: Front-End Developer
-- ---------------------------------------------------------
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(9, 1, 'Frontend Intern', '₹3–6 LPA', 'Bangalore', 'HTML/CSS', 'JavaScript'),
(9, 1, 'React Intern', '₹4–7 LPA', 'Hyderabad', 'React', 'JS'),
(9, 2, 'Front-End Developer', '₹5–10 LPA', 'Bangalore', 'JS', 'React'),
(9, 2, 'UI Developer', '₹5–9 LPA', 'Chennai', 'UI', 'UX'),
(9, 3, 'Senior Front-End Developer', '₹12–28 LPA', 'Bangalore', 'Frontend', 'Architecture'),
(9, 3, 'UI Architect', '₹18–35 LPA', 'Mumbai', 'UI Systems', 'Design'),
(9, 4, 'Frontend Trainer', '₹5–12 LPA', 'Chennai', 'HTML/CSS', 'Teaching'),
(9, 4, 'React Instructor', '₹6–14 LPA', 'Bangalore', 'React', 'Training');

-- ---------------------------------------------------------
-- DOMAIN 10: Back-End Developer
-- ---------------------------------------------------------
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(10, 1, 'Backend Intern', '₹3–6 LPA', 'Bangalore', 'Python', 'APIs'),
(10, 1, 'Java Intern', '₹3–5 LPA', 'Chennai', 'Java', 'Spring'),
(10, 2, 'Backend Developer', '₹5–12 LPA', 'Bangalore', 'Backend', 'APIs'),
(10, 2, 'Node.js Developer', '₹6–11 LPA', 'Hyderabad', 'Node.js', 'Express'),
(10, 3, 'Senior Backend Developer', '₹12–30 LPA', 'Bangalore', 'Backend Systems', 'Architecture'),
(10, 3, 'System Architect', '₹20–45 LPA', 'Mumbai', 'System Design', 'Cloud'),
(10, 4, 'Backend Trainer', '₹6–15 LPA', 'Chennai', 'Backend', 'Teaching'),
(10, 4, 'Java Instructor', '₹6–14 LPA', 'Bangalore', 'Java', 'Training');
USE skill_gap_system;

-- 1. View Skills linked to Domains
SELECT 
    d.domain_name, 
    r.subdomain_name AS skill_tool
FROM relevant_subdomains r
JOIN domains d ON r.domain_id = d.domain_id
ORDER BY d.domain_name;

-- 2. View Questions linked to Domains
SELECT 
    d.domain_name, 
    q.question_text, 
    q.question_type, 
    q.correct_answer 
FROM questions q
JOIN domains d ON q.domain_id = d.domain_id
ORDER BY d.domain_id;

-- 3. View Courses linked to Domains and User Types
SELECT 
    d.domain_name, 
    u.user_type_name AS target_audience, 
    c.course_name, 
    c.platform, 
    c.skills_covered 
FROM courses c
JOIN domains d ON c.domain_id = d.domain_id
JOIN user_types u ON c.user_type_id = u.user_type_id
ORDER BY d.domain_name, u.user_type_id;

-- 4. View Career Outcomes (Full Report)
SELECT 
    d.domain_name, 
    u.user_type_name AS experience_level, 
    co.job_role, 
    co.salary_range, 
    co.hiring_locations,
    co.major_skill,
    co.strong_skill
FROM career_outcomes co
JOIN domains d ON co.domain_id = d.domain_id
JOIN user_types u ON co.user_type_id = u.user_type_id
ORDER BY d.domain_id, u.user_type_id;

USE skill_gap_system;

-- 1. CLEAN THE TABLE FIRST (To remove old single entries)
TRUNCATE TABLE career_outcomes;

-- =========================================================
-- DOMAIN 1: AI ENGINEER
-- =========================================================
-- 1. Student
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(1, 1, 'AI Intern', '₹3–6 LPA', 'Bangalore, Hyderabad, Chennai', 'Python Programming', 'Machine Learning Basics'),
(1, 1, 'Machine Learning Intern', '₹4–7 LPA', 'Pune, Hyderabad, Bangalore', 'Machine Learning', 'Data Modeling'),
(1, 1, 'Data Science Intern', '₹3–6 LPA', 'Bangalore, Mumbai, Delhi', 'Data Analysis', 'Statistics'),
(1, 1, 'AI Research Assistant', '₹4–8 LPA', 'Chennai, Delhi, Bangalore', 'Deep Learning', 'Neural Networks'),
(1, 1, 'Junior Python Developer', '₹5–9 LPA', 'Bangalore, Hyderabad, Pune', 'Python', 'TensorFlow / PyTorch');

-- 2. Fresher
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(1, 2, 'Junior AI Engineer', '₹6–12 LPA', 'Bangalore, Hyderabad', 'Python', 'Machine Learning'),
(1, 2, 'ML Engineer Trainee', '₹5–10 LPA', 'Pune, Chennai', 'ML Algorithms', 'Model Training'),
(1, 2, 'Data Analyst (AI Team)', '₹4–8 LPA', 'Mumbai, Bangalore', 'Data Analysis', 'Statistics'),
(1, 2, 'AI Developer', '₹6–11 LPA', 'Hyderabad, Chennai', 'Deep Learning', 'TensorFlow'),
(1, 2, 'Python AI Developer', '₹5–9 LPA', 'Bangalore, Pune', 'Python', 'PyTorch');

-- 3. IT Employee
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(1, 3, 'AI Engineer', '₹12–25 LPA', 'Bangalore, Hyderabad', 'AI Models', 'Deep Learning'),
(1, 3, 'ML Engineer', '₹10–22 LPA', 'Pune, Chennai', 'ML', 'NLP'),
(1, 3, 'AI Solution Architect', '₹18–35 LPA', 'Bangalore, Mumbai', 'AI Systems', 'Architecture'),
(1, 3, 'AI Product Engineer', '₹14–28 LPA', 'Hyderabad, Delhi', 'AI Deployment', 'MLOps'),
(1, 3, 'AI Consultant', '₹15–30 LPA', 'Bangalore', 'AI Strategy', 'Data Modeling');

-- 4. Trainer
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(1, 4, 'AI Trainer', '₹6–15 LPA', 'Chennai, Bangalore', 'AI Concepts', 'Teaching'),
(1, 4, 'ML Instructor', '₹7–18 LPA', 'Hyderabad', 'ML', 'Model Building'),
(1, 4, 'AI Workshop Trainer', '₹5–12 LPA', 'Pune', 'AI Tools', 'Practical Training'),
(1, 4, 'Python AI Trainer', '₹6–14 LPA', 'Bangalore', 'Python', 'ML'),
(1, 4, 'AI Curriculum Developer', '₹8–20 LPA', 'Delhi', 'AI Design', 'Content Development');

-- =========================================================
-- DOMAIN 2: DATA SCIENTIST
-- =========================================================
-- 1. Student
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(2, 1, 'Data Science Intern', '₹3–6 LPA', 'Bangalore, Hyderabad', 'Python', 'Statistics'),
(2, 1, 'Junior Data Analyst', '₹4–7 LPA', 'Chennai, Mumbai', 'Data Analysis', 'Excel / SQL'),
(2, 1, 'Research Assistant (Data Science)', '₹4–8 LPA', 'Delhi, Bangalore', 'Data Processing', 'ML Basics'),
(2, 1, 'Business Intelligence Intern', '₹3–6 LPA', 'Pune, Hyderabad', 'Data Visualization', 'Power BI'),
(2, 1, 'ML Data Associate', '₹4–7 LPA', 'Bangalore, Chennai', 'ML Basics', 'Data Cleaning');

-- 2. Fresher
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(2, 2, 'Junior Data Scientist', '₹6–10 LPA', 'Bangalore, Hyderabad', 'Machine Learning', 'Predictive Modeling'),
(2, 2, 'Data Analyst', '₹4–8 LPA', 'Mumbai, Pune', 'SQL', 'Data Visualization'),
(2, 2, 'Business Intelligence Analyst', '₹5–9 LPA', 'Chennai, Bangalore', 'Data Mining', 'Power BI / Tableau'),
(2, 2, 'ML Associate', '₹5–9 LPA', 'Hyderabad, Pune', 'ML Algorithms', 'Python'),
(2, 2, 'Research Analyst', '₹4–7 LPA', 'Delhi, Chennai', 'Data Processing', 'Reporting');

-- 3. IT Employee
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(2, 3, 'Data Scientist', '₹12–30 LPA', 'Bangalore, Hyderabad', 'Machine Learning', 'Deep Learning'),
(2, 3, 'Senior Data Analyst', '₹10–18 LPA', 'Mumbai, Pune', 'Data Analysis', 'SQL Optimization'),
(2, 3, 'Lead Data Scientist', '₹20–40 LPA', 'Bangalore, Chennai', 'AI Models', 'Leadership'),
(2, 3, 'Data Science Manager', '₹25–50 LPA', 'Hyderabad, Delhi', 'Data Strategy', 'Team Management'),
(2, 3, 'Data Consultant', '₹15–35 LPA', 'Bangalore, Mumbai', 'Analytics', 'Business Intelligence');

-- 4. Trainer
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(2, 4, 'Data Science Trainer', '₹6–15 LPA', 'Chennai, Bangalore', 'Data Science Concepts', 'Teaching'),
(2, 4, 'Machine Learning Instructor', '₹7–18 LPA', 'Hyderabad, Pune', 'ML Models', 'Practical Training'),
(2, 4, 'Data Analytics Trainer', '₹5–12 LPA', 'Bangalore, Delhi', 'Data Analysis', 'Visualization Tools'),
(2, 4, 'Python Data Trainer', '₹6–14 LPA', 'Chennai, Hyderabad', 'Python', 'ML Applications'),
(2, 4, 'Data Science Curriculum Developer', '₹8–20 LPA', 'Bangalore', 'Course Design', 'Content Development');

-- =========================================================
-- DOMAIN 3: MACHINE LEARNING ENGINEER
-- =========================================================
-- 1. Student
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(3, 1, 'ML Intern', '₹3–6 LPA', 'Bangalore, Hyderabad', 'Python', 'ML Basics'),
(3, 1, 'AI/ML Trainee', '₹4–7 LPA', 'Chennai, Pune', 'ML Algorithms', 'Model Training'),
(3, 1, 'Data Analyst (ML Team)', '₹4–7 LPA', 'Mumbai, Bangalore', 'Data Analysis', 'Statistics'),
(3, 1, 'Research Assistant (ML)', '₹4–8 LPA', 'Delhi, Chennai', 'ML Models', 'Deep Learning'),
(3, 1, 'Python Developer (ML)', '₹5–9 LPA', 'Bangalore', 'Python', 'TensorFlow');

-- 2. Fresher
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(3, 2, 'Junior ML Engineer', '₹6–12 LPA', 'Bangalore', 'ML Algorithms', 'Model Optimization'),
(3, 2, 'AI Engineer', '₹6–11 LPA', 'Hyderabad', 'ML', 'Neural Networks'),
(3, 2, 'ML Associate', '₹5–9 LPA', 'Pune', 'Data Modeling', 'Python'),
(3, 2, 'Data Scientist', '₹6–10 LPA', 'Chennai', 'ML', 'Statistics'),
(3, 2, 'AI Developer', '₹6–12 LPA', 'Bangalore', 'Deep Learning', 'PyTorch');

-- 3. IT Employee
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(3, 3, 'ML Engineer', '₹12–28 LPA', 'Bangalore', 'ML Systems', 'Deep Learning'),
(3, 3, 'Senior ML Engineer', '₹18–40 LPA', 'Hyderabad', 'Model Deployment', 'MLOps'),
(3, 3, 'AI Architect', '₹20–45 LPA', 'Mumbai', 'AI Design', 'Architecture'),
(3, 3, 'ML Consultant', '₹15–30 LPA', 'Delhi', 'ML Strategy', 'Analytics'),
(3, 3, 'Lead AI Engineer', '₹25–50 LPA', 'Bangalore', 'AI Systems', 'Leadership');

-- 4. Trainer
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(3, 4, 'ML Trainer', '₹6–15 LPA', 'Chennai', 'ML Concepts', 'Teaching'),
(3, 4, 'AI Instructor', '₹7–18 LPA', 'Hyderabad', 'ML Models', 'Practical Training'),
(3, 4, 'Python ML Trainer', '₹6–14 LPA', 'Bangalore', 'Python', 'ML Libraries'),
(3, 4, 'AI Workshop Trainer', '₹5–12 LPA', 'Pune', 'AI Tools', 'Hands-on Training'),
(3, 4, 'ML Curriculum Developer', '₹8–20 LPA', 'Bangalore', 'ML Design', 'Content Creation');

-- =========================================================
-- DOMAIN 4: DATA ANALYST
-- =========================================================
-- 1. Student
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(4, 1, 'Data Analyst Intern', '₹3–6 LPA', 'Bangalore', 'Excel', 'Data Cleaning'),
(4, 1, 'BI Intern', '₹3–5 LPA', 'Mumbai', 'Visualization', 'Power BI'),
(4, 1, 'Reporting Analyst', '₹4–7 LPA', 'Chennai', 'Data Reporting', 'SQL'),
(4, 1, 'Business Analyst Intern', '₹4–6 LPA', 'Pune', 'Data Analysis', 'Dashboard'),
(4, 1, 'Data Assistant', '₹3–5 LPA', 'Hyderabad', 'Data Entry', 'Data Processing');

-- 2. Fresher
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(4, 2, 'Data Analyst', '₹4–8 LPA', 'Bangalore', 'SQL', 'Visualization'),
(4, 2, 'BI Analyst', '₹5–9 LPA', 'Mumbai', 'Data Mining', 'Power BI'),
(4, 2, 'Reporting Analyst', '₹4–7 LPA', 'Chennai', 'Excel', 'Reporting'),
(4, 2, 'Junior Business Analyst', '₹5–8 LPA', 'Pune', 'Data Analysis', 'Requirements Analysis'),
(4, 2, 'Data Consultant', '₹5–9 LPA', 'Hyderabad', 'Analytics', 'Tableau');

-- 3. IT Employee
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(4, 3, 'Senior Data Analyst', '₹10–18 LPA', 'Bangalore', 'Analytics', 'SQL'),
(4, 3, 'BI Developer', '₹12–20 LPA', 'Hyderabad', 'BI Tools', 'Dashboard'),
(4, 3, 'Analytics Manager', '₹20–35 LPA', 'Mumbai', 'Data Strategy', 'Leadership'),
(4, 3, 'Data Consultant', '₹15–30 LPA', 'Delhi', 'Analytics', 'Business Intelligence'),
(4, 3, 'Lead Analyst', '₹18–32 LPA', 'Bangalore', 'Data Modeling', 'Decision Making');

-- 4. Trainer
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(4, 4, 'Data Analytics Trainer', '₹5–12 LPA', 'Chennai', 'Analytics', 'Teaching'),
(4, 4, 'Excel Trainer', '₹4–10 LPA', 'Bangalore', 'Excel', 'Reporting'),
(4, 4, 'SQL Instructor', '₹6–14 LPA', 'Hyderabad', 'SQL', 'Database'),
(4, 4, 'BI Tools Trainer', '₹6–15 LPA', 'Pune', 'Power BI', 'Visualization'),
(4, 4, 'Analytics Curriculum Developer', '₹8–20 LPA', 'Bangalore', 'Course Design', 'Content Development');

-- =========================================================
-- DOMAIN 5: BIG DATA ENGINEER
-- =========================================================
-- 1. Student
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(5, 1, 'Big Data Intern', '₹3–6 LPA', 'Bangalore', 'Hadoop', 'Data Processing'),
(5, 1, 'Data Engineering Intern', '₹4–7 LPA', 'Hyderabad', 'Python', 'ETL'),
(5, 1, 'Database Assistant', '₹3–5 LPA', 'Pune', 'SQL', 'Data Storage'),
(5, 1, 'Spark Intern', '₹4–7 LPA', 'Chennai', 'Apache Spark', 'Big Data Tools'),
(5, 1, 'Cloud Data Intern', '₹4–6 LPA', 'Mumbai', 'Cloud Basics', 'AWS');

-- 2. Fresher
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(5, 2, 'Junior Big Data Engineer', '₹6–12 LPA', 'Bangalore', 'Hadoop', 'Spark'),
(5, 2, 'Data Engineer', '₹6–10 LPA', 'Hyderabad', 'ETL', 'Data Pipeline'),
(5, 2, 'Big Data Developer', '₹7–12 LPA', 'Chennai', 'Big Data Tools', 'Python'),
(5, 2, 'Cloud Data Engineer', '₹6–11 LPA', 'Pune', 'AWS', 'Data Storage'),
(5, 2, 'Database Engineer', '₹5–9 LPA', 'Mumbai', 'SQL', 'Optimization');

-- 3. IT Employee
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(5, 3, 'Big Data Engineer', '₹12–30 LPA', 'Bangalore', 'Hadoop', 'Distributed Systems'),
(5, 3, 'Senior Data Engineer', '₹18–40 LPA', 'Hyderabad', 'Data Pipeline', 'Architecture'),
(5, 3, 'Data Architect', '₹25–50 LPA', 'Mumbai', 'Data Systems', 'Design'),
(5, 3, 'Cloud Data Architect', '₹20–45 LPA', 'Pune', 'Cloud', 'Big Data'),
(5, 3, 'Data Engineering Manager', '₹30–60 LPA', 'Delhi', 'Data Strategy', 'Leadership');

-- 4. Trainer
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(5, 4, 'Big Data Trainer', '₹6–15 LPA', 'Chennai', 'Hadoop', 'Teaching'),
(5, 4, 'Data Engineering Instructor', '₹7–18 LPA', 'Hyderabad', 'ETL', 'Practical Training'),
(5, 4, 'Spark Trainer', '₹6–14 LPA', 'Pune', 'Apache Spark', 'Data Processing'),
(5, 4, 'Cloud Data Trainer', '₹6–16 LPA', 'Bangalore', 'AWS', 'Big Data'),
(5, 4, 'Big Data Curriculum Developer', '₹8–20 LPA', 'Mumbai', 'Course Design', 'Content Development');

-- =========================================================
-- DOMAIN 6: NLP ENGINEER
-- =========================================================
-- 1. Student
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(6, 1, 'NLP Intern', '₹3–6 LPA', 'Bangalore, Hyderabad', 'Python', 'Text Processing'),
(6, 1, 'AI Chatbot Intern', '₹3–5 LPA', 'Chennai, Pune', 'NLP Basics', 'Dialog Flow'),
(6, 1, 'Text Mining Intern', '₹4–6 LPA', 'Bangalore', 'NLP', 'Data Cleaning'),
(6, 1, 'Research Assistant (NLP)', '₹4–8 LPA', 'Delhi', 'NLP Models', 'Deep Learning'),
(6, 1, 'Python NLP Developer', '₹5–9 LPA', 'Hyderabad', 'Python', 'Transformers');

-- 2. Fresher
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(6, 2, 'Junior NLP Engineer', '₹6–12 LPA', 'Bangalore', 'NLP', 'BERT'),
(6, 2, 'Chatbot Developer', '₹5–10 LPA', 'Chennai', 'NLP', 'Conversational AI'),
(6, 2, 'Text Analytics Engineer', '₹6–11 LPA', 'Pune', 'Text Analysis', 'ML'),
(6, 2, 'AI Developer', '₹6–12 LPA', 'Hyderabad', 'Deep Learning', 'NLP'),
(6, 2, 'ML NLP Associate', '₹5–9 LPA', 'Bangalore', 'ML', 'NLP');

-- 3. IT Employee
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(6, 3, 'NLP Engineer', '₹12–28 LPA', 'Bangalore', 'NLP Systems', 'Transformers'),
(6, 3, 'Senior NLP Engineer', '₹18–40 LPA', 'Hyderabad', 'Deep Learning', 'NLP Models'),
(6, 3, 'Conversational AI Engineer', '₹15–30 LPA', 'Pune', 'Chatbot Systems', 'Dialog Models'),
(6, 3, 'AI Architect', '₹20–45 LPA', 'Mumbai', 'AI Design', 'Architecture'),
(6, 3, 'NLP Consultant', '₹15–30 LPA', 'Delhi', 'NLP Strategy', 'Analytics');

-- 4. Trainer
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(6, 4, 'NLP Trainer', '₹6–15 LPA', 'Chennai', 'NLP', 'Teaching'),
(6, 4, 'AI Instructor', '₹7–18 LPA', 'Bangalore', 'AI Concepts', 'Training'),
(6, 4, 'Chatbot Trainer', '₹5–12 LPA', 'Hyderabad', 'Chatbot Tools', 'Practical Training'),
(6, 4, 'Python NLP Trainer', '₹6–14 LPA', 'Pune', 'Python', 'NLP Libraries'),
(6, 4, 'NLP Curriculum Developer', '₹8–20 LPA', 'Bangalore', 'Course Design', 'Content Development');

-- =========================================================
-- DOMAIN 7: COMPUTER VISION ENGINEER
-- =========================================================
-- 1. Student
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(7, 1, 'CV Intern', '₹3–6 LPA', 'Bangalore', 'OpenCV', 'Image Processing'),
(7, 1, 'Image Processing Intern', '₹3–5 LPA', 'Chennai', 'Vision Basics', 'CNN'),
(7, 1, 'AI Vision Trainee', '₹4–7 LPA', 'Hyderabad', 'Python', 'Deep Learning'),
(7, 1, 'Research Assistant (CV)', '₹4–8 LPA', 'Delhi', 'Vision Models', 'Neural Networks'),
(7, 1, 'OpenCV Developer', '₹5–9 LPA', 'Pune', 'OpenCV', 'Object Detection');

-- 2. Fresher
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(7, 2, 'Junior CV Engineer', '₹6–12 LPA', 'Bangalore', 'Computer Vision', 'CNN'),
(7, 2, 'Vision Developer', '₹6–10 LPA', 'Hyderabad', 'Image Processing', 'DL'),
(7, 2, 'Image Processing Engineer', '₹5–9 LPA', 'Chennai', 'Vision Tools', 'OpenCV'),
(7, 2, 'AI Vision Developer', '₹6–12 LPA', 'Pune', 'Deep Learning', 'Vision Models'),
(7, 2, 'ML Vision Associate', '₹5–9 LPA', 'Bangalore', 'ML', 'Vision');

-- 3. IT Employee
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(7, 3, 'Computer Vision Engineer', '₹12–30 LPA', 'Bangalore', 'Vision Systems', 'CNN'),
(7, 3, 'Senior CV Engineer', '₹18–40 LPA', 'Hyderabad', 'DL Models', 'Architecture'),
(7, 3, 'Vision Architect', '₹20–45 LPA', 'Mumbai', 'Vision Design', 'AI Systems'),
(7, 3, 'Robotics Vision Engineer', '₹15–35 LPA', 'Pune', 'Vision', 'Robotics'),
(7, 3, 'Vision Consultant', '₹15–30 LPA', 'Delhi', 'Vision Analytics', 'AI');

-- 4. Trainer
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(7, 4, 'Computer Vision Trainer', '₹6–15 LPA', 'Chennai', 'CV Concepts', 'Teaching'),
(7, 4, 'OpenCV Trainer', '₹6–14 LPA', 'Bangalore', 'OpenCV', 'Training'),
(7, 4, 'Deep Learning Trainer', '₹7–18 LPA', 'Hyderabad', 'CNN', 'Practical Training'),
(7, 4, 'AI Vision Instructor', '₹6–16 LPA', 'Pune', 'AI Vision', 'Teaching'),
(7, 4, 'CV Curriculum Developer', '₹8–20 LPA', 'Bangalore', 'Course Design', 'Content Development');

-- =========================================================
-- DOMAIN 8: FULL STACK DEVELOPER
-- =========================================================
-- 1. Student
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(8, 1, 'Web Development Intern', '₹3–6 LPA', 'Bangalore', 'HTML/CSS', 'JavaScript'),
(8, 1, 'Frontend Trainee', '₹3–5 LPA', 'Chennai', 'UI Design', 'React'),
(8, 1, 'Backend Trainee', '₹4–6 LPA', 'Hyderabad', 'Node.js', 'APIs'),
(8, 1, 'MERN Intern', '₹4–7 LPA', 'Pune', 'MongoDB', 'Express'),
(8, 1, 'Junior Web Developer', '₹5–8 LPA', 'Bangalore', 'Web Basics', 'Full Stack');

-- 2. Fresher
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(8, 2, 'Full Stack Developer', '₹5–12 LPA', 'Bangalore', 'JS', 'React'),
(8, 2, 'MERN Developer', '₹6–11 LPA', 'Hyderabad', 'MERN', 'APIs'),
(8, 2, 'Web Developer', '₹5–9 LPA', 'Chennai', 'Web Apps', 'Databases'),
(8, 2, 'Software Developer', '₹6–12 LPA', 'Pune', 'Programming', 'Backend'),
(8, 2, 'Node.js Developer', '₹5–10 LPA', 'Bangalore', 'Node.js', 'REST API');

-- 3. IT Employee
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(8, 3, 'Senior Full Stack Developer', '₹12–30 LPA', 'Bangalore', 'Full Stack', 'Architecture'),
(8, 3, 'Software Engineer', '₹10–25 LPA', 'Hyderabad', 'System Design', 'Development'),
(8, 3, 'Web Architect', '₹18–35 LPA', 'Mumbai', 'Web Systems', 'Design'),
(8, 3, 'Tech Lead', '₹20–40 LPA', 'Pune', 'Leadership', 'Architecture'),
(8, 3, 'Solution Architect', '₹25–50 LPA', 'Bangalore', 'System Design', 'Cloud');

-- 4. Trainer
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(8, 4, 'Full Stack Trainer', '₹5–15 LPA', 'Chennai', 'Web Dev', 'Teaching'),
(8, 4, 'MERN Trainer', '₹6–14 LPA', 'Bangalore', 'MERN', 'Practical Training'),
(8, 4, 'JavaScript Trainer', '₹5–12 LPA', 'Hyderabad', 'JavaScript', 'Training'),
(8, 4, 'Web Instructor', '₹6–16 LPA', 'Pune', 'Web Apps', 'Teaching'),
(8, 4, 'Curriculum Developer', '₹8–20 LPA', 'Bangalore', 'Course Design', 'Content');

-- =========================================================
-- DOMAIN 9: FRONT-END DEVELOPER
-- =========================================================
-- 1. Student
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(9, 1, 'Frontend Intern', '₹3–6 LPA', 'Bangalore', 'HTML/CSS', 'JavaScript'),
(9, 1, 'UI Developer Intern', '₹3–5 LPA', 'Chennai', 'UI Design', 'React'),
(9, 1, 'Web Designer', '₹4–6 LPA', 'Pune', 'CSS', 'UX'),
(9, 1, 'React Intern', '₹4–7 LPA', 'Hyderabad', 'React', 'JS'),
(9, 1, 'HTML Developer', '₹3–5 LPA', 'Bangalore', 'HTML', 'CSS');

-- 2. Fresher
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(9, 2, 'Front-End Developer', '₹5–10 LPA', 'Bangalore', 'JS', 'React'),
(9, 2, 'React Developer', '₹6–11 LPA', 'Hyderabad', 'React', 'State Mgmt'),
(9, 2, 'UI Developer', '₹5–9 LPA', 'Chennai', 'UI', 'UX'),
(9, 2, 'Web Designer', '₹4–8 LPA', 'Pune', 'CSS', 'Responsive Design'),
(9, 2, 'JavaScript Developer', '₹5–9 LPA', 'Bangalore', 'JS', 'DOM');

-- 3. IT Employee
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(9, 3, 'Senior Front-End Developer', '₹12–28 LPA', 'Bangalore', 'Frontend', 'Architecture'),
(9, 3, 'UI Architect', '₹18–35 LPA', 'Mumbai', 'UI Systems', 'Design'),
(9, 3, 'UX Engineer', '₹10–25 LPA', 'Hyderabad', 'UX', 'UI'),
(9, 3, 'Web Lead', '₹15–30 LPA', 'Pune', 'Frontend', 'Leadership'),
(9, 3, 'Frontend Consultant', '₹15–28 LPA', 'Delhi', 'UI', 'Optimization');

-- 4. Trainer
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(9, 4, 'Frontend Trainer', '₹5–12 LPA', 'Chennai', 'HTML/CSS', 'Teaching'),
(9, 4, 'React Instructor', '₹6–14 LPA', 'Bangalore', 'React', 'Training'),
(9, 4, 'UI Trainer', '₹5–12 LPA', 'Hyderabad', 'UI', 'UX'),
(9, 4, 'Web Design Trainer', '₹4–10 LPA', 'Pune', 'Design', 'Tools'),
(9, 4, 'Curriculum Developer', '₹8–20 LPA', 'Bangalore', 'Course Design', 'Content');

-- =========================================================
-- DOMAIN 10: BACK-END DEVELOPER
-- =========================================================
-- 1. Student
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(10, 1, 'Backend Intern', '₹3–6 LPA', 'Bangalore', 'Python', 'APIs'),
(10, 1, 'API Developer Intern', '₹4–6 LPA', 'Hyderabad', 'REST API', 'Node.js'),
(10, 1, 'Java Intern', '₹3–5 LPA', 'Chennai', 'Java', 'Spring'),
(10, 1, 'Database Intern', '₹3–5 LPA', 'Pune', 'SQL', 'DB Design'),
(10, 1, 'Python Developer Intern', '₹4–7 LPA', 'Bangalore', 'Python', 'Django');

-- 2. Fresher
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(10, 2, 'Backend Developer', '₹5–12 LPA', 'Bangalore', 'Backend', 'APIs'),
(10, 2, 'Node.js Developer', '₹6–11 LPA', 'Hyderabad', 'Node.js', 'Express'),
(10, 2, 'Python Developer', '₹5–10 LPA', 'Chennai', 'Python', 'Django'),
(10, 2, 'Java Developer', '₹6–12 LPA', 'Pune', 'Java', 'Spring Boot'),
(10, 2, 'API Developer', '₹5–9 LPA', 'Bangalore', 'APIs', 'Microservices');

-- 3. IT Employee
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(10, 3, 'Senior Backend Developer', '₹12–30 LPA', 'Bangalore', 'Backend Systems', 'Architecture'),
(10, 3, 'Software Engineer', '₹10–25 LPA', 'Hyderabad', 'System Design', 'Development'),
(10, 3, 'System Architect', '₹20–45 LPA', 'Mumbai', 'System Design', 'Cloud'),
(10, 3, 'Cloud Backend Engineer', '₹15–35 LPA', 'Pune', 'Cloud', 'Microservices'),
(10, 3, 'Backend Lead', '₹18–40 LPA', 'Bangalore', 'Backend', 'Leadership');

-- 4. Trainer
INSERT INTO career_outcomes (domain_id, user_type_id, job_role, salary_range, hiring_locations, major_skill, strong_skill) VALUES
(10, 4, 'Backend Trainer', '₹6–15 LPA', 'Chennai', 'Backend', 'Teaching'),
(10, 4, 'Java Instructor', '₹6–14 LPA', 'Bangalore', 'Java', 'Training'),
(10, 4, 'Python Backend Trainer', '₹6–14 LPA', 'Hyderabad', 'Python', 'Django'),
(10, 4, 'API Trainer', '₹5–12 LPA', 'Pune', 'API', 'Development'),
(10, 4, 'Curriculum Developer', '₹8–20 LPA', 'Bangalore', 'Course Design', 'Content');
 
 
USE skill_gap_system;

-- 1. Re-create the table to match the new format
-- (Dropping table first to ensure schema matches the new columns)
DROP TABLE IF EXISTS questions;

CREATE TABLE questions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    domain_id INT,
    question_text TEXT,
    option_a VARCHAR(255),
    option_b VARCHAR(255),
    option_c VARCHAR(255),
    option_d VARCHAR(255),
    question_type VARCHAR(50),
    correct_answer VARCHAR(255)
);

-- =======================================================
-- 1. AI Engineer
-- =======================================================
INSERT INTO questions (domain_id, question_text, option_a, option_b, option_c, option_d, question_type, correct_answer) VALUES
(1, 'In deep learning frameworks like TensorFlow and PyTorch, what is the primary purpose of automatic differentiation?', 'To optimize data preprocessing', 'To automatically compute gradients for backpropagation', 'To reduce dataset size', 'To visualize neural network layers', 'MCQ', 'To automatically compute gradients for backpropagation'),
(1, 'In NLP-based Generative AI models, which technique is commonly used to convert text into numerical representations before training?', 'Principal Component Analysis', 'Tokenization and Embedding', 'Edge Detection', 'Histogram Equalization', 'MCQ', 'Tokenization and Embedding'),
(1, 'If a binary classification model predicts 90 samples correctly out of 120 total samples, what is the accuracy percentage?', NULL, NULL, NULL, NULL, 'NUMERIC', '75'),
(1, 'In a convolutional neural network, if you apply a 3x3 filter on a 32x32 image with stride = 1 and no padding, what will be the output feature map size?', NULL, NULL, NULL, NULL, 'NUMERIC', '30x30'),
(1, 'Are you comfortable building end-to-end AI solutions using Python (or R) with frameworks like TensorFlow, PyTorch, Scikit-learn, and OpenCV?', NULL, NULL, NULL, NULL, 'BOOLEAN', 'Yes');

-- =======================================================
-- 2. Data Scientist
-- =======================================================
INSERT INTO questions (domain_id, question_text, option_a, option_b, option_c, option_d, question_type, correct_answer) VALUES
(2, 'In statistical hypothesis testing, which metric is primarily used to decide whether to reject the null hypothesis?', 'Mean', 'Variance', 'p-value', 'Accuracy', 'MCQ', 'p-value'),
(2, 'In Python using Pandas, which function is typically used to handle missing values by replacing them with the column mean?', 'dropna()', 'fillna()', 'replace()', 'interpolate()', 'MCQ', 'fillna()'),
(2, 'A dataset has a mean of 50 and a standard deviation of 5. If a value is 60, what is its Z-score?', NULL, NULL, NULL, NULL, 'NUMERIC', '2'),
(2, 'A classification model predicted 80 true positives, 10 false positives, and 10 false negatives. What is the precision?', NULL, NULL, NULL, NULL, 'NUMERIC', '0.89'),
(2, 'Are you confident in performing statistical analysis, building ML models in Python or R, using Pandas and NumPy for data manipulation, and creating dashboards in Tableau or Power BI?', NULL, NULL, NULL, NULL, 'BOOLEAN', 'Yes');

-- =======================================================
-- 3. Machine Learning Engineer
-- =======================================================
INSERT INTO questions (domain_id, question_text, option_a, option_b, option_c, option_d, question_type, correct_answer) VALUES
(3, 'During feature engineering, why is feature scaling important for algorithms like Logistic Regression or SVM?', 'It reduces dataset size', 'It improves model interpretability only', 'It ensures faster convergence and better performance', 'It removes outliers automatically', 'MCQ', 'It ensures faster convergence and better performance'),
(3, 'What is the primary purpose of MLflow in a Machine Learning workflow?', 'To build neural networks', 'To track experiments, manage models, and support deployment', 'To clean datasets automatically', 'To replace TensorFlow and PyTorch', 'MCQ', 'To track experiments, manage models, and support deployment'),
(3, 'Actual = [3, 5, 7], Predicted = [2, 5, 8]. Calculate the Mean Squared Error (MSE).', NULL, NULL, NULL, NULL, 'NUMERIC', '0.67'),
(3, 'A fully connected neural network layer has 10 input neurons and 5 output neurons. How many trainable parameters does this layer have (including bias)?', NULL, NULL, NULL, NULL, 'NUMERIC', '55'),
(3, 'Have you independently built, versioned, and deployed a Machine Learning model in Python using TensorFlow or PyTorch?', NULL, NULL, NULL, NULL, 'BOOLEAN', 'Yes');

-- =======================================================
-- 4. Data Analyst
-- =======================================================
INSERT INTO questions (domain_id, question_text, option_a, option_b, option_c, option_d, question_type, correct_answer) VALUES
(4, 'In SQL, which query would you use to remove duplicate records while keeping only unique rows?', 'DELETE * FROM table_name', 'SELECT DISTINCT * FROM table_name', 'DROP DUPLICATES table_name', 'REMOVE UNIQUE table_name', 'MCQ', 'SELECT DISTINCT * FROM table_name'),
(4, 'In Power BI or Tableau, which feature is primarily used to create interactive dashboards where filtering one chart updates all related visuals?', 'Conditional Formatting', 'Drill-through', 'Data Blending', 'Cross-filtering / Slicers', 'MCQ', 'Cross-filtering / Slicers'),
(4, 'In Excel, if a column contains values: 10, 20, 30, 40. What will be the result of =AVERAGE(A1:A4)?', NULL, NULL, NULL, NULL, 'NUMERIC', '25'),
(4, 'A sales table contains 200 total records. 150 records have a non-null value in the Revenue column. What percentage of valid data?', NULL, NULL, NULL, NULL, 'NUMERIC', '75'),
(4, 'Have you cleaned raw datasets using SQL or Python, and built interactive dashboards in Power BI or Tableau?', NULL, NULL, NULL, NULL, 'BOOLEAN', 'Yes');

-- =======================================================
-- 5. Big Data Engineer
-- =======================================================
INSERT INTO questions (domain_id, question_text, option_a, option_b, option_c, option_d, question_type, correct_answer) VALUES
(5, 'In the Hadoop ecosystem, which component is responsible for managing distributed storage across multiple nodes?', 'YARN', 'HDFS', 'MapReduce', 'Kafka', 'MCQ', 'HDFS'),
(5, 'In a real-time data pipeline using Kafka and Spark Streaming, what is Kafka primarily responsible for?', 'Distributed data storage', 'Real-time data ingestion and message brokering', 'In-memory data processing', 'Resource allocation', 'MCQ', 'Real-time data ingestion and message brokering'),
(5, 'In Hadoop HDFS, if a file size is 256 MB and the block size is 128 MB, how many blocks will be created?', NULL, NULL, NULL, NULL, 'NUMERIC', '2'),
(5, 'If a Spark job processes 1 TB of data across 10 worker nodes equally, how much data (in GB) does each node process?', NULL, NULL, NULL, NULL, 'NUMERIC', '102.4'),
(5, 'Have you built and managed distributed data pipelines using Hadoop and Spark?', NULL, NULL, NULL, NULL, 'BOOLEAN', 'Yes');

-- =======================================================
-- 6. NLP Engineer
-- =======================================================
INSERT INTO questions (domain_id, question_text, option_a, option_b, option_c, option_d, question_type, correct_answer) VALUES
(6, 'In NLP preprocessing, which technique is used to reduce words to their root form while preserving meaning?', 'Lemmatization', 'Tokenization', 'Vectorization', 'Stopword Removal', 'MCQ', 'Lemmatization'),
(6, 'In Transformers, what is the main purpose of the attention mechanism in models like BERT?', 'To reduce dataset size', 'To assign importance to different words in a sentence', 'To remove stopwords', 'To convert text into audio', 'MCQ', 'To assign importance to different words in a sentence'),
(6, 'If a Transformer model has 12 attention heads and each produces a 64-dim output, what is the total dimension?', NULL, NULL, NULL, NULL, 'NUMERIC', '768'),
(6, 'If a sentence contains 120 words and 20 are stopwords removed, how many words remain?', NULL, NULL, NULL, NULL, 'NUMERIC', '100'),
(6, 'Have you built or implemented speech-related NLP applications such as speech-to-text systems?', NULL, NULL, NULL, NULL, 'BOOLEAN', 'Yes');

-- =======================================================
-- 7. Computer Vision Engineer
-- =======================================================
INSERT INTO questions (domain_id, question_text, option_a, option_b, option_c, option_d, question_type, correct_answer) VALUES
(7, 'In OpenCV using Python, which function is commonly used to convert a color image to grayscale?', 'cv2.resize()', 'cv2.filter2D()', 'cv2.threshold()', 'cv2.cvtColor()', 'MCQ', 'cv2.cvtColor()'),
(7, 'What makes YOLO (You Only Look Once) different from traditional object detection methods?', 'It detects objects using multiple passes', 'It performs object detection in a single forward pass', 'It only works for face detection', 'It does not use neural networks', 'MCQ', 'It performs object detection in a single forward pass'),
(7, 'An RGB image has a resolution of 256 x 256 pixels. How many total pixel values (3 channels) are present?', NULL, NULL, NULL, NULL, 'NUMERIC', '196608'),
(7, 'In a YOLO model, if an image is divided into a 13 x 13 grid, how many total grid cells predict objects?', NULL, NULL, NULL, NULL, 'NUMERIC', '169'),
(7, 'Have you built and trained object detection models using YOLO or TensorFlow Vision?', NULL, NULL, NULL, NULL, 'BOOLEAN', 'Yes');

-- =======================================================
-- 8. Full Stack Developer
-- =======================================================
INSERT INTO questions (domain_id, question_text, option_a, option_b, option_c, option_d, question_type, correct_answer) VALUES
(8, 'In React, what is the primary purpose of the useState hook?', 'To handle HTTP requests', 'To manage component state within functional components', 'To connect to the database', 'To deploy the application', 'MCQ', 'To manage component state within functional components'),
(8, 'In backend development using Node.js or Django, what is middleware primarily used for?', 'Styling frontend components', 'Managing database schema', 'Handling request and response processing before the route', 'Compiling JavaScript code', 'MCQ', 'Handling request and response processing before the route'),
(8, 'A backend API returns 250 records. If the frontend React app displays 25 records per page, how many pages?', NULL, NULL, NULL, NULL, 'NUMERIC', '10'),
(8, 'A Node.js server receives 120 requests. 90 return HTTP 200 and 30 return 404. Success percentage?', NULL, NULL, NULL, NULL, 'NUMERIC', '75'),
(8, 'Have you built and integrated a full-stack application where the frontend is developed using React?', NULL, NULL, NULL, NULL, 'BOOLEAN', 'Yes');

-- =======================================================
-- 9. Front-End Developer
-- =======================================================
INSERT INTO questions (domain_id, question_text, option_a, option_b, option_c, option_d, question_type, correct_answer) VALUES
(9, 'Which HTML element is used to include JavaScript code in a webpage?', '<js>', '<script>', '<javascript>', '<code>', 'MCQ', '<script>'),
(9, 'Which CSS layout system is primarily used for building responsive web layouts?', 'Tables', 'Flexbox', 'Inline styling', 'Frames', 'MCQ', 'Flexbox'),
(9, 'How many main layers exist in front-end development (HTML, CSS, JavaScript)?', NULL, NULL, NULL, NULL, 'NUMERIC', '3'),
(9, 'How many columns are defined in the standard Bootstrap grid system?', NULL, NULL, NULL, NULL, 'NUMERIC', '12'),
(9, 'Do you have experience building responsive user interfaces using HTML, CSS, and React/Angular?', NULL, NULL, NULL, NULL, 'BOOLEAN', 'Yes');

-- =======================================================
-- 10. Back-End Developer
-- =======================================================
INSERT INTO questions (domain_id, question_text, option_a, option_b, option_c, option_d, question_type, correct_answer) VALUES
(10, 'Which HTTP method is commonly used to retrieve data from a server?', 'POST', 'PUT', 'GET', 'DELETE', 'MCQ', 'GET'),
(10, 'Which framework is commonly used for backend development in Java?', 'React', 'Spring Boot', 'Angular', 'Bootstrap', 'MCQ', 'Spring Boot'),
(10, 'How many main HTTP methods are commonly used in REST APIs (GET, POST, PUT, DELETE)?', NULL, NULL, NULL, NULL, 'NUMERIC', '4'),
(10, 'How many layers exist in a typical backend architecture?', NULL, NULL, NULL, NULL, 'NUMERIC', '3'),
(10, 'Do you have experience developing backend applications using Java, Python, or Spring Boot?', NULL, NULL, NULL, NULL, 'BOOLEAN', 'Yes');