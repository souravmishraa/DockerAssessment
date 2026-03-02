const express = require('express');
const { Pool } = require('pg');
const redis = require('redis');

const app = express();
const port = process.env.API_PORT || 3000;

app.get('/health', (req, res) => {
  res.status(200).send('OK');
});

app.listen(port, () => {
  console.log(`API listening at http://localhost:${port}`);
});
