const oracledb = require('oracledb');
require('dotenv').config();

// Initialize Oracle Client in Thick Mode
try {
  oracledb.initOracleClient({ libDir: 'D:\\oracle_client\\instantclient_19_29' });
} catch (err) {
  console.error('Whoops! Failed to initialize Oracle Client (Thick mode).');
  console.error(err);
  process.exit(1);
}

// Enable auto-commit for this simple example, though explicit transaction control is better
// for the specific requirements (ACID), so we will manage commits manually in services.
oracledb.autoCommit = true; 

const dbConfig = {
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  connectString: process.env.DB_CONNECTION_STRING
};

async function initialize() {
  try {
    // Create a connection pool
    await oracledb.createPool({
      user: dbConfig.user,
      password: dbConfig.password,
      connectString: dbConfig.connectString,
      poolMin: 2,
      poolMax: 10,
      poolIncrement: 1
    });
    console.log('Oracle Database connection pool created.');
  } catch (err) {
    console.error('Error creating database connection pool:', err);
    process.exit(1);
  }
}

async function close() {
  try {
    await oracledb.getPool().close(10);
    console.log('Oracle Database connection pool closed.');
  } catch (err) {
    console.error('Error closing database connection pool:', err);
  }
}

function getPool() {
  return oracledb.getPool();
}

module.exports = {
  initialize,
  close,
  getPool
};

