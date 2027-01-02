#!/bin/bash
echo "Deploying application..."
mkdir -p /tmp/deployed-app
cp -r target/* /tmp/deployed-app/
echo "Application deployed to /tmp/deployed-app/"
echo "Deployment completed successfully!"
