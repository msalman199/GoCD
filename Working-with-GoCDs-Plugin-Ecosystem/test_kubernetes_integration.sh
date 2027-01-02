#!/bin/bash

echo "=== Testing Kubernetes Integration ==="

# Start minikube (this may take several minutes)
echo "Starting Minikube..."
minikube start --driver=docker

# Wait for minikube to be ready
echo "Waiting for Minikube to be ready..."
minikube status

# Load Docker image into minikube
echo "Loading Docker image into Minikube..."
minikube image load gocd-demo-app:latest

# Apply Kubernetes configurations
echo "Applying Kubernetes configurations..."
cd ~/gocd-demo-app
kubectl apply -f k8s/namespace.yaml
kubectl apply -f k8s/deployment.yaml -n gocd-demo

# Check deployment status
echo "Checking deployment status..."
kubectl get deployments -n gocd-demo
kubectl get pods -n gocd-demo
kubectl get services -n gocd-demo

# Wait for pods to be ready
echo "Waiting for pods to be ready..."
kubectl wait --for=condition=ready pod -l app=gocd-demo-app -n gocd-demo --timeout=300s

# Test the application
echo "Testing application via Kubernetes service..."
kubectl port-forward service/gocd-demo-app-service 3002:80 -n gocd-demo &
PORT_FORWARD_PID=$!

sleep 10

# Test endpoints
curl -s http://localhost:3002/ | python3 -m json.tool
curl -s http://localhost:3002/health | python3 -m json.tool

# Cleanup
kill $PORT_FORWARD_PID
kubectl delete namespace gocd-demo

echo "Kubernetes integration test completed!"
