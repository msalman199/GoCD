const express = require('express');

const app = express();
const PORT = process.env.MONITOR_PORT || 9090;

let pipelineStatus = {
  development: { status: 'unknown', lastUpdate: null, version: null },
  staging: { status: 'unknown', lastUpdate: null, version: null },
  production: { status: 'unknown', lastUpdate: null, version: null }
};

app.use(express.json());

app.post('/status/:environment', (req, res) => {
  const { environment } = req.params;
  const { status, version } = req.body;

  if (!pipelineStatus[environment]) {
    return res.status(400).json({ error: 'Invalid environment' });
  }

  pipelineStatus[environment] = {
    status,
    version,
    lastUpdate: new Date().toISOString()
  };

  console.log(`Pipeline status updated for ${environment}: ${status}`);
  res.status(200).json(pipelineStatus[environment]);
});

app.get('/status', (req, res) => {
  res.json(pipelineStatus);
});

app.get('/status/:environment', (req, res) => {
  const { environment } = req.params;

  if (!pipelineStatus[environment]) {
    return res.status(400).json({ error: 'Invalid environment' });
  }

  res.json(pipelineStatus[environment]);
});

app.get('/dashboard', (req, res) => {
  const html = `<!DOCTYPE html>
<html>
<head>
  <title>Pipeline Dashboard</title>
  <style>
    body { font-family: Arial, sans-serif; margin: 20px; }
    .environment {
      border: 1px solid #ccc;
      margin: 10px 0;
      padding: 15px;
      border-radius: 5px;
    }
    .status-success { background-color: #d4edda; }
    .status-failed { background-color: #f8d7da; }
    .status-running { background-color: #fff3cd; }
    .status-unknown { background-color: #e2e3e5; }
  </style>
</head>
<body>
  <h1>Pipeline Status Dashboard</h1>
  <div id="development" class="environment status-unknown">
    <h3>DEVELOPMENT</h3>
    <p>Status: loading...</p>
  </div>
  <div id="staging" class="environment status-unknown">
    <h3>STAGING</h3>
    <p>Status: loading...</p>
  </div>
  <div id="production" class="environment status-unknown">
    <h3>PRODUCTION</h3>
    <p>Status: loading...</p>
  </div>

  <script>
    function refreshStatus() {
      fetch('/status')
        .then(function(response) { return response.json(); })
        .then(function(data) {
          Object.keys(data).forEach(function(env) {
            const element = document.getElementById(env);
            if (element) {
              element.className = 'environment status-' + data[env].status;
              element.innerHTML =
                '<h3>' + env.toUpperCase() + '</h3>' +
                '<p>Status: ' + data[env].status + '</p>' +
                '<p>Version: ' + (data[env].version || 'n/a') + '</p>' +
                '<p>Last Update: ' + (data[env].lastUpdate || 'never') + '</p>';
            }
          });
        })
        .catch(function(err) {
          console.error('Failed to refresh status', err);
        });
    }

    refreshStatus();
    setInterval(refreshStatus, 5000);
  </script>
</body>
</html>`;

  res.set('Content-Type', 'text/html');
  res.send(html);
});

app.get('/health', (req, res) => {
  res.json({ status: 'healthy', timestamp: new Date().toISOString() });
});

app.listen(PORT, () => {
  console.log(`Pipeline monitor running on port ${PORT}`);
});
