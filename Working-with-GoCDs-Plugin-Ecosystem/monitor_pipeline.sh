#!/bin/bash

echo "=== GoCD Pipeline Monitoring ==="

# Function to get pipeline history
get_pipeline_history() {
    curl -s http://localhost:8153/go/api/pipelines/gocd-demo-pipeline/history \
      -H "Accept: application/vnd.go.cd.v1+json" | python3 -m json.tool
}

# Function to get current pipeline status
get_pipeline_status() {
    curl -s http://localhost:8153/go/api/pipelines/gocd-demo-pipeline/status \
      -H "Accept: application/vnd.go.cd.v1+json" | python3 -m json.tool
}

# Function to get agent status
get_agent_status() {
    curl -s http://localhost:8153/go/api/agents \
      -H "Accept: application/vnd.go.cd.v4+json" | python3 -m json.tool
}

echo "1. Current Pipeline Status:"
get_pipeline_status

echo -e "\n2. Pipeline History:"
get_pipeline_history

echo -e "\n3. Agent Status:"
get_agent_status

echo -e "\n4. Docker Images (if docker build succeeded):"
docker images | grep gocd-demo-app

echo -e "\n5. GoCD Server Logs (last 20 lines):"
sudo tail -n 20 /var/log/go-server/go-server.log

echo -e "\n6. GoCD Agent Logs (last 20 lines):"
sudo tail -n 20 /var/log/go-agent/go-agent.log
