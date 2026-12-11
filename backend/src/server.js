require('dotenv').config();
const app = require('./app');

const porta = process.env.PORT || 3000;
app.listen(porta, () => {
    console.log(`DeLua rodando em http://localhost:${3000}`);
});