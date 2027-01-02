#!/bin/bash

echo "=== Triggering GoCD Pipeline ==="

# Check if pipeline exists
PIPELINE_STATUS=$(curl -s http://localhost:8153/go/api/pipelines/gocd-demo-pipeline/status -H "Accept: application/vnd.go.cd.v1+json")

if echo "$PIPELINE_STATUS" | grep -q "gocd-demo-pipeline"; then
    echo "Pipeline found. Triggering execution..."
    
    # Trigger pipeline
    curl -X POST http://localhost:8153/go/api/pipelines/gocd-demo-pipeline/schedule \
      -H "Accept: application/vnd.go.cd.v1+json" \
      -H "X-GoCD-Confirm: true"
    
    echo "Pipeline triggered successfully!"
    echo "Monitor progress at: http://localhost:8153/go/pipelines"
else
    echo "Pipeline not found. Please create the pipeline first."
    echo "You can create it via the web interface at: http://localhost:8153"
fi

# Monitor pipeline status
echo "Monitoring pipeline status..."
for i in {1..10}; do
    sleep 10
    STATUS=$(curl -s http://localhost:8153/go/api/pipelines/gocd-demo-pipeline/status -H "Accept: application/vnd.go.cd.v1+json")
    echo "Status check $i: $(echo $STATUS | grep -o '"locked":[^,]*' || echo 'Pipeline status unknown')"
done
