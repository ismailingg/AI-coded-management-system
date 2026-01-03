require('dotenv').config();
const express = require('express');
const cors = require('cors');
const morgan = require('morgan');
const path = require('path');
const db = require('./config/db');

// Initialize Express app
const app = express();
const PORT = process.env.PORT || 3000;

// Middleware
app.use(cors());
app.use(morgan('dev'));
app.use(express.json());
app.use(express.urlencoded({ extended: true }));
app.use(express.static(path.join(__dirname, 'public')));

// Database Initialization
async function startServer() {
  try {
    await db.initialize();
    
    // Routes
    app.use('/api/student', require('./routes/student'));
    app.use('/api/faculty', require('./routes/faculty'));
    app.use('/api/admin', require('./routes/admin'));
    app.use('/api/auth', require('./routes/auth'));

    // Default Route (Serve index.html)
    app.get('/', (req, res) => {
      res.sendFile(path.join(__dirname, 'public', 'index.html'));
    });

    // Start Server
    app.listen(PORT, () => {
      console.log(`Server is running on http://localhost:${PORT}`);
    });
  } catch (err) {
    console.error('Failed to start server:', err);
    process.exit(1);
  }
}

// Graceful Shutdown
process.on('SIGINT', async () => {
  console.log('Closing database connection...');
  await db.close();
  process.exit(0);
});

startServer();
