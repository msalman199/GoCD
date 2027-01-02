#!/bin/bash

# Wait for GoCD server to be ready
echo "Waiting for GoCD server to be ready..."
until curl -s http://localhost:8153/go/api/version > /dev/null; do
    echo "Waiting for GoCD server..."
    sleep 10
done

# Get CSRF token
CSRF_TOKEN=$(curl -s -c cookies.txt http://localhost:8153/go/admin/pipelines | grep -o 'csrf-token.*content="[^"]*"' | sed 's/.*content="\([^"]*\)".*/\1/')

# Create pipeline group first
curl -X POST http://localhost:8153/go/api/admin/pipeline_groups \
  -H "Accept: application/vnd.go.cd.v1+json" \
  -H "Content-Type: application/json" \
  -H "X-GoCD-Confirm: true" \
  -b cookies.txt \
  -d '{
    "name": "demo-pipelines"
  }'

# Create pipeline configuration
cat > pipeline.json << 'PIPELINE_EOF'
{
  "group": "demo-pipelines",
  "pipeline": {
    "name": "gocd-demo-pipeline",
    "materials": [
      {
        "type": "git",
        "attributes": {
          "url": "file:///home/ubuntu/gocd-demo-app",
          "branch": "master",
          "auto_update": true
        }
      }
    ],
    "stages": [
      {
        "name": "build-and-test",
        "jobs": [
          {
            "name": "build",
            "tasks": [
              {
                "type": "exec",
                "attributes": {
                  "command": "npm",
                  "arguments": ["install"],
                  "working_directory": "gocd-demo-app"
                }
              },
              {
                "type": "exec",
                "attributes": {
                  "command": "npm",
                  "arguments": ["test"],
                  "working_directory": "gocd-demo-app"
                }
              }
            ]
          }
        ]
      },
      {
        "name": "docker-build",
        "jobs": [
          {
            "name": "docker-build-job",
            "tasks": [
              {
                "type": "exec",
                "attributes": {
                  "command": "docker",
                  "arguments": ["build", "-t", "gocd-demo-app:latest", "."],
                  "working_directory": "gocd-demo-app"
                }
              }
            ]
          }
        ]
      }
    ]
  }
}
PIPELINE_EOF

# Create the pipeline
curl -X POST http://localhost:8153/go/api/admin/pipelines \
  -H "Accept: application/vnd.go.cd.v1+json" \
  -H "Content-Type: application/json" \
  -H "X-GoCD-Confirm: true" \
  -b cookies.txt \
  -d @pipeline.json

echo "Pipeline creation request sent!"
