const express = require('express');
const app = express();

const PORT = process.env.PORT || 3000;
const ENVIRONMENT = process.env.NODE_ENV || 'development';
const VERSION = process.env.APP_VERSION || '1.0.0';

app.get('/', (req, res) => {
  res.json({
    message: 'Environment Pipeline Demo',
    environment: ENVIRONMENT,
    version: VERSION,
    timestamp: new Date().toISOString()
  });
});

app.get('/health', (req, res) => {
  res.json({
    status: 'healthy',
    environment: ENVIRONMENT
  });
});

app.listen(PORT, () => {
  console.log(`Server running on port ${PORT} in ${ENVIRONMENT} environment`);
});
