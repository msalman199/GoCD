#!/bin/bash

echo "GoCD Pipeline Lab - Final Status Report"
echo "======================================"
echo "Generated on: $(date)"
echo ""

echo "SERVICE STATUS:"
echo "---------------"
echo "GoCD Server: $(systemctl is-active go-server)"
echo "GoCD Agent:  $(systemctl is-active go-agent)"
echo ""

echo "SAMPLE APPLICATION:"
echo "--------------------"
ls -la "$HOME/sample-app"
echo ""
echo "Git commit history:"
git -C "$HOME/sample-app" log --oneline
echo ""

echo "PIPELINE CONFIGURATION:"
echo "------------------------"
cat "$HOME/gocd-config/pipeline.gocd.yaml"
echo ""

echo "LATEST PIPELINE RUN:"
echo "----------------------"
curl -s "http://localhost:8153/go/api/pipelines/sample-app-pipeline/history" \
  -H "Accept: application/vnd.go.cd.v1+json" | python3 -c "
import json, sys
data = json.load(sys.stdin)
runs = data.get('pipelines', [])
if runs:
    run = runs[0]
    print(f\"Pipeline counter: {run.get('counter')}\")
    print(f\"Label: {run.get('label')}\")
    for stage in run.get('stages', []):
        print(f\"  Stage: {stage.get('name')} - Status: {stage.get('status')}\")
else:
    print('No pipeline runs found.')
"
echo ""

echo "DEPLOYMENT VERIFICATION:"
echo "--------------------------"
if [ -f "$HOME/deployed-app/app.py" ]; then
    echo "Deployment artifact found at $HOME/deployed-app/app.py"
    python3 "$HOME/deployed-app/app.py"
else
    echo "Deployment artifact not found. Re-check the deploy stage logs."
fi

echo ""
echo "Report complete."
