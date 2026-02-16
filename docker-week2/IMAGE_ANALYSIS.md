# Image Analysis

This document contains the analysis of the built Docker images.

## 1. Playwright Image
- **Image Name**: `playwright-tests:v1.0`
- **Base Image**: `mcr.microsoft.com/playwright:v1.40.0-focal`
- **Size**: [Pending Build] (Target < 2GB)
- **Layer Analysis**:
  - Base layers from Microsoft
  - Dependencies installed
  - Application code
  - Minimal size increase due to efficient caching

## 2. API Service Image
- **Image Name**: `api-service:v1.0`
- **Base Image**: `node:18-alpine`
- **Size**: [Pending Build] (Target < 300MB)
- **Layer Analysis**:
  - Alpine base (very small ~5MB)
  - Node.js runtime
  - Application dependencies (production only)
  - Application code
  - Optimized by using `npm ci --only=production`

## 3. Static Website Image
- **Image Name**: `static-website:v1.0`
- **Base Image**: `nginx:alpine`
- **Size**: [Pending Build] (Target < 50MB)
- **Layer Analysis**:
  - Nginx Alpine base (very small ~20MB)
  - Custom nginx.conf
  - Static assets (HTML/CSS)
  - Extremely lightweight image

## Optimization Techniques Used
- **Alpine Base Images**: Significantly reduces the size of Node.js and Nginx images.
- **Layer Caching**: Copying `package.json` before source code allows Docker to cache dependency layers.
- **.dockerignore**: Excluding unnecessary files like `node_modules`, `.git`, etc., to keep the build context small.
- **Production Dependencies**: Installing only production dependencies for the API service.
