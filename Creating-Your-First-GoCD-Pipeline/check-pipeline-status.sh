#!/bin/bash
PIPELINE_NAME="sample-app-pipeline"
GOCD_URL="http://localhost:8153"

echo "History for pipeline: $PIPELINE_NAME"
curl -s "$GOCD_URL/go/api/pipelines/$PIPELINE_NAME/history" \
  -H "Accept: application/vnd.go.cd.v1+json" | python3 -c "
import json, sys
data = json.load(sys.stdin)
for run in data.get('pipelines', [])[:5]:
    counter = run.get('counter')
    for stage in run.get('stages', []):
        print(f\"Run {counter} - Stage: {stage.get('name')} - State: {stage.get('status')}\")"
