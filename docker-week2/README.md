

## Overview
This project contains the Docker setup for three applications:
1. **Test Automation Framework** (Playwright)
2. **API Service** (Node.js/Express)
3. **Static Website** (Nginx)

## Folder Structure
```
docker-week2/
├── test-automation/      # Playwright Dockerfile and tests
├── api-service/          # Node.js API Dockerfile and source
├── static-website/       # Nginx Dockerfile and config
├── BUILD_COMMANDS.md     # Commands used to build and run
├── IMAGE_ANALYSIS.md     # Analysis of image sizes and layers
├── BEST_PRACTICES.md     # Best practices followed
└── README.md             # This file
```

## Prerequisites
- Docker (Desktop or Engine) installed and running.
- `api-service` and `test-automation` folders have `package.json` and `package-lock.json` ready (run `npm install` locally first if needed to generate lockfiles).



### 1. Test Automation
```bash
# Build
docker build -t playwright-tests:v1.0 test-automation

# Run Tests
docker run --rm playwright-tests:v1.0
```

### 2. API Service
```bash
# Build
docker build -t api-service:v1.0 api-service

# Run
docker run -d -p 3000:3000 --name api-service api-service:v1.0

# Verify
curl http://localhost:3000/health
```

### 3. Static Website
```bash
# Build
docker build -t static-website:v1.0 static-website

# Run
docker run -d -p 8080:80 --name static-website static-website:v1.0

# Verify
Open http://localhost:8080 in your browser
```



