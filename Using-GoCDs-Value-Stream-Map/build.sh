#!/bin/bash
echo "Building application..."
mkdir -p target/classes
javac -d target/classes src/main/java/com/example/App.java
echo "Build completed successfully!"
