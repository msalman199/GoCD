#!/bin/bash

echo "=== Testing Docker Integration ==="

# Check if Docker is running
if ! systemctl is-active --quiet docker; then
    echo "Starting Docker service..."
    sudo systemctl start docker
    sleep 10
fi

# Test Docker functionality
echo "1. Docker Version:"
docker --version

echo -e "\n2. Docker Service Status:"
systemctl status docker --no-pager

echo -e "\n3. Current Docker Images:"
docker images

echo -e "\n4. Testing Docker Build Manually:"
cd ~/gocd-demo-app
docker build -t gocd-demo-app:manual-test .

echo -e "\n5. Running Container Test:"
docker run -d --name test-container -p 3001:3000 gocd-demo-app:manual-test

# Wait for container to start
sleep 10

echo -e "\n6. Testing Application Response:"
curl -s http://localhost:3001/ | python3 -m json.tool

echo -e "\n7. Testing Health Endpoint:"
curl -s http://localhost:3001/health | python3 -m json.tool

# Cleanup
echo -e "\n8. Cleaning up test container:"
docker stop test-container
docker rm test-container

echo -e "\nDocker integration test completed!"
