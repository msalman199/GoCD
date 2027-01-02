#!/bin/bash

echo "=== GoCD Plugin Verification ==="

# Check GoCD server status
echo "1. GoCD Server Status:"
systemctl status go-server --no-pager

# Check GoCD agent status
echo -e "\n2. GoCD Agent Status:"
systemctl status go-agent --no-pager

# List installed plugins
echo -e "\n3. Installed Plugins:"
ls -la /var/lib/go-server/plugins/external/

# Check plugin loading in logs
echo -e "\n4. Plugin Loading Status (from logs):"
sudo grep -i "plugin.*loaded\|plugin.*enabled" /var/log/go-server/go-server.log | tail -10

# Get plugin information via API
echo -e "\n5. Plugin Information via API:"
curl -s http://localhost:8153/go/api/admin/plugin_info \
  -H "Accept: application/vnd.go.cd.v7+json" | python3 -c "
import json, sys
try:
    data = json.load(sys.stdin)
    for plugin in data.get('_embedded', {}).get('plugin_info', []):
        print(f\"Plugin: {plugin.get('id', 'Unknown')} - Status: {plugin.get('status', {}).get('state', 'Unknown')}\")
except:
    print('Could not parse plugin information')
"

# Check system resources
echo -e "\n6. System Resource Usage:"
echo "Memory Usage:"
free -h
echo -e "\nDisk Usage:"
df -h /var/lib/go-server
echo -e "\nCPU Usage:"
top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d'%' -f1

# Check Docker integration
echo -e "\n7. Docker Integration Status:"
docker
