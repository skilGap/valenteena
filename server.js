const express = require('express');
const mysql = require('mysql2/promise');
const cors = require('cors');

const app = express();
const PORT = 3000;

app.use(cors());
app.use(express.json());

// ✅ 1. DATABASE CONNECTION
const db = mysql.createPool({
    host: 'localhost', 
    user: 'root', 
    password: 'Valen*1611', 
    database: 'skill_gap_system'
});

async function query(sql, params = []) {
    const [rows] = await db.execute(sql, params);
    return rows;
}

// ✅ 2. API ENDPOINTS
app.get('/api/usertypes', async (req, res) => {
    try {
        const sql = 'SELECT user_type_name, MIN(user_type_id) as user_type_id FROM user_types GROUP BY user_type_name';
        res.json(await query(sql));
    } catch (err) { res.status(500).json({ error: "DB Error" }); }
});

app.get('/api/domains', async (req, res) => {
    try { res.json(await query('SELECT * FROM domains')); } 
    catch (err) { res.status(500).json({ error: "DB Error" }); }
});

app.get('/api/questions/:id', async (req, res) => {
    try {
        const sql = 'SELECT * FROM questions WHERE domain_id = ? ORDER BY RAND() LIMIT 5';
        res.json(await query(sql, [req.params.id]));
    } catch (err) { res.status(500).json({ error: "DB Error" }); }
});

app.get('/api/roadmap', async (req, res) => {
    const { currentId, targetId, userTypeId, score } = req.query;
    const numericScore = parseInt(score);
    // If score < 4 suggest Current Domain. If score >= 4 suggest Target.
    const suggestedId = numericScore >= 4 ? targetId : currentId;

    try {
        const subdomains = await query('SELECT subdomain_name FROM relevant_subdomains WHERE domain_id = ?', [suggestedId]);
        const courses = await query('SELECT * FROM courses WHERE domain_id = ? AND user_type_id = ? LIMIT 5', [suggestedId, userTypeId]);
        const jobs = await query('SELECT job_role, salary_range, major_skill, strong_skill, hiring_locations FROM career_outcomes WHERE domain_id = ? AND user_type_id = ? LIMIT 5', [suggestedId, userTypeId]);

        res.json({
            analysis: numericScore >= 4 ? "🚀 Excellent foundation! Ready to bridge to your Target Domain." : "⚠️ Foundation gaps detected. Strengthen your current skills first.",
            subdomains, courses, jobs
        });
    } catch (err) { res.status(500).json({ error: "Internal Error" }); }
});

app.use(express.static(__dirname));
app.listen(PORT, () => console.log(`🚀 Server running on http://localhost:${PORT}`));