const mysql = require('mysql2/promise');

async function createDb() {
    const connection = await mysql.createConnection({
        host: 'localhost',
        port: 3306,
        user: 'root',
        password: '', // Assuming empty password as per .env
    });

    await connection.query('CREATE DATABASE IF NOT EXISTS elearning');
    console.log('Database elearning created or already exists.');
    await connection.end();
}

createDb().catch(console.error);
