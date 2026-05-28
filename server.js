const express = require('express');
const mysql = require('mysql2');
const path = require('path');

const app = express();
const port = 3000;

app.use(express.static(path.join(__dirname, 'public')));
app.use(express.json());

const db = mysql.createConnection({
    host: 'localhost',
    user: 'root',
    password: '2208', 
    database: 'studyflow_db'
});

db.connect((err) => {
    if (err) {
        console.error('Erro ao conectar ao banco de dados:', err);
        return;
    }
    console.log('Conectado ao banco de dados MySQL.');
});

app.get('/api/inicial', (req, res) => {
    db.query('SELECT * FROM pagina_inicial LIMIT 1', (err, results) => {
        if (err) return res.status(500).json({ error: err.message });
        res.json(results[0]);
    });
});

app.get('/api/equipe', (req, res) => {
    db.query('SELECT * FROM equipe', (err, results) => {
        if (err) return res.status(500).json({ error: err.message });
        res.json(results);
    });
});

app.get('/api/posts', (req, res) => {
    const categoria = req.query.categoria;
    
    if (categoria && categoria !== 'todos') {
        db.query('SELECT * FROM posts WHERE categoria = ?', [categoria], (err, results) => {
            if (err) return res.status(500).json({ error: err.message });
            res.json(results);
        });
    } else {
        db.query('SELECT * FROM posts', (err, results) => {
            if (err) return res.status(500).json({ error: err.message });
            res.json(results);
        });
    }
});

app.listen(port, () => {
    console.log(`Servidor rodando perfeitamente em http://localhost:${port}`);
});