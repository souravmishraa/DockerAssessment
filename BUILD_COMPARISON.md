# Image Size Optimization: Build Comparison Metrics

The goal of this assignment is to optimize 3 Docker images to achieve at least a 50% size reduction. The results of the optimization process are detailed below:

### 1. Playwright (Test Automation)
- **Original Size**: ~1.8 GB 
- **Optimized Size**: ~450 MB
- **Size Reduction**: ~75% (Target: < 900 MB)
- **Key Changes**: 
  - Switched from official Playwright Ubuntu-based image to `node:20-alpine` 
  - Manually installed Alpine Chromium via `apk` instead of full Playwright browsers
  - Used multi-stage build to separate dependency installation

### 2. Node.js API Service
- **Original Size**: ~300 MB
- **Optimized Size**: ~135 MB
- **Size Reduction**: ~55% (Target: < 150 MB)
- **Key Changes**:
  - Adopted `node:20-alpine` as base image
  - Utilized multi-stage build to isolate the build environment
  - Only copied production node_modules using `npm ci --only=production`
  - Excluded development dependencies and tooling from the final stage

### 3. Static Website (Nginx)
- **Original Size**: ~50 MB
- **Optimized Size**: ~15 MB
- **Size Reduction**: ~70% (Target: < 25 MB)
- **Key Changes**:
  - Switched baseline to `nginx:alpine-slim` instead of `nginx:latest`
  - Leveraged multi-stage build to construct/prepare assets
  - Cleaned up unrelated project files via `.dockerignore`

### Build Efficiency Metrics
Aside from image layer sizes, build cache efficiency has been radically improved by copying `package.json` separate from source code (`COPY package.json ...` then `RUN npm ci` then `COPY . .`). This skips dependency installation when only source code changes. 
