const express = require('express');
const mysql = require('mysql2');
const cors = require('cors');

const app = express();
app.use(cors());
app.use(express.json());

// 1. DATABASE CONNECTION
const db = mysql.createConnection({
    host: 'localhost',
    user: 'root',      // REPLACE with your MySQL User
    password: 'Valen*1611', // REPLACE with your MySQL Password
    database: 'skill_gap_system'
});

db.connect(err => {
    if (err) console.error('❌ DB Connection Error:', err);
    else console.log('✅ Connected to skill_gap_system');
});

// --- API ENDPOINTS ---

// 2. GET USER TYPES (Student, Fresher, etc.)
app.get('/api/usertypes', (req, res) => {
    db.query('SELECT * FROM user_types', (err, results) => {
        if (err) return res.status(500).json(err);
        res.json(results);
    });
});

// 3. GET DOMAINS (AI, Data Scientist, etc.)
app.get('/api/domains', (req, res) => {
    db.query('SELECT * FROM domains', (err, results) => {
        if (err) return res.status(500).json(err);
        res.json(results);
    });
});

// 4. GET QUESTIONS (By Domain ID)
app.get('/api/questions/:domainId', (req, res) => {
    const sql = 'SELECT * FROM questions WHERE domain_id = ? ORDER BY RAND() LIMIT 5'; // Random 5 questions
    db.query(sql, [req.params.domainId], (err, results) => {
        if (err) return res.status(500).json(err);
        res.json(results);
    });
});

// 5. GET RECOMMENDATIONS (Gap Analysis)
app.get('/api/roadmap', (req, res) => {
    const { targetDomainId, userTypeId, score } = req.query;

    // Logic: If Score >= 3 (out of 5), show "Advanced/Job" path. Else show "Learning" path.
    
    // Fetch Courses
    const courseSql = `SELECT * FROM courses WHERE domain_id = ? AND user_type_id = ?`;
    
    // Fetch Career Outcomes
    const careerSql = `SELECT * FROM career_outcomes WHERE domain_id = ? AND user_type_id = ?`;

    db.query(courseSql, [targetDomainId, userTypeId], (err, courses) => {
        if (err) return res.status(500).json(err);
        
        db.query(careerSql, [targetDomainId, userTypeId], (err, jobs) => {
            if (err) return res.status(500).json(err);

            res.json({
                courses: courses,
                jobs: jobs,
                analysis: score >= 3 ? "Strong Foundation (Short Path)" : "Needs Improvement (Long Path)"
            });
        });
    });
});

// 6. GENERAL CHAT (Hello, etc.) from chatbot_training table
app.get('/api/chat', (req, res) => {
    const msg = req.query.msg;
    db.query('SELECT answer FROM chatbot_training WHERE question LIKE ?', [`%${msg}%`], (err, results) => {
        if (results.length > 0) res.json({ reply: results[0].answer });
        else res.json({ reply: null });
    });
});

app.listen(3000, () => console.log("🚀 Server running on port 3000"));