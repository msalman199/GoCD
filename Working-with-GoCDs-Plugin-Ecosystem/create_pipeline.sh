#!/bin/bash

echo "=== GoCD Pipeline Creation Helper ==="
echo "1. Open web browser to: http://localhost:8153"
echo "2. Navigate to Admin > Pipelines"
echo "3. Click 'Create a new pipeline within this group'"
echo "4. Follow these steps:"
echo ""
echo "Pipeline Name: gocd-demo-pipeline"
echo "Pipeline Group: demo-pipelines"
echo "Material Type: Git"
echo "Repository URL: file:///home/ubuntu/gocd-demo-app"
echo "Branch: master"
echo ""
echo "Stage 1: build-and-test"
echo "Job: build"
echo "Tasks:"
echo "  - Type: More... > Command"
echo "  - Command: npm"
echo "  - Arguments: install"
echo "  - Working Directory: gocd-demo-app"
echo ""
echo "  - Type: More... > Command"
echo "  - Command: npm"
echo "  - Arguments: test"
echo "  - Working Directory: gocd-demo-app"
echo ""
echo "Stage 2: docker-build"
echo "Job: docker-build-publish"
echo "Tasks:"
echo "  - Type: Plugin > Docker Build and Publish"
echo "  - Docker File: Dockerfile"
echo "  - Image Name: gocd-demo-app"
echo "  - Image Tag: latest"
echo ""
echo "Press Enter to continue..."
read

# Check if GoCD server is running
if systemctl is-active --quiet go-server; then
    echo "GoCD Server is running"
    echo "Access URL: http://localhost:8153"
else
    echo "GoCD Server is not running. Starting..."
    sudo systemctl start go-server
    sleep 60
    echo "GoCD Server started. Access URL: http://localhost:8153"
fi
