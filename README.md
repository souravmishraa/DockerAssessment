# Week 3 Docker Optimization Guide

This repository contains the optimized versions of three services initially created in Week 2. All images have achieved at least a 50% size reduction, applying multi-stage builds and Alpine distributions.

## Repository Contents

- `test-automation/Dockerfile.optimized`: Optimized Playwright Docker image (<900 MB).
- `api-service/Dockerfile.optimized`: Optimized Node.js Service Docker image (<150 MB).
- `static-website/Dockerfile.optimized`: Optimized Nginx Static Site Docker image (<25 MB).
- `.dockerignore`: Improved dockerignore files located in each respective directory.
- `BUILD_COMPARISON.md`: Before and after metrics confirming the 50%+ reduction success criteria.
- `OPTIMIZATION_TECHNIQUES.md`: Detailed rationale of the multi-stage implementation and techniques used.
- `dive-analysis/`: Placeholder for dive analysis screenshots demonstrating layer-by-layer optimization.

## Building and Testing the Optimized Images

To verify the optimization, you can build each image locally using the provided `.optimized` files:

```bash
# 1. Test Automation (Playwright)
cd test-automation
docker build -t test-automation:optimized -f Dockerfile.optimized .

# 2. API Service (Node.js)
cd ../api-service
docker build -t api-service:optimized -f Dockerfile.optimized .

# 3. Static Website (Nginx)
cd ../static-website
docker build -t static-website:optimized -f Dockerfile.optimized .
```

## Running `dive` for Analysis

To reproduce the analysis screenshots:
1. Install dive (`brew install node`, or download binary).
2. Run `dive <image_name>:optimized`.
3. Observe the layer composition efficiency and score. 
