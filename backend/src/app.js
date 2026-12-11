const express = require('express');
const cookieParser = require('cookie-parser');
const path = require('path');

const app = express();
app.use(express.json());
app.use(cookieParser());

app.get('/api/saude', (req, res) => {
    res.json({ ok: true, projeto: 'DeLua' });
});

// Entrega as páginas da pasta frontend (criada na Etapa 4)
app.use(express.static(path.join(__dirname, '..', '..', 'frontend')));

module.exports = app;